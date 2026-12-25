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
onboarding_source('doc_ocs_278_2025','Contrato_OCS_278_2025.pdf','bc1e99e7b2be888f84d3f6e7e6a9a419815b32e4d8c3cce704b479c610b4315a',58).
fkm_document_for_contract('doc_ocs_278_2025','contrato_ocs_278_2025').
source_page('doc_ocs_278_2025',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 278/2025 CONTRATO SAP Nº 4400006547 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E MULTITECNOLOGIA SERVIÇOS DE INFORMÁTICA LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e MULTITECNOLOGIA SERVIÇOS DE INFORMÁTICA LTDA., com sede em Rua Franscisco Eugênio, nº 268, sala 602 - São Cristóvão - Rio de Janeiro/RJ - CEP 20.941- 120, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 18.494.193/0001-40, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 21/2025 - BNDES, autorizado em 04/07/2025, por intermédio da IP ATI/DESET nº 018/2025, de 30/06/2025, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de subscrição de licenças e serviços de suporte técnico e atualização de versões para o software BIG-IP, do 1').
source_page('doc_ocs_278_2025',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 fabricante F5 Networks, modelo virtual appliance, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 21/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de 01/08/2025 ou da data da assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. 2').
source_page('doc_ocs_278_2025',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.980.000,00 (um milhão, novecentos e oitenta mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. 3').
source_page('doc_ocs_278_2025',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. 4').
source_page('doc_ocs_278_2025',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. 5').
source_page('doc_ocs_278_2025',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; 6').
source_page('doc_ocs_278_2025',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1% (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento). Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. 7').
source_page('doc_ocs_278_2025',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 28/07/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. 8').
source_page('doc_ocs_278_2025',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. 9').
source_page('doc_ocs_278_2025',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 99.000 (noventa e nove mil reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: 10').
source_page('doc_ocs_278_2025',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, 11').
source_page('doc_ocs_278_2025',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à 12').
source_page('doc_ocs_278_2025',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; 13').
source_page('doc_ocs_278_2025',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato; XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa); XIV. manter, durante toda a vigência do contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa); XV. informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa); XVI. não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; XVII. devolver, impreterivelmente, ao término do contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido; XVIII. indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do contrato; (chamado com Prioridade Baixa); XIX. além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade 14').
source_page('doc_ocs_278_2025',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. 15').
source_page('doc_ocs_278_2025',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: 16').
source_page('doc_ocs_278_2025',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou 17').
source_page('doc_ocs_278_2025',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; 18').
source_page('doc_ocs_278_2025',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias 19').
source_page('doc_ocs_278_2025',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. 20').
source_page('doc_ocs_278_2025',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Carlos Frederico Liberato Lopes ou Danilo Michalczuk Taveira; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, 21').
source_page('doc_ocs_278_2025',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. 22').
source_page('doc_ocs_278_2025',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. 23').
source_page('doc_ocs_278_2025',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). 24').
source_page('doc_ocs_278_2025',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; 25').
source_page('doc_ocs_278_2025',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais 26').
source_page('doc_ocs_278_2025',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ MULTITECNOLOGIA SERVIÇOS DE INFORMÁTICA LTDA Testemunhas: ___________________________________ __________________________________ 27').
source_page('doc_ocs_278_2025',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1. Contratação de novo licenciamento por subscrição de licenças e serviços de suporte técnico e atualização de versões para o software BIG-IP, do fabricante F5 Networks, modelo virtual appliance, pelo período de 24 (vinte e quatro) meses, com previsão de prorrogações sucessivas até o limite de 60 meses, de acordo com os requisitos dessas Especificações Técnicas. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. O BNDES possui seu Data Center principal e Data Center alternativo no Rio de Janeiro, onde deverão ser prestados os serviços objeto desta especificação técnica, conforme tabela abaixo. Unidades Funcionais A. Rio de Janeiro (Data Center principal e prédio administrativo) DC1 – Data Center principal Endereço: EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (Data Center alternativo e sala de operações) DC2 – Data Center alternativo Endereço: TAKODA RJ01 Estrada dos bandeirantes, 10916 Vargem Pequena – Jacarepaguá - CEP: 22783-111 – Rio de Janeiro – RJ https://takodadatacenters.com/data-centers/ 2.2. Os virtual appliances que compõem a solução F5 BIG-IP poderão ser utilizados em quaisquer servidores de uso do BNDES, localizados em qualquer um dos seus Data Centers (principal e alternativo). 2.3. Durante a vigência do contrato o BNDES poderá mover virtual appliances entre as suas unidades sem prejuízo aos serviços prestados pela CONTRATADA. 2.4. Em relação ao Data Center alternativo, poderá haver alteração de endereço dentro do município do Rio de Janeiro na vigência do contrato, devendo ser mantidas as obrigações 28').
source_page('doc_ocs_278_2025',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 da CONTRATADA listadas nestas Especificações Técnicas, sem custos adicionais para o BNDES. 3. VIRTUAL APPLIANCES ATUAIS 3.1. Atualmente, o BNDES possui os seguintes virtual appliances da solução F5 BIG-IP, que possuem licenças perpétuas na versão 16 e que deverão ser atualizados pelas subscrições de licenças de uso e serviços de suporte técnico na versão 18 previstos nestas Especificações Técnicas: Figura 1 – Chassis virtuais existentes Qtd de Capacidade Ambientes Part Number e Funcionalidades VMs de Tráfego TST F5-BIG-VE-LAB-V16: BIG-IP Virtual Edition: Lab 1 10 Mbps (Teste) License (v11.6x – v16.x) F5-ADD-BIGVE-USR2500: BIG-IP Virtual Edition: Add-on License for Access Policy Manager (2500 PRD CCU, 10000 Access Sessions) 2 10 Gbps (Produção) F5-BIG-VE-BT-10G-V16: BIG-IP Virtual Edition: Best Bundle 10 Gbps (v11.6.x – v16.x) 3.2. O ambiente de produção atual está configurado como um cluster ativo-passivo, na versão BIG-IP v16.1.5 no momento da elaboração destas especificações técnicas, utilizando 3 (três) route domains para separação do tráfego VPN, Externo e DMZ. 3.3. Os virtual appliances são executados no sistema de virtualização VMware VSphere ESXi 7.0.3 e VMware vCenter Server 7.0.3 ou superiores, a critério do BNDES, e utilizando servidores de uso geral, de plataforma Intel®. 3.4. Os appliances virtuais que possuem, atualmente, licenças do tipo perpétuo e com atualização limitada às versões 16.x, deverão ser atualizados com as novas licenças do tipo subscrição. 29').
source_page('doc_ocs_278_2025',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 4. NOVAS SUBSCRIÇÕES DE LICENÇAS 4.1. As características técnicas descritas para todos os serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento da solução ora em uso. 4.2. Inventário dos part numbers das subscrições de licenças e serviços de suporte técnico a serem fornecidos pela CONTRATADA. Ambient Qt Tipo Part Number Vigência do Serviço es d PRD 2 Subscriptio F5-BT-10G-BUNDLE 24 meses ns F5-SVC-BIG-PRE- SW218 F5-ADD-2KVPN- PRM-SUB TST 1 Perpetual F5-BIG-VE-LAB-V18 24 meses License F5-SVC-BIG-PRE- SW218 4.3. A CONTRATADA deve garantir junto ao fabricante, a contratação das subscrições de licenças e dos serviços de suporte técnico à solução do BNDES, pelo período de 12 (doze) meses, iniciando em 01/08/2025, ou na data da assinatura do contrato, o que ocorrer por último. Ao término deste período, de 12 meses, de acordo com o item 5.6, deverá ser garantida a contratação de um segundo período de 12 (meses), totalizando os 24 (vinte e quatro) meses citados no item 4.2. 4.4. A subscrição BIG-IP: VE Subscription 10G Best Bundle deve permitir, no mínimo, a utilização das funcionalidades a seguir: 4.4.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento do software, independentemente da quantidade de COREs, da quantidade de memória RAM, número de placas de rede e espaço de armazenamento presentes no servidor físico em que estiver sendo executado; 4.4.2. Permitir a utilização de todos os módulos de softwares que compõem o pacote Best Bundle (BT) nas suas últimas versões e com a capacidade de tráfego de 10Gbps (10G); 4.4.3. Permitir atualização para as versões disponíveis e mais recentes enquanto a subscrição estiver ativa; 30').
source_page('doc_ocs_278_2025',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 4.4.4. Permitir a criação de ilimitados planos de recuperação de máquinas virtuais; 4.4.5. Permitir a execução dos planos de recuperação em modo de teste, sem interromper o funcionamento das máquinas virtuais no site original; 4.4.6. Suportar a replicação de máquinas virtuais através de rede Ethernet e replicação do subsistema de dados (Storage); e 4.4.7. A limitação do número de máquinas virtuais protegidas deve ser apenas por conta do número de subscrições adquiridas. 4.5. As subscrições devem ser elegíveis para o uso em Nuvem. 4.6. As subscrições adquiridas devem permitir a utilização de todas as funcionalidades da solução durante toda a validade do CONTRATO. 4.7. Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos nestas Especificações Técnicas não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada; 4.8. A equipe técnica do BNDES poderá, sempre que julgar necessário, realizar consultas ao website do fabricante dos virtual appliances ou outros websites na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos. 5. PRAZOS E CONDIÇÕES DE ENTREGA E PAGAMENTO 5.1. A CONTRATADA deverá entregar as subscrições especificadas nestas Especificações Técnicas em até 10 (dez) dias a partir do início da vigência do contrato. 5.2. Todas as subscrições de serviços de atualização e suporte e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES. 5.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante. 5.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a entrega das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar a CONTRATADA as correções que se fizerem necessárias. 5.5. Após a verificação da conformidade das subscrições, será emitido o Termo de Recebimento Definitivo – Primeiro Período pelo primeiro período de 1 (um) ano referente as quantidades de subscrições solicitadas e ativadas. 5.6. Após 1 (um) ano da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 5.2, 5.3 e 5.4 para, em caso de 31').
source_page('doc_ocs_278_2025',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 conformidade das subscrições, emitir o Termo de Recebimento Definitivo – Segundo Período. 5.7. O BNDES efetuará o pagamento referente as subscrições, conforme abaixo: 5.7.1. Após a emissão do Termo de Recebimento Definitivo – Primeiro Período de acordo com o item 5.5, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas; e 5.7.2. Após a emissão do Termo de Recebimento Definitivo – Segundo Período de acordo com item 5.6, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas. 5.8. O BNDES realizará pagamento apenas das subscrições ativas cujo respectivo Termo de Recebimento Definitivo tenha sido emitido. 5.9. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 5.10. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do Contrato. 5.11. O BNDES não efetuará pagamentos de documentos fiscais que estejam em desacordo com as informações apresentadas pela empresa na Declaração de Informações para Fornecimento – DIF com relação ao tipo de objeto de fornecimento (produto ou serviço), seu(s) valor(es) correspondente(s) e seu(s) respectivo(s) enquadramento(s) na Lei Complementar nº 116/03, se aplicável, incidências tributárias e enquadramentos e retenções tributárias. A DIF deverá ser apresentada no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. 6. SERVIÇO DE SUSBCRIÇÃO COM SUPORTE TÉCNICO 6.1. A subscrição BIG-IP: VE Subscription 10G Best Bundle deve incluir serviço de suporte técnico oficial do fabricante, bem como acesso às bases de conhecimento do produto e deverá iniciar-se a partir de 01/08/2025, ou da data de assinatura do contrato, o que ocorrer por último, devendo ser prestado por um período de 24 (vinte e quatro) meses, podendo ser renovada por períodos sucessivos até no máximo 60 (sessenta) meses. 6.2. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial do fabricante para download das versões dos softwares inclusos nas subscrições, pacotes, atualizações 32').
source_page('doc_ocs_278_2025',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento; 6.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana; 6.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares. 6.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software: 6.5.1. Resolução de incidentes e problemas; 6.5.2. Resolução de problemas de desempenho; 6.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades da solução F5 BIG-IP; 6.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades; 6.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante; 6.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches); e 6.5.7. O atendimento deverá ser prestado em idioma português do Brasil ou inglês. 6.6. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos. 6.7. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software. 6.8. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação. 6.9. Deverão ser fornecidos todos os ajustes em licenças, softwares e opcionais necessários para a manutenção das funcionalidades disponíveis e do correto funcionamento dos virtual appliances, bem como para suas atualizações de versões, conforme permitido dentro do licenciamento vigente. 33').
source_page('doc_ocs_278_2025',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO 7.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento. 7.2. Os Níveis de Serviço ora estabelecidos serão exigidos para o cumprimento dos prazos do serviço de suporte técnico. 7.3. Os Níveis de Serviço para o serviço de suporte técnico apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado. 7.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas nos virtual appliances que resultem em ALTA indisponibilidade ou degradação de desempenho e resiliência dos serviços no ambiente de produção. Chamados referentes a falhas nos virtual appliances que NÃO resultem em indisponibilidade ou degradação de desempenho e resiliência dos serviços MÉDIA no ambiente de produção, por exemplo, degradação do tempo de resposta da interface de gerenciamento (web, snmp, etc), etc. Chamados referentes a pedidos de informações, implantação de virtual appliances, ajustes e configurações dos virtual appliances não relacionados à indisponibilidade de um dos virtual appliances ou degradação do BAIXA desempenho do ambiente de produção, chamados referentes aos ambientes de testes, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada. 7.5. A cada uma das faixas de prioridade 7.4corresponde um tempo de atendimento do chamado realizado pelo BNDES, apresentado na tabela a seguir: Tempo de Atendimento/Resolução do Prioridade Chamado Até 4 (quatro) horas corridas da abertura do ALTA chamado Até 2 (dois) dias corridos da abertura do MÉDIA chamado 34').
source_page('doc_ocs_278_2025',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Até 10 (dez) dias corridos da abertura do BAIXA chamado 7.6. A coluna “Tempo de Atendimento do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade. 7.7. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 7.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada. 7.7.1. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 7.7.2. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 7.7.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. 7.7.4. Caso o chamado seja escalado, pela CONTRATADA, para o Fabricante do produto, ainda dentro do nível de serviço estabelecido pelo BNDES conforme a prioridade, a contagem do tempo de atendimento poderá ser suspensa até que o Fabricante do produto apresente a solução, desde que esta, comprovadamente, seja um bug ou outra solução que dependa exclusivamente do Fabricante do produto. O tempo de atendimento voltará a correr assim que o Fabricante disponibilizar a solução, cabendo à CONTRATADA implantá-la, ou nos períodos durante o decorrer do chamado quando o Fabricante solicitar mais informações para a CONTRATADA. 7.8. Na hipótese do não atendimento dos prazos estabelecidos no subitem 0 destas Especificações Técnicas, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos aos Termos de Recebimento descritos no item 32, podendo alcançar até 20% do valor da fatura: 35').
source_page('doc_ocs_278_2025',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 0,5% (meio por cento) do pagamento referente ALTA ao valor da fatura em apuração por hora corrida de atraso ou fração proporcional. Redução de 0,5% (meio por cento) do pagamento referente MÉDIA ao valor da fatura em apuração por dia corrido de atraso ou fração proporcional. Redução de 0,1% (um décimo por cento) do pagamento BAIXA referente ao valor da fatura em apuração por dia corrido de atraso ou fração proporcional. 7.9. Chamados de suporte técnico que tenham seu prazo descumprido para além da virada do período de apuração terão seu ajuste de pagamento calculado e descontado para o período vencido, sendo o chamado mantido aberto e calculando um novo ajuste de pagamento para o período de apuração iniciado, até seu fechamento. 7.10. O somatório dos percentuais de desconto relacionados ao serviço está limitado a 20% do valor da fatura/nota fiscal em que os descontos serão aplicados. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 8.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: 7.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; 7.10.2. A CONTRATADA tenha superado o desconto máximo de 20% (vinte por cento) estabelecido no caput, sem apresentar um plano de ação, solicitado e aprovado pelo Gestor do Contrato, para ajustes do serviço prestado. 7.11. O pagamento dos ajustes ou da multa estabelecida poderá ser efetuado na fatura que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último período de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro. 36').
source_page('doc_ocs_278_2025',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 8. PENALIDADES 8.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades: 8.1.1. Advertência; 8.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos; 8.1.3. Multa de até 10% (dez por cento) sobre o valor global do CONTRATO, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e 8.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. 8.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 8.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa. 8.4. O somatório de todas as penalidades aplicadas em razão do item 8.1 acima estará limitado a 30% (trinta por cento) do valor global do contrato durante toda a vigência contratual. 8.5. A aplicação das sanções previstas não impede a rescisão unilateral do contrato pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. 9. REQUISITOS DA PROPOSTA 9.1. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos: 9.1.1. Planilha de preços, conforme modelo de planilha disponibilizada em arquivo digital no formato Excel; 9.1.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital. 9.1.3. Declaração de que as subscrições de licenças e de serviços de suporte técnico serão contratadas pela LICITANTE junto ao fabricante da solução para toda a vigência do serviço de suporte técnico especificado, conforme modelo definido no Edital. 37').
source_page('doc_ocs_278_2025',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 9.1.4. Declaração baseada no Acórdão nº 2.569/2018 do Plenário do TCU, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa; 9.2. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 9.3. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura da proposta. 9.4. O valor global da proposta comercial corresponderá ao somatório dos preços globais das subscrições de licenças e serviço de suporte técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel. 9.5. Os LICITANTES deverão apresentar Planilha de Preços, observando o modelo disponibilizado junto com o edital, contendo valores unitários mensais e totais. 9.5.1. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. 9.5.2. As descrições constantes no modelo de planilha de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. 9.6. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES. 9.7. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta e de eventuais documentos a ela anexados. 10. REQUISITOS PARA HABILITAÇÃO 10.1. O LICITANTE que ofertar a melhor proposta deverá apresentar Atestado(s) de Capacidade Técnica fornecido(s) por pessoa jurídica de direito público ou privado, que comprove(m) que o referido LICITANTE executou ou executa, sem ressalvas quanto à qualidade, serviços pertinentes e compatíveis em características técnicas com o objeto do Edital. 38').
source_page('doc_ocs_278_2025',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 10.2. Para fins de aferição de pertinência e compatibilidade, o(s) atestado(s) apresentado(s) deverá(ão) mencionar: 10.2.1. Serviço de manutenção e suporte técnico para ambiente com, no mínimo, uma solução F5 BIG-IP instalado em cluster; 10.2.2. No mínimo, com utilização dos módulos de APM/VPN SSL, LTM e GTM, os quais são módulos utilizados pela solução atual, para manter as funcionalidades utilizadas funcionando: Balanceamento de canais de comunicação com Internet e servidores internos; Acesso remoto via VPN SSL e Firewall de aplicação/WAF (Web Application Firewall).; e 10.2.3. Período mínimo de 1 (um) ano de serviço. 10.3. Em nenhum caso será aceito o somatório de atestados para o mesmo tipo de serviço de manutenção e suporte técnico na forma do item 10.2. 10.4. Cada atestado deverá conter as seguintes informações mínimas: 10.4.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante; 10.4.2. Nome, cargo/função, endereço, telefone e e-mail do representante da sociedade atestante que vier a assinar o atestado; 10.4.3. O período de execução do serviço; 10.4.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; 10.4.5. Data da emissão do atestado; e 10.4.6. Assinatura do representante da sociedade atestante. 10.5. Cada atestado deve corresponder a um período de prestação do serviço não inferior a 1 (um) ano. 10.6. Poderá ser realizada diligência perante o atestante, visando obter esclarecimentos sobre o serviço prestado e/ou verificar a veracidade das informações prestadas. 10.7. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor anual da contratação. 11. GARANTIA CONTRATUAL 11.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016. 39').
source_page('doc_ocs_278_2025',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 12. VIGÊNCIA CONTRATUAL 12.1. Conforme autorizado no art. 71 da Lei nº 13.303/2016, a vigência do contrato se iniciará em 01/08/2025, ou na data de assinatura do contrato, o que ocorrer por último, e terá duração de 24 (vinte e quatro) meses, podendo ser prorrogado até o limite de 60 (sessenta) meses. 13. REAJUSTE 13.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 14. DECLARAÇÃO DE INFORMAÇÕES PARA FORNECIMENTO (DIF) E TERMO DE CONFIDENCIALIDADE 14.1. A CONTRATADA, por ocasião da formalização do contrato, deverá apresentar o Termo de Confidencialidade e a Declaração de Informações para Fornecimento – DIF, sob pena de aplicação de penalidades nos termos do contrato, conforme as instruções abaixo: 14.1.1. Termo de Confidencialidade – Modelo A (Representante Legal), assinado pelo representante(s) legal(is) da Contratada, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. 14.1.2. Declaração de Informações para Fornecimento – DIF, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. Só após a validação do Banco, o documento final deve ser assinado pelo representante da empresa. ATENÇÃO: Em caso de contratos que envolvam mais de um fornecedor, deverá ser preenchida uma DIF para cada um. 15. OBRIGAÇÕES DA CONTRATADA 15.1. Além das demais obrigações estipuladas no contrato ou estabelecidas em lei, constituem, ainda, obrigações da CONTRATADA: 15.1.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4); 40').
source_page('doc_ocs_278_2025',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 15.1.2. Manter, durante toda a vigência do contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4); 15.1.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4) 15.1.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 15.1.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 15.1.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior; 15.1.7. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; 15.1.8. Devolver, impreterivelmente, ao término do contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido; 15.1.9. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4); 15.1.10. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto; 15.1.11. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017; 41').
source_page('doc_ocs_278_2025',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 15.1.12. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 15.1.13. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado; 15.1.14. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA. 16. VALOR ESTIMADO DA CONTRATAÇÃO 16.1. O valor estimado da licitação foi obtido com base em pesquisa de contratos e cotações, sendo veiculado aqui para permitir que os LICITANTES tenham referência mais precisa para a adequada formulação de suas propostas e observem os seguintes preços unitários máximos: Planilha de Formação de Preços Contratação de Licença Perpétua e Suporte Técnico para Laboratório Código Prazo Valor Valor Descrição Qtd (Part Number) Meses Unitário Total F5-BIG-VE-LAB-V18 F5 BIG-IP Virtual Edition Lab License (v12.1.x - v18.x) Perpetual 1 R$ 1.841,89 R$ 1.841,89 F5-SVC-BIG-PRE-SW218 F5 BIG-IP Service Premium Category SW218 1 2 anos R$ 321,85 R$ 643,69 Total Parcial (Laboratório) R$ 2.485,58 Contratação de Subscrição de Licenças e Suporte Técnico Código Prazo Valor Valor Descrição Qtd (Part Number) Meses Unitário Total F5-BT-10G-BUNDLE F5 BIG-IP Virtual Edition Subscription Best Bundle 10 Gbps 2 R$ 46.810,69 R$ 2.246.913,12 24 F5-ADD-2KVPN-PRM-SUB F5 BIG-IP Virtual Edition Add-on License for Access Policy Manager 2 R$ 7.282,58 R$ 349.563,84 Total Parcial (Valor Mensal e Total do Suporte Técnico) R$ 2.596.476,96 Total Final (Valor Global Máximo da Proposta) R$ 2.598.962,54 42').
source_page('doc_ocs_278_2025',43,'ANEXO li - PROPOSTA PREGÃO ELETRÔNICO Nº 021/2025 - BNDES LICITANTE: MULTITECNOLOGIA SERVIÇOS DE INFORMTICA LTDA CNPJ N.18.494.193/0001-40 ENDEREÇO: RUA FRANCISCO EUGENIO N. 268 SALA 602 - SÃO CRISTOVAO/RJ -CEP: 20.941-120 TELEFONE: ( 2 1 ) - E-MAIL: ■ @multipsrj.cob REPRESENTANTE LEGAL:, NEI FERREIRA MONTEIRO NACIONALIDADE: BRASILEIRO ESTADO CIVIL: . . . . PROFISSÃO: EMPRESARIO FUNÇÃO NA SOCIEDAÕE:Sõ''CIO/DIRETOR RGN.- CPFN. ESTABELECIMENTOS VINCULADOS A EXECUÇÃO CONTRATUAL (MATRIZJFILIAL): RAZÃO SOCIAL: MULTITECNOLOGIA SERVIÇOS DE INFORMTICA LTDA CNPJ: 18.494.193/0001-40 ENDEREÇO: RUA FRANCISCO EUGENIO N. 268 SALA 602 - SÃO CRISTOVAO/RJ -CEP: 20.941-120 DESCRIÇÃO DO OBJETO OFERTADO: a prestação continuada de subscrição de licenças e seiviços de suporte técnico e atualização de versões para o software BIG-IP, do fabricante F5 Networlcs, modelo virtual appliance, conforme as especificações do edital e seus anexos. ,------~..,,.,. Pl anilh.a d@ Formaçio d• Pr•ç01 C<ldilo •Decriçlo Qld Pr""'' ''hlor Valor (P. t Numberl UnitMio Tot .. ..... f ~G-VE-IAS-VJ.I FS 8I6-IP Virtu..i rdi tion Lab Uce,w fvl2.1.x •Yll.al P..-ual 1 RS 1.800 00 RS uoooo f S-SVC.IIIG-Hf•SW211 FS Bl&IP Senrice Premi um c.togory SW 211 1 2 RS 200,00 RS 400,00 • TotalP•IUIICl,lborUllrio) RS 2.2oonn C<ldl&<> (P>rt Numborl f S-IT-IOG-8Ul()U fS-ADIHlV*PtlM•SUI Decr~ FS Bl&IP Virtu..i rdi tion S..btcription a.st Bundle 10Gbps FS Bl&IP Vtrtu..i rditionAdHnUce,1eforA<tasPolicyMan- Qld 2 2 - Pr""'' 2• 2• RS RS Valor Unil.irio 1S1 .900,00 130.000,00 Valor Tot .. R$1 .717JIOO,OO RS 260.000.00 ,..._..,_.,.. -·...... TOUil,1n:Ml(''Vl!JotM ..ul • ., ..---- Total do S-T4allool RS 1.9n.aoo oo V•lot Globil,.;._da Um mi thlo nowrce,toseoitenUI mil reais. ,.,_.._, , . , , _ O Licitante MULTITECNOLOGIA SERVIÇOS DE INFORMATICA LTOA, declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ um milhão novecentos e oitenta mil reais, observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara que as subscrições de licenças e de serviços de suporte técnico serão contratadas pela LICITANTE junto ao fabricante da solução para toda a vigência do serviço de suporte técnico especificado, conforme modelo definido no Edital conforme').
source_page('doc_ocs_278_2025',44,'item 9.1.3. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante informa que a validade da presente proposta é de (60) dias. Rio de Janeiro, 28 de julho de 2025. Document o assinado digitalmente NEI FERREIRA MONTEIRO Data : 28/ 07/ 202516:24:14-0300 Verifique em https:/ / validar.it i.gov.br Multitecnologia Serviços de lnformatica Ltda Nei Ferreira Monteiro (Sacio/Diretor)').
source_page('doc_ocs_278_2025',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Atraso na Possibilidade Diligência da Contratada execução do de período empresa objeto contratual sem contratada na por culpa da cobertura execução Contratada. dos serviços contratual. contratuais previstos e aplicação de penalidades. Fatos Possibilidade Diligência da Contratada retardadores ou de período empresa impeditivos da sem contratada na execução do cobertura execução Contrato próprios dos serviços contratual. do risco ordinário contratuais Convocação da Risco Atinente ao da atividade previstos e empresa Tempo da empresarial ou da orientação classificada em Execução execução. técnica. 2º lugar no certame. Atraso na Possibilidade Cumprimento BNDES. execução do de Período pelo BNDES objeto contratual sem das atividades por culpa do cobertura necessárias a BNDES. dos serviços regular contratuais execução previstos. contratual. Fatos Aumento do Revisão de BNDES. retardadores ou custo do preço. impeditivos da produto e/ou execução do do serviço. Contrato que não estejam na sua 45').
source_page('doc_ocs_278_2025',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadament e repercuta no preço contratado, observada a disciplina contratual. Alteração de Aumento ou Planejamento Contratada. enquadramento diminuição tributário. tributário, em do lucro da razão do Contratada. resultado ou de mudança da atividade empresarial, bem Risco da como por erro da Atividade Contratada na Empresarial avaliação da hipótese de incidência tributária. Variação da Aumento ou Previsão de BNDES, até o inflação. diminuição reajuste anual. índice de do custo do reajuste; produto e/ou Contratada, se do serviço. acima do 46').
source_page('doc_ocs_278_2025',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco índice de reajuste. Variação da taxa Aumento ou Instrumentos Contratada. de câmbio. diminuição financeiros de do custo do proteção produto e/ou cambial do serviço. (hedge). Elevação dos Aumento do Reajuste anual BNDES. custos custo do de preço. operacionais para produto e/ou o do serviço. desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviços e mão de obra. Elevação de Aumento do Planejamento Contratada. custos custo do empresarial. operacionais produto e/ou definidos na linha do serviço. anterior, quando superior ao índice de reajuste previsto na Cláusula de 47').
source_page('doc_ocs_278_2025',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Equilíbrio Econômico- Financeiro do Contrato. Impossibilidade Problemas Mapeamento BNDES. instalação de na operação de atualização e/ou do software. customizações correção e planejamento fornecida nos na termos dos implementação Risco Técnico serviços de de melhorias do e/ou suporte, em software. Operacional decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. Responsabilizaçã Débito ou Ressarcimento, Contratada o do crédito pelo BNDES por tributário Contratado, ou recolhimento ou fiscal (não retenção de indevido tributário). pagamento e em valor menor compensação ou com valores a Risco Tributário maior que o este devidos, e Fiscal (não necessário, ou da quantia tributário). ainda despendida de ausência de pelo BNDES. recolhimento, quando devido, sem que haja culpa do BNDES. 48').
source_page('doc_ocs_278_2025',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Majoração de Aumento do Reequilíbrio BNDES. alíquotas dos valor total do contratual. Risco tributos incidentes contrato. Tributário e sobre a prestação Fiscal dos serviços objeto do contrato. 49').
source_page('doc_ocs_278_2025',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL MULTITECNOLOGIA SERVIÇOS DE INFORMÁTICA LTDA., com sede em Rua Franscisco Eugênio, nº 268, sala 602 - São Cristóvão - Rio de Janeiro/RJ - CEP 20.941- 120, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 18.494.193/0001-40, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 278/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 50').
source_page('doc_ocs_278_2025',51,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 278/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 278/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 278/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 51').
source_page('doc_ocs_278_2025',52,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 278/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, 52').
source_page('doc_ocs_278_2025',53,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 278/2025. DE ACORDO, RESPONSÁVEL 53').
source_page('doc_ocs_278_2025',54,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 278/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 54').
source_page('doc_ocs_278_2025',55,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 278/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 278/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 278/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 55').
source_page('doc_ocs_278_2025',56,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 278/2025, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 56').
source_page('doc_ocs_278_2025',57,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 278/2025, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de ____ RESPONSÁVEL 57').
source_page('doc_ocs_278_2025',58,'Lista de Assinaturas Sistema SMD / Trâmite: 182021').
instance_of('contrato_ocs_278_2025','legal_service_agreement').
instance_of('c278_2025_provider','agent').
instance_of('c278_2025_customer','agent').
contract('contrato_ocs_278_2025').
plays_role('c278_2025_provider','hired_service_provider_role','contrato_ocs_278_2025').
plays_role('c278_2025_customer','service_customer_role','contrato_ocs_278_2025').
contract_metadata('contrato_ocs_278_2025','numero_ocs','278/2025').
contract_metadata_source('contrato_ocs_278_2025','numero_ocs','doc_ocs_278_2025',1).
contract_metadata('contrato_ocs_278_2025','numero_sap','4400006547').
contract_metadata_source('contrato_ocs_278_2025','numero_sap','doc_ocs_278_2025',1).
contract_metadata('contrato_ocs_278_2025','contratado','MULTITECNOLOGIA SERVIÇOS DE INFORMÁTICA LTDA.').
contract_metadata_source('contrato_ocs_278_2025','contratado','doc_ocs_278_2025',1).
contract_metadata('contrato_ocs_278_2025','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_278_2025','contratante','doc_ocs_278_2025',1).
et_document('et_ocs_278_2025','Contrato_OCS_278_2025.pdf','bc1e99e7b2be888f84d3f6e7e6a9a419815b32e4d8c3cce704b479c610b4315a').
et_document_for_contract('et_ocs_278_2025','contrato_ocs_278_2025').
et_document_pdf_pages('et_ocs_278_2025',[28,29,30,31,32,33,34,35,36,37,38,39,40,41,42]).
contract_source_unit('doc_ocs_278_2025',1,'preamble','CONTRATO OCS Nº 278/2025 CONTRATO SAP Nº 4400006547').
contract_source_location('doc_ocs_278_2025',1,[1]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0001','preamble','CONTRATO OCS Nº 278/2025 CONTRATO SAP Nº 4400006547').
clause_of('c278_2025_main_0001','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0001','doc_ocs_278_2025',paragraphs([1])).
contract_provenance_page('c278_2025_main_0001','doc_ocs_278_2025',pages([1])).
contract_source_unit('doc_ocs_278_2025',2,'preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E MULTITECNOLOGIA SERVIÇOS DE INFORMÁTICA LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_278_2025',2,[1]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0002','preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E MULTITECNOLOGIA SERVIÇOS DE INFORMÁTICA LTDA, NA FORMA ABAIXO:').
clause_of('c278_2025_main_0002','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0002','doc_ocs_278_2025',paragraphs([2])).
contract_provenance_page('c278_2025_main_0002','doc_ocs_278_2025',pages([1])).
contract_source_unit('doc_ocs_278_2025',3,'preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e MULTITECNOLOGIA SERVIÇOS DE INFORMÁTICA LTDA., com sede em Rua Franscisco Eugênio, nº 268, sala 602 - São Cristóvão - Rio de Janeiro/RJ - CEP 20.941- 120, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 18.494.193/0001-40, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 21/2025 - BNDES, autorizado em 04/07/2025, por intermédio da IP ATI/DESET nº 018/2025, de 30/06/2025, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_278_2025',3,[1]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0003','preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e MULTITECNOLOGIA SERVIÇOS DE INFORMÁTICA LTDA., com sede em Rua Franscisco Eugênio, nº 268, sala 602 - São Cristóvão - Rio de Janeiro/RJ - CEP 20.941- 120, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 18.494.193/0001-40, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 21/2025 - BNDES, autorizado em 04/07/2025, por intermédio da IP ATI/DESET nº 018/2025, de 30/06/2025, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c278_2025_main_0003','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0003','doc_ocs_278_2025',paragraphs([3])).
contract_provenance_page('c278_2025_main_0003','doc_ocs_278_2025',pages([1])).
contract_source_unit('doc_ocs_278_2025',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de subscrição de licenças e serviços de suporte técnico e atualização de versões para o software BIG-IP, do fabricante F5 Networks, modelo virtual appliance, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 21/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_278_2025',4,[1,2]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de subscrição de licenças e serviços de suporte técnico e atualização de versões para o software BIG-IP, do fabricante F5 Networks, modelo virtual appliance, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 21/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c278_2025_main_0004','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0004','doc_ocs_278_2025',paragraphs([4])).
contract_provenance_page('c278_2025_main_0004','doc_ocs_278_2025',pages([1,2])).
contract_source_unit('doc_ocs_278_2025',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de 01/08/2025 ou da data da assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
contract_source_location('doc_ocs_278_2025',5,[2]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de 01/08/2025 ou da data da assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
clause_of('c278_2025_main_0005','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0005','doc_ocs_278_2025',paragraphs([5])).
contract_provenance_page('c278_2025_main_0005','doc_ocs_278_2025',pages([2])).
contract_source_unit('doc_ocs_278_2025',6,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Primeiro','O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_278_2025',6,[2]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0006','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Primeiro','O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c278_2025_main_0006','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0006','doc_ocs_278_2025',paragraphs([6])).
contract_provenance_page('c278_2025_main_0006','doc_ocs_278_2025',pages([2])).
contract_source_unit('doc_ocs_278_2025',7,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Segundo','Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_278_2025',7,[2]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0007','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Segundo','Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c278_2025_main_0007','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0007','doc_ocs_278_2025',paragraphs([7])).
contract_provenance_page('c278_2025_main_0007','doc_ocs_278_2025',pages([2])).
contract_source_unit('doc_ocs_278_2025',8,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Terceiro','A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_278_2025',8,[2]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0008','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Terceiro','A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
clause_of('c278_2025_main_0008','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0008','doc_ocs_278_2025',paragraphs([8])).
contract_provenance_page('c278_2025_main_0008','doc_ocs_278_2025',pages([2])).
contract_source_unit('doc_ocs_278_2025',9,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Quarto','Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_278_2025',9,[2]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0009','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Quarto','Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c278_2025_main_0009','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0009','doc_ocs_278_2025',paragraphs([9])).
contract_provenance_page('c278_2025_main_0009','doc_ocs_278_2025',pages([2])).
contract_source_unit('doc_ocs_278_2025',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_278_2025',10,[2]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c278_2025_main_0010','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0010','doc_ocs_278_2025',paragraphs([10])).
contract_provenance_page('c278_2025_main_0010','doc_ocs_278_2025',pages([2])).
contract_source_unit('doc_ocs_278_2025',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_278_2025',11,[3]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c278_2025_main_0011','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0011','doc_ocs_278_2025',paragraphs([11])).
contract_provenance_page('c278_2025_main_0011','doc_ocs_278_2025',pages([3])).
contract_source_unit('doc_ocs_278_2025',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_278_2025',12,[3]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c278_2025_main_0012','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0012','doc_ocs_278_2025',paragraphs([12])).
contract_provenance_page('c278_2025_main_0012','doc_ocs_278_2025',pages([3])).
contract_source_unit('doc_ocs_278_2025',13,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_278_2025',13,[3]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0013','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c278_2025_main_0013','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0013','doc_ocs_278_2025',paragraphs([13])).
contract_provenance_page('c278_2025_main_0013','doc_ocs_278_2025',pages([3])).
contract_source_unit('doc_ocs_278_2025',14,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.980.000,00 (um milhão, novecentos e oitenta mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_278_2025',14,[3]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0014','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.980.000,00 (um milhão, novecentos e oitenta mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c278_2025_main_0014','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0014','doc_ocs_278_2025',paragraphs([14])).
contract_provenance_page('c278_2025_main_0014','doc_ocs_278_2025',pages([3])).
contract_source_unit('doc_ocs_278_2025',15,'CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_278_2025',15,[3]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0015','CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c278_2025_main_0015','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0015','doc_ocs_278_2025',paragraphs([15])).
contract_provenance_page('c278_2025_main_0015','doc_ocs_278_2025',pages([3])).
contract_source_unit('doc_ocs_278_2025',16,'CLÁUSULA SEXTA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_278_2025',16,[3]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0016','CLÁUSULA SEXTA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c278_2025_main_0016','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0016','doc_ocs_278_2025',paragraphs([16])).
contract_provenance_page('c278_2025_main_0016','doc_ocs_278_2025',pages([3])).
contract_source_unit('doc_ocs_278_2025',17,'CLÁUSULA SEXTA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_278_2025',17,[3]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0017','CLÁUSULA SEXTA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c278_2025_main_0017','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0017','doc_ocs_278_2025',paragraphs([17])).
contract_provenance_page('c278_2025_main_0017','doc_ocs_278_2025',pages([3])).
contract_source_unit('doc_ocs_278_2025',18,'CLÁUSULA SEXTA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_278_2025',18,[4]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0018','CLÁUSULA SEXTA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c278_2025_main_0018','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0018','doc_ocs_278_2025',paragraphs([18])).
contract_provenance_page('c278_2025_main_0018','doc_ocs_278_2025',pages([4])).
contract_source_unit('doc_ocs_278_2025',19,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_278_2025',19,[4]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0019','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c278_2025_main_0019','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0019','doc_ocs_278_2025',paragraphs([19])).
contract_provenance_page('c278_2025_main_0019','doc_ocs_278_2025',pages([4])).
contract_source_unit('doc_ocs_278_2025',20,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_278_2025',20,[4]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0020','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c278_2025_main_0020','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0020','doc_ocs_278_2025',paragraphs([20])).
contract_provenance_page('c278_2025_main_0020','doc_ocs_278_2025',pages([4])).
contract_source_unit('doc_ocs_278_2025',21,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Segundo','A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_278_2025',21,[4]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0021','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Segundo','A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c278_2025_main_0021','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0021','doc_ocs_278_2025',paragraphs([21])).
contract_provenance_page('c278_2025_main_0021','doc_ocs_278_2025',pages([4])).
contract_source_unit('doc_ocs_278_2025',22,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_278_2025',22,[4]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0022','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c278_2025_main_0022','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0022','doc_ocs_278_2025',paragraphs([22])).
contract_provenance_page('c278_2025_main_0022','doc_ocs_278_2025',pages([4])).
contract_source_unit('doc_ocs_278_2025',23,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_278_2025',23,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0023','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c278_2025_main_0023','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0023','doc_ocs_278_2025',paragraphs([23])).
contract_provenance_page('c278_2025_main_0023','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',24,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_278_2025',24,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0024','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c278_2025_main_0024','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0024','doc_ocs_278_2025',paragraphs([24])).
contract_provenance_page('c278_2025_main_0024','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',25,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / I.','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_278_2025',25,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0025','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / I.','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c278_2025_main_0025','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0025','doc_ocs_278_2025',paragraphs([25])).
contract_provenance_page('c278_2025_main_0025','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',26,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / II.','II. número SAP do Contrato;').
contract_source_location('doc_ocs_278_2025',26,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0026','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / II.','II. número SAP do Contrato;').
clause_of('c278_2025_main_0026','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0026','doc_ocs_278_2025',paragraphs([26])).
contract_provenance_page('c278_2025_main_0026','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',27,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_278_2025',27,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0027','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c278_2025_main_0027','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0027','doc_ocs_278_2025',paragraphs([27])).
contract_provenance_page('c278_2025_main_0027','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',28,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_278_2025',28,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0028','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c278_2025_main_0028','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0028','doc_ocs_278_2025',paragraphs([28])).
contract_provenance_page('c278_2025_main_0028','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',29,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_278_2025',29,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0029','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c278_2025_main_0029','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0029','doc_ocs_278_2025',paragraphs([29])).
contract_provenance_page('c278_2025_main_0029','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',30,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VI.','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_278_2025',30,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0030','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VI.','VI. período de referência da execução do objeto;').
clause_of('c278_2025_main_0030','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0030','doc_ocs_278_2025',paragraphs([30])).
contract_provenance_page('c278_2025_main_0030','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',31,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_278_2025',31,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0031','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c278_2025_main_0031','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0031','doc_ocs_278_2025',paragraphs([31])).
contract_provenance_page('c278_2025_main_0031','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',32,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_278_2025',32,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0032','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c278_2025_main_0032','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0032','doc_ocs_278_2025',paragraphs([32])).
contract_provenance_page('c278_2025_main_0032','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',33,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_278_2025',33,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0033','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c278_2025_main_0033','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0033','doc_ocs_278_2025',paragraphs([33])).
contract_provenance_page('c278_2025_main_0033','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',34,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_278_2025',34,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0034','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c278_2025_main_0034','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0034','doc_ocs_278_2025',paragraphs([34])).
contract_provenance_page('c278_2025_main_0034','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',35,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_278_2025',35,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0035','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c278_2025_main_0035','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0035','doc_ocs_278_2025',paragraphs([35])).
contract_provenance_page('c278_2025_main_0035','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',36,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_278_2025',36,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0036','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c278_2025_main_0036','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0036','doc_ocs_278_2025',paragraphs([36])).
contract_provenance_page('c278_2025_main_0036','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',37,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_278_2025',37,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0037','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c278_2025_main_0037','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0037','doc_ocs_278_2025',paragraphs([37])).
contract_provenance_page('c278_2025_main_0037','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',38,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_278_2025',38,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0038','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c278_2025_main_0038','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0038','doc_ocs_278_2025',paragraphs([38])).
contract_provenance_page('c278_2025_main_0038','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',39,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_278_2025',39,[5]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0039','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c278_2025_main_0039','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0039','doc_ocs_278_2025',paragraphs([39])).
contract_provenance_page('c278_2025_main_0039','doc_ocs_278_2025',pages([5])).
contract_source_unit('doc_ocs_278_2025',40,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_278_2025',40,[6]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0040','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c278_2025_main_0040','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0040','doc_ocs_278_2025',paragraphs([40])).
contract_provenance_page('c278_2025_main_0040','doc_ocs_278_2025',pages([6])).
contract_source_unit('doc_ocs_278_2025',41,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_278_2025',41,[6]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0041','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c278_2025_main_0041','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0041','doc_ocs_278_2025',paragraphs([41])).
contract_provenance_page('c278_2025_main_0041','doc_ocs_278_2025',pages([6])).
contract_source_unit('doc_ocs_278_2025',42,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Oitavo','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_278_2025',42,[6]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0042','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Oitavo','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c278_2025_main_0042','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0042','doc_ocs_278_2025',paragraphs([42])).
contract_provenance_page('c278_2025_main_0042','doc_ocs_278_2025',pages([6])).
contract_source_unit('doc_ocs_278_2025',43,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_278_2025',43,[6]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0043','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c278_2025_main_0043','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0043','doc_ocs_278_2025',paragraphs([43])).
contract_provenance_page('c278_2025_main_0043','doc_ocs_278_2025',pages([6])).
contract_source_unit('doc_ocs_278_2025',44,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_278_2025',44,[6]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0044','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c278_2025_main_0044','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0044','doc_ocs_278_2025',paragraphs([44])).
contract_provenance_page('c278_2025_main_0044','doc_ocs_278_2025',pages([6])).
contract_source_unit('doc_ocs_278_2025',45,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_278_2025',45,[6]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0045','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c278_2025_main_0045','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0045','doc_ocs_278_2025',paragraphs([45])).
contract_provenance_page('c278_2025_main_0045','doc_ocs_278_2025',pages([6])).
contract_source_unit('doc_ocs_278_2025',46,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_278_2025',46,[6]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0046','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c278_2025_main_0046','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0046','doc_ocs_278_2025',paragraphs([46])).
contract_provenance_page('c278_2025_main_0046','doc_ocs_278_2025',pages([6])).
contract_source_unit('doc_ocs_278_2025',47,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_278_2025',47,[6]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0047','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c278_2025_main_0047','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0047','doc_ocs_278_2025',paragraphs([47])).
contract_provenance_page('c278_2025_main_0047','doc_ocs_278_2025',pages([6])).
contract_source_unit('doc_ocs_278_2025',48,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_278_2025',48,[7]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0048','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c278_2025_main_0048','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0048','doc_ocs_278_2025',paragraphs([48])).
contract_provenance_page('c278_2025_main_0048','doc_ocs_278_2025',pages([7])).
contract_source_unit('doc_ocs_278_2025',49,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_278_2025',49,[7]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0049','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c278_2025_main_0049','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0049','doc_ocs_278_2025',paragraphs([49])).
contract_provenance_page('c278_2025_main_0049','doc_ocs_278_2025',pages([7])).
contract_source_unit('doc_ocs_278_2025',50,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_278_2025',50,[7]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0050','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c278_2025_main_0050','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0050','doc_ocs_278_2025',paragraphs([50])).
contract_provenance_page('c278_2025_main_0050','doc_ocs_278_2025',pages([7])).
contract_source_unit('doc_ocs_278_2025',51,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Terceiro','No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1% (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
contract_source_location('doc_ocs_278_2025',51,[7]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0051','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Terceiro','No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1% (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
clause_of('c278_2025_main_0051','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0051','doc_ocs_278_2025',paragraphs([51])).
contract_provenance_page('c278_2025_main_0051','doc_ocs_278_2025',pages([7])).
contract_source_unit('doc_ocs_278_2025',52,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Quarto','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_278_2025',52,[7]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0052','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Quarto','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c278_2025_main_0052','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0052','doc_ocs_278_2025',paragraphs([52])).
contract_provenance_page('c278_2025_main_0052','doc_ocs_278_2025',pages([7])).
contract_source_unit('doc_ocs_278_2025',53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_278_2025',53,[7]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c278_2025_main_0053','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0053','doc_ocs_278_2025',paragraphs([53])).
contract_provenance_page('c278_2025_main_0053','doc_ocs_278_2025',pages([7])).
contract_source_unit('doc_ocs_278_2025',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 28/07/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_278_2025',54,[8]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 28/07/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c278_2025_main_0054','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0054','doc_ocs_278_2025',paragraphs([54])).
contract_provenance_page('c278_2025_main_0054','doc_ocs_278_2025',pages([8])).
contract_source_unit('doc_ocs_278_2025',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_278_2025',55,[8]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c278_2025_main_0055','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0055','doc_ocs_278_2025',paragraphs([55])).
contract_provenance_page('c278_2025_main_0055','doc_ocs_278_2025',pages([8])).
contract_source_unit('doc_ocs_278_2025',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_278_2025',56,[8]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c278_2025_main_0056','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0056','doc_ocs_278_2025',paragraphs([56])).
contract_provenance_page('c278_2025_main_0056','doc_ocs_278_2025',pages([8])).
contract_source_unit('doc_ocs_278_2025',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_278_2025',57,[8]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c278_2025_main_0057','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0057','doc_ocs_278_2025',paragraphs([57])).
contract_provenance_page('c278_2025_main_0057','doc_ocs_278_2025',pages([8])).
contract_source_unit('doc_ocs_278_2025',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_278_2025',58,[8]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c278_2025_main_0058','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0058','doc_ocs_278_2025',paragraphs([58])).
contract_provenance_page('c278_2025_main_0058','doc_ocs_278_2025',pages([8])).
contract_source_unit('doc_ocs_278_2025',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_278_2025',59,[8]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c278_2025_main_0059','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0059','doc_ocs_278_2025',paragraphs([59])).
contract_provenance_page('c278_2025_main_0059','doc_ocs_278_2025',pages([8])).
contract_source_unit('doc_ocs_278_2025',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_278_2025',60,[9]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c278_2025_main_0060','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0060','doc_ocs_278_2025',paragraphs([60])).
contract_provenance_page('c278_2025_main_0060','doc_ocs_278_2025',pages([9])).
contract_source_unit('doc_ocs_278_2025',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_278_2025',61,[9]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c278_2025_main_0061','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0061','doc_ocs_278_2025',paragraphs([61])).
contract_provenance_page('c278_2025_main_0061','doc_ocs_278_2025',pages([9])).
contract_source_unit('doc_ocs_278_2025',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / II.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_278_2025',62,[9]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / II.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c278_2025_main_0062','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0062','doc_ocs_278_2025',paragraphs([62])).
contract_provenance_page('c278_2025_main_0062','doc_ocs_278_2025',pages([9])).
contract_source_unit('doc_ocs_278_2025',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_278_2025',63,[9]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c278_2025_main_0063','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0063','doc_ocs_278_2025',paragraphs([63])).
contract_provenance_page('c278_2025_main_0063','doc_ocs_278_2025',pages([9])).
contract_source_unit('doc_ocs_278_2025',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_278_2025',64,[9]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c278_2025_main_0064','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0064','doc_ocs_278_2025',paragraphs([64])).
contract_provenance_page('c278_2025_main_0064','doc_ocs_278_2025',pages([9])).
contract_source_unit('doc_ocs_278_2025',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_278_2025',65,[9]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c278_2025_main_0065','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0065','doc_ocs_278_2025',paragraphs([65])).
contract_provenance_page('c278_2025_main_0065','doc_ocs_278_2025',pages([9])).
contract_source_unit('doc_ocs_278_2025',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_278_2025',66,[9]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c278_2025_main_0066','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0066','doc_ocs_278_2025',paragraphs([66])).
contract_provenance_page('c278_2025_main_0066','doc_ocs_278_2025',pages([9])).
contract_source_unit('doc_ocs_278_2025',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_278_2025',67,[9]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c278_2025_main_0067','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0067','doc_ocs_278_2025',paragraphs([67])).
contract_provenance_page('c278_2025_main_0067','doc_ocs_278_2025',pages([9])).
contract_source_unit('doc_ocs_278_2025',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Sexto','Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_278_2025',68,[10]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Sexto','Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c278_2025_main_0068','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0068','doc_ocs_278_2025',paragraphs([68])).
contract_provenance_page('c278_2025_main_0068','doc_ocs_278_2025',pages([10])).
contract_source_unit('doc_ocs_278_2025',69,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_278_2025',69,[10]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0069','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c278_2025_main_0069','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0069','doc_ocs_278_2025',paragraphs([69])).
contract_provenance_page('c278_2025_main_0069','doc_ocs_278_2025',pages([10])).
contract_source_unit('doc_ocs_278_2025',70,'CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_278_2025',70,[10]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0070','CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c278_2025_main_0070','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0070','doc_ocs_278_2025',paragraphs([70])).
contract_provenance_page('c278_2025_main_0070','doc_ocs_278_2025',pages([10])).
contract_source_unit('doc_ocs_278_2025',71,'CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_278_2025',71,[10]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0071','CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c278_2025_main_0071','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0071','doc_ocs_278_2025',paragraphs([71])).
contract_provenance_page('c278_2025_main_0071','doc_ocs_278_2025',pages([10])).
contract_source_unit('doc_ocs_278_2025',72,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 99.000 (noventa e nove mil reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_278_2025',72,[10]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0072','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 99.000 (noventa e nove mil reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c278_2025_main_0072','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0072','doc_ocs_278_2025',paragraphs([72])).
contract_provenance_page('c278_2025_main_0072','doc_ocs_278_2025',pages([10])).
contract_source_unit('doc_ocs_278_2025',73,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_278_2025',73,[10]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0073','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c278_2025_main_0073','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0073','doc_ocs_278_2025',paragraphs([73])).
contract_provenance_page('c278_2025_main_0073','doc_ocs_278_2025',pages([10])).
contract_source_unit('doc_ocs_278_2025',74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
contract_source_location('doc_ocs_278_2025',74,[10]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
clause_of('c278_2025_main_0074','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0074','doc_ocs_278_2025',paragraphs([74])).
contract_provenance_page('c278_2025_main_0074','doc_ocs_278_2025',pages([10])).
contract_source_unit('doc_ocs_278_2025',75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_278_2025',75,[10,11]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c278_2025_main_0075','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0075','doc_ocs_278_2025',paragraphs([75])).
contract_provenance_page('c278_2025_main_0075','doc_ocs_278_2025',pages([10,11])).
contract_source_unit('doc_ocs_278_2025',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
contract_source_location('doc_ocs_278_2025',76,[11]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
clause_of('c278_2025_main_0076','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0076','doc_ocs_278_2025',paragraphs([76])).
contract_provenance_page('c278_2025_main_0076','doc_ocs_278_2025',pages([11])).
contract_source_unit('doc_ocs_278_2025',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_278_2025',77,[11]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c278_2025_main_0077','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0077','doc_ocs_278_2025',paragraphs([77])).
contract_provenance_page('c278_2025_main_0077','doc_ocs_278_2025',pages([11])).
contract_source_unit('doc_ocs_278_2025',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Primeiro','O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_278_2025',78,[11]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Primeiro','O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c278_2025_main_0078','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0078','doc_ocs_278_2025',paragraphs([78])).
contract_provenance_page('c278_2025_main_0078','doc_ocs_278_2025',pages([11])).
contract_source_unit('doc_ocs_278_2025',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Segundo','Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_278_2025',79,[11]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Segundo','Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c278_2025_main_0079','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0079','doc_ocs_278_2025',paragraphs([79])).
contract_provenance_page('c278_2025_main_0079','doc_ocs_278_2025',pages([11])).
contract_source_unit('doc_ocs_278_2025',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Terceiro','Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_278_2025',80,[11,12]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Terceiro','Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c278_2025_main_0080','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0080','doc_ocs_278_2025',paragraphs([80])).
contract_provenance_page('c278_2025_main_0080','doc_ocs_278_2025',pages([11,12])).
contract_source_unit('doc_ocs_278_2025',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quarto','Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_278_2025',81,[12]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quarto','Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c278_2025_main_0081','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0081','doc_ocs_278_2025',paragraphs([81])).
contract_provenance_page('c278_2025_main_0081','doc_ocs_278_2025',pages([12])).
contract_source_unit('doc_ocs_278_2025',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto','A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_278_2025',82,[12]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto','A garantia contratual deverá cobrir:').
clause_of('c278_2025_main_0082','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0082','doc_ocs_278_2025',paragraphs([82])).
contract_provenance_page('c278_2025_main_0082','doc_ocs_278_2025',pages([12])).
contract_source_unit('doc_ocs_278_2025',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_278_2025',83,[12]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c278_2025_main_0083','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0083','doc_ocs_278_2025',paragraphs([83])).
contract_provenance_page('c278_2025_main_0083','doc_ocs_278_2025',pages([12])).
contract_source_unit('doc_ocs_278_2025',84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_278_2025',84,[12]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c278_2025_main_0084','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0084','doc_ocs_278_2025',paragraphs([84])).
contract_provenance_page('c278_2025_main_0084','doc_ocs_278_2025',pages([12])).
contract_source_unit('doc_ocs_278_2025',85,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_278_2025',85,[12]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0085','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c278_2025_main_0085','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0085','doc_ocs_278_2025',paragraphs([85])).
contract_provenance_page('c278_2025_main_0085','doc_ocs_278_2025',pages([12])).
contract_source_unit('doc_ocs_278_2025',86,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_278_2025',86,[12]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0086','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c278_2025_main_0086','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0086','doc_ocs_278_2025',paragraphs([86])).
contract_provenance_page('c278_2025_main_0086','doc_ocs_278_2025',pages([12])).
contract_source_unit('doc_ocs_278_2025',87,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_278_2025',87,[12]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0087','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c278_2025_main_0087','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0087','doc_ocs_278_2025',paragraphs([87])).
contract_provenance_page('c278_2025_main_0087','doc_ocs_278_2025',pages([12])).
contract_source_unit('doc_ocs_278_2025',88,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_278_2025',88,[12]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0088','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c278_2025_main_0088','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0088','doc_ocs_278_2025',paragraphs([88])).
contract_provenance_page('c278_2025_main_0088','doc_ocs_278_2025',pages([12])).
contract_source_unit('doc_ocs_278_2025',89,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sexto','Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_278_2025',89,[12]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0089','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sexto','Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c278_2025_main_0089','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0089','doc_ocs_278_2025',paragraphs([89])).
contract_provenance_page('c278_2025_main_0089','doc_ocs_278_2025',pages([12])).
contract_source_unit('doc_ocs_278_2025',90,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à').
contract_source_location('doc_ocs_278_2025',90,[12]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0090','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à').
clause_of('c278_2025_main_0090','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0090','doc_ocs_278_2025',paragraphs([90])).
contract_provenance_page('c278_2025_main_0090','doc_ocs_278_2025',pages([12])).
contract_source_unit('doc_ocs_278_2025',91,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_278_2025',91,[13]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0091','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c278_2025_main_0091','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0091','doc_ocs_278_2025',paragraphs([91])).
contract_provenance_page('c278_2025_main_0091','doc_ocs_278_2025',pages([13])).
contract_source_unit('doc_ocs_278_2025',92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_278_2025',92,[13]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c278_2025_main_0092','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0092','doc_ocs_278_2025',paragraphs([92])).
contract_provenance_page('c278_2025_main_0092','doc_ocs_278_2025',pages([13])).
contract_source_unit('doc_ocs_278_2025',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_278_2025',93,[13]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c278_2025_main_0093','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0093','doc_ocs_278_2025',paragraphs([93])).
contract_provenance_page('c278_2025_main_0093','doc_ocs_278_2025',pages([13])).
contract_source_unit('doc_ocs_278_2025',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_278_2025',94,[13]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c278_2025_main_0094','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0094','doc_ocs_278_2025',paragraphs([94])).
contract_provenance_page('c278_2025_main_0094','doc_ocs_278_2025',pages([13])).
contract_source_unit('doc_ocs_278_2025',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_278_2025',95,[13]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c278_2025_main_0095','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0095','doc_ocs_278_2025',paragraphs([95])).
contract_provenance_page('c278_2025_main_0095','doc_ocs_278_2025',pages([13])).
contract_source_unit('doc_ocs_278_2025',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_278_2025',96,[13]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c278_2025_main_0096','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0096','doc_ocs_278_2025',paragraphs([96])).
contract_provenance_page('c278_2025_main_0096','doc_ocs_278_2025',pages([13])).
contract_source_unit('doc_ocs_278_2025',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_278_2025',97,[13]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c278_2025_main_0097','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0097','doc_ocs_278_2025',paragraphs([97])).
contract_provenance_page('c278_2025_main_0097','doc_ocs_278_2025',pages([13])).
contract_source_unit('doc_ocs_278_2025',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_278_2025',98,[13]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c278_2025_main_0098','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0098','doc_ocs_278_2025',paragraphs([98])).
contract_provenance_page('c278_2025_main_0098','doc_ocs_278_2025',pages([13])).
contract_source_unit('doc_ocs_278_2025',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_278_2025',99,[13]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c278_2025_main_0099','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0099','doc_ocs_278_2025',paragraphs([99])).
contract_provenance_page('c278_2025_main_0099','doc_ocs_278_2025',pages([13])).
contract_source_unit('doc_ocs_278_2025',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location('doc_ocs_278_2025',100,[13]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of('c278_2025_main_0100','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0100','doc_ocs_278_2025',paragraphs([100])).
contract_provenance_page('c278_2025_main_0100','doc_ocs_278_2025',pages([13])).
contract_source_unit('doc_ocs_278_2025',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_278_2025',101,[13]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c278_2025_main_0101','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0101','doc_ocs_278_2025',paragraphs([101])).
contract_provenance_page('c278_2025_main_0101','doc_ocs_278_2025',pages([13])).
contract_source_unit('doc_ocs_278_2025',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_278_2025',102,[13]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c278_2025_main_0102','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0102','doc_ocs_278_2025',paragraphs([102])).
contract_provenance_page('c278_2025_main_0102','doc_ocs_278_2025',pages([13])).
contract_source_unit('doc_ocs_278_2025',103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_278_2025',103,[13]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c278_2025_main_0103','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0103','doc_ocs_278_2025',paragraphs([103])).
contract_provenance_page('c278_2025_main_0103','doc_ocs_278_2025',pages([13])).
contract_source_unit('doc_ocs_278_2025',104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_278_2025',104,[14]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c278_2025_main_0104','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0104','doc_ocs_278_2025',paragraphs([104])).
contract_provenance_page('c278_2025_main_0104','doc_ocs_278_2025',pages([14])).
contract_source_unit('doc_ocs_278_2025',105,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
contract_source_location('doc_ocs_278_2025',105,[14]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0105','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
clause_of('c278_2025_main_0105','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0105','doc_ocs_278_2025',paragraphs([105])).
contract_provenance_page('c278_2025_main_0105','doc_ocs_278_2025',pages([14])).
contract_source_unit('doc_ocs_278_2025',106,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_278_2025',106,[14]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0106','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c278_2025_main_0106','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0106','doc_ocs_278_2025',paragraphs([106])).
contract_provenance_page('c278_2025_main_0106','doc_ocs_278_2025',pages([14])).
contract_source_unit('doc_ocs_278_2025',107,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_278_2025',107,[14]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0107','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c278_2025_main_0107','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0107','doc_ocs_278_2025',paragraphs([107])).
contract_provenance_page('c278_2025_main_0107','doc_ocs_278_2025',pages([14])).
contract_source_unit('doc_ocs_278_2025',108,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa);').
contract_source_location('doc_ocs_278_2025',108,[14]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0108','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa);').
clause_of('c278_2025_main_0108','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0108','doc_ocs_278_2025',paragraphs([108])).
contract_provenance_page('c278_2025_main_0108','doc_ocs_278_2025',pages([14])).
contract_source_unit('doc_ocs_278_2025',109,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. manter, durante toda a vigência do contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa);').
contract_source_location('doc_ocs_278_2025',109,[14]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0109','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. manter, durante toda a vigência do contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa);').
clause_of('c278_2025_main_0109','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0109','doc_ocs_278_2025',paragraphs([109])).
contract_provenance_page('c278_2025_main_0109','doc_ocs_278_2025',pages([14])).
contract_source_unit('doc_ocs_278_2025',110,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa);').
contract_source_location('doc_ocs_278_2025',110,[14]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0110','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa);').
clause_of('c278_2025_main_0110','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0110','doc_ocs_278_2025',paragraphs([110])).
contract_provenance_page('c278_2025_main_0110','doc_ocs_278_2025',pages([14])).
contract_source_unit('doc_ocs_278_2025',111,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVI.','XVI. não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
contract_source_location('doc_ocs_278_2025',111,[14]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0111','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVI.','XVI. não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c278_2025_main_0111','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0111','doc_ocs_278_2025',paragraphs([111])).
contract_provenance_page('c278_2025_main_0111','doc_ocs_278_2025',pages([14])).
contract_source_unit('doc_ocs_278_2025',112,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVII.','XVII. devolver, impreterivelmente, ao término do contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido;').
contract_source_location('doc_ocs_278_2025',112,[14]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0112','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVII.','XVII. devolver, impreterivelmente, ao término do contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido;').
clause_of('c278_2025_main_0112','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0112','doc_ocs_278_2025',paragraphs([112])).
contract_provenance_page('c278_2025_main_0112','doc_ocs_278_2025',pages([14])).
contract_source_unit('doc_ocs_278_2025',113,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVIII.','XVIII. indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do contrato; (chamado com Prioridade Baixa);').
contract_source_location('doc_ocs_278_2025',113,[14]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0113','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVIII.','XVIII. indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do contrato; (chamado com Prioridade Baixa);').
clause_of('c278_2025_main_0113','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0113','doc_ocs_278_2025',paragraphs([113])).
contract_provenance_page('c278_2025_main_0113','doc_ocs_278_2025',pages([14])).
contract_source_unit('doc_ocs_278_2025',114,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIX.','XIX. além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
contract_source_location('doc_ocs_278_2025',114,[14]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0114','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIX.','XIX. além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
clause_of('c278_2025_main_0114','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0114','doc_ocs_278_2025',paragraphs([114])).
contract_provenance_page('c278_2025_main_0114','doc_ocs_278_2025',pages([14])).
contract_source_unit('doc_ocs_278_2025',115,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_278_2025',115,[14,15]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0115','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c278_2025_main_0115','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0115','doc_ocs_278_2025',paragraphs([115])).
contract_provenance_page('c278_2025_main_0115','doc_ocs_278_2025',pages([14,15])).
contract_source_unit('doc_ocs_278_2025',116,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_278_2025',116,[15]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0116','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c278_2025_main_0116','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0116','doc_ocs_278_2025',paragraphs([116])).
contract_provenance_page('c278_2025_main_0116','doc_ocs_278_2025',pages([15])).
contract_source_unit('doc_ocs_278_2025',117,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_278_2025',117,[15]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0117','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c278_2025_main_0117','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0117','doc_ocs_278_2025',paragraphs([117])).
contract_provenance_page('c278_2025_main_0117','doc_ocs_278_2025',pages([15])).
contract_source_unit('doc_ocs_278_2025',118,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_278_2025',118,[15]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0118','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c278_2025_main_0118','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0118','doc_ocs_278_2025',paragraphs([118])).
contract_provenance_page('c278_2025_main_0118','doc_ocs_278_2025',pages([15])).
contract_source_unit('doc_ocs_278_2025',119,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_278_2025',119,[15]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0119','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c278_2025_main_0119','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0119','doc_ocs_278_2025',paragraphs([119])).
contract_provenance_page('c278_2025_main_0119','doc_ocs_278_2025',pages([15])).
contract_source_unit('doc_ocs_278_2025',120,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_278_2025',120,[15]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0120','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c278_2025_main_0120','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0120','doc_ocs_278_2025',paragraphs([120])).
contract_provenance_page('c278_2025_main_0120','doc_ocs_278_2025',pages([15])).
contract_source_unit('doc_ocs_278_2025',121,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_278_2025',121,[15]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0121','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c278_2025_main_0121','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0121','doc_ocs_278_2025',paragraphs([121])).
contract_provenance_page('c278_2025_main_0121','doc_ocs_278_2025',pages([15])).
contract_source_unit('doc_ocs_278_2025',122,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_278_2025',122,[15]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0122','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c278_2025_main_0122','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0122','doc_ocs_278_2025',paragraphs([122])).
contract_provenance_page('c278_2025_main_0122','doc_ocs_278_2025',pages([15])).
contract_source_unit('doc_ocs_278_2025',123,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_278_2025',123,[15]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0123','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c278_2025_main_0123','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0123','doc_ocs_278_2025',paragraphs([123])).
contract_provenance_page('c278_2025_main_0123','doc_ocs_278_2025',pages([15])).
contract_source_unit('doc_ocs_278_2025',124,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_278_2025',124,[16]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0124','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c278_2025_main_0124','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0124','doc_ocs_278_2025',paragraphs([124])).
contract_provenance_page('c278_2025_main_0124','doc_ocs_278_2025',pages([16])).
contract_source_unit('doc_ocs_278_2025',125,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_278_2025',125,[16]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0125','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c278_2025_main_0125','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0125','doc_ocs_278_2025',paragraphs([125])).
contract_provenance_page('c278_2025_main_0125','doc_ocs_278_2025',pages([16])).
contract_source_unit('doc_ocs_278_2025',126,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_278_2025',126,[16]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0126','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c278_2025_main_0126','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0126','doc_ocs_278_2025',paragraphs([126])).
contract_provenance_page('c278_2025_main_0126','doc_ocs_278_2025',pages([16])).
contract_source_unit('doc_ocs_278_2025',127,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_278_2025',127,[16]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0127','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c278_2025_main_0127','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0127','doc_ocs_278_2025',paragraphs([127])).
contract_provenance_page('c278_2025_main_0127','doc_ocs_278_2025',pages([16])).
contract_source_unit('doc_ocs_278_2025',128,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_278_2025',128,[16]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0128','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c278_2025_main_0128','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0128','doc_ocs_278_2025',paragraphs([128])).
contract_provenance_page('c278_2025_main_0128','doc_ocs_278_2025',pages([16])).
contract_source_unit('doc_ocs_278_2025',129,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_278_2025',129,[16]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0129','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c278_2025_main_0129','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0129','doc_ocs_278_2025',paragraphs([129])).
contract_provenance_page('c278_2025_main_0129','doc_ocs_278_2025',pages([16])).
contract_source_unit('doc_ocs_278_2025',130,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_278_2025',130,[16]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0130','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c278_2025_main_0130','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0130','doc_ocs_278_2025',paragraphs([130])).
contract_provenance_page('c278_2025_main_0130','doc_ocs_278_2025',pages([16])).
contract_source_unit('doc_ocs_278_2025',131,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_278_2025',131,[16]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0131','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c278_2025_main_0131','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0131','doc_ocs_278_2025',paragraphs([131])).
contract_provenance_page('c278_2025_main_0131','doc_ocs_278_2025',pages([16])).
contract_source_unit('doc_ocs_278_2025',132,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location('doc_ocs_278_2025',132,[17]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0132','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c278_2025_main_0132','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0132','doc_ocs_278_2025',paragraphs([132])).
contract_provenance_page('c278_2025_main_0132','doc_ocs_278_2025',pages([17])).
contract_source_unit('doc_ocs_278_2025',133,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location('doc_ocs_278_2025',133,[17]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0133','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c278_2025_main_0133','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0133','doc_ocs_278_2025',paragraphs([133])).
contract_provenance_page('c278_2025_main_0133','doc_ocs_278_2025',pages([17])).
contract_source_unit('doc_ocs_278_2025',134,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_278_2025',134,[17]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0134','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c278_2025_main_0134','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0134','doc_ocs_278_2025',paragraphs([134])).
contract_provenance_page('c278_2025_main_0134','doc_ocs_278_2025',pages([17])).
contract_source_unit('doc_ocs_278_2025',135,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_278_2025',135,[17]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0135','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c278_2025_main_0135','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0135','doc_ocs_278_2025',paragraphs([135])).
contract_provenance_page('c278_2025_main_0135','doc_ocs_278_2025',pages([17])).
contract_source_unit('doc_ocs_278_2025',136,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_278_2025',136,[17]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0136','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c278_2025_main_0136','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0136','doc_ocs_278_2025',paragraphs([136])).
contract_provenance_page('c278_2025_main_0136','doc_ocs_278_2025',pages([17])).
contract_source_unit('doc_ocs_278_2025',137,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_278_2025',137,[17]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0137','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c278_2025_main_0137','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0137','doc_ocs_278_2025',paragraphs([137])).
contract_provenance_page('c278_2025_main_0137','doc_ocs_278_2025',pages([17])).
contract_source_unit('doc_ocs_278_2025',138,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais;').
contract_source_location('doc_ocs_278_2025',138,[17,18]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0138','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais;').
clause_of('c278_2025_main_0138','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0138','doc_ocs_278_2025',paragraphs([138])).
contract_provenance_page('c278_2025_main_0138','doc_ocs_278_2025',pages([17,18])).
contract_source_unit('doc_ocs_278_2025',139,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_278_2025',139,[19]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0139','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c278_2025_main_0139','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0139','doc_ocs_278_2025',paragraphs([139])).
contract_provenance_page('c278_2025_main_0139','doc_ocs_278_2025',pages([19])).
contract_source_unit('doc_ocs_278_2025',140,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_278_2025',140,[19]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0140','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c278_2025_main_0140','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0140','doc_ocs_278_2025',paragraphs([140])).
contract_provenance_page('c278_2025_main_0140','doc_ocs_278_2025',pages([19])).
contract_source_unit('doc_ocs_278_2025',141,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_278_2025',141,[19,20]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0141','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c278_2025_main_0141','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0141','doc_ocs_278_2025',paragraphs([141])).
contract_provenance_page('c278_2025_main_0141','doc_ocs_278_2025',pages([19,20])).
contract_source_unit('doc_ocs_278_2025',142,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_278_2025',142,[20]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0142','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c278_2025_main_0142','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0142','doc_ocs_278_2025',paragraphs([142])).
contract_provenance_page('c278_2025_main_0142','doc_ocs_278_2025',pages([20])).
contract_source_unit('doc_ocs_278_2025',143,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_278_2025',143,[20]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0143','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c278_2025_main_0143','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0143','doc_ocs_278_2025',paragraphs([143])).
contract_provenance_page('c278_2025_main_0143','doc_ocs_278_2025',pages([20])).
contract_source_unit('doc_ocs_278_2025',144,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_278_2025',144,[20]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0144','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c278_2025_main_0144','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0144','doc_ocs_278_2025',paragraphs([144])).
contract_provenance_page('c278_2025_main_0144','doc_ocs_278_2025',pages([20])).
contract_source_unit('doc_ocs_278_2025',145,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_278_2025',145,[20]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0145','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c278_2025_main_0145','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0145','doc_ocs_278_2025',paragraphs([145])).
contract_provenance_page('c278_2025_main_0145','doc_ocs_278_2025',pages([20])).
contract_source_unit('doc_ocs_278_2025',146,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_278_2025',146,[21]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0146','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c278_2025_main_0146','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0146','doc_ocs_278_2025',paragraphs([146])).
contract_provenance_page('c278_2025_main_0146','doc_ocs_278_2025',pages([21])).
contract_source_unit('doc_ocs_278_2025',147,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_278_2025',147,[21]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0147','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c278_2025_main_0147','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0147','doc_ocs_278_2025',paragraphs([147])).
contract_provenance_page('c278_2025_main_0147','doc_ocs_278_2025',pages([21])).
contract_source_unit('doc_ocs_278_2025',148,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_278_2025',148,[21]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0148','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c278_2025_main_0148','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0148','doc_ocs_278_2025',paragraphs([148])).
contract_provenance_page('c278_2025_main_0148','doc_ocs_278_2025',pages([21])).
contract_source_unit('doc_ocs_278_2025',149,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Carlos Frederico Liberato Lopes ou Danilo Michalczuk Taveira;').
contract_source_location('doc_ocs_278_2025',149,[21]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0149','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Carlos Frederico Liberato Lopes ou Danilo Michalczuk Taveira;').
clause_of('c278_2025_main_0149','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0149','doc_ocs_278_2025',paragraphs([149])).
contract_provenance_page('c278_2025_main_0149','doc_ocs_278_2025',pages([21])).
contract_source_unit('doc_ocs_278_2025',150,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_278_2025',150,[21]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0150','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c278_2025_main_0150','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0150','doc_ocs_278_2025',paragraphs([150])).
contract_provenance_page('c278_2025_main_0150','doc_ocs_278_2025',pages([21])).
contract_source_unit('doc_ocs_278_2025',151,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_278_2025',151,[21]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0151','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c278_2025_main_0151','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0151','doc_ocs_278_2025',paragraphs([151])).
contract_provenance_page('c278_2025_main_0151','doc_ocs_278_2025',pages([21])).
contract_source_unit('doc_ocs_278_2025',152,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VI.','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_278_2025',152,[21]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0152','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VI.','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c278_2025_main_0152','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0152','doc_ocs_278_2025',paragraphs([152])).
contract_provenance_page('c278_2025_main_0152','doc_ocs_278_2025',pages([21])).
contract_source_unit('doc_ocs_278_2025',153,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VII.','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_278_2025',153,[21]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0153','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VII.','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c278_2025_main_0153','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0153','doc_ocs_278_2025',paragraphs([153])).
contract_provenance_page('c278_2025_main_0153','doc_ocs_278_2025',pages([21])).
contract_source_unit('doc_ocs_278_2025',154,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VIII.','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_278_2025',154,[21]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0154','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VIII.','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c278_2025_main_0154','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0154','doc_ocs_278_2025',paragraphs([154])).
contract_provenance_page('c278_2025_main_0154','doc_ocs_278_2025',pages([21])).
contract_source_unit('doc_ocs_278_2025',155,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IX.','IX. comunicar ao CONTRATADO, por escrito:').
contract_source_location('doc_ocs_278_2025',155,[21]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0155','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IX.','IX. comunicar ao CONTRATADO, por escrito:').
clause_of('c278_2025_main_0155','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0155','doc_ocs_278_2025',paragraphs([155])).
contract_provenance_page('c278_2025_main_0155','doc_ocs_278_2025',pages([21])).
contract_source_unit('doc_ocs_278_2025',156,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_278_2025',156,[21]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0156','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c278_2025_main_0156','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0156','doc_ocs_278_2025',paragraphs([156])).
contract_provenance_page('c278_2025_main_0156','doc_ocs_278_2025',pages([21])).
contract_source_unit('doc_ocs_278_2025',157,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_278_2025',157,[21]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0157','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of('c278_2025_main_0157','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0157','doc_ocs_278_2025',paragraphs([157])).
contract_provenance_page('c278_2025_main_0157','doc_ocs_278_2025',pages([21])).
contract_source_unit('doc_ocs_278_2025',158,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_278_2025',158,[21]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0158','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c278_2025_main_0158','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0158','doc_ocs_278_2025',paragraphs([158])).
contract_provenance_page('c278_2025_main_0158','doc_ocs_278_2025',pages([21])).
contract_source_unit('doc_ocs_278_2025',159,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_278_2025',159,[21,22]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0159','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c278_2025_main_0159','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0159','doc_ocs_278_2025',paragraphs([159])).
contract_provenance_page('c278_2025_main_0159','doc_ocs_278_2025',pages([21,22])).
contract_source_unit('doc_ocs_278_2025',160,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_278_2025',160,[22]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0160','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c278_2025_main_0160','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0160','doc_ocs_278_2025',paragraphs([160])).
contract_provenance_page('c278_2025_main_0160','doc_ocs_278_2025',pages([22])).
contract_source_unit('doc_ocs_278_2025',161,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_278_2025',161,[22]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0161','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c278_2025_main_0161','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0161','doc_ocs_278_2025',paragraphs([161])).
contract_provenance_page('c278_2025_main_0161','doc_ocs_278_2025',pages([22])).
contract_source_unit('doc_ocs_278_2025',162,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_278_2025',162,[22]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0162','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c278_2025_main_0162','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0162','doc_ocs_278_2025',paragraphs([162])).
contract_provenance_page('c278_2025_main_0162','doc_ocs_278_2025',pages([22])).
contract_source_unit('doc_ocs_278_2025',163,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_278_2025',163,[22]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0163','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c278_2025_main_0163','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0163','doc_ocs_278_2025',paragraphs([163])).
contract_provenance_page('c278_2025_main_0163','doc_ocs_278_2025',pages([22])).
contract_source_unit('doc_ocs_278_2025',164,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_278_2025',164,[22]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0164','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c278_2025_main_0164','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0164','doc_ocs_278_2025',paragraphs([164])).
contract_provenance_page('c278_2025_main_0164','doc_ocs_278_2025',pages([22])).
contract_source_unit('doc_ocs_278_2025',165,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_278_2025',165,[22]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0165','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c278_2025_main_0165','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0165','doc_ocs_278_2025',paragraphs([165])).
contract_provenance_page('c278_2025_main_0165','doc_ocs_278_2025',pages([22])).
contract_source_unit('doc_ocs_278_2025',166,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_278_2025',166,[23]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0166','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c278_2025_main_0166','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0166','doc_ocs_278_2025',paragraphs([166])).
contract_provenance_page('c278_2025_main_0166','doc_ocs_278_2025',pages([23])).
contract_source_unit('doc_ocs_278_2025',167,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_278_2025',167,[23]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0167','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c278_2025_main_0167','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0167','doc_ocs_278_2025',paragraphs([167])).
contract_provenance_page('c278_2025_main_0167','doc_ocs_278_2025',pages([23])).
contract_source_unit('doc_ocs_278_2025',168,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_278_2025',168,[23]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0168','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c278_2025_main_0168','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0168','doc_ocs_278_2025',paragraphs([168])).
contract_provenance_page('c278_2025_main_0168','doc_ocs_278_2025',pages([23])).
contract_source_unit('doc_ocs_278_2025',169,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / I.','I. advertência;').
contract_source_location('doc_ocs_278_2025',169,[23]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0169','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / I.','I. advertência;').
clause_of('c278_2025_main_0169','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0169','doc_ocs_278_2025',paragraphs([169])).
contract_provenance_page('c278_2025_main_0169','doc_ocs_278_2025',pages([23])).
contract_source_unit('doc_ocs_278_2025',170,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_278_2025',170,[23]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0170','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c278_2025_main_0170','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0170','doc_ocs_278_2025',paragraphs([170])).
contract_provenance_page('c278_2025_main_0170','doc_ocs_278_2025',pages([23])).
contract_source_unit('doc_ocs_278_2025',171,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_278_2025',171,[23]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0171','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c278_2025_main_0171','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0171','doc_ocs_278_2025',paragraphs([171])).
contract_provenance_page('c278_2025_main_0171','doc_ocs_278_2025',pages([23])).
contract_source_unit('doc_ocs_278_2025',172,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_278_2025',172,[23]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0172','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c278_2025_main_0172','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0172','doc_ocs_278_2025',paragraphs([172])).
contract_provenance_page('c278_2025_main_0172','doc_ocs_278_2025',pages([23])).
contract_source_unit('doc_ocs_278_2025',173,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_278_2025',173,[23]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0173','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c278_2025_main_0173','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0173','doc_ocs_278_2025',paragraphs([173])).
contract_provenance_page('c278_2025_main_0173','doc_ocs_278_2025',pages([23])).
contract_source_unit('doc_ocs_278_2025',174,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_278_2025',174,[23]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0174','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c278_2025_main_0174','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0174','doc_ocs_278_2025',paragraphs([174])).
contract_provenance_page('c278_2025_main_0174','doc_ocs_278_2025',pages([23])).
contract_source_unit('doc_ocs_278_2025',175,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_278_2025',175,[24]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0175','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c278_2025_main_0175','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0175','doc_ocs_278_2025',paragraphs([175])).
contract_provenance_page('c278_2025_main_0175','doc_ocs_278_2025',pages([24])).
contract_source_unit('doc_ocs_278_2025',176,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_278_2025',176,[24]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0176','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c278_2025_main_0176','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0176','doc_ocs_278_2025',paragraphs([176])).
contract_provenance_page('c278_2025_main_0176','doc_ocs_278_2025',pages([24])).
contract_source_unit('doc_ocs_278_2025',177,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_278_2025',177,[24]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0177','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c278_2025_main_0177','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0177','doc_ocs_278_2025',paragraphs([177])).
contract_provenance_page('c278_2025_main_0177','doc_ocs_278_2025',pages([24])).
contract_source_unit('doc_ocs_278_2025',178,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_278_2025',178,[24]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0178','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c278_2025_main_0178','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0178','doc_ocs_278_2025',paragraphs([178])).
contract_provenance_page('c278_2025_main_0178','doc_ocs_278_2025',pages([24])).
contract_source_unit('doc_ocs_278_2025',179,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_278_2025',179,[24]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0179','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c278_2025_main_0179','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0179','doc_ocs_278_2025',paragraphs([179])).
contract_provenance_page('c278_2025_main_0179','doc_ocs_278_2025',pages([24])).
contract_source_unit('doc_ocs_278_2025',180,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_278_2025',180,[24]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0180','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c278_2025_main_0180','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0180','doc_ocs_278_2025',paragraphs([180])).
contract_provenance_page('c278_2025_main_0180','doc_ocs_278_2025',pages([24])).
contract_source_unit('doc_ocs_278_2025',181,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_278_2025',181,[24]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0181','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c278_2025_main_0181','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0181','doc_ocs_278_2025',paragraphs([181])).
contract_provenance_page('c278_2025_main_0181','doc_ocs_278_2025',pages([24])).
contract_source_unit('doc_ocs_278_2025',182,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_278_2025',182,[24]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0182','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c278_2025_main_0182','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0182','doc_ocs_278_2025',paragraphs([182])).
contract_provenance_page('c278_2025_main_0182','doc_ocs_278_2025',pages([24])).
contract_source_unit('doc_ocs_278_2025',183,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_278_2025',183,[24]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0183','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c278_2025_main_0183','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0183','doc_ocs_278_2025',paragraphs([183])).
contract_provenance_page('c278_2025_main_0183','doc_ocs_278_2025',pages([24])).
contract_source_unit('doc_ocs_278_2025',184,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_278_2025',184,[24]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0184','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c278_2025_main_0184','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0184','doc_ocs_278_2025',paragraphs([184])).
contract_provenance_page('c278_2025_main_0184','doc_ocs_278_2025',pages([24])).
contract_source_unit('doc_ocs_278_2025',185,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_278_2025',185,[24]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0185','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c278_2025_main_0185','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0185','doc_ocs_278_2025',paragraphs([185])).
contract_provenance_page('c278_2025_main_0185','doc_ocs_278_2025',pages([24])).
contract_source_unit('doc_ocs_278_2025',186,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_278_2025',186,[25]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0186','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c278_2025_main_0186','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0186','doc_ocs_278_2025',paragraphs([186])).
contract_provenance_page('c278_2025_main_0186','doc_ocs_278_2025',pages([25])).
contract_source_unit('doc_ocs_278_2025',187,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_278_2025',187,[25]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0187','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c278_2025_main_0187','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0187','doc_ocs_278_2025',paragraphs([187])).
contract_provenance_page('c278_2025_main_0187','doc_ocs_278_2025',pages([25])).
contract_source_unit('doc_ocs_278_2025',188,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_278_2025',188,[25]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0188','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c278_2025_main_0188','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0188','doc_ocs_278_2025',paragraphs([188])).
contract_provenance_page('c278_2025_main_0188','doc_ocs_278_2025',pages([25])).
contract_source_unit('doc_ocs_278_2025',189,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_278_2025',189,[25]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0189','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c278_2025_main_0189','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0189','doc_ocs_278_2025',paragraphs([189])).
contract_provenance_page('c278_2025_main_0189','doc_ocs_278_2025',pages([25])).
contract_source_unit('doc_ocs_278_2025',190,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_278_2025',190,[25]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0190','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c278_2025_main_0190','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0190','doc_ocs_278_2025',paragraphs([190])).
contract_provenance_page('c278_2025_main_0190','doc_ocs_278_2025',pages([25])).
contract_source_unit('doc_ocs_278_2025',191,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_278_2025',191,[25]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0191','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c278_2025_main_0191','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0191','doc_ocs_278_2025',paragraphs([191])).
contract_provenance_page('c278_2025_main_0191','doc_ocs_278_2025',pages([25])).
contract_source_unit('doc_ocs_278_2025',192,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_278_2025',192,[25]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0192','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c278_2025_main_0192','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0192','doc_ocs_278_2025',paragraphs([192])).
contract_provenance_page('c278_2025_main_0192','doc_ocs_278_2025',pages([25])).
contract_source_unit('doc_ocs_278_2025',193,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_278_2025',193,[25]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0193','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c278_2025_main_0193','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0193','doc_ocs_278_2025',paragraphs([193])).
contract_provenance_page('c278_2025_main_0193','doc_ocs_278_2025',pages([25])).
contract_source_unit('doc_ocs_278_2025',194,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / V.','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_278_2025',194,[26]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0194','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / V.','V. quando for decretada a falência do CONTRATADO;').
clause_of('c278_2025_main_0194','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0194','doc_ocs_278_2025',paragraphs([194])).
contract_provenance_page('c278_2025_main_0194','doc_ocs_278_2025',pages([26])).
contract_source_unit('doc_ocs_278_2025',195,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_278_2025',195,[26]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0195','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c278_2025_main_0195','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0195','doc_ocs_278_2025',paragraphs([195])).
contract_provenance_page('c278_2025_main_0195','doc_ocs_278_2025',pages([26])).
contract_source_unit('doc_ocs_278_2025',196,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_278_2025',196,[26]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0196','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c278_2025_main_0196','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0196','doc_ocs_278_2025',paragraphs([196])).
contract_provenance_page('c278_2025_main_0196','doc_ocs_278_2025',pages([26])).
contract_source_unit('doc_ocs_278_2025',197,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VIII.','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_278_2025',197,[26]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0197','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VIII.','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c278_2025_main_0197','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0197','doc_ocs_278_2025',paragraphs([197])).
contract_provenance_page('c278_2025_main_0197','doc_ocs_278_2025',pages([26])).
contract_source_unit('doc_ocs_278_2025',198,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_278_2025',198,[26]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0198','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c278_2025_main_0198','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0198','doc_ocs_278_2025',paragraphs([198])).
contract_provenance_page('c278_2025_main_0198','doc_ocs_278_2025',pages([26])).
contract_source_unit('doc_ocs_278_2025',199,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_278_2025',199,[26]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0199','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c278_2025_main_0199','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0199','doc_ocs_278_2025',paragraphs([199])).
contract_provenance_page('c278_2025_main_0199','doc_ocs_278_2025',pages([26])).
contract_source_unit('doc_ocs_278_2025',200,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XI.','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_278_2025',200,[26]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0200','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XI.','XI. em razão da dissolução do CONTRATADO;').
clause_of('c278_2025_main_0200','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0200','doc_ocs_278_2025',paragraphs([200])).
contract_provenance_page('c278_2025_main_0200','doc_ocs_278_2025',pages([26])).
contract_source_unit('doc_ocs_278_2025',201,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_278_2025',201,[26]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0201','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c278_2025_main_0201','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0201','doc_ocs_278_2025',paragraphs([201])).
contract_provenance_page('c278_2025_main_0201','doc_ocs_278_2025',pages([26])).
contract_source_unit('doc_ocs_278_2025',202,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_278_2025',202,[26]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0202','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c278_2025_main_0202','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0202','doc_ocs_278_2025',paragraphs([202])).
contract_provenance_page('c278_2025_main_0202','doc_ocs_278_2025',pages([26])).
contract_source_unit('doc_ocs_278_2025',203,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_278_2025',203,[26]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0203','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c278_2025_main_0203','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0203','doc_ocs_278_2025',paragraphs([203])).
contract_provenance_page('c278_2025_main_0203','doc_ocs_278_2025',pages([26])).
contract_source_unit('doc_ocs_278_2025',204,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_278_2025',204,[26]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0204','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c278_2025_main_0204','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0204','doc_ocs_278_2025',paragraphs([204])).
contract_provenance_page('c278_2025_main_0204','doc_ocs_278_2025',pages([26])).
contract_source_unit('doc_ocs_278_2025',205,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_278_2025',205,[26]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0205','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c278_2025_main_0205','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0205','doc_ocs_278_2025',paragraphs([205])).
contract_provenance_page('c278_2025_main_0205','doc_ocs_278_2025',pages([26])).
contract_source_unit('doc_ocs_278_2025',206,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_278_2025',206,[27]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0206','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c278_2025_main_0206','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0206','doc_ocs_278_2025',paragraphs([206])).
contract_provenance_page('c278_2025_main_0206','doc_ocs_278_2025',pages([27])).
contract_source_unit('doc_ocs_278_2025',207,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_278_2025',207,[27]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0207','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c278_2025_main_0207','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0207','doc_ocs_278_2025',paragraphs([207])).
contract_provenance_page('c278_2025_main_0207','doc_ocs_278_2025',pages([27])).
contract_source_unit('doc_ocs_278_2025',208,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_278_2025',208,[27]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0208','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c278_2025_main_0208','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0208','doc_ocs_278_2025',paragraphs([208])).
contract_provenance_page('c278_2025_main_0208','doc_ocs_278_2025',pages([27])).
contract_source_unit('doc_ocs_278_2025',209,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ MULTITECNOLOGIA SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_278_2025',209,[27]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0209','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ MULTITECNOLOGIA SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c278_2025_main_0209','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0209','doc_ocs_278_2025',paragraphs([209])).
contract_provenance_page('c278_2025_main_0209','doc_ocs_278_2025',pages([27])).
contract_source_unit('doc_ocs_278_2025',210,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas: ___________________________________ __________________________________').
contract_source_location('doc_ocs_278_2025',210,[27]).
contract_clause('contrato_ocs_278_2025','c278_2025_main_0210','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas: ___________________________________ __________________________________').
clause_of('c278_2025_main_0210','contrato_ocs_278_2025').
contract_provenance('c278_2025_main_0210','doc_ocs_278_2025',paragraphs([210])).
contract_provenance_page('c278_2025_main_0210','doc_ocs_278_2025',pages([27])).
et_source_paragraph('et_ocs_278_2025',1,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_278_2025',1,'preamble').
et_source_location('et_ocs_278_2025',1,pages([28])).
et_specification('et_ocs_278_2025',1,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0001','preamble','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c278_2025_et_0001','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0001','et_ocs_278_2025',paragraphs([1])).
et_provenance_page('c278_2025_et_0001','et_ocs_278_2025',pages([28])).
et_source_paragraph('et_ocs_278_2025',2,'1. OBJETO').
et_source_item('et_ocs_278_2025',2,'1').
et_source_location('et_ocs_278_2025',2,pages([28])).
et_specification('et_ocs_278_2025',2,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','1. OBJETO').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0002','1','1. OBJETO').
clause_of('c278_2025_et_0002','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0002','et_ocs_278_2025',paragraphs([2])).
et_provenance_page('c278_2025_et_0002','et_ocs_278_2025',pages([28])).
et_source_paragraph('et_ocs_278_2025',3,'1.1. Contratação de novo licenciamento por subscrição de licenças e serviços de suporte técnico e atualização de versões para o software BIG-IP, do fabricante F5 Networks, modelo virtual appliance, pelo período de 24 (vinte e quatro) meses, com previsão de prorrogações sucessivas até o limite de 60 meses, de acordo com os requisitos dessas Especificações Técnicas.').
et_source_item('et_ocs_278_2025',3,'1.1').
et_source_location('et_ocs_278_2025',3,pages([28])).
et_specification('et_ocs_278_2025',3,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','1.1. Contratação de novo licenciamento por subscrição de licenças e serviços de suporte técnico e atualização de versões para o software BIG-IP, do fabricante F5 Networks, modelo virtual appliance, pelo período de 24 (vinte e quatro) meses, com previsão de prorrogações sucessivas até o limite de 60 meses, de acordo com os requisitos dessas Especificações Técnicas.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0003','1.1','1.1. Contratação de novo licenciamento por subscrição de licenças e serviços de suporte técnico e atualização de versões para o software BIG-IP, do fabricante F5 Networks, modelo virtual appliance, pelo período de 24 (vinte e quatro) meses, com previsão de prorrogações sucessivas até o limite de 60 meses, de acordo com os requisitos dessas Especificações Técnicas.').
clause_of('c278_2025_et_0003','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0003','et_ocs_278_2025',paragraphs([3])).
et_provenance_page('c278_2025_et_0003','et_ocs_278_2025',pages([28])).
et_source_paragraph('et_ocs_278_2025',4,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_278_2025',4,'2').
et_source_location('et_ocs_278_2025',4,pages([28])).
et_specification('et_ocs_278_2025',4,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0004','2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c278_2025_et_0004','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0004','et_ocs_278_2025',paragraphs([4])).
et_provenance_page('c278_2025_et_0004','et_ocs_278_2025',pages([28])).
et_source_paragraph('et_ocs_278_2025',5,'2.1. O BNDES possui seu Data Center principal e Data Center alternativo no Rio de Janeiro, onde deverão ser prestados os serviços objeto desta especificação técnica, conforme tabela abaixo. Unidades Funcionais A. Rio de Janeiro (Data Center principal e prédio administrativo) DC1 – Data Center principal Endereço: EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (Data Center alternativo e sala de operações) DC2 – Data Center alternativo Endereço: TAKODA RJ01 Estrada dos bandeirantes, 10916 Vargem Pequena – Jacarepaguá - CEP: 22783-111 – Rio de Janeiro – RJ https://takodadatacenters.com/data-centers/').
et_source_item('et_ocs_278_2025',5,'2.1').
et_source_location('et_ocs_278_2025',5,pages([28])).
et_specification('et_ocs_278_2025',5,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','2.1. O BNDES possui seu Data Center principal e Data Center alternativo no Rio de Janeiro, onde deverão ser prestados os serviços objeto desta especificação técnica, conforme tabela abaixo. Unidades Funcionais A. Rio de Janeiro (Data Center principal e prédio administrativo) DC1 – Data Center principal Endereço: EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (Data Center alternativo e sala de operações) DC2 – Data Center alternativo Endereço: TAKODA RJ01 Estrada dos bandeirantes, 10916 Vargem Pequena – Jacarepaguá - CEP: 22783-111 – Rio de Janeiro – RJ https://takodadatacenters.com/data-centers/').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0005','2.1','2.1. O BNDES possui seu Data Center principal e Data Center alternativo no Rio de Janeiro, onde deverão ser prestados os serviços objeto desta especificação técnica, conforme tabela abaixo. Unidades Funcionais A. Rio de Janeiro (Data Center principal e prédio administrativo) DC1 – Data Center principal Endereço: EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (Data Center alternativo e sala de operações) DC2 – Data Center alternativo Endereço: TAKODA RJ01 Estrada dos bandeirantes, 10916 Vargem Pequena – Jacarepaguá - CEP: 22783-111 – Rio de Janeiro – RJ https://takodadatacenters.com/data-centers/').
clause_of('c278_2025_et_0005','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0005','et_ocs_278_2025',paragraphs([5])).
et_provenance_page('c278_2025_et_0005','et_ocs_278_2025',pages([28])).
et_source_paragraph('et_ocs_278_2025',6,'2.2. Os virtual appliances que compõem a solução F5 BIG-IP poderão ser utilizados em quaisquer servidores de uso do BNDES, localizados em qualquer um dos seus Data Centers (principal e alternativo).').
et_source_item('et_ocs_278_2025',6,'2.2').
et_source_location('et_ocs_278_2025',6,pages([28])).
et_specification('et_ocs_278_2025',6,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','2.2. Os virtual appliances que compõem a solução F5 BIG-IP poderão ser utilizados em quaisquer servidores de uso do BNDES, localizados em qualquer um dos seus Data Centers (principal e alternativo).').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0006','2.2','2.2. Os virtual appliances que compõem a solução F5 BIG-IP poderão ser utilizados em quaisquer servidores de uso do BNDES, localizados em qualquer um dos seus Data Centers (principal e alternativo).').
clause_of('c278_2025_et_0006','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0006','et_ocs_278_2025',paragraphs([6])).
et_provenance_page('c278_2025_et_0006','et_ocs_278_2025',pages([28])).
et_source_paragraph('et_ocs_278_2025',7,'2.3. Durante a vigência do contrato o BNDES poderá mover virtual appliances entre as suas unidades sem prejuízo aos serviços prestados pela CONTRATADA.').
et_source_item('et_ocs_278_2025',7,'2.3').
et_source_location('et_ocs_278_2025',7,pages([28])).
et_specification('et_ocs_278_2025',7,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','2.3. Durante a vigência do contrato o BNDES poderá mover virtual appliances entre as suas unidades sem prejuízo aos serviços prestados pela CONTRATADA.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0007','2.3','2.3. Durante a vigência do contrato o BNDES poderá mover virtual appliances entre as suas unidades sem prejuízo aos serviços prestados pela CONTRATADA.').
clause_of('c278_2025_et_0007','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0007','et_ocs_278_2025',paragraphs([7])).
et_provenance_page('c278_2025_et_0007','et_ocs_278_2025',pages([28])).
et_source_paragraph('et_ocs_278_2025',8,'2.4. Em relação ao Data Center alternativo, poderá haver alteração de endereço dentro do município do Rio de Janeiro na vigência do contrato, devendo ser mantidas as obrigações da CONTRATADA listadas nestas Especificações Técnicas, sem custos adicionais para o BNDES.').
et_source_item('et_ocs_278_2025',8,'2.4').
et_source_location('et_ocs_278_2025',8,pages([28,29])).
et_specification('et_ocs_278_2025',8,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','2.4. Em relação ao Data Center alternativo, poderá haver alteração de endereço dentro do município do Rio de Janeiro na vigência do contrato, devendo ser mantidas as obrigações da CONTRATADA listadas nestas Especificações Técnicas, sem custos adicionais para o BNDES.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0008','2.4','2.4. Em relação ao Data Center alternativo, poderá haver alteração de endereço dentro do município do Rio de Janeiro na vigência do contrato, devendo ser mantidas as obrigações da CONTRATADA listadas nestas Especificações Técnicas, sem custos adicionais para o BNDES.').
clause_of('c278_2025_et_0008','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0008','et_ocs_278_2025',paragraphs([8])).
et_provenance_page('c278_2025_et_0008','et_ocs_278_2025',pages([28,29])).
et_source_paragraph('et_ocs_278_2025',9,'3. VIRTUAL APPLIANCES ATUAIS').
et_source_item('et_ocs_278_2025',9,'3').
et_source_location('et_ocs_278_2025',9,pages([29])).
et_specification('et_ocs_278_2025',9,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','3. VIRTUAL APPLIANCES ATUAIS').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0009','3','3. VIRTUAL APPLIANCES ATUAIS').
clause_of('c278_2025_et_0009','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0009','et_ocs_278_2025',paragraphs([9])).
et_provenance_page('c278_2025_et_0009','et_ocs_278_2025',pages([29])).
et_source_paragraph('et_ocs_278_2025',10,'3.1. Atualmente, o BNDES possui os seguintes virtual appliances da solução F5 BIG-IP, que possuem licenças perpétuas na versão 16 e que deverão ser atualizados pelas subscrições de licenças de uso e serviços de suporte técnico na versão 18 previstos nestas Especificações Técnicas: Figura 1 – Chassis virtuais existentes Qtd de Capacidade Ambientes Part Number e Funcionalidades VMs de Tráfego TST F5-BIG-VE-LAB-V16: BIG-IP Virtual Edition: Lab 1 10 Mbps (Teste) License (v11.6x – v16.x) F5-ADD-BIGVE-USR2500: BIG-IP Virtual Edition: Add-on License for Access Policy Manager (2500 PRD CCU, 10000 Access Sessions) 2 10 Gbps (Produção) F5-BIG-VE-BT-10G-V16: BIG-IP Virtual Edition: Best Bundle 10 Gbps (v11.6.x – v16.x)').
et_source_item('et_ocs_278_2025',10,'3.1').
et_source_location('et_ocs_278_2025',10,pages([29])).
et_specification('et_ocs_278_2025',10,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','3.1. Atualmente, o BNDES possui os seguintes virtual appliances da solução F5 BIG-IP, que possuem licenças perpétuas na versão 16 e que deverão ser atualizados pelas subscrições de licenças de uso e serviços de suporte técnico na versão 18 previstos nestas Especificações Técnicas: Figura 1 – Chassis virtuais existentes Qtd de Capacidade Ambientes Part Number e Funcionalidades VMs de Tráfego TST F5-BIG-VE-LAB-V16: BIG-IP Virtual Edition: Lab 1 10 Mbps (Teste) License (v11.6x – v16.x) F5-ADD-BIGVE-USR2500: BIG-IP Virtual Edition: Add-on License for Access Policy Manager (2500 PRD CCU, 10000 Access Sessions) 2 10 Gbps (Produção) F5-BIG-VE-BT-10G-V16: BIG-IP Virtual Edition: Best Bundle 10 Gbps (v11.6.x – v16.x)').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0010','3.1','3.1. Atualmente, o BNDES possui os seguintes virtual appliances da solução F5 BIG-IP, que possuem licenças perpétuas na versão 16 e que deverão ser atualizados pelas subscrições de licenças de uso e serviços de suporte técnico na versão 18 previstos nestas Especificações Técnicas: Figura 1 – Chassis virtuais existentes Qtd de Capacidade Ambientes Part Number e Funcionalidades VMs de Tráfego TST F5-BIG-VE-LAB-V16: BIG-IP Virtual Edition: Lab 1 10 Mbps (Teste) License (v11.6x – v16.x) F5-ADD-BIGVE-USR2500: BIG-IP Virtual Edition: Add-on License for Access Policy Manager (2500 PRD CCU, 10000 Access Sessions) 2 10 Gbps (Produção) F5-BIG-VE-BT-10G-V16: BIG-IP Virtual Edition: Best Bundle 10 Gbps (v11.6.x – v16.x)').
clause_of('c278_2025_et_0010','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0010','et_ocs_278_2025',paragraphs([10])).
et_provenance_page('c278_2025_et_0010','et_ocs_278_2025',pages([29])).
et_source_paragraph('et_ocs_278_2025',11,'3.2. O ambiente de produção atual está configurado como um cluster ativo-passivo, na versão BIG-IP v16.1.5 no momento da elaboração destas especificações técnicas, utilizando 3 (três) route domains para separação do tráfego VPN, Externo e DMZ.').
et_source_item('et_ocs_278_2025',11,'3.2').
et_source_location('et_ocs_278_2025',11,pages([29])).
et_specification('et_ocs_278_2025',11,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','3.2. O ambiente de produção atual está configurado como um cluster ativo-passivo, na versão BIG-IP v16.1.5 no momento da elaboração destas especificações técnicas, utilizando 3 (três) route domains para separação do tráfego VPN, Externo e DMZ.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0011','3.2','3.2. O ambiente de produção atual está configurado como um cluster ativo-passivo, na versão BIG-IP v16.1.5 no momento da elaboração destas especificações técnicas, utilizando 3 (três) route domains para separação do tráfego VPN, Externo e DMZ.').
clause_of('c278_2025_et_0011','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0011','et_ocs_278_2025',paragraphs([11])).
et_provenance_page('c278_2025_et_0011','et_ocs_278_2025',pages([29])).
et_source_paragraph('et_ocs_278_2025',12,'3.3. Os virtual appliances são executados no sistema de virtualização VMware VSphere ESXi 7.0.3 e VMware vCenter Server 7.0.3 ou superiores, a critério do BNDES, e utilizando servidores de uso geral, de plataforma Intel®.').
et_source_item('et_ocs_278_2025',12,'3.3').
et_source_location('et_ocs_278_2025',12,pages([29])).
et_specification('et_ocs_278_2025',12,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','3.3. Os virtual appliances são executados no sistema de virtualização VMware VSphere ESXi 7.0.3 e VMware vCenter Server 7.0.3 ou superiores, a critério do BNDES, e utilizando servidores de uso geral, de plataforma Intel®.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0012','3.3','3.3. Os virtual appliances são executados no sistema de virtualização VMware VSphere ESXi 7.0.3 e VMware vCenter Server 7.0.3 ou superiores, a critério do BNDES, e utilizando servidores de uso geral, de plataforma Intel®.').
clause_of('c278_2025_et_0012','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0012','et_ocs_278_2025',paragraphs([12])).
et_provenance_page('c278_2025_et_0012','et_ocs_278_2025',pages([29])).
et_source_paragraph('et_ocs_278_2025',13,'3.4. Os appliances virtuais que possuem, atualmente, licenças do tipo perpétuo e com atualização limitada às versões 16.x, deverão ser atualizados com as novas licenças do tipo subscrição.').
et_source_item('et_ocs_278_2025',13,'3.4').
et_source_location('et_ocs_278_2025',13,pages([29])).
et_specification('et_ocs_278_2025',13,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','3.4. Os appliances virtuais que possuem, atualmente, licenças do tipo perpétuo e com atualização limitada às versões 16.x, deverão ser atualizados com as novas licenças do tipo subscrição.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0013','3.4','3.4. Os appliances virtuais que possuem, atualmente, licenças do tipo perpétuo e com atualização limitada às versões 16.x, deverão ser atualizados com as novas licenças do tipo subscrição.').
clause_of('c278_2025_et_0013','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0013','et_ocs_278_2025',paragraphs([13])).
et_provenance_page('c278_2025_et_0013','et_ocs_278_2025',pages([29])).
et_source_paragraph('et_ocs_278_2025',14,'4. NOVAS SUBSCRIÇÕES DE LICENÇAS').
et_source_item('et_ocs_278_2025',14,'4').
et_source_location('et_ocs_278_2025',14,pages([30])).
et_specification('et_ocs_278_2025',14,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4. NOVAS SUBSCRIÇÕES DE LICENÇAS').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0014','4','4. NOVAS SUBSCRIÇÕES DE LICENÇAS').
clause_of('c278_2025_et_0014','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0014','et_ocs_278_2025',paragraphs([14])).
et_provenance_page('c278_2025_et_0014','et_ocs_278_2025',pages([30])).
et_source_paragraph('et_ocs_278_2025',15,'4.1. As características técnicas descritas para todos os serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento da solução ora em uso.').
et_source_item('et_ocs_278_2025',15,'4.1').
et_source_location('et_ocs_278_2025',15,pages([30])).
et_specification('et_ocs_278_2025',15,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.1. As características técnicas descritas para todos os serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento da solução ora em uso.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0015','4.1','4.1. As características técnicas descritas para todos os serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento da solução ora em uso.').
clause_of('c278_2025_et_0015','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0015','et_ocs_278_2025',paragraphs([15])).
et_provenance_page('c278_2025_et_0015','et_ocs_278_2025',pages([30])).
et_source_paragraph('et_ocs_278_2025',16,'4.2. Inventário dos part numbers das subscrições de licenças e serviços de suporte técnico a serem fornecidos pela CONTRATADA. Ambient Qt Tipo Part Number Vigência do Serviço es d PRD 2 Subscriptio F5-BT-10G-BUNDLE 24 meses ns F5-SVC-BIG-PRE- SW218 F5-ADD-2KVPN- PRM-SUB TST 1 Perpetual F5-BIG-VE-LAB-V18 24 meses License F5-SVC-BIG-PRE- SW218').
et_source_item('et_ocs_278_2025',16,'4.2').
et_source_location('et_ocs_278_2025',16,pages([30])).
et_specification('et_ocs_278_2025',16,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.2. Inventário dos part numbers das subscrições de licenças e serviços de suporte técnico a serem fornecidos pela CONTRATADA. Ambient Qt Tipo Part Number Vigência do Serviço es d PRD 2 Subscriptio F5-BT-10G-BUNDLE 24 meses ns F5-SVC-BIG-PRE- SW218 F5-ADD-2KVPN- PRM-SUB TST 1 Perpetual F5-BIG-VE-LAB-V18 24 meses License F5-SVC-BIG-PRE- SW218').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0016','4.2','4.2. Inventário dos part numbers das subscrições de licenças e serviços de suporte técnico a serem fornecidos pela CONTRATADA. Ambient Qt Tipo Part Number Vigência do Serviço es d PRD 2 Subscriptio F5-BT-10G-BUNDLE 24 meses ns F5-SVC-BIG-PRE- SW218 F5-ADD-2KVPN- PRM-SUB TST 1 Perpetual F5-BIG-VE-LAB-V18 24 meses License F5-SVC-BIG-PRE- SW218').
clause_of('c278_2025_et_0016','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0016','et_ocs_278_2025',paragraphs([16])).
et_provenance_page('c278_2025_et_0016','et_ocs_278_2025',pages([30])).
et_source_paragraph('et_ocs_278_2025',17,'4.3. A CONTRATADA deve garantir junto ao fabricante, a contratação das subscrições de licenças e dos serviços de suporte técnico à solução do BNDES, pelo período de 12 (doze) meses, iniciando em 01/08/2025, ou na data da assinatura do contrato, o que ocorrer por último. Ao término deste período, de 12 meses, de acordo com o item 5.6, deverá ser garantida a contratação de um segundo período de 12 (meses), totalizando os 24 (vinte e quatro) meses citados no item 4.2.').
et_source_item('et_ocs_278_2025',17,'4.3').
et_source_location('et_ocs_278_2025',17,pages([30])).
et_specification('et_ocs_278_2025',17,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.3. A CONTRATADA deve garantir junto ao fabricante, a contratação das subscrições de licenças e dos serviços de suporte técnico à solução do BNDES, pelo período de 12 (doze) meses, iniciando em 01/08/2025, ou na data da assinatura do contrato, o que ocorrer por último. Ao término deste período, de 12 meses, de acordo com o item 5.6, deverá ser garantida a contratação de um segundo período de 12 (meses), totalizando os 24 (vinte e quatro) meses citados no item 4.2.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0017','4.3','4.3. A CONTRATADA deve garantir junto ao fabricante, a contratação das subscrições de licenças e dos serviços de suporte técnico à solução do BNDES, pelo período de 12 (doze) meses, iniciando em 01/08/2025, ou na data da assinatura do contrato, o que ocorrer por último. Ao término deste período, de 12 meses, de acordo com o item 5.6, deverá ser garantida a contratação de um segundo período de 12 (meses), totalizando os 24 (vinte e quatro) meses citados no item 4.2.').
clause_of('c278_2025_et_0017','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0017','et_ocs_278_2025',paragraphs([17])).
et_provenance_page('c278_2025_et_0017','et_ocs_278_2025',pages([30])).
et_source_paragraph('et_ocs_278_2025',18,'4.4. A subscrição BIG-IP: VE Subscription 10G Best Bundle deve permitir, no mínimo, a utilização das funcionalidades a seguir:').
et_source_item('et_ocs_278_2025',18,'4.4').
et_source_location('et_ocs_278_2025',18,pages([30])).
et_specification('et_ocs_278_2025',18,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.4. A subscrição BIG-IP: VE Subscription 10G Best Bundle deve permitir, no mínimo, a utilização das funcionalidades a seguir:').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0018','4.4','4.4. A subscrição BIG-IP: VE Subscription 10G Best Bundle deve permitir, no mínimo, a utilização das funcionalidades a seguir:').
clause_of('c278_2025_et_0018','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0018','et_ocs_278_2025',paragraphs([18])).
et_provenance_page('c278_2025_et_0018','et_ocs_278_2025',pages([30])).
et_source_paragraph('et_ocs_278_2025',19,'4.4.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento do software, independentemente da quantidade de COREs, da quantidade de memória RAM, número de placas de rede e espaço de armazenamento presentes no servidor físico em que estiver sendo executado;').
et_source_item('et_ocs_278_2025',19,'4.4.1').
et_source_location('et_ocs_278_2025',19,pages([30])).
et_specification('et_ocs_278_2025',19,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.4.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento do software, independentemente da quantidade de COREs, da quantidade de memória RAM, número de placas de rede e espaço de armazenamento presentes no servidor físico em que estiver sendo executado;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0019','4.4.1','4.4.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento do software, independentemente da quantidade de COREs, da quantidade de memória RAM, número de placas de rede e espaço de armazenamento presentes no servidor físico em que estiver sendo executado;').
clause_of('c278_2025_et_0019','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0019','et_ocs_278_2025',paragraphs([19])).
et_provenance_page('c278_2025_et_0019','et_ocs_278_2025',pages([30])).
et_source_paragraph('et_ocs_278_2025',20,'4.4.2. Permitir a utilização de todos os módulos de softwares que compõem o pacote Best Bundle (BT) nas suas últimas versões e com a capacidade de tráfego de 10Gbps (10G);').
et_source_item('et_ocs_278_2025',20,'4.4.2').
et_source_location('et_ocs_278_2025',20,pages([30])).
et_specification('et_ocs_278_2025',20,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.4.2. Permitir a utilização de todos os módulos de softwares que compõem o pacote Best Bundle (BT) nas suas últimas versões e com a capacidade de tráfego de 10Gbps (10G);').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0020','4.4.2','4.4.2. Permitir a utilização de todos os módulos de softwares que compõem o pacote Best Bundle (BT) nas suas últimas versões e com a capacidade de tráfego de 10Gbps (10G);').
clause_of('c278_2025_et_0020','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0020','et_ocs_278_2025',paragraphs([20])).
et_provenance_page('c278_2025_et_0020','et_ocs_278_2025',pages([30])).
et_source_paragraph('et_ocs_278_2025',21,'4.4.3. Permitir atualização para as versões disponíveis e mais recentes enquanto a subscrição estiver ativa;').
et_source_item('et_ocs_278_2025',21,'4.4.3').
et_source_location('et_ocs_278_2025',21,pages([30])).
et_specification('et_ocs_278_2025',21,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.4.3. Permitir atualização para as versões disponíveis e mais recentes enquanto a subscrição estiver ativa;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0021','4.4.3','4.4.3. Permitir atualização para as versões disponíveis e mais recentes enquanto a subscrição estiver ativa;').
clause_of('c278_2025_et_0021','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0021','et_ocs_278_2025',paragraphs([21])).
et_provenance_page('c278_2025_et_0021','et_ocs_278_2025',pages([30])).
et_source_paragraph('et_ocs_278_2025',22,'4.4.4. Permitir a criação de ilimitados planos de recuperação de máquinas virtuais;').
et_source_item('et_ocs_278_2025',22,'4.4.4').
et_source_location('et_ocs_278_2025',22,pages([31])).
et_specification('et_ocs_278_2025',22,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.4.4. Permitir a criação de ilimitados planos de recuperação de máquinas virtuais;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0022','4.4.4','4.4.4. Permitir a criação de ilimitados planos de recuperação de máquinas virtuais;').
clause_of('c278_2025_et_0022','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0022','et_ocs_278_2025',paragraphs([22])).
et_provenance_page('c278_2025_et_0022','et_ocs_278_2025',pages([31])).
et_source_paragraph('et_ocs_278_2025',23,'4.4.5. Permitir a execução dos planos de recuperação em modo de teste, sem interromper o funcionamento das máquinas virtuais no site original;').
et_source_item('et_ocs_278_2025',23,'4.4.5').
et_source_location('et_ocs_278_2025',23,pages([31])).
et_specification('et_ocs_278_2025',23,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.4.5. Permitir a execução dos planos de recuperação em modo de teste, sem interromper o funcionamento das máquinas virtuais no site original;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0023','4.4.5','4.4.5. Permitir a execução dos planos de recuperação em modo de teste, sem interromper o funcionamento das máquinas virtuais no site original;').
clause_of('c278_2025_et_0023','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0023','et_ocs_278_2025',paragraphs([23])).
et_provenance_page('c278_2025_et_0023','et_ocs_278_2025',pages([31])).
et_source_paragraph('et_ocs_278_2025',24,'4.4.6. Suportar a replicação de máquinas virtuais através de rede Ethernet e replicação do subsistema de dados (Storage); e').
et_source_item('et_ocs_278_2025',24,'4.4.6').
et_source_location('et_ocs_278_2025',24,pages([31])).
et_specification('et_ocs_278_2025',24,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.4.6. Suportar a replicação de máquinas virtuais através de rede Ethernet e replicação do subsistema de dados (Storage); e').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0024','4.4.6','4.4.6. Suportar a replicação de máquinas virtuais através de rede Ethernet e replicação do subsistema de dados (Storage); e').
clause_of('c278_2025_et_0024','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0024','et_ocs_278_2025',paragraphs([24])).
et_provenance_page('c278_2025_et_0024','et_ocs_278_2025',pages([31])).
et_source_paragraph('et_ocs_278_2025',25,'4.4.7. A limitação do número de máquinas virtuais protegidas deve ser apenas por conta do número de subscrições adquiridas.').
et_source_item('et_ocs_278_2025',25,'4.4.7').
et_source_location('et_ocs_278_2025',25,pages([31])).
et_specification('et_ocs_278_2025',25,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.4.7. A limitação do número de máquinas virtuais protegidas deve ser apenas por conta do número de subscrições adquiridas.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0025','4.4.7','4.4.7. A limitação do número de máquinas virtuais protegidas deve ser apenas por conta do número de subscrições adquiridas.').
clause_of('c278_2025_et_0025','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0025','et_ocs_278_2025',paragraphs([25])).
et_provenance_page('c278_2025_et_0025','et_ocs_278_2025',pages([31])).
et_source_paragraph('et_ocs_278_2025',26,'4.5. As subscrições devem ser elegíveis para o uso em Nuvem.').
et_source_item('et_ocs_278_2025',26,'4.5').
et_source_location('et_ocs_278_2025',26,pages([31])).
et_specification('et_ocs_278_2025',26,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.5. As subscrições devem ser elegíveis para o uso em Nuvem.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0026','4.5','4.5. As subscrições devem ser elegíveis para o uso em Nuvem.').
clause_of('c278_2025_et_0026','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0026','et_ocs_278_2025',paragraphs([26])).
et_provenance_page('c278_2025_et_0026','et_ocs_278_2025',pages([31])).
et_source_paragraph('et_ocs_278_2025',27,'4.6. As subscrições adquiridas devem permitir a utilização de todas as funcionalidades da solução durante toda a validade do CONTRATO.').
et_source_item('et_ocs_278_2025',27,'4.6').
et_source_location('et_ocs_278_2025',27,pages([31])).
et_specification('et_ocs_278_2025',27,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.6. As subscrições adquiridas devem permitir a utilização de todas as funcionalidades da solução durante toda a validade do CONTRATO.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0027','4.6','4.6. As subscrições adquiridas devem permitir a utilização de todas as funcionalidades da solução durante toda a validade do CONTRATO.').
clause_of('c278_2025_et_0027','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0027','et_ocs_278_2025',paragraphs([27])).
et_provenance_page('c278_2025_et_0027','et_ocs_278_2025',pages([31])).
et_source_paragraph('et_ocs_278_2025',28,'4.7. Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos nestas Especificações Técnicas não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada;').
et_source_item('et_ocs_278_2025',28,'4.7').
et_source_location('et_ocs_278_2025',28,pages([31])).
et_specification('et_ocs_278_2025',28,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.7. Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos nestas Especificações Técnicas não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0028','4.7','4.7. Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos nestas Especificações Técnicas não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada;').
clause_of('c278_2025_et_0028','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0028','et_ocs_278_2025',paragraphs([28])).
et_provenance_page('c278_2025_et_0028','et_ocs_278_2025',pages([31])).
et_source_paragraph('et_ocs_278_2025',29,'4.8. A equipe técnica do BNDES poderá, sempre que julgar necessário, realizar consultas ao website do fabricante dos virtual appliances ou outros websites na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
et_source_item('et_ocs_278_2025',29,'4.8').
et_source_location('et_ocs_278_2025',29,pages([31])).
et_specification('et_ocs_278_2025',29,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','4.8. A equipe técnica do BNDES poderá, sempre que julgar necessário, realizar consultas ao website do fabricante dos virtual appliances ou outros websites na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0029','4.8','4.8. A equipe técnica do BNDES poderá, sempre que julgar necessário, realizar consultas ao website do fabricante dos virtual appliances ou outros websites na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
clause_of('c278_2025_et_0029','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0029','et_ocs_278_2025',paragraphs([29])).
et_provenance_page('c278_2025_et_0029','et_ocs_278_2025',pages([31])).
et_source_paragraph('et_ocs_278_2025',30,'5. PRAZOS E CONDIÇÕES DE ENTREGA E PAGAMENTO').
et_source_item('et_ocs_278_2025',30,'5').
et_source_location('et_ocs_278_2025',30,pages([31])).
et_specification('et_ocs_278_2025',30,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','5. PRAZOS E CONDIÇÕES DE ENTREGA E PAGAMENTO').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0030','5','5. PRAZOS E CONDIÇÕES DE ENTREGA E PAGAMENTO').
clause_of('c278_2025_et_0030','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0030','et_ocs_278_2025',paragraphs([30])).
et_provenance_page('c278_2025_et_0030','et_ocs_278_2025',pages([31])).
et_source_paragraph('et_ocs_278_2025',31,'5.1. A CONTRATADA deverá entregar as subscrições especificadas nestas Especificações Técnicas em até 10 (dez) dias a partir do início da vigência do contrato.').
et_source_item('et_ocs_278_2025',31,'5.1').
et_source_location('et_ocs_278_2025',31,pages([31])).
et_specification('et_ocs_278_2025',31,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','5.1. A CONTRATADA deverá entregar as subscrições especificadas nestas Especificações Técnicas em até 10 (dez) dias a partir do início da vigência do contrato.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0031','5.1','5.1. A CONTRATADA deverá entregar as subscrições especificadas nestas Especificações Técnicas em até 10 (dez) dias a partir do início da vigência do contrato.').
clause_of('c278_2025_et_0031','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0031','et_ocs_278_2025',paragraphs([31])).
et_provenance_page('c278_2025_et_0031','et_ocs_278_2025',pages([31])).
et_source_paragraph('et_ocs_278_2025',32,'5.2. Todas as subscrições de serviços de atualização e suporte e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES.').
et_source_item('et_ocs_278_2025',32,'5.2').
et_source_location('et_ocs_278_2025',32,pages([31])).
et_specification('et_ocs_278_2025',32,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','5.2. Todas as subscrições de serviços de atualização e suporte e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0032','5.2','5.2. Todas as subscrições de serviços de atualização e suporte e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES.').
clause_of('c278_2025_et_0032','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0032','et_ocs_278_2025',paragraphs([32])).
et_provenance_page('c278_2025_et_0032','et_ocs_278_2025',pages([31])).
et_source_paragraph('et_ocs_278_2025',33,'5.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante.').
et_source_item('et_ocs_278_2025',33,'5.3').
et_source_location('et_ocs_278_2025',33,pages([31])).
et_specification('et_ocs_278_2025',33,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','5.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0033','5.3','5.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante.').
clause_of('c278_2025_et_0033','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0033','et_ocs_278_2025',paragraphs([33])).
et_provenance_page('c278_2025_et_0033','et_ocs_278_2025',pages([31])).
et_source_paragraph('et_ocs_278_2025',34,'5.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a entrega das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar a CONTRATADA as correções que se fizerem necessárias.').
et_source_item('et_ocs_278_2025',34,'5.4').
et_source_location('et_ocs_278_2025',34,pages([31])).
et_specification('et_ocs_278_2025',34,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','5.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a entrega das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar a CONTRATADA as correções que se fizerem necessárias.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0034','5.4','5.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a entrega das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar a CONTRATADA as correções que se fizerem necessárias.').
clause_of('c278_2025_et_0034','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0034','et_ocs_278_2025',paragraphs([34])).
et_provenance_page('c278_2025_et_0034','et_ocs_278_2025',pages([31])).
et_source_paragraph('et_ocs_278_2025',35,'5.5. Após a verificação da conformidade das subscrições, será emitido o Termo de Recebimento Definitivo – Primeiro Período pelo primeiro período de 1 (um) ano referente as quantidades de subscrições solicitadas e ativadas.').
et_source_item('et_ocs_278_2025',35,'5.5').
et_source_location('et_ocs_278_2025',35,pages([31])).
et_specification('et_ocs_278_2025',35,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','5.5. Após a verificação da conformidade das subscrições, será emitido o Termo de Recebimento Definitivo – Primeiro Período pelo primeiro período de 1 (um) ano referente as quantidades de subscrições solicitadas e ativadas.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0035','5.5','5.5. Após a verificação da conformidade das subscrições, será emitido o Termo de Recebimento Definitivo – Primeiro Período pelo primeiro período de 1 (um) ano referente as quantidades de subscrições solicitadas e ativadas.').
clause_of('c278_2025_et_0035','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0035','et_ocs_278_2025',paragraphs([35])).
et_provenance_page('c278_2025_et_0035','et_ocs_278_2025',pages([31])).
et_source_paragraph('et_ocs_278_2025',36,'5.6. Após 1 (um) ano da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 5.2, 5.3 e 5.4 para, em caso de conformidade das subscrições, emitir o Termo de Recebimento Definitivo – Segundo Período.').
et_source_item('et_ocs_278_2025',36,'5.6').
et_source_location('et_ocs_278_2025',36,pages([31,32])).
et_specification('et_ocs_278_2025',36,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','5.6. Após 1 (um) ano da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 5.2, 5.3 e 5.4 para, em caso de conformidade das subscrições, emitir o Termo de Recebimento Definitivo – Segundo Período.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0036','5.6','5.6. Após 1 (um) ano da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 5.2, 5.3 e 5.4 para, em caso de conformidade das subscrições, emitir o Termo de Recebimento Definitivo – Segundo Período.').
clause_of('c278_2025_et_0036','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0036','et_ocs_278_2025',paragraphs([36])).
et_provenance_page('c278_2025_et_0036','et_ocs_278_2025',pages([31,32])).
et_source_paragraph('et_ocs_278_2025',37,'5.7. O BNDES efetuará o pagamento referente as subscrições, conforme abaixo:').
et_source_item('et_ocs_278_2025',37,'5.7').
et_source_location('et_ocs_278_2025',37,pages([32])).
et_specification('et_ocs_278_2025',37,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','5.7. O BNDES efetuará o pagamento referente as subscrições, conforme abaixo:').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0037','5.7','5.7. O BNDES efetuará o pagamento referente as subscrições, conforme abaixo:').
clause_of('c278_2025_et_0037','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0037','et_ocs_278_2025',paragraphs([37])).
et_provenance_page('c278_2025_et_0037','et_ocs_278_2025',pages([32])).
et_source_paragraph('et_ocs_278_2025',38,'5.7.1. Após a emissão do Termo de Recebimento Definitivo – Primeiro Período de acordo com o item 5.5, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas; e').
et_source_item('et_ocs_278_2025',38,'5.7.1').
et_source_location('et_ocs_278_2025',38,pages([32])).
et_specification('et_ocs_278_2025',38,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','5.7.1. Após a emissão do Termo de Recebimento Definitivo – Primeiro Período de acordo com o item 5.5, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas; e').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0038','5.7.1','5.7.1. Após a emissão do Termo de Recebimento Definitivo – Primeiro Período de acordo com o item 5.5, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas; e').
clause_of('c278_2025_et_0038','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0038','et_ocs_278_2025',paragraphs([38])).
et_provenance_page('c278_2025_et_0038','et_ocs_278_2025',pages([32])).
et_source_paragraph('et_ocs_278_2025',39,'5.7.2. Após a emissão do Termo de Recebimento Definitivo – Segundo Período de acordo com item 5.6, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas.').
et_source_item('et_ocs_278_2025',39,'5.7.2').
et_source_location('et_ocs_278_2025',39,pages([32])).
et_specification('et_ocs_278_2025',39,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','5.7.2. Após a emissão do Termo de Recebimento Definitivo – Segundo Período de acordo com item 5.6, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0039','5.7.2','5.7.2. Após a emissão do Termo de Recebimento Definitivo – Segundo Período de acordo com item 5.6, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas.').
clause_of('c278_2025_et_0039','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0039','et_ocs_278_2025',paragraphs([39])).
et_provenance_page('c278_2025_et_0039','et_ocs_278_2025',pages([32])).
et_source_paragraph('et_ocs_278_2025',40,'5.8. O BNDES realizará pagamento apenas das subscrições ativas cujo respectivo Termo de Recebimento Definitivo tenha sido emitido.').
et_source_item('et_ocs_278_2025',40,'5.8').
et_source_location('et_ocs_278_2025',40,pages([32])).
et_specification('et_ocs_278_2025',40,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','5.8. O BNDES realizará pagamento apenas das subscrições ativas cujo respectivo Termo de Recebimento Definitivo tenha sido emitido.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0040','5.8','5.8. O BNDES realizará pagamento apenas das subscrições ativas cujo respectivo Termo de Recebimento Definitivo tenha sido emitido.').
clause_of('c278_2025_et_0040','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0040','et_ocs_278_2025',paragraphs([40])).
et_provenance_page('c278_2025_et_0040','et_ocs_278_2025',pages([32])).
et_source_paragraph('et_ocs_278_2025',41,'5.9. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_278_2025',41,'5.9').
et_source_location('et_ocs_278_2025',41,pages([32])).
et_specification('et_ocs_278_2025',41,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','5.9. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0041','5.9','5.9. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c278_2025_et_0041','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0041','et_ocs_278_2025',paragraphs([41])).
et_provenance_page('c278_2025_et_0041','et_ocs_278_2025',pages([32])).
et_source_paragraph('et_ocs_278_2025',42,'5.10. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do Contrato.').
et_source_item('et_ocs_278_2025',42,'5.10').
et_source_location('et_ocs_278_2025',42,pages([32])).
et_specification('et_ocs_278_2025',42,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','5.10. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do Contrato.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0042','5.10','5.10. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do Contrato.').
clause_of('c278_2025_et_0042','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0042','et_ocs_278_2025',paragraphs([42])).
et_provenance_page('c278_2025_et_0042','et_ocs_278_2025',pages([32])).
et_source_paragraph('et_ocs_278_2025',43,'5.11. O BNDES não efetuará pagamentos de documentos fiscais que estejam em desacordo com as informações apresentadas pela empresa na Declaração de Informações para Fornecimento – DIF com relação ao tipo de objeto de fornecimento (produto ou serviço), seu(s) valor(es) correspondente(s) e seu(s) respectivo(s) enquadramento(s) na Lei Complementar nº 116/03, se aplicável, incidências tributárias e enquadramentos e retenções tributárias. A DIF deverá ser apresentada no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
et_source_item('et_ocs_278_2025',43,'5.11').
et_source_location('et_ocs_278_2025',43,pages([32])).
et_specification('et_ocs_278_2025',43,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','5.11. O BNDES não efetuará pagamentos de documentos fiscais que estejam em desacordo com as informações apresentadas pela empresa na Declaração de Informações para Fornecimento – DIF com relação ao tipo de objeto de fornecimento (produto ou serviço), seu(s) valor(es) correspondente(s) e seu(s) respectivo(s) enquadramento(s) na Lei Complementar nº 116/03, se aplicável, incidências tributárias e enquadramentos e retenções tributárias. A DIF deverá ser apresentada no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0043','5.11','5.11. O BNDES não efetuará pagamentos de documentos fiscais que estejam em desacordo com as informações apresentadas pela empresa na Declaração de Informações para Fornecimento – DIF com relação ao tipo de objeto de fornecimento (produto ou serviço), seu(s) valor(es) correspondente(s) e seu(s) respectivo(s) enquadramento(s) na Lei Complementar nº 116/03, se aplicável, incidências tributárias e enquadramentos e retenções tributárias. A DIF deverá ser apresentada no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
clause_of('c278_2025_et_0043','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0043','et_ocs_278_2025',paragraphs([43])).
et_provenance_page('c278_2025_et_0043','et_ocs_278_2025',pages([32])).
et_source_paragraph('et_ocs_278_2025',44,'6. SERVIÇO DE SUSBCRIÇÃO COM SUPORTE TÉCNICO').
et_source_item('et_ocs_278_2025',44,'6').
et_source_location('et_ocs_278_2025',44,pages([32])).
et_specification('et_ocs_278_2025',44,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6. SERVIÇO DE SUSBCRIÇÃO COM SUPORTE TÉCNICO').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0044','6','6. SERVIÇO DE SUSBCRIÇÃO COM SUPORTE TÉCNICO').
clause_of('c278_2025_et_0044','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0044','et_ocs_278_2025',paragraphs([44])).
et_provenance_page('c278_2025_et_0044','et_ocs_278_2025',pages([32])).
et_source_paragraph('et_ocs_278_2025',45,'6.1. A subscrição BIG-IP: VE Subscription 10G Best Bundle deve incluir serviço de suporte técnico oficial do fabricante, bem como acesso às bases de conhecimento do produto e deverá iniciar-se a partir de 01/08/2025, ou da data de assinatura do contrato, o que ocorrer por último, devendo ser prestado por um período de 24 (vinte e quatro) meses, podendo ser renovada por períodos sucessivos até no máximo 60 (sessenta) meses.').
et_source_item('et_ocs_278_2025',45,'6.1').
et_source_location('et_ocs_278_2025',45,pages([32])).
et_specification('et_ocs_278_2025',45,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.1. A subscrição BIG-IP: VE Subscription 10G Best Bundle deve incluir serviço de suporte técnico oficial do fabricante, bem como acesso às bases de conhecimento do produto e deverá iniciar-se a partir de 01/08/2025, ou da data de assinatura do contrato, o que ocorrer por último, devendo ser prestado por um período de 24 (vinte e quatro) meses, podendo ser renovada por períodos sucessivos até no máximo 60 (sessenta) meses.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0045','6.1','6.1. A subscrição BIG-IP: VE Subscription 10G Best Bundle deve incluir serviço de suporte técnico oficial do fabricante, bem como acesso às bases de conhecimento do produto e deverá iniciar-se a partir de 01/08/2025, ou da data de assinatura do contrato, o que ocorrer por último, devendo ser prestado por um período de 24 (vinte e quatro) meses, podendo ser renovada por períodos sucessivos até no máximo 60 (sessenta) meses.').
clause_of('c278_2025_et_0045','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0045','et_ocs_278_2025',paragraphs([45])).
et_provenance_page('c278_2025_et_0045','et_ocs_278_2025',pages([32])).
et_source_paragraph('et_ocs_278_2025',46,'6.2. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial do fabricante para download das versões dos softwares inclusos nas subscrições, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento;').
et_source_item('et_ocs_278_2025',46,'6.2').
et_source_location('et_ocs_278_2025',46,pages([32,33])).
et_specification('et_ocs_278_2025',46,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.2. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial do fabricante para download das versões dos softwares inclusos nas subscrições, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0046','6.2','6.2. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial do fabricante para download das versões dos softwares inclusos nas subscrições, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento;').
clause_of('c278_2025_et_0046','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0046','et_ocs_278_2025',paragraphs([46])).
et_provenance_page('c278_2025_et_0046','et_ocs_278_2025',pages([32,33])).
et_source_paragraph('et_ocs_278_2025',47,'6.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana;').
et_source_item('et_ocs_278_2025',47,'6.3').
et_source_location('et_ocs_278_2025',47,pages([33])).
et_specification('et_ocs_278_2025',47,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0047','6.3','6.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana;').
clause_of('c278_2025_et_0047','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0047','et_ocs_278_2025',paragraphs([47])).
et_provenance_page('c278_2025_et_0047','et_ocs_278_2025',pages([33])).
et_source_paragraph('et_ocs_278_2025',48,'6.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
et_source_item('et_ocs_278_2025',48,'6.4').
et_source_location('et_ocs_278_2025',48,pages([33])).
et_specification('et_ocs_278_2025',48,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0048','6.4','6.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
clause_of('c278_2025_et_0048','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0048','et_ocs_278_2025',paragraphs([48])).
et_provenance_page('c278_2025_et_0048','et_ocs_278_2025',pages([33])).
et_source_paragraph('et_ocs_278_2025',49,'6.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
et_source_item('et_ocs_278_2025',49,'6.5').
et_source_location('et_ocs_278_2025',49,pages([33])).
et_specification('et_ocs_278_2025',49,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0049','6.5','6.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
clause_of('c278_2025_et_0049','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0049','et_ocs_278_2025',paragraphs([49])).
et_provenance_page('c278_2025_et_0049','et_ocs_278_2025',pages([33])).
et_source_paragraph('et_ocs_278_2025',50,'6.5.1. Resolução de incidentes e problemas;').
et_source_item('et_ocs_278_2025',50,'6.5.1').
et_source_location('et_ocs_278_2025',50,pages([33])).
et_specification('et_ocs_278_2025',50,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.5.1. Resolução de incidentes e problemas;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0050','6.5.1','6.5.1. Resolução de incidentes e problemas;').
clause_of('c278_2025_et_0050','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0050','et_ocs_278_2025',paragraphs([50])).
et_provenance_page('c278_2025_et_0050','et_ocs_278_2025',pages([33])).
et_source_paragraph('et_ocs_278_2025',51,'6.5.2. Resolução de problemas de desempenho;').
et_source_item('et_ocs_278_2025',51,'6.5.2').
et_source_location('et_ocs_278_2025',51,pages([33])).
et_specification('et_ocs_278_2025',51,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.5.2. Resolução de problemas de desempenho;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0051','6.5.2','6.5.2. Resolução de problemas de desempenho;').
clause_of('c278_2025_et_0051','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0051','et_ocs_278_2025',paragraphs([51])).
et_provenance_page('c278_2025_et_0051','et_ocs_278_2025',pages([33])).
et_source_paragraph('et_ocs_278_2025',52,'6.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades da solução F5 BIG-IP;').
et_source_item('et_ocs_278_2025',52,'6.5.3').
et_source_location('et_ocs_278_2025',52,pages([33])).
et_specification('et_ocs_278_2025',52,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades da solução F5 BIG-IP;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0052','6.5.3','6.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades da solução F5 BIG-IP;').
clause_of('c278_2025_et_0052','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0052','et_ocs_278_2025',paragraphs([52])).
et_provenance_page('c278_2025_et_0052','et_ocs_278_2025',pages([33])).
et_source_paragraph('et_ocs_278_2025',53,'6.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades;').
et_source_item('et_ocs_278_2025',53,'6.5.4').
et_source_location('et_ocs_278_2025',53,pages([33])).
et_specification('et_ocs_278_2025',53,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0053','6.5.4','6.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades;').
clause_of('c278_2025_et_0053','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0053','et_ocs_278_2025',paragraphs([53])).
et_provenance_page('c278_2025_et_0053','et_ocs_278_2025',pages([33])).
et_source_paragraph('et_ocs_278_2025',54,'6.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante;').
et_source_item('et_ocs_278_2025',54,'6.5.5').
et_source_location('et_ocs_278_2025',54,pages([33])).
et_specification('et_ocs_278_2025',54,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0054','6.5.5','6.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante;').
clause_of('c278_2025_et_0054','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0054','et_ocs_278_2025',paragraphs([54])).
et_provenance_page('c278_2025_et_0054','et_ocs_278_2025',pages([33])).
et_source_paragraph('et_ocs_278_2025',55,'6.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches); e').
et_source_item('et_ocs_278_2025',55,'6.5.6').
et_source_location('et_ocs_278_2025',55,pages([33])).
et_specification('et_ocs_278_2025',55,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches); e').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0055','6.5.6','6.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches); e').
clause_of('c278_2025_et_0055','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0055','et_ocs_278_2025',paragraphs([55])).
et_provenance_page('c278_2025_et_0055','et_ocs_278_2025',pages([33])).
et_source_paragraph('et_ocs_278_2025',56,'6.5.7. O atendimento deverá ser prestado em idioma português do Brasil ou inglês.').
et_source_item('et_ocs_278_2025',56,'6.5.7').
et_source_location('et_ocs_278_2025',56,pages([33])).
et_specification('et_ocs_278_2025',56,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.5.7. O atendimento deverá ser prestado em idioma português do Brasil ou inglês.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0056','6.5.7','6.5.7. O atendimento deverá ser prestado em idioma português do Brasil ou inglês.').
clause_of('c278_2025_et_0056','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0056','et_ocs_278_2025',paragraphs([56])).
et_provenance_page('c278_2025_et_0056','et_ocs_278_2025',pages([33])).
et_source_paragraph('et_ocs_278_2025',57,'6.6. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
et_source_item('et_ocs_278_2025',57,'6.6').
et_source_location('et_ocs_278_2025',57,pages([33])).
et_specification('et_ocs_278_2025',57,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.6. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0057','6.6','6.6. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
clause_of('c278_2025_et_0057','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0057','et_ocs_278_2025',paragraphs([57])).
et_provenance_page('c278_2025_et_0057','et_ocs_278_2025',pages([33])).
et_source_paragraph('et_ocs_278_2025',58,'6.7. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
et_source_item('et_ocs_278_2025',58,'6.7').
et_source_location('et_ocs_278_2025',58,pages([33])).
et_specification('et_ocs_278_2025',58,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.7. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0058','6.7','6.7. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
clause_of('c278_2025_et_0058','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0058','et_ocs_278_2025',paragraphs([58])).
et_provenance_page('c278_2025_et_0058','et_ocs_278_2025',pages([33])).
et_source_paragraph('et_ocs_278_2025',59,'6.8. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
et_source_item('et_ocs_278_2025',59,'6.8').
et_source_location('et_ocs_278_2025',59,pages([33])).
et_specification('et_ocs_278_2025',59,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.8. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0059','6.8','6.8. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
clause_of('c278_2025_et_0059','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0059','et_ocs_278_2025',paragraphs([59])).
et_provenance_page('c278_2025_et_0059','et_ocs_278_2025',pages([33])).
et_source_paragraph('et_ocs_278_2025',60,'6.9. Deverão ser fornecidos todos os ajustes em licenças, softwares e opcionais necessários para a manutenção das funcionalidades disponíveis e do correto funcionamento dos virtual appliances, bem como para suas atualizações de versões, conforme permitido dentro do licenciamento vigente.').
et_source_item('et_ocs_278_2025',60,'6.9').
et_source_location('et_ocs_278_2025',60,pages([33])).
et_specification('et_ocs_278_2025',60,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','6.9. Deverão ser fornecidos todos os ajustes em licenças, softwares e opcionais necessários para a manutenção das funcionalidades disponíveis e do correto funcionamento dos virtual appliances, bem como para suas atualizações de versões, conforme permitido dentro do licenciamento vigente.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0060','6.9','6.9. Deverão ser fornecidos todos os ajustes em licenças, softwares e opcionais necessários para a manutenção das funcionalidades disponíveis e do correto funcionamento dos virtual appliances, bem como para suas atualizações de versões, conforme permitido dentro do licenciamento vigente.').
clause_of('c278_2025_et_0060','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0060','et_ocs_278_2025',paragraphs([60])).
et_provenance_page('c278_2025_et_0060','et_ocs_278_2025',pages([33])).
et_source_paragraph('et_ocs_278_2025',61,'7. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_278_2025',61,'7').
et_source_location('et_ocs_278_2025',61,pages([34])).
et_specification('et_ocs_278_2025',61,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0061','7','7. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
clause_of('c278_2025_et_0061','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0061','et_ocs_278_2025',paragraphs([61])).
et_provenance_page('c278_2025_et_0061','et_ocs_278_2025',pages([34])).
et_source_paragraph('et_ocs_278_2025',62,'7.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
et_source_item('et_ocs_278_2025',62,'7.1').
et_source_location('et_ocs_278_2025',62,pages([34])).
et_specification('et_ocs_278_2025',62,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0062','7.1','7.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
clause_of('c278_2025_et_0062','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0062','et_ocs_278_2025',paragraphs([62])).
et_provenance_page('c278_2025_et_0062','et_ocs_278_2025',pages([34])).
et_source_paragraph('et_ocs_278_2025',63,'7.2. Os Níveis de Serviço ora estabelecidos serão exigidos para o cumprimento dos prazos do serviço de suporte técnico.').
et_source_item('et_ocs_278_2025',63,'7.2').
et_source_location('et_ocs_278_2025',63,pages([34])).
et_specification('et_ocs_278_2025',63,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.2. Os Níveis de Serviço ora estabelecidos serão exigidos para o cumprimento dos prazos do serviço de suporte técnico.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0063','7.2','7.2. Os Níveis de Serviço ora estabelecidos serão exigidos para o cumprimento dos prazos do serviço de suporte técnico.').
clause_of('c278_2025_et_0063','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0063','et_ocs_278_2025',paragraphs([63])).
et_provenance_page('c278_2025_et_0063','et_ocs_278_2025',pages([34])).
et_source_paragraph('et_ocs_278_2025',64,'7.3. Os Níveis de Serviço para o serviço de suporte técnico apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado.').
et_source_item('et_ocs_278_2025',64,'7.3').
et_source_location('et_ocs_278_2025',64,pages([34])).
et_specification('et_ocs_278_2025',64,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.3. Os Níveis de Serviço para o serviço de suporte técnico apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0064','7.3','7.3. Os Níveis de Serviço para o serviço de suporte técnico apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado.').
clause_of('c278_2025_et_0064','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0064','et_ocs_278_2025',paragraphs([64])).
et_provenance_page('c278_2025_et_0064','et_ocs_278_2025',pages([34])).
et_source_paragraph('et_ocs_278_2025',65,'7.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas nos virtual appliances que resultem em ALTA indisponibilidade ou degradação de desempenho e resiliência dos serviços no ambiente de produção. Chamados referentes a falhas nos virtual appliances que NÃO resultem em indisponibilidade ou degradação de desempenho e resiliência dos serviços MÉDIA no ambiente de produção, por exemplo, degradação do tempo de resposta da interface de gerenciamento (web, snmp, etc), etc. Chamados referentes a pedidos de informações, implantação de virtual appliances, ajustes e configurações dos virtual appliances não relacionados à indisponibilidade de um dos virtual appliances ou degradação do BAIXA desempenho do ambiente de produção, chamados referentes aos ambientes de testes, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada.').
et_source_item('et_ocs_278_2025',65,'7.4').
et_source_location('et_ocs_278_2025',65,pages([34])).
et_specification('et_ocs_278_2025',65,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas nos virtual appliances que resultem em ALTA indisponibilidade ou degradação de desempenho e resiliência dos serviços no ambiente de produção. Chamados referentes a falhas nos virtual appliances que NÃO resultem em indisponibilidade ou degradação de desempenho e resiliência dos serviços MÉDIA no ambiente de produção, por exemplo, degradação do tempo de resposta da interface de gerenciamento (web, snmp, etc), etc. Chamados referentes a pedidos de informações, implantação de virtual appliances, ajustes e configurações dos virtual appliances não relacionados à indisponibilidade de um dos virtual appliances ou degradação do BAIXA desempenho do ambiente de produção, chamados referentes aos ambientes de testes, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0065','7.4','7.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas nos virtual appliances que resultem em ALTA indisponibilidade ou degradação de desempenho e resiliência dos serviços no ambiente de produção. Chamados referentes a falhas nos virtual appliances que NÃO resultem em indisponibilidade ou degradação de desempenho e resiliência dos serviços MÉDIA no ambiente de produção, por exemplo, degradação do tempo de resposta da interface de gerenciamento (web, snmp, etc), etc. Chamados referentes a pedidos de informações, implantação de virtual appliances, ajustes e configurações dos virtual appliances não relacionados à indisponibilidade de um dos virtual appliances ou degradação do BAIXA desempenho do ambiente de produção, chamados referentes aos ambientes de testes, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada.').
clause_of('c278_2025_et_0065','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0065','et_ocs_278_2025',paragraphs([65])).
et_provenance_page('c278_2025_et_0065','et_ocs_278_2025',pages([34])).
et_source_paragraph('et_ocs_278_2025',66,'7.5. A cada uma das faixas de prioridade 7.4corresponde um tempo de atendimento do chamado realizado pelo BNDES, apresentado na tabela a seguir: Tempo de Atendimento/Resolução do Prioridade Chamado Até 4 (quatro) horas corridas da abertura do ALTA chamado Até 2 (dois) dias corridos da abertura do MÉDIA chamado Até 10 (dez) dias corridos da abertura do BAIXA chamado').
et_source_item('et_ocs_278_2025',66,'7.5').
et_source_location('et_ocs_278_2025',66,pages([34,35])).
et_specification('et_ocs_278_2025',66,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.5. A cada uma das faixas de prioridade 7.4corresponde um tempo de atendimento do chamado realizado pelo BNDES, apresentado na tabela a seguir: Tempo de Atendimento/Resolução do Prioridade Chamado Até 4 (quatro) horas corridas da abertura do ALTA chamado Até 2 (dois) dias corridos da abertura do MÉDIA chamado Até 10 (dez) dias corridos da abertura do BAIXA chamado').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0066','7.5','7.5. A cada uma das faixas de prioridade 7.4corresponde um tempo de atendimento do chamado realizado pelo BNDES, apresentado na tabela a seguir: Tempo de Atendimento/Resolução do Prioridade Chamado Até 4 (quatro) horas corridas da abertura do ALTA chamado Até 2 (dois) dias corridos da abertura do MÉDIA chamado Até 10 (dez) dias corridos da abertura do BAIXA chamado').
clause_of('c278_2025_et_0066','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0066','et_ocs_278_2025',paragraphs([66])).
et_provenance_page('c278_2025_et_0066','et_ocs_278_2025',pages([34,35])).
et_source_paragraph('et_ocs_278_2025',67,'7.6. A coluna “Tempo de Atendimento do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade.').
et_source_item('et_ocs_278_2025',67,'7.6').
et_source_location('et_ocs_278_2025',67,pages([35])).
et_specification('et_ocs_278_2025',67,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.6. A coluna “Tempo de Atendimento do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0067','7.6','7.6. A coluna “Tempo de Atendimento do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade.').
clause_of('c278_2025_et_0067','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0067','et_ocs_278_2025',paragraphs([67])).
et_provenance_page('c278_2025_et_0067','et_ocs_278_2025',pages([35])).
et_source_paragraph('et_ocs_278_2025',68,'7.7. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 7.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
et_source_item('et_ocs_278_2025',68,'7.7').
et_source_location('et_ocs_278_2025',68,pages([35])).
et_specification('et_ocs_278_2025',68,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.7. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 7.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0068','7.7','7.7. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 7.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
clause_of('c278_2025_et_0068','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0068','et_ocs_278_2025',paragraphs([68])).
et_provenance_page('c278_2025_et_0068','et_ocs_278_2025',pages([35])).
et_source_paragraph('et_ocs_278_2025',69,'7.7.1. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_278_2025',69,'7.7.1').
et_source_location('et_ocs_278_2025',69,pages([35])).
et_specification('et_ocs_278_2025',69,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.7.1. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0069','7.7.1','7.7.1. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c278_2025_et_0069','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0069','et_ocs_278_2025',paragraphs([69])).
et_provenance_page('c278_2025_et_0069','et_ocs_278_2025',pages([35])).
et_source_paragraph('et_ocs_278_2025',70,'7.7.2. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_278_2025',70,'7.7.2').
et_source_location('et_ocs_278_2025',70,pages([35])).
et_specification('et_ocs_278_2025',70,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.7.2. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0070','7.7.2','7.7.2. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c278_2025_et_0070','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0070','et_ocs_278_2025',paragraphs([70])).
et_provenance_page('c278_2025_et_0070','et_ocs_278_2025',pages([35])).
et_source_paragraph('et_ocs_278_2025',71,'7.7.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_278_2025',71,'7.7.3').
et_source_location('et_ocs_278_2025',71,pages([35])).
et_specification('et_ocs_278_2025',71,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.7.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0071','7.7.3','7.7.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c278_2025_et_0071','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0071','et_ocs_278_2025',paragraphs([71])).
et_provenance_page('c278_2025_et_0071','et_ocs_278_2025',pages([35])).
et_source_paragraph('et_ocs_278_2025',72,'7.7.4. Caso o chamado seja escalado, pela CONTRATADA, para o Fabricante do produto, ainda dentro do nível de serviço estabelecido pelo BNDES conforme a prioridade, a contagem do tempo de atendimento poderá ser suspensa até que o Fabricante do produto apresente a solução, desde que esta, comprovadamente, seja um bug ou outra solução que dependa exclusivamente do Fabricante do produto. O tempo de atendimento voltará a correr assim que o Fabricante disponibilizar a solução, cabendo à CONTRATADA implantá-la, ou nos períodos durante o decorrer do chamado quando o Fabricante solicitar mais informações para a CONTRATADA.').
et_source_item('et_ocs_278_2025',72,'7.7.4').
et_source_location('et_ocs_278_2025',72,pages([35])).
et_specification('et_ocs_278_2025',72,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.7.4. Caso o chamado seja escalado, pela CONTRATADA, para o Fabricante do produto, ainda dentro do nível de serviço estabelecido pelo BNDES conforme a prioridade, a contagem do tempo de atendimento poderá ser suspensa até que o Fabricante do produto apresente a solução, desde que esta, comprovadamente, seja um bug ou outra solução que dependa exclusivamente do Fabricante do produto. O tempo de atendimento voltará a correr assim que o Fabricante disponibilizar a solução, cabendo à CONTRATADA implantá-la, ou nos períodos durante o decorrer do chamado quando o Fabricante solicitar mais informações para a CONTRATADA.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0072','7.7.4','7.7.4. Caso o chamado seja escalado, pela CONTRATADA, para o Fabricante do produto, ainda dentro do nível de serviço estabelecido pelo BNDES conforme a prioridade, a contagem do tempo de atendimento poderá ser suspensa até que o Fabricante do produto apresente a solução, desde que esta, comprovadamente, seja um bug ou outra solução que dependa exclusivamente do Fabricante do produto. O tempo de atendimento voltará a correr assim que o Fabricante disponibilizar a solução, cabendo à CONTRATADA implantá-la, ou nos períodos durante o decorrer do chamado quando o Fabricante solicitar mais informações para a CONTRATADA.').
clause_of('c278_2025_et_0072','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0072','et_ocs_278_2025',paragraphs([72])).
et_provenance_page('c278_2025_et_0072','et_ocs_278_2025',pages([35])).
et_source_paragraph('et_ocs_278_2025',73,'7.8. Na hipótese do não atendimento dos prazos estabelecidos no subitem 0 destas Especificações Técnicas, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos aos Termos de Recebimento descritos no item 32, podendo alcançar até 20% do valor da fatura: Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 0,5% (meio por cento) do pagamento referente ALTA ao valor da fatura em apuração por hora corrida de atraso ou fração proporcional. Redução de 0,5% (meio por cento) do pagamento referente MÉDIA ao valor da fatura em apuração por dia corrido de atraso ou fração proporcional. Redução de 0,1% (um décimo por cento) do pagamento BAIXA referente ao valor da fatura em apuração por dia corrido de atraso ou fração proporcional.').
et_source_item('et_ocs_278_2025',73,'7.8').
et_source_location('et_ocs_278_2025',73,pages([35,36])).
et_specification('et_ocs_278_2025',73,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.8. Na hipótese do não atendimento dos prazos estabelecidos no subitem 0 destas Especificações Técnicas, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos aos Termos de Recebimento descritos no item 32, podendo alcançar até 20% do valor da fatura: Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 0,5% (meio por cento) do pagamento referente ALTA ao valor da fatura em apuração por hora corrida de atraso ou fração proporcional. Redução de 0,5% (meio por cento) do pagamento referente MÉDIA ao valor da fatura em apuração por dia corrido de atraso ou fração proporcional. Redução de 0,1% (um décimo por cento) do pagamento BAIXA referente ao valor da fatura em apuração por dia corrido de atraso ou fração proporcional.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0073','7.8','7.8. Na hipótese do não atendimento dos prazos estabelecidos no subitem 0 destas Especificações Técnicas, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos aos Termos de Recebimento descritos no item 32, podendo alcançar até 20% do valor da fatura: Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 0,5% (meio por cento) do pagamento referente ALTA ao valor da fatura em apuração por hora corrida de atraso ou fração proporcional. Redução de 0,5% (meio por cento) do pagamento referente MÉDIA ao valor da fatura em apuração por dia corrido de atraso ou fração proporcional. Redução de 0,1% (um décimo por cento) do pagamento BAIXA referente ao valor da fatura em apuração por dia corrido de atraso ou fração proporcional.').
clause_of('c278_2025_et_0073','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0073','et_ocs_278_2025',paragraphs([73])).
et_provenance_page('c278_2025_et_0073','et_ocs_278_2025',pages([35,36])).
et_source_paragraph('et_ocs_278_2025',74,'7.9. Chamados de suporte técnico que tenham seu prazo descumprido para além da virada do período de apuração terão seu ajuste de pagamento calculado e descontado para o período vencido, sendo o chamado mantido aberto e calculando um novo ajuste de pagamento para o período de apuração iniciado, até seu fechamento.').
et_source_item('et_ocs_278_2025',74,'7.9').
et_source_location('et_ocs_278_2025',74,pages([36])).
et_specification('et_ocs_278_2025',74,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.9. Chamados de suporte técnico que tenham seu prazo descumprido para além da virada do período de apuração terão seu ajuste de pagamento calculado e descontado para o período vencido, sendo o chamado mantido aberto e calculando um novo ajuste de pagamento para o período de apuração iniciado, até seu fechamento.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0074','7.9','7.9. Chamados de suporte técnico que tenham seu prazo descumprido para além da virada do período de apuração terão seu ajuste de pagamento calculado e descontado para o período vencido, sendo o chamado mantido aberto e calculando um novo ajuste de pagamento para o período de apuração iniciado, até seu fechamento.').
clause_of('c278_2025_et_0074','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0074','et_ocs_278_2025',paragraphs([74])).
et_provenance_page('c278_2025_et_0074','et_ocs_278_2025',pages([36])).
et_source_paragraph('et_ocs_278_2025',75,'7.10. O somatório dos percentuais de desconto relacionados ao serviço está limitado a 20% do valor da fatura/nota fiscal em que os descontos serão aplicados. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 8.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_item('et_ocs_278_2025',75,'7.10').
et_source_location('et_ocs_278_2025',75,pages([36])).
et_specification('et_ocs_278_2025',75,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.10. O somatório dos percentuais de desconto relacionados ao serviço está limitado a 20% do valor da fatura/nota fiscal em que os descontos serão aplicados. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 8.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0075','7.10','7.10. O somatório dos percentuais de desconto relacionados ao serviço está limitado a 20% do valor da fatura/nota fiscal em que os descontos serão aplicados. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 8.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
clause_of('c278_2025_et_0075','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0075','et_ocs_278_2025',paragraphs([75])).
et_provenance_page('c278_2025_et_0075','et_ocs_278_2025',pages([36])).
et_source_paragraph('et_ocs_278_2025',76,'7.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_item('et_ocs_278_2025',76,'7.10.1').
et_source_location('et_ocs_278_2025',76,pages([36])).
et_specification('et_ocs_278_2025',76,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0076','7.10.1','7.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
clause_of('c278_2025_et_0076','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0076','et_ocs_278_2025',paragraphs([76])).
et_provenance_page('c278_2025_et_0076','et_ocs_278_2025',pages([36])).
et_source_paragraph('et_ocs_278_2025',77,'7.10.2. A CONTRATADA tenha superado o desconto máximo de 20% (vinte por cento) estabelecido no caput, sem apresentar um plano de ação, solicitado e aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
et_source_item('et_ocs_278_2025',77,'7.10.2').
et_source_location('et_ocs_278_2025',77,pages([36])).
et_specification('et_ocs_278_2025',77,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.10.2. A CONTRATADA tenha superado o desconto máximo de 20% (vinte por cento) estabelecido no caput, sem apresentar um plano de ação, solicitado e aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0077','7.10.2','7.10.2. A CONTRATADA tenha superado o desconto máximo de 20% (vinte por cento) estabelecido no caput, sem apresentar um plano de ação, solicitado e aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
clause_of('c278_2025_et_0077','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0077','et_ocs_278_2025',paragraphs([77])).
et_provenance_page('c278_2025_et_0077','et_ocs_278_2025',pages([36])).
et_source_paragraph('et_ocs_278_2025',78,'7.11. O pagamento dos ajustes ou da multa estabelecida poderá ser efetuado na fatura que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último período de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro.').
et_source_item('et_ocs_278_2025',78,'7.11').
et_source_location('et_ocs_278_2025',78,pages([36])).
et_specification('et_ocs_278_2025',78,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','7.11. O pagamento dos ajustes ou da multa estabelecida poderá ser efetuado na fatura que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último período de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0078','7.11','7.11. O pagamento dos ajustes ou da multa estabelecida poderá ser efetuado na fatura que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último período de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro.').
clause_of('c278_2025_et_0078','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0078','et_ocs_278_2025',paragraphs([78])).
et_provenance_page('c278_2025_et_0078','et_ocs_278_2025',pages([36])).
et_source_paragraph('et_ocs_278_2025',79,'8. PENALIDADES').
et_source_item('et_ocs_278_2025',79,'8').
et_source_location('et_ocs_278_2025',79,pages([37])).
et_specification('et_ocs_278_2025',79,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','8. PENALIDADES').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0079','8','8. PENALIDADES').
clause_of('c278_2025_et_0079','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0079','et_ocs_278_2025',paragraphs([79])).
et_provenance_page('c278_2025_et_0079','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',80,'8.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_278_2025',80,'8.1').
et_source_location('et_ocs_278_2025',80,pages([37])).
et_specification('et_ocs_278_2025',80,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','8.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0080','8.1','8.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c278_2025_et_0080','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0080','et_ocs_278_2025',paragraphs([80])).
et_provenance_page('c278_2025_et_0080','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',81,'8.1.1. Advertência;').
et_source_item('et_ocs_278_2025',81,'8.1.1').
et_source_location('et_ocs_278_2025',81,pages([37])).
et_specification('et_ocs_278_2025',81,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','8.1.1. Advertência;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0081','8.1.1','8.1.1. Advertência;').
clause_of('c278_2025_et_0081','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0081','et_ocs_278_2025',paragraphs([81])).
et_provenance_page('c278_2025_et_0081','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',82,'8.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
et_source_item('et_ocs_278_2025',82,'8.1.2').
et_source_location('et_ocs_278_2025',82,pages([37])).
et_specification('et_ocs_278_2025',82,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','8.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0082','8.1.2','8.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
clause_of('c278_2025_et_0082','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0082','et_ocs_278_2025',paragraphs([82])).
et_provenance_page('c278_2025_et_0082','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',83,'8.1.3. Multa de até 10% (dez por cento) sobre o valor global do CONTRATO, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_source_item('et_ocs_278_2025',83,'8.1.3').
et_source_location('et_ocs_278_2025',83,pages([37])).
et_specification('et_ocs_278_2025',83,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','8.1.3. Multa de até 10% (dez por cento) sobre o valor global do CONTRATO, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0083','8.1.3','8.1.3. Multa de até 10% (dez por cento) sobre o valor global do CONTRATO, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
clause_of('c278_2025_et_0083','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0083','et_ocs_278_2025',paragraphs([83])).
et_provenance_page('c278_2025_et_0083','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',84,'8.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_source_item('et_ocs_278_2025',84,'8.1.4').
et_source_location('et_ocs_278_2025',84,pages([37])).
et_specification('et_ocs_278_2025',84,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','8.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0084','8.1.4','8.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c278_2025_et_0084','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0084','et_ocs_278_2025',paragraphs([84])).
et_provenance_page('c278_2025_et_0084','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',85,'8.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_item('et_ocs_278_2025',85,'8.2').
et_source_location('et_ocs_278_2025',85,pages([37])).
et_specification('et_ocs_278_2025',85,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','8.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0085','8.2','8.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of('c278_2025_et_0085','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0085','et_ocs_278_2025',paragraphs([85])).
et_provenance_page('c278_2025_et_0085','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',86,'8.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_source_item('et_ocs_278_2025',86,'8.3').
et_source_location('et_ocs_278_2025',86,pages([37])).
et_specification('et_ocs_278_2025',86,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','8.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0086','8.3','8.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
clause_of('c278_2025_et_0086','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0086','et_ocs_278_2025',paragraphs([86])).
et_provenance_page('c278_2025_et_0086','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',87,'8.4. O somatório de todas as penalidades aplicadas em razão do item 8.1 acima estará limitado a 30% (trinta por cento) do valor global do contrato durante toda a vigência contratual.').
et_source_item('et_ocs_278_2025',87,'8.4').
et_source_location('et_ocs_278_2025',87,pages([37])).
et_specification('et_ocs_278_2025',87,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','8.4. O somatório de todas as penalidades aplicadas em razão do item 8.1 acima estará limitado a 30% (trinta por cento) do valor global do contrato durante toda a vigência contratual.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0087','8.4','8.4. O somatório de todas as penalidades aplicadas em razão do item 8.1 acima estará limitado a 30% (trinta por cento) do valor global do contrato durante toda a vigência contratual.').
clause_of('c278_2025_et_0087','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0087','et_ocs_278_2025',paragraphs([87])).
et_provenance_page('c278_2025_et_0087','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',88,'8.5. A aplicação das sanções previstas não impede a rescisão unilateral do contrato pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_item('et_ocs_278_2025',88,'8.5').
et_source_location('et_ocs_278_2025',88,pages([37])).
et_specification('et_ocs_278_2025',88,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','8.5. A aplicação das sanções previstas não impede a rescisão unilateral do contrato pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0088','8.5','8.5. A aplicação das sanções previstas não impede a rescisão unilateral do contrato pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
clause_of('c278_2025_et_0088','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0088','et_ocs_278_2025',paragraphs([88])).
et_provenance_page('c278_2025_et_0088','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',89,'9. REQUISITOS DA PROPOSTA').
et_source_item('et_ocs_278_2025',89,'9').
et_source_location('et_ocs_278_2025',89,pages([37])).
et_specification('et_ocs_278_2025',89,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','9. REQUISITOS DA PROPOSTA').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0089','9','9. REQUISITOS DA PROPOSTA').
clause_of('c278_2025_et_0089','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0089','et_ocs_278_2025',paragraphs([89])).
et_provenance_page('c278_2025_et_0089','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',90,'9.1. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
et_source_item('et_ocs_278_2025',90,'9.1').
et_source_location('et_ocs_278_2025',90,pages([37])).
et_specification('et_ocs_278_2025',90,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','9.1. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0090','9.1','9.1. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
clause_of('c278_2025_et_0090','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0090','et_ocs_278_2025',paragraphs([90])).
et_provenance_page('c278_2025_et_0090','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',91,'9.1.1. Planilha de preços, conforme modelo de planilha disponibilizada em arquivo digital no formato Excel;').
et_source_item('et_ocs_278_2025',91,'9.1.1').
et_source_location('et_ocs_278_2025',91,pages([37])).
et_specification('et_ocs_278_2025',91,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','9.1.1. Planilha de preços, conforme modelo de planilha disponibilizada em arquivo digital no formato Excel;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0091','9.1.1','9.1.1. Planilha de preços, conforme modelo de planilha disponibilizada em arquivo digital no formato Excel;').
clause_of('c278_2025_et_0091','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0091','et_ocs_278_2025',paragraphs([91])).
et_provenance_page('c278_2025_et_0091','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',92,'9.1.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital.').
et_source_item('et_ocs_278_2025',92,'9.1.2').
et_source_location('et_ocs_278_2025',92,pages([37])).
et_specification('et_ocs_278_2025',92,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','9.1.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0092','9.1.2','9.1.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital.').
clause_of('c278_2025_et_0092','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0092','et_ocs_278_2025',paragraphs([92])).
et_provenance_page('c278_2025_et_0092','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',93,'9.1.3. Declaração de que as subscrições de licenças e de serviços de suporte técnico serão contratadas pela LICITANTE junto ao fabricante da solução para toda a vigência do serviço de suporte técnico especificado, conforme modelo definido no Edital.').
et_source_item('et_ocs_278_2025',93,'9.1.3').
et_source_location('et_ocs_278_2025',93,pages([37])).
et_specification('et_ocs_278_2025',93,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','9.1.3. Declaração de que as subscrições de licenças e de serviços de suporte técnico serão contratadas pela LICITANTE junto ao fabricante da solução para toda a vigência do serviço de suporte técnico especificado, conforme modelo definido no Edital.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0093','9.1.3','9.1.3. Declaração de que as subscrições de licenças e de serviços de suporte técnico serão contratadas pela LICITANTE junto ao fabricante da solução para toda a vigência do serviço de suporte técnico especificado, conforme modelo definido no Edital.').
clause_of('c278_2025_et_0093','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0093','et_ocs_278_2025',paragraphs([93])).
et_provenance_page('c278_2025_et_0093','et_ocs_278_2025',pages([37])).
et_source_paragraph('et_ocs_278_2025',94,'9.1.4. Declaração baseada no Acórdão nº 2.569/2018 do Plenário do TCU, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa;').
et_source_item('et_ocs_278_2025',94,'9.1.4').
et_source_location('et_ocs_278_2025',94,pages([38])).
et_specification('et_ocs_278_2025',94,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','9.1.4. Declaração baseada no Acórdão nº 2.569/2018 do Plenário do TCU, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0094','9.1.4','9.1.4. Declaração baseada no Acórdão nº 2.569/2018 do Plenário do TCU, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa;').
clause_of('c278_2025_et_0094','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0094','et_ocs_278_2025',paragraphs([94])).
et_provenance_page('c278_2025_et_0094','et_ocs_278_2025',pages([38])).
et_source_paragraph('et_ocs_278_2025',95,'9.2. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_278_2025',95,'9.2').
et_source_location('et_ocs_278_2025',95,pages([38])).
et_specification('et_ocs_278_2025',95,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','9.2. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0095','9.2','9.2. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c278_2025_et_0095','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0095','et_ocs_278_2025',paragraphs([95])).
et_provenance_page('c278_2025_et_0095','et_ocs_278_2025',pages([38])).
et_source_paragraph('et_ocs_278_2025',96,'9.3. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura da proposta.').
et_source_item('et_ocs_278_2025',96,'9.3').
et_source_location('et_ocs_278_2025',96,pages([38])).
et_specification('et_ocs_278_2025',96,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','9.3. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura da proposta.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0096','9.3','9.3. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura da proposta.').
clause_of('c278_2025_et_0096','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0096','et_ocs_278_2025',paragraphs([96])).
et_provenance_page('c278_2025_et_0096','et_ocs_278_2025',pages([38])).
et_source_paragraph('et_ocs_278_2025',97,'9.4. O valor global da proposta comercial corresponderá ao somatório dos preços globais das subscrições de licenças e serviço de suporte técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_source_item('et_ocs_278_2025',97,'9.4').
et_source_location('et_ocs_278_2025',97,pages([38])).
et_specification('et_ocs_278_2025',97,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','9.4. O valor global da proposta comercial corresponderá ao somatório dos preços globais das subscrições de licenças e serviço de suporte técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0097','9.4','9.4. O valor global da proposta comercial corresponderá ao somatório dos preços globais das subscrições de licenças e serviço de suporte técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
clause_of('c278_2025_et_0097','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0097','et_ocs_278_2025',paragraphs([97])).
et_provenance_page('c278_2025_et_0097','et_ocs_278_2025',pages([38])).
et_source_paragraph('et_ocs_278_2025',98,'9.5. Os LICITANTES deverão apresentar Planilha de Preços, observando o modelo disponibilizado junto com o edital, contendo valores unitários mensais e totais.').
et_source_item('et_ocs_278_2025',98,'9.5').
et_source_location('et_ocs_278_2025',98,pages([38])).
et_specification('et_ocs_278_2025',98,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','9.5. Os LICITANTES deverão apresentar Planilha de Preços, observando o modelo disponibilizado junto com o edital, contendo valores unitários mensais e totais.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0098','9.5','9.5. Os LICITANTES deverão apresentar Planilha de Preços, observando o modelo disponibilizado junto com o edital, contendo valores unitários mensais e totais.').
clause_of('c278_2025_et_0098','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0098','et_ocs_278_2025',paragraphs([98])).
et_provenance_page('c278_2025_et_0098','et_ocs_278_2025',pages([38])).
et_source_paragraph('et_ocs_278_2025',99,'9.5.1. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_source_item('et_ocs_278_2025',99,'9.5.1').
et_source_location('et_ocs_278_2025',99,pages([38])).
et_specification('et_ocs_278_2025',99,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','9.5.1. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0099','9.5.1','9.5.1. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
clause_of('c278_2025_et_0099','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0099','et_ocs_278_2025',paragraphs([99])).
et_provenance_page('c278_2025_et_0099','et_ocs_278_2025',pages([38])).
et_source_paragraph('et_ocs_278_2025',100,'9.5.2. As descrições constantes no modelo de planilha de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_source_item('et_ocs_278_2025',100,'9.5.2').
et_source_location('et_ocs_278_2025',100,pages([38])).
et_specification('et_ocs_278_2025',100,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','9.5.2. As descrições constantes no modelo de planilha de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0100','9.5.2','9.5.2. As descrições constantes no modelo de planilha de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
clause_of('c278_2025_et_0100','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0100','et_ocs_278_2025',paragraphs([100])).
et_provenance_page('c278_2025_et_0100','et_ocs_278_2025',pages([38])).
et_source_paragraph('et_ocs_278_2025',101,'9.6. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
et_source_item('et_ocs_278_2025',101,'9.6').
et_source_location('et_ocs_278_2025',101,pages([38])).
et_specification('et_ocs_278_2025',101,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','9.6. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0101','9.6','9.6. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
clause_of('c278_2025_et_0101','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0101','et_ocs_278_2025',paragraphs([101])).
et_provenance_page('c278_2025_et_0101','et_ocs_278_2025',pages([38])).
et_source_paragraph('et_ocs_278_2025',102,'9.7. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta e de eventuais documentos a ela anexados.').
et_source_item('et_ocs_278_2025',102,'9.7').
et_source_location('et_ocs_278_2025',102,pages([38])).
et_specification('et_ocs_278_2025',102,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','9.7. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta e de eventuais documentos a ela anexados.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0102','9.7','9.7. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta e de eventuais documentos a ela anexados.').
clause_of('c278_2025_et_0102','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0102','et_ocs_278_2025',paragraphs([102])).
et_provenance_page('c278_2025_et_0102','et_ocs_278_2025',pages([38])).
et_source_paragraph('et_ocs_278_2025',103,'10. REQUISITOS PARA HABILITAÇÃO').
et_source_item('et_ocs_278_2025',103,'10').
et_source_location('et_ocs_278_2025',103,pages([38])).
et_specification('et_ocs_278_2025',103,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10. REQUISITOS PARA HABILITAÇÃO').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0103','10','10. REQUISITOS PARA HABILITAÇÃO').
clause_of('c278_2025_et_0103','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0103','et_ocs_278_2025',paragraphs([103])).
et_provenance_page('c278_2025_et_0103','et_ocs_278_2025',pages([38])).
et_source_paragraph('et_ocs_278_2025',104,'10.1. O LICITANTE que ofertar a melhor proposta deverá apresentar Atestado(s) de Capacidade Técnica fornecido(s) por pessoa jurídica de direito público ou privado, que comprove(m) que o referido LICITANTE executou ou executa, sem ressalvas quanto à qualidade, serviços pertinentes e compatíveis em características técnicas com o objeto do Edital.').
et_source_item('et_ocs_278_2025',104,'10.1').
et_source_location('et_ocs_278_2025',104,pages([38])).
et_specification('et_ocs_278_2025',104,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.1. O LICITANTE que ofertar a melhor proposta deverá apresentar Atestado(s) de Capacidade Técnica fornecido(s) por pessoa jurídica de direito público ou privado, que comprove(m) que o referido LICITANTE executou ou executa, sem ressalvas quanto à qualidade, serviços pertinentes e compatíveis em características técnicas com o objeto do Edital.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0104','10.1','10.1. O LICITANTE que ofertar a melhor proposta deverá apresentar Atestado(s) de Capacidade Técnica fornecido(s) por pessoa jurídica de direito público ou privado, que comprove(m) que o referido LICITANTE executou ou executa, sem ressalvas quanto à qualidade, serviços pertinentes e compatíveis em características técnicas com o objeto do Edital.').
clause_of('c278_2025_et_0104','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0104','et_ocs_278_2025',paragraphs([104])).
et_provenance_page('c278_2025_et_0104','et_ocs_278_2025',pages([38])).
et_source_paragraph('et_ocs_278_2025',105,'10.2. Para fins de aferição de pertinência e compatibilidade, o(s) atestado(s) apresentado(s) deverá(ão) mencionar:').
et_source_item('et_ocs_278_2025',105,'10.2').
et_source_location('et_ocs_278_2025',105,pages([39])).
et_specification('et_ocs_278_2025',105,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.2. Para fins de aferição de pertinência e compatibilidade, o(s) atestado(s) apresentado(s) deverá(ão) mencionar:').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0105','10.2','10.2. Para fins de aferição de pertinência e compatibilidade, o(s) atestado(s) apresentado(s) deverá(ão) mencionar:').
clause_of('c278_2025_et_0105','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0105','et_ocs_278_2025',paragraphs([105])).
et_provenance_page('c278_2025_et_0105','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',106,'10.2.1. Serviço de manutenção e suporte técnico para ambiente com, no mínimo, uma solução F5 BIG-IP instalado em cluster;').
et_source_item('et_ocs_278_2025',106,'10.2.1').
et_source_location('et_ocs_278_2025',106,pages([39])).
et_specification('et_ocs_278_2025',106,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.2.1. Serviço de manutenção e suporte técnico para ambiente com, no mínimo, uma solução F5 BIG-IP instalado em cluster;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0106','10.2.1','10.2.1. Serviço de manutenção e suporte técnico para ambiente com, no mínimo, uma solução F5 BIG-IP instalado em cluster;').
clause_of('c278_2025_et_0106','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0106','et_ocs_278_2025',paragraphs([106])).
et_provenance_page('c278_2025_et_0106','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',107,'10.2.2. No mínimo, com utilização dos módulos de APM/VPN SSL, LTM e GTM, os quais são módulos utilizados pela solução atual, para manter as funcionalidades utilizadas funcionando: Balanceamento de canais de comunicação com Internet e servidores internos; Acesso remoto via VPN SSL e Firewall de aplicação/WAF (Web Application Firewall).; e').
et_source_item('et_ocs_278_2025',107,'10.2.2').
et_source_location('et_ocs_278_2025',107,pages([39])).
et_specification('et_ocs_278_2025',107,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.2.2. No mínimo, com utilização dos módulos de APM/VPN SSL, LTM e GTM, os quais são módulos utilizados pela solução atual, para manter as funcionalidades utilizadas funcionando: Balanceamento de canais de comunicação com Internet e servidores internos; Acesso remoto via VPN SSL e Firewall de aplicação/WAF (Web Application Firewall).; e').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0107','10.2.2','10.2.2. No mínimo, com utilização dos módulos de APM/VPN SSL, LTM e GTM, os quais são módulos utilizados pela solução atual, para manter as funcionalidades utilizadas funcionando: Balanceamento de canais de comunicação com Internet e servidores internos; Acesso remoto via VPN SSL e Firewall de aplicação/WAF (Web Application Firewall).; e').
clause_of('c278_2025_et_0107','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0107','et_ocs_278_2025',paragraphs([107])).
et_provenance_page('c278_2025_et_0107','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',108,'10.2.3. Período mínimo de 1 (um) ano de serviço.').
et_source_item('et_ocs_278_2025',108,'10.2.3').
et_source_location('et_ocs_278_2025',108,pages([39])).
et_specification('et_ocs_278_2025',108,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.2.3. Período mínimo de 1 (um) ano de serviço.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0108','10.2.3','10.2.3. Período mínimo de 1 (um) ano de serviço.').
clause_of('c278_2025_et_0108','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0108','et_ocs_278_2025',paragraphs([108])).
et_provenance_page('c278_2025_et_0108','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',109,'10.3. Em nenhum caso será aceito o somatório de atestados para o mesmo tipo de serviço de manutenção e suporte técnico na forma do item 10.2.').
et_source_item('et_ocs_278_2025',109,'10.3').
et_source_location('et_ocs_278_2025',109,pages([39])).
et_specification('et_ocs_278_2025',109,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.3. Em nenhum caso será aceito o somatório de atestados para o mesmo tipo de serviço de manutenção e suporte técnico na forma do item 10.2.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0109','10.3','10.3. Em nenhum caso será aceito o somatório de atestados para o mesmo tipo de serviço de manutenção e suporte técnico na forma do item 10.2.').
clause_of('c278_2025_et_0109','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0109','et_ocs_278_2025',paragraphs([109])).
et_provenance_page('c278_2025_et_0109','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',110,'10.4. Cada atestado deverá conter as seguintes informações mínimas:').
et_source_item('et_ocs_278_2025',110,'10.4').
et_source_location('et_ocs_278_2025',110,pages([39])).
et_specification('et_ocs_278_2025',110,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.4. Cada atestado deverá conter as seguintes informações mínimas:').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0110','10.4','10.4. Cada atestado deverá conter as seguintes informações mínimas:').
clause_of('c278_2025_et_0110','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0110','et_ocs_278_2025',paragraphs([110])).
et_provenance_page('c278_2025_et_0110','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',111,'10.4.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
et_source_item('et_ocs_278_2025',111,'10.4.1').
et_source_location('et_ocs_278_2025',111,pages([39])).
et_specification('et_ocs_278_2025',111,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.4.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0111','10.4.1','10.4.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
clause_of('c278_2025_et_0111','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0111','et_ocs_278_2025',paragraphs([111])).
et_provenance_page('c278_2025_et_0111','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',112,'10.4.2. Nome, cargo/função, endereço, telefone e e-mail do representante da sociedade atestante que vier a assinar o atestado;').
et_source_item('et_ocs_278_2025',112,'10.4.2').
et_source_location('et_ocs_278_2025',112,pages([39])).
et_specification('et_ocs_278_2025',112,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.4.2. Nome, cargo/função, endereço, telefone e e-mail do representante da sociedade atestante que vier a assinar o atestado;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0112','10.4.2','10.4.2. Nome, cargo/função, endereço, telefone e e-mail do representante da sociedade atestante que vier a assinar o atestado;').
clause_of('c278_2025_et_0112','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0112','et_ocs_278_2025',paragraphs([112])).
et_provenance_page('c278_2025_et_0112','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',113,'10.4.3. O período de execução do serviço;').
et_source_item('et_ocs_278_2025',113,'10.4.3').
et_source_location('et_ocs_278_2025',113,pages([39])).
et_specification('et_ocs_278_2025',113,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.4.3. O período de execução do serviço;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0113','10.4.3','10.4.3. O período de execução do serviço;').
clause_of('c278_2025_et_0113','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0113','et_ocs_278_2025',paragraphs([113])).
et_provenance_page('c278_2025_et_0113','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',114,'10.4.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
et_source_item('et_ocs_278_2025',114,'10.4.4').
et_source_location('et_ocs_278_2025',114,pages([39])).
et_specification('et_ocs_278_2025',114,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.4.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0114','10.4.4','10.4.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
clause_of('c278_2025_et_0114','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0114','et_ocs_278_2025',paragraphs([114])).
et_provenance_page('c278_2025_et_0114','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',115,'10.4.5. Data da emissão do atestado; e').
et_source_item('et_ocs_278_2025',115,'10.4.5').
et_source_location('et_ocs_278_2025',115,pages([39])).
et_specification('et_ocs_278_2025',115,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.4.5. Data da emissão do atestado; e').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0115','10.4.5','10.4.5. Data da emissão do atestado; e').
clause_of('c278_2025_et_0115','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0115','et_ocs_278_2025',paragraphs([115])).
et_provenance_page('c278_2025_et_0115','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',116,'10.4.6. Assinatura do representante da sociedade atestante.').
et_source_item('et_ocs_278_2025',116,'10.4.6').
et_source_location('et_ocs_278_2025',116,pages([39])).
et_specification('et_ocs_278_2025',116,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.4.6. Assinatura do representante da sociedade atestante.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0116','10.4.6','10.4.6. Assinatura do representante da sociedade atestante.').
clause_of('c278_2025_et_0116','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0116','et_ocs_278_2025',paragraphs([116])).
et_provenance_page('c278_2025_et_0116','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',117,'10.5. Cada atestado deve corresponder a um período de prestação do serviço não inferior a 1 (um) ano.').
et_source_item('et_ocs_278_2025',117,'10.5').
et_source_location('et_ocs_278_2025',117,pages([39])).
et_specification('et_ocs_278_2025',117,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.5. Cada atestado deve corresponder a um período de prestação do serviço não inferior a 1 (um) ano.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0117','10.5','10.5. Cada atestado deve corresponder a um período de prestação do serviço não inferior a 1 (um) ano.').
clause_of('c278_2025_et_0117','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0117','et_ocs_278_2025',paragraphs([117])).
et_provenance_page('c278_2025_et_0117','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',118,'10.6. Poderá ser realizada diligência perante o atestante, visando obter esclarecimentos sobre o serviço prestado e/ou verificar a veracidade das informações prestadas.').
et_source_item('et_ocs_278_2025',118,'10.6').
et_source_location('et_ocs_278_2025',118,pages([39])).
et_specification('et_ocs_278_2025',118,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.6. Poderá ser realizada diligência perante o atestante, visando obter esclarecimentos sobre o serviço prestado e/ou verificar a veracidade das informações prestadas.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0118','10.6','10.6. Poderá ser realizada diligência perante o atestante, visando obter esclarecimentos sobre o serviço prestado e/ou verificar a veracidade das informações prestadas.').
clause_of('c278_2025_et_0118','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0118','et_ocs_278_2025',paragraphs([118])).
et_provenance_page('c278_2025_et_0118','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',119,'10.7. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor anual da contratação.').
et_source_item('et_ocs_278_2025',119,'10.7').
et_source_location('et_ocs_278_2025',119,pages([39])).
et_specification('et_ocs_278_2025',119,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','10.7. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor anual da contratação.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0119','10.7','10.7. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor anual da contratação.').
clause_of('c278_2025_et_0119','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0119','et_ocs_278_2025',paragraphs([119])).
et_provenance_page('c278_2025_et_0119','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',120,'11. GARANTIA CONTRATUAL').
et_source_item('et_ocs_278_2025',120,'11').
et_source_location('et_ocs_278_2025',120,pages([39])).
et_specification('et_ocs_278_2025',120,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','11. GARANTIA CONTRATUAL').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0120','11','11. GARANTIA CONTRATUAL').
clause_of('c278_2025_et_0120','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0120','et_ocs_278_2025',paragraphs([120])).
et_provenance_page('c278_2025_et_0120','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',121,'11.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
et_source_item('et_ocs_278_2025',121,'11.1').
et_source_location('et_ocs_278_2025',121,pages([39])).
et_specification('et_ocs_278_2025',121,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','11.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0121','11.1','11.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
clause_of('c278_2025_et_0121','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0121','et_ocs_278_2025',paragraphs([121])).
et_provenance_page('c278_2025_et_0121','et_ocs_278_2025',pages([39])).
et_source_paragraph('et_ocs_278_2025',122,'12. VIGÊNCIA CONTRATUAL').
et_source_item('et_ocs_278_2025',122,'12').
et_source_location('et_ocs_278_2025',122,pages([40])).
et_specification('et_ocs_278_2025',122,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','12. VIGÊNCIA CONTRATUAL').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0122','12','12. VIGÊNCIA CONTRATUAL').
clause_of('c278_2025_et_0122','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0122','et_ocs_278_2025',paragraphs([122])).
et_provenance_page('c278_2025_et_0122','et_ocs_278_2025',pages([40])).
et_source_paragraph('et_ocs_278_2025',123,'12.1. Conforme autorizado no art. 71 da Lei nº 13.303/2016, a vigência do contrato se iniciará em 01/08/2025, ou na data de assinatura do contrato, o que ocorrer por último, e terá duração de 24 (vinte e quatro) meses, podendo ser prorrogado até o limite de 60 (sessenta) meses.').
et_source_item('et_ocs_278_2025',123,'12.1').
et_source_location('et_ocs_278_2025',123,pages([40])).
et_specification('et_ocs_278_2025',123,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','12.1. Conforme autorizado no art. 71 da Lei nº 13.303/2016, a vigência do contrato se iniciará em 01/08/2025, ou na data de assinatura do contrato, o que ocorrer por último, e terá duração de 24 (vinte e quatro) meses, podendo ser prorrogado até o limite de 60 (sessenta) meses.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0123','12.1','12.1. Conforme autorizado no art. 71 da Lei nº 13.303/2016, a vigência do contrato se iniciará em 01/08/2025, ou na data de assinatura do contrato, o que ocorrer por último, e terá duração de 24 (vinte e quatro) meses, podendo ser prorrogado até o limite de 60 (sessenta) meses.').
clause_of('c278_2025_et_0123','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0123','et_ocs_278_2025',paragraphs([123])).
et_provenance_page('c278_2025_et_0123','et_ocs_278_2025',pages([40])).
et_source_paragraph('et_ocs_278_2025',124,'13. REAJUSTE').
et_source_item('et_ocs_278_2025',124,'13').
et_source_location('et_ocs_278_2025',124,pages([40])).
et_specification('et_ocs_278_2025',124,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','13. REAJUSTE').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0124','13','13. REAJUSTE').
clause_of('c278_2025_et_0124','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0124','et_ocs_278_2025',paragraphs([124])).
et_provenance_page('c278_2025_et_0124','et_ocs_278_2025',pages([40])).
et_source_paragraph('et_ocs_278_2025',125,'13.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_source_item('et_ocs_278_2025',125,'13.1').
et_source_location('et_ocs_278_2025',125,pages([40])).
et_specification('et_ocs_278_2025',125,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','13.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0125','13.1','13.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
clause_of('c278_2025_et_0125','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0125','et_ocs_278_2025',paragraphs([125])).
et_provenance_page('c278_2025_et_0125','et_ocs_278_2025',pages([40])).
et_source_paragraph('et_ocs_278_2025',126,'14. DECLARAÇÃO DE INFORMAÇÕES PARA FORNECIMENTO (DIF) E TERMO DE CONFIDENCIALIDADE').
et_source_item('et_ocs_278_2025',126,'14').
et_source_location('et_ocs_278_2025',126,pages([40])).
et_specification('et_ocs_278_2025',126,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','14. DECLARAÇÃO DE INFORMAÇÕES PARA FORNECIMENTO (DIF) E TERMO DE CONFIDENCIALIDADE').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0126','14','14. DECLARAÇÃO DE INFORMAÇÕES PARA FORNECIMENTO (DIF) E TERMO DE CONFIDENCIALIDADE').
clause_of('c278_2025_et_0126','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0126','et_ocs_278_2025',paragraphs([126])).
et_provenance_page('c278_2025_et_0126','et_ocs_278_2025',pages([40])).
et_source_paragraph('et_ocs_278_2025',127,'14.1. A CONTRATADA, por ocasião da formalização do contrato, deverá apresentar o Termo de Confidencialidade e a Declaração de Informações para Fornecimento – DIF, sob pena de aplicação de penalidades nos termos do contrato, conforme as instruções abaixo:').
et_source_item('et_ocs_278_2025',127,'14.1').
et_source_location('et_ocs_278_2025',127,pages([40])).
et_specification('et_ocs_278_2025',127,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','14.1. A CONTRATADA, por ocasião da formalização do contrato, deverá apresentar o Termo de Confidencialidade e a Declaração de Informações para Fornecimento – DIF, sob pena de aplicação de penalidades nos termos do contrato, conforme as instruções abaixo:').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0127','14.1','14.1. A CONTRATADA, por ocasião da formalização do contrato, deverá apresentar o Termo de Confidencialidade e a Declaração de Informações para Fornecimento – DIF, sob pena de aplicação de penalidades nos termos do contrato, conforme as instruções abaixo:').
clause_of('c278_2025_et_0127','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0127','et_ocs_278_2025',paragraphs([127])).
et_provenance_page('c278_2025_et_0127','et_ocs_278_2025',pages([40])).
et_source_paragraph('et_ocs_278_2025',128,'14.1.1. Termo de Confidencialidade – Modelo A (Representante Legal), assinado pelo representante(s) legal(is) da Contratada, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
et_source_item('et_ocs_278_2025',128,'14.1.1').
et_source_location('et_ocs_278_2025',128,pages([40])).
et_specification('et_ocs_278_2025',128,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','14.1.1. Termo de Confidencialidade – Modelo A (Representante Legal), assinado pelo representante(s) legal(is) da Contratada, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0128','14.1.1','14.1.1. Termo de Confidencialidade – Modelo A (Representante Legal), assinado pelo representante(s) legal(is) da Contratada, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
clause_of('c278_2025_et_0128','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0128','et_ocs_278_2025',paragraphs([128])).
et_provenance_page('c278_2025_et_0128','et_ocs_278_2025',pages([40])).
et_source_paragraph('et_ocs_278_2025',129,'14.1.2. Declaração de Informações para Fornecimento – DIF, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. Só após a validação do Banco, o documento final deve ser assinado pelo representante da empresa. ATENÇÃO: Em caso de contratos que envolvam mais de um fornecedor, deverá ser preenchida uma DIF para cada um.').
et_source_item('et_ocs_278_2025',129,'14.1.2').
et_source_location('et_ocs_278_2025',129,pages([40])).
et_specification('et_ocs_278_2025',129,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','14.1.2. Declaração de Informações para Fornecimento – DIF, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. Só após a validação do Banco, o documento final deve ser assinado pelo representante da empresa. ATENÇÃO: Em caso de contratos que envolvam mais de um fornecedor, deverá ser preenchida uma DIF para cada um.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0129','14.1.2','14.1.2. Declaração de Informações para Fornecimento – DIF, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. Só após a validação do Banco, o documento final deve ser assinado pelo representante da empresa. ATENÇÃO: Em caso de contratos que envolvam mais de um fornecedor, deverá ser preenchida uma DIF para cada um.').
clause_of('c278_2025_et_0129','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0129','et_ocs_278_2025',paragraphs([129])).
et_provenance_page('c278_2025_et_0129','et_ocs_278_2025',pages([40])).
et_source_paragraph('et_ocs_278_2025',130,'15. OBRIGAÇÕES DA CONTRATADA').
et_source_item('et_ocs_278_2025',130,'15').
et_source_location('et_ocs_278_2025',130,pages([40])).
et_specification('et_ocs_278_2025',130,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15. OBRIGAÇÕES DA CONTRATADA').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0130','15','15. OBRIGAÇÕES DA CONTRATADA').
clause_of('c278_2025_et_0130','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0130','et_ocs_278_2025',paragraphs([130])).
et_provenance_page('c278_2025_et_0130','et_ocs_278_2025',pages([40])).
et_source_paragraph('et_ocs_278_2025',131,'15.1. Além das demais obrigações estipuladas no contrato ou estabelecidas em lei, constituem, ainda, obrigações da CONTRATADA:').
et_source_item('et_ocs_278_2025',131,'15.1').
et_source_location('et_ocs_278_2025',131,pages([40])).
et_specification('et_ocs_278_2025',131,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1. Além das demais obrigações estipuladas no contrato ou estabelecidas em lei, constituem, ainda, obrigações da CONTRATADA:').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0131','15.1','15.1. Além das demais obrigações estipuladas no contrato ou estabelecidas em lei, constituem, ainda, obrigações da CONTRATADA:').
clause_of('c278_2025_et_0131','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0131','et_ocs_278_2025',paragraphs([131])).
et_provenance_page('c278_2025_et_0131','et_ocs_278_2025',pages([40])).
et_source_paragraph('et_ocs_278_2025',132,'15.1.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4);').
et_source_item('et_ocs_278_2025',132,'15.1.1').
et_source_location('et_ocs_278_2025',132,pages([40])).
et_specification('et_ocs_278_2025',132,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4);').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0132','15.1.1','15.1.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4);').
clause_of('c278_2025_et_0132','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0132','et_ocs_278_2025',paragraphs([132])).
et_provenance_page('c278_2025_et_0132','et_ocs_278_2025',pages([40])).
et_source_paragraph('et_ocs_278_2025',133,'15.1.2. Manter, durante toda a vigência do contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4);').
et_source_item('et_ocs_278_2025',133,'15.1.2').
et_source_location('et_ocs_278_2025',133,pages([41])).
et_specification('et_ocs_278_2025',133,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1.2. Manter, durante toda a vigência do contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4);').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0133','15.1.2','15.1.2. Manter, durante toda a vigência do contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4);').
clause_of('c278_2025_et_0133','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0133','et_ocs_278_2025',paragraphs([133])).
et_provenance_page('c278_2025_et_0133','et_ocs_278_2025',pages([41])).
et_source_paragraph('et_ocs_278_2025',134,'15.1.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4)').
et_source_item('et_ocs_278_2025',134,'15.1.3').
et_source_location('et_ocs_278_2025',134,pages([41])).
et_specification('et_ocs_278_2025',134,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4)').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0134','15.1.3','15.1.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4)').
clause_of('c278_2025_et_0134','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0134','et_ocs_278_2025',paragraphs([134])).
et_provenance_page('c278_2025_et_0134','et_ocs_278_2025',pages([41])).
et_source_paragraph('et_ocs_278_2025',135,'15.1.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_source_item('et_ocs_278_2025',135,'15.1.4').
et_source_location('et_ocs_278_2025',135,pages([41])).
et_specification('et_ocs_278_2025',135,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0135','15.1.4','15.1.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c278_2025_et_0135','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0135','et_ocs_278_2025',paragraphs([135])).
et_provenance_page('c278_2025_et_0135','et_ocs_278_2025',pages([41])).
et_source_paragraph('et_ocs_278_2025',136,'15.1.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_278_2025',136,'15.1.5').
et_source_location('et_ocs_278_2025',136,pages([41])).
et_specification('et_ocs_278_2025',136,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0136','15.1.5','15.1.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c278_2025_et_0136','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0136','et_ocs_278_2025',paragraphs([136])).
et_provenance_page('c278_2025_et_0136','et_ocs_278_2025',pages([41])).
et_source_paragraph('et_ocs_278_2025',137,'15.1.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
et_source_item('et_ocs_278_2025',137,'15.1.6').
et_source_location('et_ocs_278_2025',137,pages([41])).
et_specification('et_ocs_278_2025',137,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0137','15.1.6','15.1.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
clause_of('c278_2025_et_0137','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0137','et_ocs_278_2025',paragraphs([137])).
et_provenance_page('c278_2025_et_0137','et_ocs_278_2025',pages([41])).
et_source_paragraph('et_ocs_278_2025',138,'15.1.7. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_source_item('et_ocs_278_2025',138,'15.1.7').
et_source_location('et_ocs_278_2025',138,pages([41])).
et_specification('et_ocs_278_2025',138,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1.7. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0138','15.1.7','15.1.7. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c278_2025_et_0138','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0138','et_ocs_278_2025',paragraphs([138])).
et_provenance_page('c278_2025_et_0138','et_ocs_278_2025',pages([41])).
et_source_paragraph('et_ocs_278_2025',139,'15.1.8. Devolver, impreterivelmente, ao término do contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido;').
et_source_item('et_ocs_278_2025',139,'15.1.8').
et_source_location('et_ocs_278_2025',139,pages([41])).
et_specification('et_ocs_278_2025',139,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1.8. Devolver, impreterivelmente, ao término do contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0139','15.1.8','15.1.8. Devolver, impreterivelmente, ao término do contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido;').
clause_of('c278_2025_et_0139','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0139','et_ocs_278_2025',paragraphs([139])).
et_provenance_page('c278_2025_et_0139','et_ocs_278_2025',pages([41])).
et_source_paragraph('et_ocs_278_2025',140,'15.1.9. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4);').
et_source_item('et_ocs_278_2025',140,'15.1.9').
et_source_location('et_ocs_278_2025',140,pages([41])).
et_specification('et_ocs_278_2025',140,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1.9. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4);').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0140','15.1.9','15.1.9. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4);').
clause_of('c278_2025_et_0140','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0140','et_ocs_278_2025',paragraphs([140])).
et_provenance_page('c278_2025_et_0140','et_ocs_278_2025',pages([41])).
et_source_paragraph('et_ocs_278_2025',141,'15.1.10. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
et_source_item('et_ocs_278_2025',141,'15.1.10').
et_source_location('et_ocs_278_2025',141,pages([41])).
et_specification('et_ocs_278_2025',141,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1.10. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0141','15.1.10','15.1.10. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
clause_of('c278_2025_et_0141','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0141','et_ocs_278_2025',paragraphs([141])).
et_provenance_page('c278_2025_et_0141','et_ocs_278_2025',pages([41])).
et_source_paragraph('et_ocs_278_2025',142,'15.1.11. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017;').
et_source_item('et_ocs_278_2025',142,'15.1.11').
et_source_location('et_ocs_278_2025',142,pages([41])).
et_specification('et_ocs_278_2025',142,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1.11. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0142','15.1.11','15.1.11. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017;').
clause_of('c278_2025_et_0142','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0142','et_ocs_278_2025',paragraphs([142])).
et_provenance_page('c278_2025_et_0142','et_ocs_278_2025',pages([41])).
et_source_paragraph('et_ocs_278_2025',143,'15.1.12. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_item('et_ocs_278_2025',143,'15.1.12').
et_source_location('et_ocs_278_2025',143,pages([42])).
et_specification('et_ocs_278_2025',143,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1.12. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0143','15.1.12','15.1.12. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c278_2025_et_0143','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0143','et_ocs_278_2025',paragraphs([143])).
et_provenance_page('c278_2025_et_0143','et_ocs_278_2025',pages([42])).
et_source_paragraph('et_ocs_278_2025',144,'15.1.13. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_source_item('et_ocs_278_2025',144,'15.1.13').
et_source_location('et_ocs_278_2025',144,pages([42])).
et_specification('et_ocs_278_2025',144,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1.13. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0144','15.1.13','15.1.13. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of('c278_2025_et_0144','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0144','et_ocs_278_2025',paragraphs([144])).
et_provenance_page('c278_2025_et_0144','et_ocs_278_2025',pages([42])).
et_source_paragraph('et_ocs_278_2025',145,'15.1.14. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
et_source_item('et_ocs_278_2025',145,'15.1.14').
et_source_location('et_ocs_278_2025',145,pages([42])).
et_specification('et_ocs_278_2025',145,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','15.1.14. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0145','15.1.14','15.1.14. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
clause_of('c278_2025_et_0145','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0145','et_ocs_278_2025',paragraphs([145])).
et_provenance_page('c278_2025_et_0145','et_ocs_278_2025',pages([42])).
et_source_paragraph('et_ocs_278_2025',146,'16. VALOR ESTIMADO DA CONTRATAÇÃO').
et_source_item('et_ocs_278_2025',146,'16').
et_source_location('et_ocs_278_2025',146,pages([42])).
et_specification('et_ocs_278_2025',146,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','16. VALOR ESTIMADO DA CONTRATAÇÃO').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0146','16','16. VALOR ESTIMADO DA CONTRATAÇÃO').
clause_of('c278_2025_et_0146','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0146','et_ocs_278_2025',paragraphs([146])).
et_provenance_page('c278_2025_et_0146','et_ocs_278_2025',pages([42])).
et_source_paragraph('et_ocs_278_2025',147,'16.1. O valor estimado da licitação foi obtido com base em pesquisa de contratos e cotações, sendo veiculado aqui para permitir que os LICITANTES tenham referência mais precisa para a adequada formulação de suas propostas e observem os seguintes preços unitários máximos: Planilha de Formação de Preços Contratação de Licença Perpétua e Suporte Técnico para Laboratório Código Prazo Valor Valor Descrição Qtd (Part Number) Meses Unitário Total F5-BIG-VE-LAB-V18 F5 BIG-IP Virtual Edition Lab License (v12.1.x - v18.x) Perpetual 1 R$ 1.841,89 R$ 1.841,89 F5-SVC-BIG-PRE-SW218 F5 BIG-IP Service Premium Category SW218 1 2 anos R$ 321,85 R$ 643,69 Total Parcial (Laboratório) R$ 2.485,58 Contratação de Subscrição de Licenças e Suporte Técnico Código Prazo Valor Valor Descrição Qtd (Part Number) Meses Unitário Total F5-BT-10G-BUNDLE F5 BIG-IP Virtual Edition Subscription Best Bundle 10 Gbps 2 R$ 46.810,69 R$ 2.246.913,12 F5-ADD-2KVPN-PRM-SUB F5 BIG-IP Virtual Edition Add-on License for Access Policy Manager 2 R$ 7.282,58 R$ 349.563,84 Total Parcial (Valor Mensal e Total do Suporte Técnico) R$ 2.596.476,96 Total Final (Valor Global Máximo da Proposta) R$ 2.598.962,54').
et_source_item('et_ocs_278_2025',147,'16.1').
et_source_location('et_ocs_278_2025',147,pages([42])).
et_specification('et_ocs_278_2025',147,'f5_big_ip_virtual_appliances_subscriptions_support','documented_item','16.1. O valor estimado da licitação foi obtido com base em pesquisa de contratos e cotações, sendo veiculado aqui para permitir que os LICITANTES tenham referência mais precisa para a adequada formulação de suas propostas e observem os seguintes preços unitários máximos: Planilha de Formação de Preços Contratação de Licença Perpétua e Suporte Técnico para Laboratório Código Prazo Valor Valor Descrição Qtd (Part Number) Meses Unitário Total F5-BIG-VE-LAB-V18 F5 BIG-IP Virtual Edition Lab License (v12.1.x - v18.x) Perpetual 1 R$ 1.841,89 R$ 1.841,89 F5-SVC-BIG-PRE-SW218 F5 BIG-IP Service Premium Category SW218 1 2 anos R$ 321,85 R$ 643,69 Total Parcial (Laboratório) R$ 2.485,58 Contratação de Subscrição de Licenças e Suporte Técnico Código Prazo Valor Valor Descrição Qtd (Part Number) Meses Unitário Total F5-BT-10G-BUNDLE F5 BIG-IP Virtual Edition Subscription Best Bundle 10 Gbps 2 R$ 46.810,69 R$ 2.246.913,12 F5-ADD-2KVPN-PRM-SUB F5 BIG-IP Virtual Edition Add-on License for Access Policy Manager 2 R$ 7.282,58 R$ 349.563,84 Total Parcial (Valor Mensal e Total do Suporte Técnico) R$ 2.596.476,96 Total Final (Valor Global Máximo da Proposta) R$ 2.598.962,54').
contract_clause('contrato_ocs_278_2025','c278_2025_et_0147','16.1','16.1. O valor estimado da licitação foi obtido com base em pesquisa de contratos e cotações, sendo veiculado aqui para permitir que os LICITANTES tenham referência mais precisa para a adequada formulação de suas propostas e observem os seguintes preços unitários máximos: Planilha de Formação de Preços Contratação de Licença Perpétua e Suporte Técnico para Laboratório Código Prazo Valor Valor Descrição Qtd (Part Number) Meses Unitário Total F5-BIG-VE-LAB-V18 F5 BIG-IP Virtual Edition Lab License (v12.1.x - v18.x) Perpetual 1 R$ 1.841,89 R$ 1.841,89 F5-SVC-BIG-PRE-SW218 F5 BIG-IP Service Premium Category SW218 1 2 anos R$ 321,85 R$ 643,69 Total Parcial (Laboratório) R$ 2.485,58 Contratação de Subscrição de Licenças e Suporte Técnico Código Prazo Valor Valor Descrição Qtd (Part Number) Meses Unitário Total F5-BT-10G-BUNDLE F5 BIG-IP Virtual Edition Subscription Best Bundle 10 Gbps 2 R$ 46.810,69 R$ 2.246.913,12 F5-ADD-2KVPN-PRM-SUB F5 BIG-IP Virtual Edition Add-on License for Access Policy Manager 2 R$ 7.282,58 R$ 349.563,84 Total Parcial (Valor Mensal e Total do Suporte Técnico) R$ 2.596.476,96 Total Final (Valor Global Máximo da Proposta) R$ 2.598.962,54').
clause_of('c278_2025_et_0147','contrato_ocs_278_2025').
et_provenance('c278_2025_et_0147','et_ocs_278_2025',paragraphs([147])).
et_provenance_page('c278_2025_et_0147','et_ocs_278_2025',pages([42])).
et_document_link('et_ocs_278_2025','contrato_ocs_278_2025','c278_2025_main_0010').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de subscrição de licenças e serviços de suporte técnico e atualização de versões para o software BIG-IP, do fabricante F5 Networks, modelo virtual appliance, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 21/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c278_2025_norm_0001','contrato_ocs_278_2025').
contract_provenance('c278_2025_norm_0001','doc_ocs_278_2025',paragraphs([4])).
contract_provenance_page('c278_2025_norm_0001','doc_ocs_278_2025',pages([1,2])).
document_unit_parent('c278_2025_norm_0001','c278_2025_main_0004').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
contract_legal_relation('c278_2025_norm_0001','duty_to_act','c278_2025_provider','perform_contracted_service','none','general').
contract_action_target('c278_2025_norm_0001','perform_contracted_service','contracted_scope').
legal_relation_instance('c278_2025_norm_0001','duty_to_act','c278_2025_provider','perform_contracted_service').
instance_of('c278_2025_lm_0001','duty_to_act').
instance_of('c278_2025_lm_0001','hsp_burden_or_lack').
legal_moment_source('c278_2025_lm_0001','c278_2025_norm_0001').
legal_moment_bearer('c278_2025_lm_0001','c278_2025_provider').
legal_moment_action('c278_2025_lm_0001','perform_contracted_service').
legal_moment_condition('c278_2025_lm_0001','none').
legal_moment_part_of_agreement('c278_2025_lm_0001','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0002','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.980.000,00 (um milhão, novecentos e oitenta mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c278_2025_norm_0002','contrato_ocs_278_2025').
contract_provenance('c278_2025_norm_0002','doc_ocs_278_2025',paragraphs([14])).
contract_provenance_page('c278_2025_norm_0002','doc_ocs_278_2025',pages([3])).
document_unit_parent('c278_2025_norm_0002','c278_2025_main_0014').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c278_2025_norm_0002','duty_to_act','c278_2025_customer','pay_contract_price','according_to_contract_payment_conditions','general').
contract_action_target('c278_2025_norm_0002','pay_contract_price','contract_price').
instance_of('c278_2025_lm_0002','duty_to_act').
instance_of('c278_2025_lm_0002','sc_burden_or_lack').
legal_moment_source('c278_2025_lm_0002','c278_2025_norm_0002').
legal_moment_bearer('c278_2025_lm_0002','c278_2025_customer').
legal_moment_action('c278_2025_lm_0002','pay_contract_price').
legal_moment_condition('c278_2025_lm_0002','according_to_contract_payment_conditions').
legal_moment_part_of_agreement('c278_2025_lm_0002','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0003','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c278_2025_norm_0003','contrato_ocs_278_2025').
contract_provenance('c278_2025_norm_0003','doc_ocs_278_2025',paragraphs([11])).
contract_provenance_page('c278_2025_norm_0003','doc_ocs_278_2025',pages([3])).
document_unit_parent('c278_2025_norm_0003','c278_2025_main_0011').
action_type('meet_contract_service_levels').
action_label('meet_contract_service_levels','meet contract service levels').
contract_legal_relation('c278_2025_norm_0003','duty_to_act','c278_2025_provider','meet_contract_service_levels','none','general').
contract_action_target('c278_2025_norm_0003','meet_contract_service_levels','contracted_service_levels').
legal_relation_instance('c278_2025_norm_0003','duty_to_act','c278_2025_provider','meet_contract_service_levels').
instance_of('c278_2025_lm_0003','duty_to_act').
instance_of('c278_2025_lm_0003','hsp_burden_or_lack').
legal_moment_source('c278_2025_lm_0003','c278_2025_norm_0003').
legal_moment_bearer('c278_2025_lm_0003','c278_2025_provider').
legal_moment_action('c278_2025_lm_0003','meet_contract_service_levels').
legal_moment_condition('c278_2025_lm_0003','none').
legal_moment_part_of_agreement('c278_2025_lm_0003','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0004','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c278_2025_norm_0004','contrato_ocs_278_2025').
contract_provenance('c278_2025_norm_0004','doc_ocs_278_2025',paragraphs([137])).
contract_provenance_page('c278_2025_norm_0004','doc_ocs_278_2025',pages([17])).
document_unit_parent('c278_2025_norm_0004','c278_2025_main_0137').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
contract_legal_relation('c278_2025_norm_0004','duty_to_act','c278_2025_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c278_2025_norm_0004','comply_with_signed_confidentiality_term','representative_confidentiality_term').
legal_relation_instance('c278_2025_norm_0004','duty_to_act','c278_2025_provider','comply_with_signed_confidentiality_term').
instance_of('c278_2025_lm_0004','duty_to_act').
instance_of('c278_2025_lm_0004','hsp_burden_or_lack').
legal_moment_source('c278_2025_lm_0004','c278_2025_norm_0004').
legal_moment_bearer('c278_2025_lm_0004','c278_2025_provider').
legal_moment_action('c278_2025_lm_0004','comply_with_signed_confidentiality_term').
legal_moment_condition('c278_2025_lm_0004','none').
legal_moment_part_of_agreement('c278_2025_lm_0004','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0005','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c278_2025_norm_0005','contrato_ocs_278_2025').
contract_provenance('c278_2025_norm_0005','doc_ocs_278_2025',paragraphs([148])).
contract_provenance_page('c278_2025_norm_0005','doc_ocs_278_2025',pages([21])).
document_unit_parent('c278_2025_norm_0005','c278_2025_main_0148').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c278_2025_norm_0005','right_to_action','c278_2025_customer','audit_contract_execution','none','general').
contract_action_target('c278_2025_norm_0005','audit_contract_execution','contract_execution').
legal_relation_instance('c278_2025_norm_0005','right_to_action','c278_2025_customer','audit_contract_execution').
instance_of('c278_2025_lm_0005','right_to_action').
instance_of('c278_2025_lm_0005','sc_entitlement').
legal_moment_source('c278_2025_lm_0005','c278_2025_norm_0005').
legal_moment_bearer('c278_2025_lm_0005','c278_2025_customer').
legal_moment_action('c278_2025_lm_0005','audit_contract_execution').
legal_moment_condition('c278_2025_lm_0005','none').
legal_moment_part_of_agreement('c278_2025_lm_0005','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0006','1.1','1.1. Contratação de novo licenciamento por subscrição de licenças e serviços de suporte técnico e atualização de versões para o software BIG-IP, do fabricante F5 Networks, modelo virtual appliance, pelo período de 24 (vinte e quatro) meses, com previsão de prorrogações sucessivas até o limite de 60 meses, de acordo com os requisitos dessas Especificações Técnicas.').
clause_of('c278_2025_norm_0006','contrato_ocs_278_2025').
et_provenance('c278_2025_norm_0006','et_ocs_278_2025',paragraphs([3])).
et_provenance_page('c278_2025_norm_0006','et_ocs_278_2025',pages([28])).
document_unit_parent('c278_2025_norm_0006','c278_2025_et_0003').
action_type('provide_virtual_appliance_subscriptions_and_support').
action_label('provide_virtual_appliance_subscriptions_and_support','provide virtual appliance subscriptions and support').
et_legal_relation('c278_2025_norm_0006','duty_to_act','c278_2025_provider','provide_virtual_appliance_subscriptions_and_support','none','general').
et_action_target('c278_2025_norm_0006','provide_virtual_appliance_subscriptions_and_support','customer_big_ip_virtual_appliances').
et_clause_scope('c278_2025_norm_0006','general').
legal_relation_instance('c278_2025_norm_0006','duty_to_act','c278_2025_provider','provide_virtual_appliance_subscriptions_and_support').
instance_of('c278_2025_lm_0006','duty_to_act').
instance_of('c278_2025_lm_0006','hsp_burden_or_lack').
legal_moment_source('c278_2025_lm_0006','c278_2025_norm_0006').
legal_moment_bearer('c278_2025_lm_0006','c278_2025_provider').
legal_moment_action('c278_2025_lm_0006','provide_virtual_appliance_subscriptions_and_support').
legal_moment_condition('c278_2025_lm_0006','none').
legal_moment_part_of_agreement('c278_2025_lm_0006','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0007','6.2','6.2. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial do fabricante para download das versões dos softwares inclusos nas subscrições, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento;').
clause_of('c278_2025_norm_0007','contrato_ocs_278_2025').
et_provenance('c278_2025_norm_0007','et_ocs_278_2025',paragraphs([46])).
et_provenance_page('c278_2025_norm_0007','et_ocs_278_2025',pages([32,33])).
document_unit_parent('c278_2025_norm_0007','c278_2025_et_0046').
action_type('provide_customer_download_portal_access').
action_label('provide_customer_download_portal_access','provide customer download portal access').
et_legal_relation('c278_2025_norm_0007','duty_to_act','c278_2025_provider','provide_customer_download_portal_access','none','general').
et_action_target('c278_2025_norm_0007','provide_customer_download_portal_access','customer_big_ip_virtual_appliances').
et_clause_scope('c278_2025_norm_0007','general').
legal_relation_instance('c278_2025_norm_0007','duty_to_act','c278_2025_provider','provide_customer_download_portal_access').
instance_of('c278_2025_lm_0007','duty_to_act').
instance_of('c278_2025_lm_0007','hsp_burden_or_lack').
legal_moment_source('c278_2025_lm_0007','c278_2025_norm_0007').
legal_moment_bearer('c278_2025_lm_0007','c278_2025_provider').
legal_moment_action('c278_2025_lm_0007','provide_customer_download_portal_access').
legal_moment_condition('c278_2025_lm_0007','none').
legal_moment_part_of_agreement('c278_2025_lm_0007','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0008','6.3 / 6.4','6.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana; 6.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
clause_of('c278_2025_norm_0008','contrato_ocs_278_2025').
et_provenance('c278_2025_norm_0008','et_ocs_278_2025',paragraphs([47,48])).
et_provenance_page('c278_2025_norm_0008','et_ocs_278_2025',pages([33])).
document_unit_parent('c278_2025_norm_0008','c278_2025_et_0047').
action_type('provide_technical_support_24x7').
action_label('provide_technical_support_24x7','provide technical support 24x7').
et_legal_relation('c278_2025_norm_0008','duty_to_act','c278_2025_provider','provide_technical_support_24x7','none','general').
et_action_target('c278_2025_norm_0008','provide_technical_support_24x7','customer_big_ip_virtual_appliances').
et_clause_scope('c278_2025_norm_0008','general').
legal_relation_instance('c278_2025_norm_0008','duty_to_act','c278_2025_provider','provide_technical_support_24x7').
instance_of('c278_2025_lm_0008','duty_to_act').
instance_of('c278_2025_lm_0008','hsp_burden_or_lack').
legal_moment_source('c278_2025_lm_0008','c278_2025_norm_0008').
legal_moment_bearer('c278_2025_lm_0008','c278_2025_provider').
legal_moment_action('c278_2025_lm_0008','provide_technical_support_24x7').
legal_moment_condition('c278_2025_lm_0008','none').
legal_moment_part_of_agreement('c278_2025_lm_0008','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0009','6.5.1','6.5.1. Resolução de incidentes e problemas;').
clause_of('c278_2025_norm_0009','contrato_ocs_278_2025').
et_provenance('c278_2025_norm_0009','et_ocs_278_2025',paragraphs([50])).
et_provenance_page('c278_2025_norm_0009','et_ocs_278_2025',pages([33])).
document_unit_parent('c278_2025_norm_0009','c278_2025_et_0050').
action_type('resolve_incidents_and_problems').
action_label('resolve_incidents_and_problems','resolve incidents and problems').
et_legal_relation('c278_2025_norm_0009','duty_to_act','c278_2025_provider','resolve_incidents_and_problems','none','general').
et_action_target('c278_2025_norm_0009','resolve_incidents_and_problems','customer_big_ip_virtual_appliances').
et_clause_scope('c278_2025_norm_0009','general').
legal_relation_instance('c278_2025_norm_0009','duty_to_act','c278_2025_provider','resolve_incidents_and_problems').
instance_of('c278_2025_lm_0009','duty_to_act').
instance_of('c278_2025_lm_0009','hsp_burden_or_lack').
legal_moment_source('c278_2025_lm_0009','c278_2025_norm_0009').
legal_moment_bearer('c278_2025_lm_0009','c278_2025_provider').
legal_moment_action('c278_2025_lm_0009','resolve_incidents_and_problems').
legal_moment_condition('c278_2025_lm_0009','none').
legal_moment_part_of_agreement('c278_2025_lm_0009','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0010','6.5.3','6.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades da solução F5 BIG-IP;').
clause_of('c278_2025_norm_0010','contrato_ocs_278_2025').
et_provenance('c278_2025_norm_0010','et_ocs_278_2025',paragraphs([52])).
et_provenance_page('c278_2025_norm_0010','et_ocs_278_2025',pages([33])).
document_unit_parent('c278_2025_norm_0010','c278_2025_et_0052').
action_type('resolve_problems_limiting_or_preventing_operation').
action_label('resolve_problems_limiting_or_preventing_operation','resolve problems limiting or preventing operation').
et_legal_relation('c278_2025_norm_0010','duty_to_act','c278_2025_provider','resolve_problems_limiting_or_preventing_operation','if_operational_problem','general').
et_action_target('c278_2025_norm_0010','resolve_problems_limiting_or_preventing_operation','customer_big_ip_virtual_appliances').
et_clause_scope('c278_2025_norm_0010','general').
instance_of('c278_2025_lm_0010','duty_to_act').
instance_of('c278_2025_lm_0010','hsp_burden_or_lack').
legal_moment_source('c278_2025_lm_0010','c278_2025_norm_0010').
legal_moment_bearer('c278_2025_lm_0010','c278_2025_provider').
legal_moment_action('c278_2025_lm_0010','resolve_problems_limiting_or_preventing_operation').
legal_moment_condition('c278_2025_lm_0010','if_operational_problem').
legal_moment_part_of_agreement('c278_2025_lm_0010','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0011','6.5.4','6.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades;').
clause_of('c278_2025_norm_0011','contrato_ocs_278_2025').
et_provenance('c278_2025_norm_0011','et_ocs_278_2025',paragraphs([53])).
et_provenance_page('c278_2025_norm_0011','et_ocs_278_2025',pages([33])).
document_unit_parent('c278_2025_norm_0011','c278_2025_et_0053').
action_type('advise_on_functionality_and_configuration').
action_label('advise_on_functionality_and_configuration','advise on functionality and configuration').
et_legal_relation('c278_2025_norm_0011','duty_to_act','c278_2025_provider','advise_on_functionality_and_configuration','none','general').
et_action_target('c278_2025_norm_0011','advise_on_functionality_and_configuration','customer_big_ip_virtual_appliances').
et_clause_scope('c278_2025_norm_0011','general').
legal_relation_instance('c278_2025_norm_0011','duty_to_act','c278_2025_provider','advise_on_functionality_and_configuration').
instance_of('c278_2025_lm_0011','duty_to_act').
instance_of('c278_2025_lm_0011','hsp_burden_or_lack').
legal_moment_source('c278_2025_lm_0011','c278_2025_norm_0011').
legal_moment_bearer('c278_2025_lm_0011','c278_2025_provider').
legal_moment_action('c278_2025_lm_0011','advise_on_functionality_and_configuration').
legal_moment_condition('c278_2025_lm_0011','none').
legal_moment_part_of_agreement('c278_2025_lm_0011','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0012','6.5.6','6.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches); e').
clause_of('c278_2025_norm_0012','contrato_ocs_278_2025').
et_provenance('c278_2025_norm_0012','et_ocs_278_2025',paragraphs([55])).
et_provenance_page('c278_2025_norm_0012','et_ocs_278_2025',pages([33])).
document_unit_parent('c278_2025_norm_0012','c278_2025_et_0055').
action_type('inform_customer_about_bugs_and_patches').
action_label('inform_customer_about_bugs_and_patches','inform customer about bugs and patches').
et_legal_relation('c278_2025_norm_0012','duty_to_act','c278_2025_provider','inform_customer_about_bugs_and_patches','none','general').
et_action_target('c278_2025_norm_0012','inform_customer_about_bugs_and_patches','customer_big_ip_virtual_appliances').
et_clause_scope('c278_2025_norm_0012','general').
legal_relation_instance('c278_2025_norm_0012','duty_to_act','c278_2025_provider','inform_customer_about_bugs_and_patches').
instance_of('c278_2025_lm_0012','duty_to_act').
instance_of('c278_2025_lm_0012','hsp_burden_or_lack').
legal_moment_source('c278_2025_lm_0012','c278_2025_norm_0012').
legal_moment_bearer('c278_2025_lm_0012','c278_2025_provider').
legal_moment_action('c278_2025_lm_0012','inform_customer_about_bugs_and_patches').
legal_moment_condition('c278_2025_lm_0012','none').
legal_moment_part_of_agreement('c278_2025_lm_0012','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0013','6.6','6.6. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
clause_of('c278_2025_norm_0013','contrato_ocs_278_2025').
et_provenance('c278_2025_norm_0013','et_ocs_278_2025',paragraphs([57])).
et_provenance_page('c278_2025_norm_0013','et_ocs_278_2025',pages([33])).
document_unit_parent('c278_2025_norm_0013','c278_2025_et_0057').
action_type('access_from_external_networks').
action_label('access_from_external_networks','access from external networks').
et_legal_relation('c278_2025_norm_0013','duty_to_omit','c278_2025_provider','access_from_external_networks','unless_customer_authorizes_exception','general').
et_action_target('c278_2025_norm_0013','access_from_external_networks','customer_it_resources').
et_clause_scope('c278_2025_norm_0013','general').
instance_of('c278_2025_lm_0013','duty_to_omit').
instance_of('c278_2025_lm_0013','hsp_burden_or_lack').
legal_moment_source('c278_2025_lm_0013','c278_2025_norm_0013').
legal_moment_bearer('c278_2025_lm_0013','c278_2025_provider').
legal_moment_action('c278_2025_lm_0013','access_from_external_networks').
legal_moment_condition('c278_2025_lm_0013','unless_customer_authorizes_exception').
legal_moment_part_of_agreement('c278_2025_lm_0013','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0014','6.6','6.6. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
clause_of('c278_2025_norm_0014','contrato_ocs_278_2025').
et_provenance('c278_2025_norm_0014','et_ocs_278_2025',paragraphs([57])).
et_provenance_page('c278_2025_norm_0014','et_ocs_278_2025',pages([33])).
document_unit_parent('c278_2025_norm_0014','c278_2025_et_0057').
action_type('access_from_external_networks_using_approved_tools').
action_label('access_from_external_networks_using_approved_tools','access from external networks using approved tools').
et_legal_relation('c278_2025_norm_0014','permission_to_act','c278_2025_provider','access_from_external_networks_using_approved_tools','subject_to_customer_approval','general').
et_action_target('c278_2025_norm_0014','access_from_external_networks_using_approved_tools','customer_it_resources').
et_clause_scope('c278_2025_norm_0014','general').
instance_of('c278_2025_lm_0014','permission_to_act').
instance_of('c278_2025_lm_0014','hsp_entitlement').
legal_moment_source('c278_2025_lm_0014','c278_2025_norm_0014').
legal_moment_bearer('c278_2025_lm_0014','c278_2025_provider').
legal_moment_action('c278_2025_lm_0014','access_from_external_networks_using_approved_tools').
legal_moment_condition('c278_2025_lm_0014','subject_to_customer_approval').
legal_moment_part_of_agreement('c278_2025_lm_0014','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0015','6.7','6.7. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
clause_of('c278_2025_norm_0015','contrato_ocs_278_2025').
et_provenance('c278_2025_norm_0015','et_ocs_278_2025',paragraphs([58])).
et_provenance_page('c278_2025_norm_0015','et_ocs_278_2025',pages([33])).
document_unit_parent('c278_2025_norm_0015','c278_2025_et_0058').
action_type('open_unlimited_support_requests').
action_label('open_unlimited_support_requests','open unlimited support requests').
et_legal_relation('c278_2025_norm_0015','right_to_action','c278_2025_customer','open_unlimited_support_requests','none','general').
et_action_target('c278_2025_norm_0015','open_unlimited_support_requests','customer_big_ip_virtual_appliances').
et_clause_scope('c278_2025_norm_0015','general').
legal_relation_instance('c278_2025_norm_0015','right_to_action','c278_2025_customer','open_unlimited_support_requests').
instance_of('c278_2025_lm_0015','right_to_action').
instance_of('c278_2025_lm_0015','sc_entitlement').
legal_moment_source('c278_2025_lm_0015','c278_2025_norm_0015').
legal_moment_bearer('c278_2025_lm_0015','c278_2025_customer').
legal_moment_action('c278_2025_lm_0015','open_unlimited_support_requests').
legal_moment_condition('c278_2025_lm_0015','none').
legal_moment_part_of_agreement('c278_2025_lm_0015','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0016','6.8','6.8. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
clause_of('c278_2025_norm_0016','contrato_ocs_278_2025').
et_provenance('c278_2025_norm_0016','et_ocs_278_2025',paragraphs([59])).
et_provenance_page('c278_2025_norm_0016','et_ocs_278_2025',pages([33])).
document_unit_parent('c278_2025_norm_0016','c278_2025_et_0059').
action_type('make_patches_fixes_versions_and_documentation_available').
action_label('make_patches_fixes_versions_and_documentation_available','make patches fixes versions and documentation available').
et_legal_relation('c278_2025_norm_0016','duty_to_act','c278_2025_provider','make_patches_fixes_versions_and_documentation_available','none','general').
et_action_target('c278_2025_norm_0016','make_patches_fixes_versions_and_documentation_available','customer_big_ip_virtual_appliances').
et_clause_scope('c278_2025_norm_0016','general').
legal_relation_instance('c278_2025_norm_0016','duty_to_act','c278_2025_provider','make_patches_fixes_versions_and_documentation_available').
instance_of('c278_2025_lm_0016','duty_to_act').
instance_of('c278_2025_lm_0016','hsp_burden_or_lack').
legal_moment_source('c278_2025_lm_0016','c278_2025_norm_0016').
legal_moment_bearer('c278_2025_lm_0016','c278_2025_provider').
legal_moment_action('c278_2025_lm_0016','make_patches_fixes_versions_and_documentation_available').
legal_moment_condition('c278_2025_lm_0016','none').
legal_moment_part_of_agreement('c278_2025_lm_0016','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0017','6.9','6.9. Deverão ser fornecidos todos os ajustes em licenças, softwares e opcionais necessários para a manutenção das funcionalidades disponíveis e do correto funcionamento dos virtual appliances, bem como para suas atualizações de versões, conforme permitido dentro do licenciamento vigente.').
clause_of('c278_2025_norm_0017','contrato_ocs_278_2025').
et_provenance('c278_2025_norm_0017','et_ocs_278_2025',paragraphs([60])).
et_provenance_page('c278_2025_norm_0017','et_ocs_278_2025',pages([33])).
document_unit_parent('c278_2025_norm_0017','c278_2025_et_0060').
action_type('supply_license_and_software_adjustments').
action_label('supply_license_and_software_adjustments','supply license and software adjustments').
et_legal_relation('c278_2025_norm_0017','duty_to_act','c278_2025_provider','supply_license_and_software_adjustments','within_customer_license_scope','general').
et_action_target('c278_2025_norm_0017','supply_license_and_software_adjustments','customer_big_ip_virtual_appliances').
et_clause_scope('c278_2025_norm_0017','general').
instance_of('c278_2025_lm_0017','duty_to_act').
instance_of('c278_2025_lm_0017','hsp_burden_or_lack').
legal_moment_source('c278_2025_lm_0017','c278_2025_norm_0017').
legal_moment_bearer('c278_2025_lm_0017','c278_2025_provider').
legal_moment_action('c278_2025_lm_0017','supply_license_and_software_adjustments').
legal_moment_condition('c278_2025_lm_0017','within_customer_license_scope').
legal_moment_part_of_agreement('c278_2025_lm_0017','contrato_ocs_278_2025').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0018','15.1.13','15.1.13. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of('c278_2025_norm_0018','contrato_ocs_278_2025').
et_provenance('c278_2025_norm_0018','et_ocs_278_2025',paragraphs([144])).
et_provenance_page('c278_2025_norm_0018','et_ocs_278_2025',pages([42])).
document_unit_parent('c278_2025_norm_0018','c278_2025_et_0144').
et_legal_relation('c278_2025_norm_0018','right_to_action','c278_2025_customer','audit_contract_execution','none','general').
et_action_target('c278_2025_norm_0018','audit_contract_execution','contract_execution').
et_clause_scope('c278_2025_norm_0018','general').
legal_relation_instance('c278_2025_norm_0018','right_to_action','c278_2025_customer','audit_contract_execution').
instance_of('c278_2025_lm_0018','right_to_action').
instance_of('c278_2025_lm_0018','sc_entitlement').
legal_moment_source('c278_2025_lm_0018','c278_2025_norm_0018').
legal_moment_bearer('c278_2025_lm_0018','c278_2025_customer').
legal_moment_action('c278_2025_lm_0018','audit_contract_execution').
legal_moment_condition('c278_2025_lm_0018','none').
legal_moment_part_of_agreement('c278_2025_lm_0018','contrato_ocs_278_2025').
annex_document_status('contrato_ocs_278_2025',1,'executed_contract_annex').
annex_source_unit('doc_ocs_278_2025',1,'page_28',[28],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1. Contratação de novo licenciamento por subscrição de licenças e serviços de suporte técnico e atualização de versões para o software BIG-IP, do fabricante F5 Networks, modelo virtual appliance, pelo período de 24 (vinte e quatro) meses, com previsão de prorrogações sucessivas até o limite de 60 meses, de acordo com os requisitos dessas Especificações Técnicas. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. O BNDES possui seu Data Center principal e Data Center alternativo no Rio de Janeiro, onde deverão ser prestados os serviços objeto desta especificação técnica, conforme tabela abaixo. Unidades Funcionais A. Rio de Janeiro (Data Center principal e prédio administrativo) DC1 – Data Center principal Endereço: EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (Data Center alternativo e sala de operações) DC2 – Data Center alternativo Endereço: TAKODA RJ01 Estrada dos bandeirantes, 10916 Vargem Pequena – Jacarepaguá - CEP: 22783-111 – Rio de Janeiro – RJ https://takodadatacenters.com/data-centers/ 2.2. Os virtual appliances que compõem a solução F5 BIG-IP poderão ser utilizados em quaisquer servidores de uso do BNDES, localizados em qualquer um dos seus Data Centers (principal e alternativo). 2.3. Durante a vigência do contrato o BNDES poderá mover virtual appliances entre as suas unidades sem prejuízo aos serviços prestados pela CONTRATADA. 2.4. Em relação ao Data Center alternativo, poderá haver alteração de endereço dentro do município do Rio de Janeiro na vigência do contrato, devendo ser mantidas as obrigações 28').
annex_source_unit('doc_ocs_278_2025',1,'page_29',[29],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 da CONTRATADA listadas nestas Especificações Técnicas, sem custos adicionais para o BNDES. 3. VIRTUAL APPLIANCES ATUAIS 3.1. Atualmente, o BNDES possui os seguintes virtual appliances da solução F5 BIG-IP, que possuem licenças perpétuas na versão 16 e que deverão ser atualizados pelas subscrições de licenças de uso e serviços de suporte técnico na versão 18 previstos nestas Especificações Técnicas: Figura 1 – Chassis virtuais existentes Qtd de Capacidade Ambientes Part Number e Funcionalidades VMs de Tráfego TST F5-BIG-VE-LAB-V16: BIG-IP Virtual Edition: Lab 1 10 Mbps (Teste) License (v11.6x – v16.x) F5-ADD-BIGVE-USR2500: BIG-IP Virtual Edition: Add-on License for Access Policy Manager (2500 PRD CCU, 10000 Access Sessions) 2 10 Gbps (Produção) F5-BIG-VE-BT-10G-V16: BIG-IP Virtual Edition: Best Bundle 10 Gbps (v11.6.x – v16.x) 3.2. O ambiente de produção atual está configurado como um cluster ativo-passivo, na versão BIG-IP v16.1.5 no momento da elaboração destas especificações técnicas, utilizando 3 (três) route domains para separação do tráfego VPN, Externo e DMZ. 3.3. Os virtual appliances são executados no sistema de virtualização VMware VSphere ESXi 7.0.3 e VMware vCenter Server 7.0.3 ou superiores, a critério do BNDES, e utilizando servidores de uso geral, de plataforma Intel®. 3.4. Os appliances virtuais que possuem, atualmente, licenças do tipo perpétuo e com atualização limitada às versões 16.x, deverão ser atualizados com as novas licenças do tipo subscrição. 29').
annex_source_unit('doc_ocs_278_2025',1,'page_30',[30],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 4. NOVAS SUBSCRIÇÕES DE LICENÇAS 4.1. As características técnicas descritas para todos os serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento da solução ora em uso. 4.2. Inventário dos part numbers das subscrições de licenças e serviços de suporte técnico a serem fornecidos pela CONTRATADA. Ambient Qt Tipo Part Number Vigência do Serviço es d PRD 2 Subscriptio F5-BT-10G-BUNDLE 24 meses ns F5-SVC-BIG-PRE- SW218 F5-ADD-2KVPN- PRM-SUB TST 1 Perpetual F5-BIG-VE-LAB-V18 24 meses License F5-SVC-BIG-PRE- SW218 4.3. A CONTRATADA deve garantir junto ao fabricante, a contratação das subscrições de licenças e dos serviços de suporte técnico à solução do BNDES, pelo período de 12 (doze) meses, iniciando em 01/08/2025, ou na data da assinatura do contrato, o que ocorrer por último. Ao término deste período, de 12 meses, de acordo com o item 5.6, deverá ser garantida a contratação de um segundo período de 12 (meses), totalizando os 24 (vinte e quatro) meses citados no item 4.2. 4.4. A subscrição BIG-IP: VE Subscription 10G Best Bundle deve permitir, no mínimo, a utilização das funcionalidades a seguir: 4.4.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento do software, independentemente da quantidade de COREs, da quantidade de memória RAM, número de placas de rede e espaço de armazenamento presentes no servidor físico em que estiver sendo executado; 4.4.2. Permitir a utilização de todos os módulos de softwares que compõem o pacote Best Bundle (BT) nas suas últimas versões e com a capacidade de tráfego de 10Gbps (10G); 4.4.3. Permitir atualização para as versões disponíveis e mais recentes enquanto a subscrição estiver ativa; 30').
annex_source_unit('doc_ocs_278_2025',1,'page_31',[31],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 4.4.4. Permitir a criação de ilimitados planos de recuperação de máquinas virtuais; 4.4.5. Permitir a execução dos planos de recuperação em modo de teste, sem interromper o funcionamento das máquinas virtuais no site original; 4.4.6. Suportar a replicação de máquinas virtuais através de rede Ethernet e replicação do subsistema de dados (Storage); e 4.4.7. A limitação do número de máquinas virtuais protegidas deve ser apenas por conta do número de subscrições adquiridas. 4.5. As subscrições devem ser elegíveis para o uso em Nuvem. 4.6. As subscrições adquiridas devem permitir a utilização de todas as funcionalidades da solução durante toda a validade do CONTRATO. 4.7. Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos nestas Especificações Técnicas não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada; 4.8. A equipe técnica do BNDES poderá, sempre que julgar necessário, realizar consultas ao website do fabricante dos virtual appliances ou outros websites na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos. 5. PRAZOS E CONDIÇÕES DE ENTREGA E PAGAMENTO 5.1. A CONTRATADA deverá entregar as subscrições especificadas nestas Especificações Técnicas em até 10 (dez) dias a partir do início da vigência do contrato. 5.2. Todas as subscrições de serviços de atualização e suporte e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES. 5.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante. 5.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a entrega das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar a CONTRATADA as correções que se fizerem necessárias. 5.5. Após a verificação da conformidade das subscrições, será emitido o Termo de Recebimento Definitivo – Primeiro Período pelo primeiro período de 1 (um) ano referente as quantidades de subscrições solicitadas e ativadas. 5.6. Após 1 (um) ano da data de ativação inicial das licenças a Comissão de Recebimento irá realizar as mesmas validações detalhadas nos itens 5.2, 5.3 e 5.4 para, em caso de 31').
annex_source_unit('doc_ocs_278_2025',1,'page_32',[32],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 conformidade das subscrições, emitir o Termo de Recebimento Definitivo – Segundo Período. 5.7. O BNDES efetuará o pagamento referente as subscrições, conforme abaixo: 5.7.1. Após a emissão do Termo de Recebimento Definitivo – Primeiro Período de acordo com o item 5.5, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas; e 5.7.2. Após a emissão do Termo de Recebimento Definitivo – Segundo Período de acordo com item 5.6, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas. 5.8. O BNDES realizará pagamento apenas das subscrições ativas cujo respectivo Termo de Recebimento Definitivo tenha sido emitido. 5.9. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 5.10. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do Contrato. 5.11. O BNDES não efetuará pagamentos de documentos fiscais que estejam em desacordo com as informações apresentadas pela empresa na Declaração de Informações para Fornecimento – DIF com relação ao tipo de objeto de fornecimento (produto ou serviço), seu(s) valor(es) correspondente(s) e seu(s) respectivo(s) enquadramento(s) na Lei Complementar nº 116/03, se aplicável, incidências tributárias e enquadramentos e retenções tributárias. A DIF deverá ser apresentada no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. 6. SERVIÇO DE SUSBCRIÇÃO COM SUPORTE TÉCNICO 6.1. A subscrição BIG-IP: VE Subscription 10G Best Bundle deve incluir serviço de suporte técnico oficial do fabricante, bem como acesso às bases de conhecimento do produto e deverá iniciar-se a partir de 01/08/2025, ou da data de assinatura do contrato, o que ocorrer por último, devendo ser prestado por um período de 24 (vinte e quatro) meses, podendo ser renovada por períodos sucessivos até no máximo 60 (sessenta) meses. 6.2. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial do fabricante para download das versões dos softwares inclusos nas subscrições, pacotes, atualizações 32').
annex_source_unit('doc_ocs_278_2025',1,'page_33',[33],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento; 6.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana; 6.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone através de um número de tarifação reversa (tipo 0800) disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares. 6.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software: 6.5.1. Resolução de incidentes e problemas; 6.5.2. Resolução de problemas de desempenho; 6.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades da solução F5 BIG-IP; 6.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades; 6.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante; 6.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches); e 6.5.7. O atendimento deverá ser prestado em idioma português do Brasil ou inglês. 6.6. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos. 6.7. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software. 6.8. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação. 6.9. Deverão ser fornecidos todos os ajustes em licenças, softwares e opcionais necessários para a manutenção das funcionalidades disponíveis e do correto funcionamento dos virtual appliances, bem como para suas atualizações de versões, conforme permitido dentro do licenciamento vigente. 33').
annex_source_unit('doc_ocs_278_2025',1,'page_34',[34],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO 7.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento. 7.2. Os Níveis de Serviço ora estabelecidos serão exigidos para o cumprimento dos prazos do serviço de suporte técnico. 7.3. Os Níveis de Serviço para o serviço de suporte técnico apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado. 7.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas nos virtual appliances que resultem em ALTA indisponibilidade ou degradação de desempenho e resiliência dos serviços no ambiente de produção. Chamados referentes a falhas nos virtual appliances que NÃO resultem em indisponibilidade ou degradação de desempenho e resiliência dos serviços MÉDIA no ambiente de produção, por exemplo, degradação do tempo de resposta da interface de gerenciamento (web, snmp, etc), etc. Chamados referentes a pedidos de informações, implantação de virtual appliances, ajustes e configurações dos virtual appliances não relacionados à indisponibilidade de um dos virtual appliances ou degradação do BAIXA desempenho do ambiente de produção, chamados referentes aos ambientes de testes, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada. 7.5. A cada uma das faixas de prioridade 7.4corresponde um tempo de atendimento do chamado realizado pelo BNDES, apresentado na tabela a seguir: Tempo de Atendimento/Resolução do Prioridade Chamado Até 4 (quatro) horas corridas da abertura do ALTA chamado Até 2 (dois) dias corridos da abertura do MÉDIA chamado 34').
annex_source_unit('doc_ocs_278_2025',1,'page_35',[35],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Até 10 (dez) dias corridos da abertura do BAIXA chamado 7.6. A coluna “Tempo de Atendimento do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade. 7.7. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 7.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada. 7.7.1. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 7.7.2. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 7.7.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. 7.7.4. Caso o chamado seja escalado, pela CONTRATADA, para o Fabricante do produto, ainda dentro do nível de serviço estabelecido pelo BNDES conforme a prioridade, a contagem do tempo de atendimento poderá ser suspensa até que o Fabricante do produto apresente a solução, desde que esta, comprovadamente, seja um bug ou outra solução que dependa exclusivamente do Fabricante do produto. O tempo de atendimento voltará a correr assim que o Fabricante disponibilizar a solução, cabendo à CONTRATADA implantá-la, ou nos períodos durante o decorrer do chamado quando o Fabricante solicitar mais informações para a CONTRATADA. 7.8. Na hipótese do não atendimento dos prazos estabelecidos no subitem 0 destas Especificações Técnicas, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos aos Termos de Recebimento descritos no item 32, podendo alcançar até 20% do valor da fatura: 35').
annex_source_unit('doc_ocs_278_2025',1,'page_36',[36],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 0,5% (meio por cento) do pagamento referente ALTA ao valor da fatura em apuração por hora corrida de atraso ou fração proporcional. Redução de 0,5% (meio por cento) do pagamento referente MÉDIA ao valor da fatura em apuração por dia corrido de atraso ou fração proporcional. Redução de 0,1% (um décimo por cento) do pagamento BAIXA referente ao valor da fatura em apuração por dia corrido de atraso ou fração proporcional. 7.9. Chamados de suporte técnico que tenham seu prazo descumprido para além da virada do período de apuração terão seu ajuste de pagamento calculado e descontado para o período vencido, sendo o chamado mantido aberto e calculando um novo ajuste de pagamento para o período de apuração iniciado, até seu fechamento. 7.10. O somatório dos percentuais de desconto relacionados ao serviço está limitado a 20% do valor da fatura/nota fiscal em que os descontos serão aplicados. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 8.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: 7.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; 7.10.2. A CONTRATADA tenha superado o desconto máximo de 20% (vinte por cento) estabelecido no caput, sem apresentar um plano de ação, solicitado e aprovado pelo Gestor do Contrato, para ajustes do serviço prestado. 7.11. O pagamento dos ajustes ou da multa estabelecida poderá ser efetuado na fatura que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último período de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro. 36').
annex_source_unit('doc_ocs_278_2025',1,'page_37',[37],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 8. PENALIDADES 8.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades: 8.1.1. Advertência; 8.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos; 8.1.3. Multa de até 10% (dez por cento) sobre o valor global do CONTRATO, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e 8.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. 8.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 8.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa. 8.4. O somatório de todas as penalidades aplicadas em razão do item 8.1 acima estará limitado a 30% (trinta por cento) do valor global do contrato durante toda a vigência contratual. 8.5. A aplicação das sanções previstas não impede a rescisão unilateral do contrato pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. 9. REQUISITOS DA PROPOSTA 9.1. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos: 9.1.1. Planilha de preços, conforme modelo de planilha disponibilizada em arquivo digital no formato Excel; 9.1.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital. 9.1.3. Declaração de que as subscrições de licenças e de serviços de suporte técnico serão contratadas pela LICITANTE junto ao fabricante da solução para toda a vigência do serviço de suporte técnico especificado, conforme modelo definido no Edital. 37').
annex_source_unit('doc_ocs_278_2025',1,'page_38',[38],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 9.1.4. Declaração baseada no Acórdão nº 2.569/2018 do Plenário do TCU, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa; 9.2. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 9.3. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura da proposta. 9.4. O valor global da proposta comercial corresponderá ao somatório dos preços globais das subscrições de licenças e serviço de suporte técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel. 9.5. Os LICITANTES deverão apresentar Planilha de Preços, observando o modelo disponibilizado junto com o edital, contendo valores unitários mensais e totais. 9.5.1. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. 9.5.2. As descrições constantes no modelo de planilha de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. 9.6. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES. 9.7. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta e de eventuais documentos a ela anexados. 10. REQUISITOS PARA HABILITAÇÃO 10.1. O LICITANTE que ofertar a melhor proposta deverá apresentar Atestado(s) de Capacidade Técnica fornecido(s) por pessoa jurídica de direito público ou privado, que comprove(m) que o referido LICITANTE executou ou executa, sem ressalvas quanto à qualidade, serviços pertinentes e compatíveis em características técnicas com o objeto do Edital. 38').
annex_source_unit('doc_ocs_278_2025',1,'page_39',[39],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 10.2. Para fins de aferição de pertinência e compatibilidade, o(s) atestado(s) apresentado(s) deverá(ão) mencionar: 10.2.1. Serviço de manutenção e suporte técnico para ambiente com, no mínimo, uma solução F5 BIG-IP instalado em cluster; 10.2.2. No mínimo, com utilização dos módulos de APM/VPN SSL, LTM e GTM, os quais são módulos utilizados pela solução atual, para manter as funcionalidades utilizadas funcionando: Balanceamento de canais de comunicação com Internet e servidores internos; Acesso remoto via VPN SSL e Firewall de aplicação/WAF (Web Application Firewall).; e 10.2.3. Período mínimo de 1 (um) ano de serviço. 10.3. Em nenhum caso será aceito o somatório de atestados para o mesmo tipo de serviço de manutenção e suporte técnico na forma do item 10.2. 10.4. Cada atestado deverá conter as seguintes informações mínimas: 10.4.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante; 10.4.2. Nome, cargo/função, endereço, telefone e e-mail do representante da sociedade atestante que vier a assinar o atestado; 10.4.3. O período de execução do serviço; 10.4.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; 10.4.5. Data da emissão do atestado; e 10.4.6. Assinatura do representante da sociedade atestante. 10.5. Cada atestado deve corresponder a um período de prestação do serviço não inferior a 1 (um) ano. 10.6. Poderá ser realizada diligência perante o atestante, visando obter esclarecimentos sobre o serviço prestado e/ou verificar a veracidade das informações prestadas. 10.7. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor anual da contratação. 11. GARANTIA CONTRATUAL 11.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016. 39').
annex_source_unit('doc_ocs_278_2025',1,'page_40',[40],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 12. VIGÊNCIA CONTRATUAL 12.1. Conforme autorizado no art. 71 da Lei nº 13.303/2016, a vigência do contrato se iniciará em 01/08/2025, ou na data de assinatura do contrato, o que ocorrer por último, e terá duração de 24 (vinte e quatro) meses, podendo ser prorrogado até o limite de 60 (sessenta) meses. 13. REAJUSTE 13.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 14. DECLARAÇÃO DE INFORMAÇÕES PARA FORNECIMENTO (DIF) E TERMO DE CONFIDENCIALIDADE 14.1. A CONTRATADA, por ocasião da formalização do contrato, deverá apresentar o Termo de Confidencialidade e a Declaração de Informações para Fornecimento – DIF, sob pena de aplicação de penalidades nos termos do contrato, conforme as instruções abaixo: 14.1.1. Termo de Confidencialidade – Modelo A (Representante Legal), assinado pelo representante(s) legal(is) da Contratada, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. 14.1.2. Declaração de Informações para Fornecimento – DIF, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. Só após a validação do Banco, o documento final deve ser assinado pelo representante da empresa. ATENÇÃO: Em caso de contratos que envolvam mais de um fornecedor, deverá ser preenchida uma DIF para cada um. 15. OBRIGAÇÕES DA CONTRATADA 15.1. Além das demais obrigações estipuladas no contrato ou estabelecidas em lei, constituem, ainda, obrigações da CONTRATADA: 15.1.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4); 40').
annex_source_unit('doc_ocs_278_2025',1,'page_41',[41],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 15.1.2. Manter, durante toda a vigência do contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4); 15.1.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4) 15.1.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 15.1.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 15.1.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior; 15.1.7. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; 15.1.8. Devolver, impreterivelmente, ao término do contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES o tenha fornecido; 15.1.9. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4); 15.1.10. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto; 15.1.11. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017; 41').
annex_source_unit('doc_ocs_278_2025',1,'page_42',[42],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 15.1.12. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 15.1.13. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado; 15.1.14. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA. 16. VALOR ESTIMADO DA CONTRATAÇÃO 16.1. O valor estimado da licitação foi obtido com base em pesquisa de contratos e cotações, sendo veiculado aqui para permitir que os LICITANTES tenham referência mais precisa para a adequada formulação de suas propostas e observem os seguintes preços unitários máximos: Planilha de Formação de Preços Contratação de Licença Perpétua e Suporte Técnico para Laboratório Código Prazo Valor Valor Descrição Qtd (Part Number) Meses Unitário Total F5-BIG-VE-LAB-V18 F5 BIG-IP Virtual Edition Lab License (v12.1.x - v18.x) Perpetual 1 R$ 1.841,89 R$ 1.841,89 F5-SVC-BIG-PRE-SW218 F5 BIG-IP Service Premium Category SW218 1 2 anos R$ 321,85 R$ 643,69 Total Parcial (Laboratório) R$ 2.485,58 Contratação de Subscrição de Licenças e Suporte Técnico Código Prazo Valor Valor Descrição Qtd (Part Number) Meses Unitário Total F5-BT-10G-BUNDLE F5 BIG-IP Virtual Edition Subscription Best Bundle 10 Gbps 2 R$ 46.810,69 R$ 2.246.913,12 24 F5-ADD-2KVPN-PRM-SUB F5 BIG-IP Virtual Edition Add-on License for Access Policy Manager 2 R$ 7.282,58 R$ 349.563,84 Total Parcial (Valor Mensal e Total do Suporte Técnico) R$ 2.596.476,96 Total Final (Valor Global Máximo da Proposta) R$ 2.598.962,54 42').
annex_document_status('contrato_ocs_278_2025',2,'executed_contract_annex').
annex_source_unit('doc_ocs_278_2025',2,'page_43',[43],'ANEXO li - PROPOSTA PREGÃO ELETRÔNICO Nº 021/2025 - BNDES LICITANTE: MULTITECNOLOGIA SERVIÇOS DE INFORMTICA LTDA CNPJ N.18.494.193/0001-40 ENDEREÇO: RUA FRANCISCO EUGENIO N. 268 SALA 602 - SÃO CRISTOVAO/RJ -CEP: 20.941-120 TELEFONE: ( 2 1 ) - E-MAIL: ■ @multipsrj.cob REPRESENTANTE LEGAL:, NEI FERREIRA MONTEIRO NACIONALIDADE: BRASILEIRO ESTADO CIVIL: . . . . PROFISSÃO: EMPRESARIO FUNÇÃO NA SOCIEDAÕE:Sõ''CIO/DIRETOR RGN.- CPFN. ESTABELECIMENTOS VINCULADOS A EXECUÇÃO CONTRATUAL (MATRIZJFILIAL): RAZÃO SOCIAL: MULTITECNOLOGIA SERVIÇOS DE INFORMTICA LTDA CNPJ: 18.494.193/0001-40 ENDEREÇO: RUA FRANCISCO EUGENIO N. 268 SALA 602 - SÃO CRISTOVAO/RJ -CEP: 20.941-120 DESCRIÇÃO DO OBJETO OFERTADO: a prestação continuada de subscrição de licenças e seiviços de suporte técnico e atualização de versões para o software BIG-IP, do fabricante F5 Networlcs, modelo virtual appliance, conforme as especificações do edital e seus anexos. ,------~..,,.,. Pl anilh.a d@ Formaçio d• Pr•ç01 C<ldilo •Decriçlo Qld Pr""'' ''hlor Valor (P. t Numberl UnitMio Tot .. ..... f ~G-VE-IAS-VJ.I FS 8I6-IP Virtu..i rdi tion Lab Uce,w fvl2.1.x •Yll.al P..-ual 1 RS 1.800 00 RS uoooo f S-SVC.IIIG-Hf•SW211 FS Bl&IP Senrice Premi um c.togory SW 211 1 2 RS 200,00 RS 400,00 • TotalP•IUIICl,lborUllrio) RS 2.2oonn C<ldl&<> (P>rt Numborl f S-IT-IOG-8Ul()U fS-ADIHlV*PtlM•SUI Decr~ FS Bl&IP Virtu..i rdi tion S..btcription a.st Bundle 10Gbps FS Bl&IP Vtrtu..i rditionAdHnUce,1eforA<tasPolicyMan- Qld 2 2 - Pr""'' 2• 2• RS RS Valor Unil.irio 1S1 .900,00 130.000,00 Valor Tot .. R$1 .717JIOO,OO RS 260.000.00 ,..._..,_.,.. -·...... TOUil,1n:Ml(''Vl!JotM ..ul • ., ..---- Total do S-T4allool RS 1.9n.aoo oo V•lot Globil,.;._da Um mi thlo nowrce,toseoitenUI mil reais. ,.,_.._, , . , , _ O Licitante MULTITECNOLOGIA SERVIÇOS DE INFORMATICA LTOA, declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ um milhão novecentos e oitenta mil reais, observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara que as subscrições de licenças e de serviços de suporte técnico serão contratadas pela LICITANTE junto ao fabricante da solução para toda a vigência do serviço de suporte técnico especificado, conforme modelo definido no Edital conforme').
annex_source_unit('doc_ocs_278_2025',2,'page_44',[44],'item 9.1.3. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante informa que a validade da presente proposta é de (60) dias. Rio de Janeiro, 28 de julho de 2025. Document o assinado digitalmente NEI FERREIRA MONTEIRO Data : 28/ 07/ 202516:24:14-0300 Verifique em https:/ / validar.it i.gov.br Multitecnologia Serviços de lnformatica Ltda Nei Ferreira Monteiro (Sacio/Diretor)').
annex_document_status('contrato_ocs_278_2025',3,'executed_contract_annex').
annex_source_unit('doc_ocs_278_2025',3,'page_45',[45],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Atraso na Possibilidade Diligência da Contratada execução do de período empresa objeto contratual sem contratada na por culpa da cobertura execução Contratada. dos serviços contratual. contratuais previstos e aplicação de penalidades. Fatos Possibilidade Diligência da Contratada retardadores ou de período empresa impeditivos da sem contratada na execução do cobertura execução Contrato próprios dos serviços contratual. do risco ordinário contratuais Convocação da Risco Atinente ao da atividade previstos e empresa Tempo da empresarial ou da orientação classificada em Execução execução. técnica. 2º lugar no certame. Atraso na Possibilidade Cumprimento BNDES. execução do de Período pelo BNDES objeto contratual sem das atividades por culpa do cobertura necessárias a BNDES. dos serviços regular contratuais execução previstos. contratual. Fatos Aumento do Revisão de BNDES. retardadores ou custo do preço. impeditivos da produto e/ou execução do do serviço. Contrato que não estejam na sua 45').
annex_source_unit('doc_ocs_278_2025',3,'page_46',[46],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadament e repercuta no preço contratado, observada a disciplina contratual. Alteração de Aumento ou Planejamento Contratada. enquadramento diminuição tributário. tributário, em do lucro da razão do Contratada. resultado ou de mudança da atividade empresarial, bem Risco da como por erro da Atividade Contratada na Empresarial avaliação da hipótese de incidência tributária. Variação da Aumento ou Previsão de BNDES, até o inflação. diminuição reajuste anual. índice de do custo do reajuste; produto e/ou Contratada, se do serviço. acima do 46').
annex_source_unit('doc_ocs_278_2025',3,'page_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco índice de reajuste. Variação da taxa Aumento ou Instrumentos Contratada. de câmbio. diminuição financeiros de do custo do proteção produto e/ou cambial do serviço. (hedge). Elevação dos Aumento do Reajuste anual BNDES. custos custo do de preço. operacionais para produto e/ou o do serviço. desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviços e mão de obra. Elevação de Aumento do Planejamento Contratada. custos custo do empresarial. operacionais produto e/ou definidos na linha do serviço. anterior, quando superior ao índice de reajuste previsto na Cláusula de 47').
annex_source_unit('doc_ocs_278_2025',3,'page_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Equilíbrio Econômico- Financeiro do Contrato. Impossibilidade Problemas Mapeamento BNDES. instalação de na operação de atualização e/ou do software. customizações correção e planejamento fornecida nos na termos dos implementação Risco Técnico serviços de de melhorias do e/ou suporte, em software. Operacional decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. Responsabilizaçã Débito ou Ressarcimento, Contratada o do crédito pelo BNDES por tributário Contratado, ou recolhimento ou fiscal (não retenção de indevido tributário). pagamento e em valor menor compensação ou com valores a Risco Tributário maior que o este devidos, e Fiscal (não necessário, ou da quantia tributário). ainda despendida de ausência de pelo BNDES. recolhimento, quando devido, sem que haja culpa do BNDES. 48').
annex_source_unit('doc_ocs_278_2025',3,'page_49',[49],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Categoria do Medidas Alocação do Descrição Consequência Risco Mitigadoras Risco Majoração de Aumento do Reequilíbrio BNDES. alíquotas dos valor total do contratual. Risco tributos incidentes contrato. Tributário e sobre a prestação Fiscal dos serviços objeto do contrato. 49').
annex_document_status('contrato_ocs_278_2025',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_278_2025',4,'page_50',[50],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL MULTITECNOLOGIA SERVIÇOS DE INFORMÁTICA LTDA., com sede em Rua Franscisco Eugênio, nº 268, sala 602 - São Cristóvão - Rio de Janeiro/RJ - CEP 20.941- 120, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 18.494.193/0001-40, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 278/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 50').
annex_source_unit('doc_ocs_278_2025',4,'page_51',[51],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 278/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 278/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 278/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 51').
annex_source_unit('doc_ocs_278_2025',4,'page_52',[52],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 278/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, 52').
annex_source_unit('doc_ocs_278_2025',4,'page_53',[53],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 278/2025. DE ACORDO, RESPONSÁVEL 53').
annex_document_status('contrato_ocs_278_2025',5,'template_not_executed').
annex_source_unit('doc_ocs_278_2025',5,'page_54',[54],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 278/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 54').
annex_source_unit('doc_ocs_278_2025',5,'page_55',[55],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 278/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 278/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 278/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 55').
annex_source_unit('doc_ocs_278_2025',5,'page_56',[56],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 278/2025, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 56').
annex_source_unit('doc_ocs_278_2025',5,'page_57',[57],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 278/2025, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de ____ RESPONSÁVEL 57').
annex_source_unit('doc_ocs_278_2025',4,'clausula_primeira',[50],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 278/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_278_2025',4,'clausula_primeira','c278_2025_provider','acknowledges_contact_with_bndes_system_private_information').
contract_clause('contrato_ocs_278_2025','c278_2025_norm_0019','ANEXO IV / CLÁUSULA PRIMEIRA','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 278/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c278_2025_norm_0019','contrato_ocs_278_2025').
annex_provenance('c278_2025_norm_0019','doc_ocs_278_2025',4,'clausula_primeira',[50]).
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
annex_legal_relation('c278_2025_norm_0019','duty_to_act','c278_2025_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c278_2025_norm_0019','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
legal_relation_instance('c278_2025_norm_0019','duty_to_act','c278_2025_provider','maintain_confidentiality_of_private_bndes_system_information').
instance_of('c278_2025_lm_0019','duty_to_act').
instance_of('c278_2025_lm_0019','hsp_burden_or_lack').
legal_moment_source('c278_2025_lm_0019','c278_2025_norm_0019').
legal_moment_bearer('c278_2025_lm_0019','c278_2025_provider').
legal_moment_action('c278_2025_lm_0019','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c278_2025_lm_0019','none').
legal_moment_part_of_agreement('c278_2025_lm_0019','contrato_ocs_278_2025').
contract_risk_allocation('contrato_ocs_278_2025','c278_2025_risk_45_105','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Possibilidade de período sem cobertura dos serviços contratuais previstos e aplicação de penalidades.','Diligência da empresa contratada na execução contratual.','Contratada').
contract_risk_allocation_source('c278_2025_risk_45_105','doc_ocs_278_2025',45,105).
contract_risk_allocation('contrato_ocs_278_2025','c278_2025_risk_45_106','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Possibilidade de período sem cobertura dos serviços contratuais previstos e orientação técnica.','Diligência da empresa contratada na execução contratual. Convocação da empresa classificada em 2º lugar no certame.','Contratada').
contract_risk_allocation_source('c278_2025_risk_45_106','doc_ocs_278_2025',45,106).
contract_risk_allocation('contrato_ocs_278_2025','c278_2025_risk_45_111','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES.','Possibilidade de Período sem cobertura dos serviços contratuais previstos.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES.').
contract_risk_allocation_source('c278_2025_risk_45_111','doc_ocs_278_2025',45,111).
contract_risk_allocation('contrato_ocs_278_2025','c278_2025_risk_46_106','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada.').
contract_risk_allocation_source('c278_2025_risk_46_106','doc_ocs_278_2025',46,106).
contract_risk_allocation('contrato_ocs_278_2025','c278_2025_risk_47_106','Risco da Atividade Empresarial','Variação da taxa de câmbio.','Aumento ou diminuição do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada.').
contract_risk_allocation_source('c278_2025_risk_47_106','doc_ocs_278_2025',47,106).
contract_risk_allocation('contrato_ocs_278_2025','c278_2025_risk_47_107','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviços e mão de obra.','Aumento do custo do produto e/ou do serviço.','Reajuste anual de preço.','BNDES.').
contract_risk_allocation_source('c278_2025_risk_47_107','doc_ocs_278_2025',47,107).
contract_risk_allocation('contrato_ocs_278_2025','c278_2025_risk_48_106','Risco Técnico e/ou Operacional','Impossibilidade instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço.','Problemas na operação do software.','Mapeamento de customizações e planejamento na implementação de melhorias do software.','BNDES.').
contract_risk_allocation_source('c278_2025_risk_48_106','doc_ocs_278_2025',48,106).
contract_risk_allocation('contrato_ocs_278_2025','c278_2025_risk_48_111','Risco Tributário e Fiscal (não tributário)','Responsabilizaçã o do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pelo Contratado, ou retenção de pagamento e compensação com valores a este devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c278_2025_risk_48_111','doc_ocs_278_2025',48,111).
contract_risk_allocation('contrato_ocs_278_2025','c278_2025_risk_49_105','Risco Tributário e Fiscal','Majoração de alíquotas dos tributos incidentes sobre a prestação dos serviços objeto do contrato.','Aumento do valor total do contrato.','Reequilíbrio contratual.','BNDES.').
contract_risk_allocation_source('c278_2025_risk_49_105','doc_ocs_278_2025',49,105).
