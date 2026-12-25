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

% === ABox: OCS 173/2022 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_173_2022','Contrato_OCS_173_2022.pdf','762cb5f45055bdfcbfef702c1da5c8631bf37a95de0a271d61e6ab485622caa9',45).
fkm_document_for_contract('doc_ocs_173_2022','contrato_ocs_173_2022').
source_page('doc_ocs_173_2022',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 173/2022 CONTRATO SAP Nº 4400005104 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA, com sede na cidade de Barueri, Avenida Piracema, nº 1341, Galpões 3 e 4, parte, Tamboré, CEP 06460-030 - Estado de São Paulo, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 06.241.557/0001-09, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 026/2022 - BNDES, autorizado em 29/06/2022, por intermédio da IP ATI/DESET nº 20/2022, de 22/06/2022, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de garantia de atualização e suporte remoto para licenças de Windows Server, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 026/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. 1 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 36 (trinta e seis) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. 2 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.033.353,12 (um milhão e trinta e três mil e trezentos e cinquenta e três reais e doze centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente e de forma antecipada, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no item 4 do Anexo I (Termo de Referência) deste Instrumento. 3 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quarto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; 4 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Quinto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sexto Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Sétimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Oitavo Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e 5 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Nono Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Primeiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 12/07/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI acumulado, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea 6 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e 7 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 51.667,65 (cinquenta e um mil, seiscentos e sessenta e sete reais e sessenta e cinco centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. 8 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. 9 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou 10 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XII. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, inclusive a capacitação dos profissionais de seu sucessor, a fim de que o objeto contratado não seja interrompido; XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. 11 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. 12 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. 13 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido 14 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. 15 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; 16 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. designar, como Gestor do Contrato, Roberto Paes Nemirovsky, que atualmente exerce a função de Gerente da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função de gerente; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser 17 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, conforme modelo constante no Anexo VI a este instrumento, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e 18 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de 19 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário 20 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência do CONTRATADO; V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; X. em razão da dissolução do CONTRATADO; e XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 026/2022 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Declaração de equidade de gênero e valorização da diversidade 21 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES. FERNANDO Assinado de forma digital DIOGO Assinado de forma por FERNANDO PASSERI MORENO PASSERI digital por DIOGO LAVRADO:00486757765 PEREIRA MORENO PEREIRA LAVRADO:0048675 Dados: 2022.07.28 GOMES:09278449741 GOMES:092784 Dados: 2022.07.27 7765 16:11:51 -03''00'' 49741 19:18:49 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES NEIVA MARIA DA Assinado de forma digital por FRANCISCO Assinado de forma digital por FRANCISCO AUGUSTO SILVA:1578471583 NEIVA MARIA DA SILVA:15784715836 AUGUSTO ZANET:01060268876 6 Dados: 2022.07.26 15:10:13 ZANET:01060268876 Dados: 2022.07.26 20:19:24 -03''00'' -03''00'' _____________________________________________________________________ INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA Testemunhas: ROBERTO GERO Assinado de forma digital por Assinado Dados: 2022.07.25 ROBERTO GERO SANTOS:057199818 SANTOS:05719981861 10:22:00 -03''00'' Digitalmente por Denise Souza Dados: 2022.07.27 15:24:40 61 -03''00'' _________________________________ ___________________________ 22 Contrato OCS nº 173/2022 Contratante: BNDES Contratado: INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA.').
source_page('doc_ocs_173_2022',23,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET ANEXO I – ESPECIFICAÇÃO TÉCNICA 1. OBJETO Contratação de serviço de garantia de atualização e suporte remoto para as licenças listadas na tabela a seguir, conforme as condições constantes destas Especificações Técnicas e de seus Anexos. ''HVFULomR 4QW Serviço de garantia de atualização e suporte remoto para Windows 440 Server Datacenter Serviço de garantia de atualização e suporte remoto para Windows 344 Server Standard * Os quantitativos apresentados representam a quantidade de pares de processadores licenciados pelo BNDES. 2. ESPECIFICAÇÕES DO OBJETO O objeto da presente contratação compreende apenas o serviço de garantia de atualização e suporte remoto. O serviço de garantia de atualização e suporte remoto deve contemplar: 2.2.1. Suporte técnico da Microsoft, prestado de modo remoto, por telefone ou através da internet, para abordar e resolver problemas do sistema operacional e demais componentes relacionados. 2.2.2. Atualização para novas versões do Windows Server suportados pela Microsoft, inclusive aquelas lançadas após o início da vigência do contrato. 2.2.3. Atualização para correções de software, correções de segurança, aprimoramentos funcionais ou qualquer outra atualização disponível pela Microsoft. 2.2.4. Utilização das licenças em servidores de contingência, os quais são reservados para uso apenas em caso de desastre e não possuem licenças previamente associadas. 2.2.5. Acesso a documentação oficial através da Internet. Atualmente, o serviço de garantia de atualização e suporte remoto é fornecido pela Microsoft através dos seguintes produtos: 23').
source_page('doc_ocs_173_2022',24,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET 2.3.1. 9EA-00268 – WinSvrDCCore SNGL SA MVL 2Lic CoreLic – Software Assurance para Windows Server Datacenter; e 2.3.2. 9EM-00263 – WinSvrSTDCore SNGL SA MVL 2Lic CoreLic – Software Assurance para Windows Server Standard. O serviço de garantia de atualização e suporte remoto para Windows Server é baseado no número de cores dos servidores físicos em que o sistema operacional é executado, sendo que cada licença de Windows Server apresentada na tabela da Seção 1 corresponde a dois cores e o correto licenciamento requer, pelo menos, 8 cores para cada processador físico e 16 cores para cada servidor físico. O serviço de garantia de atualização e suporte remoto permite o uso de servidores virtuais nos servidores físicos licenciados, sendo que os servidores com: 2.5.1. Windows Server Datacenter podem executar número ilimitado de servidores virtuais; 2.5.2. Windows Server Standard podem executar até dois servidores virtuais. Caso sejam necessários mais servidores virtuais, o servidor físico deve ser licenciado novamente para cada 2 novos servidores virtuais. O serviço de garantia de atualização e suporte remoto deve permitir a execução de qualquer versão de Windows Server, incluindo: as versões antigas (ex: Windows Server 2000, 2003 e 2008), as versões atualmente suportadas (ex: Windows Server 2012, 2016 e 2019) e versões que venham a ser lançadas no futuro. O atendimento aos chamados de suporte deve ser prestado 24 horas por dia e 7 dias por semana, incluindo feriados. Será vedada a subcontratação de qualquer parcela do objeto contratual. 3. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO O contrato terá vigência de 36 meses a contar da data de sua assinatura, com possibilidade de prorrogação, até o limite de 60 meses. A prestação do serviço de garantia de atualização e suporte remoto deve se iniciar após a assinatura do contrato, considerando que: 3.6.1. O Contratado deve ativar o serviço junto à Microsoft em até 10 dias corridos, contados da solicitação do BNDES. 3.6.2. Após a ativação do serviço, no início de cada um dos três anos contratuais, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para 24').
source_page('doc_ocs_173_2022',25,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas. 3.6.3. O Contratado deve comprovar a autenticidade do serviço de garantia de atualização e suporte remoto por meio de Nota Fiscal ou Guia de Importação, bem como através do sistema de gestão de licenças disponibilizado pela Microsoft, ficando a critério do BNDES a comprovação junto à Microsoft. 3.6.4. Esta comprovação deverá ser emitida a cada período de renovação anual do serviço de garantia de atualização e suporte remoto. O Contratado deve comprovar a condição de Government Partner da Microsoft ao longo de toda a execução do contrato, ficando a critério do BNDES a comprovação junto à Microsoft. 4. CONDIÇÕES DE PAGAMENTO O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, em três parcelas anuais, conforme abaixo: 4.1.1. Primeiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES; 4.1.2. Segundo ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES; 4.1.3. Terceiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES. Os pagamentos a serem efetuados em favor do Contratado estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo Contratado. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo Contratado. 25').
source_page('doc_ocs_173_2022',26,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET 5. NÍVEIS MÍNIMOS DE SERVIÇO O Contratado deverá observar os níveis de serviço conforme os itens que se seguem. Na abertura de um atendimento para suporte técnico, o técnico do BNDES irá informar o nível de severidade atribuído, conforme critérios definidos na tabela a seguir: Severidade Descrição Tempo de Reação A Problemas críticos de software em ambiente de 2 horas produção com impacto no negócio B Problemas ou questões graves que prejudicam a 4 horas operação do produto ou apresentam limitação severa de suas funcionalidades. C Problemas que criam restrições mínimas à 16 horas uteis operação do produto ou dúvidas. 5.2.1. O tempo de reação é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da Microsoft, desconsiderando qualquer mensagem automática; 5.2.2. Emails automáticos, mensagens telefônicas gravadas ou qualquer outro tipo de comunicação automática não serão contados como tempo de reação. 5.2.3. As horas úteis consideram o período entre 9:00 e 18:00 em dias úteis, excluindo os finais de semana, feriados nacionais e feriados na Cidade do Rio de Janeiro; 5.2.4. Caso o chamado seja reclassificado por erro da classificação inicial, será considerado o tempo de reação da nova classificação; 5.2.5. Caso o chamado seja reclassificado por que foi realizada solução de contorno que minimiza o problema, mas que ainda exige interação para resolução, continuará valendo o tempo de reação da classificação original. O Contratado deverá apresentar os níveis de serviço alcançados por meio de planilha por ele disponibilizada responsabilizando-se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES. A planilha deve conter, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta do Contratado (tempo de reação) e indicação de nível de serviço atendido ou não. O Contratado deverá permitir ao BNDES meios de apuração dos níveis dos serviços alcançados, inclusive aos sistemas eletrônicos que os registrem. 26').
source_page('doc_ocs_173_2022',27,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET 6. AJUSTES DE PAGAMENTO O BNDES avaliaráo cumprimento pelo Contratado dos níveis de serviço definidos na Seção 5. O não cumprimento desses níveis ensejará aplicação de desconto ao Contratado, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira: Severidade Ajuste A 0,5% por hora B 0,05% por hora C 0,05% por hora útil O tempo de reação e, consequentemente, seu desconto será calculado de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. Caso os ajustes no valor anual ultrapassem o limite permitido no item 6.1, o Contratado estará sujeito também às penalidades descritas na seção 7. Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço. No terceiro e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal. 7. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o Contratado ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato: 7.1.1. Advertência; 7.1.2. Multa de até 0,5% por dia corrido de atraso na ativação do serviço de garantia de atualização e suporte remoto junto à Microsoft, aplicada sobre o valor da parcela contratual descumprida, limitada a 10% do valor global do contrato. 7.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre a parcela contratual descumprida, em razão do 27').
source_page('doc_ocs_173_2022',28,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET descumprimento de outras obrigações contratuais não previstas acima e; 7.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual. 8. EQUILÍBRIO ECONÔMICO-FINANCEIRO Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001. 9. GARANTIA CONTRATUAL O Contratado deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor de 5% do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. 10. DOCUMENTAÇÃO RELACIONADA À PROPOSTA O Licitante, quando convocado, deverá apresentar planilha de preços que indique os valores unitários, totais e global, conforme modelo constante a seguir: Valor Unitário Quantidade Valor Anual Valor Total Anual (R$) R$) (R$) Serviço de garantia de A0 440 A1 = A0 x 440 A = A1 x 3 atualização e suporte remoto para Windows Server Datacenter; Serviço de garantia de B0 344 B1 = B0 x 344 B = B1 x 3 atualização e suporte remoto 28').
source_page('doc_ocs_173_2022',29,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET para Windows Server Standard; Valor Global A+B As descrições constantes na planilha de preços estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta. Deverão ser anexados à proposta, para fins de classificação do Licitante, os seguintes documentos: 10.3.1. Declaração do próprio licitante de que possui a condição de Government Partner junto à Microsoft. 10.3.2. Declaração do próprio licitante de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). 11. CONFIDENCIALIDADE Caso o Contratado venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. 12. VALOR ESTIMADO DA LICITAÇÃO O valor global máximo estimado para a contratação é de R$ 1.254.020,61 (um milhão, duzentos e cinquenta e quatro mil, vinte reais e sessenta e um centavos). Devem ser observados os valores anuais máximos descritos na tabela seguir: 29').
source_page('doc_ocs_173_2022',30,'Classificação: Documento Controlado (Lei nº 13.303/2016) Prazo da Restrição: Até a data de publicação do edital Restrição de Acesso: Empresas do Sistema BNDES (uso no âmbito interno) e Órgãos de Controle Unidade Gestora: ATI/DESET Quantidade Valor Anual (R$) Valor Total (R$) Serviço de garantia de atualização e suporte 440 372.887,83 1.118.663,49 remoto para Windows Server Datacenter Serviço de garantia de atualização e suporte 344 45.119,04 135.357,12 remoto para Windows Server Standard Valor Global (R$) 1.254.020,61 30').
source_page('doc_ocs_173_2022',31,'Ao BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES Ref. PREGÃO ELETRÔNICO Nº 026/2022 Data e Hora da Sessão: 12/07/2022 às 15h00 LOCAL: https://www.gov.br/compras/pt-br/ OBJETO: Contratação do serviço de garantia de atualização e suporte remoto para as licenças Windows Server em uso no BNDES. PROPOSTA COMERCIAL Razão Social proponente: INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA CNPJ n°: 06.241.557/0001-09 Inscrição Estadual: 206.217.857.115 Inscrição Municipal: 5.43585-8 e-mail: neiva.silva@ingrammicro.com FONE: (011) 2078-4764 /2078-4707/ 2078- sidney.souza@ingrammicro.com 4200 andre.lacerda@ingrammicro.com Endereço: Av. Piracema, 1341, galpões 03 e 04, parte, Tamboré, CEP 06460-030 – Barueri – SP Dados Bancários: Banco: Banco do Brasil Conta Corrente: 105.141-5 Agência: 1914-3 Dados dos representantes legais para assinatura do Contrato/ARP: Francisco Augusto Zanet Nacionalidade: Brasileira Qualificação: Procurador RG: 9447462 – SSP/SP CPF: 010.602.688-76 Fone: (11) 99335-7697 Dados do representante legal para assinatura do Contrato/ARP: Neiva Maria da Silva Nacionalidade: Brasileira Qualificação: Procuradora RG: 24.476.027-5 – SSP/SP CPF: 157.847.158-36 Fone: (11) 99677-1348 ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ/FILIAL): MATRIZ - INGRAM MICRO TECNOLOGIA e INFORMÁTICA LTDA – CNPJ Nº 06.241.557/0001-09 Endereço: Av. Piracema, 1341, galpões 03 e 04, parte, Tamboré, CEP 06460-030 – Barueri – SP DESCRIÇÃO DO OBJETO OFERTADO: contratação do serviço de garantia de atualização e suporte remoto para as licenças Windows Server em uso no BNDES. INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA www.ingrammicro.com.br').
source_page('doc_ocs_173_2022',32,'Valor Unitário Quantid Valor Valor Total ITEM PART ESPECIFICAÇÃO Anual – (R$) ade Anual – (R$) (R$) NUMBER DO(S) SERVIÇO(S) Serviço de garantia de 680,30 440 1 9EA-00268 atualização e suporte 299.332,00 897.996,00 remoto para Windows Server Datacenter Serviço de garantia de 131,16 344 2 9EM-00263 atualização e suporte 45.119,04 135.357,12 remoto para Windows Server Standard Valor Global – R$ 1.033.353,12(um milhão e trinta e três mil e trezentos e cinquenta e três 1.033.353,12 reais e doze centavos) O Licitante INGRAM MICRO TECNOLOGIA e INFORMÁTICA LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 1.033.353,12(um milhão e trinta e três mil e trezentos e cinquenta e três reais e doze centavos), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Declaro que esta proposta foi elaborada de forma independente. Declaramos ainda ser parceiro autorizado a revender Softwares do Fabricante Microsoft, conforme consta no link a seguir, podendo vender licenciamento de Volume sendo parceiro comprovado (Large Solution Partners), e Parceiro GP (Government Program Partner). https://partner.microsoft.com/pt- br/licensing/parceiros%20lsp. Por fim, o Licitante INGRAM MICRO TECNOLOGIA e INFORMÁTICA LTDA informa que a validade da presente proposta é de 60 (sessenta)dias a partir da data de sua apresentação. Barueri/SP, 12 de julho de 2022. INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA Assinado de forma digital por FRANCISCO AUGUSTO FRANCISCO AUGUSTO NEIVA MARIA DA Assinado de forma digital por NEIVA MARIA DA SILVA:15784715836 ZANET:01060268876 ZANET:01060268876 SILVA:15784715836 Dados: 2022.07.14 12:54:37 -03''00'' ___________________________ Dados: 2022.07.14 14:23:40 -03''00'' ___________________________ Francisco Augusto Zanet Neiva Maria da Silva Procurador Procuradora RG 9447462 SSP/SP RG 24.476.027-5 - SSP/SP CPF 010.602.688-76 CPF 157.847.158-36 INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA www.ingrammicro.com.br').
source_page('doc_ocs_173_2022',33,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Diligência da Contratada na contratual por culpa da serviços de suporte e orientação execução contratual. Contratada. técnica e aplicação de 02. O pagamento referente ao penalidades. período de 1 ano só é efetuado após a comprovação da ativação do Software Assurance no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de suporte e orientação Contrato próprios do risco técnica. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de suporte e orientação das atividades necessárias a técnica. regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. 33').
source_page('doc_ocs_173_2022',34,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação Aumento do custo do produto 01. Reajuste pelo ICTI. e/ou do serviço. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de parceira Período sem cobertura dos 01. Negociação com fabricante comercial do fabricante por serviços de suporte e orientação para manter a prestação do parte da Contratada técnica. serviço. 02. Convocação do segundo colocado no certame. Alterações no modelo de Possível redução no número de 01. Negociação com fabricante comercialização e prestação do incidentes que podem ser para se adequar ao novo serviço pela fabricante abertos e eventual aumento do modelo. custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação do 01. Mapeamento de atualização e/ou correção software customizações e planejamento fornecida nos termos dos na implementação de melhorias serviços de suporte, em do software decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço 34').
source_page('doc_ocs_173_2022',35,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação com necessário, ou ainda de valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. 35').
source_page('doc_ocs_173_2022',36,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA – 06.241.557/0001-09, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 173/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 36').
source_page('doc_ocs_173_2022',37,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 173/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 173/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 173/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o 37').
source_page('doc_ocs_173_2022',38,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 173/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada 38').
source_page('doc_ocs_173_2022',39,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 173/2022. DE ACORDO, Rio de Janeiro, 25 de julho de 2022. NEIVA MARIA DA Assinado de forma digital por NEIVA MARIA DA FRANCISCO Assinado de forma digital por FRANCISCO SILVA:157847158 SILVA:15784715836 AUGUSTO AUGUSTO Dados: 2022.07.27 ZANET:01060268 ZANET:01060268876 36 15:16:05 -03''00'' 876 Dados: 2022.07.27 15:45:02 -03''00'' __________________________________________________ RESPONSÁVEL 39').
source_page('doc_ocs_173_2022',40,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS ______________ , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 173/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 40').
source_page('doc_ocs_173_2022',41,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 173/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 173/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 173/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou 41').
source_page('doc_ocs_173_2022',42,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 173/2022, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, 25 de julho de 2022. ________ RESPONSÁVEL 42').
source_page('doc_ocs_173_2022',43,'ANEXO VI – DECLARAÇÃO DE INEXISTÊNCIA DE IMPEDIMENTOS DE PARTICIPAÇÃO E DE CONTRATAÇÃO Ref.: Pregão Eletrônico nº 026/2022 - BNDES INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA, CNPJ nº 06.241.557/0001- 09, sediada em Barueri, Avenida Piracema, nº 1341, Galpões 3 e 4, parte, Tamboré, CEP 06460-030 - Estado de São Paulo, por intermédio de seu Representante Legal, DECLARA, sob as penas da lei, a inexistência de impedimentos normativos à participação em licitação e/ou contratação com o BNDES ou suas subsidiárias (BNDES Participações S/A – BNDESPAR e a Agência Especial de Financiamento Industrial – FINAME), dentre os quais os previstos no art. 38 da Lei nº 13.303/2016, no Decreto nº 7.203/2010, na Política para Transações com Partes Relacionadas das Empresas do Sistema BNDES (Resolução DIR nº 3.567/2019 - BNDES, atualizada pela Decisão C.A. nº 67/2020 - BNDES) e na Política de Equidade de Gênero e Valorização da Diversidade do BNDES, comprometendo-se, inclusive, a manter a inexistência de impedimentos em relação às normas que venham a substituí-los, I) No tocante à inexistência de impedimentos para participação e contratação, declara que: (v) Não está declarado inidôneo para licitar ou contratar com a União Federal, ou não está cumprindo penalidade de impedimento de licitar e contratar com a União Federal; (vi) Não está cumprindo penalidade de suspensão temporária de participação em licitação e impedimento de contratar com o Sistema BNDES; (vii) Não está proibido de licitar e contratar com a Administração Pública, bem como de receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público; (viii) Não possui administrador, diretor ou sócio / titular detentor de mais de 5% (cinco por cento) do capital social que esteja enquadrado nas hipóteses previstas no artigo 38 da Lei nº 13.303/2016; (ix) Não possui administrador ou sócio / titular com poder de direção que seja cônjuge, companheiro ou parente em linha reta ou colateral, por').
source_page('doc_ocs_173_2022',44,'consanguinidade ou afinidade, até o terceiro grau, de detentor de cargo em comissão ou função de confiança lotado na área do BNDES responsável pela demanda ou contratação ou de autoridade a ele hierarquicamente superior; (x) Não designará, para a execução dos serviços ora contratados, profissionais que sejam cônjuge, companheiro(a) ou parente, em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema BNDES; e (xi) Não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos. II) Quanto à Política para Transações com Partes Relacionadas (Res. DIR 3567/2019 – BNDES), declara que: (i) Não possui em seus quadros de Administração, Diretoria, Conselho ou Acionista/Cotista/Sócio, pessoa que seja Superintendente, Diretor ou membro de Órgão Estatutário no Sistema BNDES, ou em relação a qualquer destes, cônjuge, companheiro, parente, consanguíneo ou afim, até o 2º grau; e (ii) não é controlada por qualquer pessoa referida no inciso (i) acima; (iii) Se compromete a observar as regras dispostas na Política para Transações com Partes Relacionadas do BNDES e a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas no tocante aos impedimentos de participação e contratação. III) Em observância à Política de Equidade de Gênero e Valorização da Diversidade do BNDES (Res. CA 08/2020), declara que: (i) inexiste decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, ou importem em crime contra o meio ambiente.').
source_page('doc_ocs_173_2022',45,'IV) Declara, por fim, que: (i) Disporá, no momento da contratação, de todos os recursos humanos e operacionais necessários à execução do objeto contratado; (ii) se compromete a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas acima; (iii) Está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la. Rio de Janeiro, 25 de julho de 2022. Assinado de forma digital por Assinado de forma digital por FRANCISCO NEIVA MARIA DA NEIVA MARIA DA AUGUSTO FRANCISCO AUGUSTO ZANET:01060268876 SILVA:15784715836 SILVA:15784715836 Dados: 2022.07.26 17:29:35 -03''00'' ZANET:01060268876 Dados: 2022.07.26 20:19:50 -03''00'' Assinatura do representante legal.').
instance_of('contrato_ocs_173_2022','legal_service_agreement').
instance_of('c173_2022_provider','agent').
instance_of('c173_2022_customer','agent').
contract('contrato_ocs_173_2022').
plays_role('c173_2022_provider','hired_service_provider_role','contrato_ocs_173_2022').
plays_role('c173_2022_customer','service_customer_role','contrato_ocs_173_2022').
contract_metadata('contrato_ocs_173_2022','numero_ocs','173/2022').
contract_metadata_source('contrato_ocs_173_2022','numero_ocs','doc_ocs_173_2022',1).
contract_metadata('contrato_ocs_173_2022','numero_sap','4400005104').
contract_metadata_source('contrato_ocs_173_2022','numero_sap','doc_ocs_173_2022',1).
contract_metadata('contrato_ocs_173_2022','contratado','INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA').
contract_metadata_source('contrato_ocs_173_2022','contratado','doc_ocs_173_2022',1).
contract_metadata('contrato_ocs_173_2022','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_173_2022','contratante','doc_ocs_173_2022',1).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00001','Preambulo','CONTRATO SAP Nº 4400005104').
clause_of('c173_2022_main_00001','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',1,'Preambulo','CONTRATO SAP Nº 4400005104').
contract_source_location('doc_ocs_173_2022',1,pages([1])).
contract_provenance('c173_2022_main_00001','doc_ocs_173_2022',paragraphs([1])).
contract_provenance_page('c173_2022_main_00001','doc_ocs_173_2022',pages([1])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA, NA FORMA ABAIXO:').
clause_of('c173_2022_main_00002','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_173_2022',2,pages([1])).
contract_provenance('c173_2022_main_00002','doc_ocs_173_2022',paragraphs([2])).
contract_provenance_page('c173_2022_main_00002','doc_ocs_173_2022',pages([1])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA, com sede na cidade de Barueri, Avenida Piracema, nº 1341, Galpões 3 e 4, parte, Tamboré, CEP 06460-030 - Estado de São Paulo, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 06.241.557/0001-09, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 026/2022 - BNDES, autorizado em 29/06/2022, por intermédio da IP ATI/DESET nº 20/2022, de 22/06/2022, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c173_2022_main_00003','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA, com sede na cidade de Barueri, Avenida Piracema, nº 1341, Galpões 3 e 4, parte, Tamboré, CEP 06460-030 - Estado de São Paulo, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 06.241.557/0001-09, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 026/2022 - BNDES, autorizado em 29/06/2022, por intermédio da IP ATI/DESET nº 20/2022, de 22/06/2022, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_173_2022',3,pages([1])).
contract_provenance('c173_2022_main_00003','doc_ocs_173_2022',paragraphs([3])).
contract_provenance_page('c173_2022_main_00003','doc_ocs_173_2022',pages([1])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de garantia de atualização e suporte remoto para licenças de Windows Server, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 026/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c173_2022_main_00004','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de garantia de atualização e suporte remoto para licenças de Windows Server, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 026/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_173_2022',4,pages([1])).
contract_provenance('c173_2022_main_00004','doc_ocs_173_2022',paragraphs([4])).
contract_provenance_page('c173_2022_main_00004','doc_ocs_173_2022',pages([1])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 36 (trinta e seis) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses.').
clause_of('c173_2022_main_00005','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 36 (trinta e seis) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses.').
contract_source_location('doc_ocs_173_2022',5,pages([2])).
contract_provenance('c173_2022_main_00005','doc_ocs_173_2022',paragraphs([5])).
contract_provenance_page('c173_2022_main_00005','doc_ocs_173_2022',pages([2])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c173_2022_main_00006','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_173_2022',6,pages([2])).
contract_provenance('c173_2022_main_00006','doc_ocs_173_2022',paragraphs([6])).
contract_provenance_page('c173_2022_main_00006','doc_ocs_173_2022',pages([2])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c173_2022_main_00007','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_173_2022',7,pages([2])).
contract_provenance('c173_2022_main_00007','doc_ocs_173_2022',paragraphs([7])).
contract_provenance_page('c173_2022_main_00007','doc_ocs_173_2022',pages([2])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO').
clause_of('c173_2022_main_00008','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_173_2022',8,pages([2])).
contract_provenance('c173_2022_main_00008','doc_ocs_173_2022',paragraphs([8])).
contract_provenance_page('c173_2022_main_00008','doc_ocs_173_2022',pages([2])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c173_2022_main_00009','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_173_2022',9,pages([2])).
contract_provenance('c173_2022_main_00009','doc_ocs_173_2022',paragraphs([9])).
contract_provenance_page('c173_2022_main_00009','doc_ocs_173_2022',pages([2])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c173_2022_main_00010','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_173_2022',10,pages([2])).
contract_provenance('c173_2022_main_00010','doc_ocs_173_2022',paragraphs([10])).
contract_provenance_page('c173_2022_main_00010','doc_ocs_173_2022',pages([2])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c173_2022_main_00011','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_173_2022',11,pages([2])).
contract_provenance('c173_2022_main_00011','doc_ocs_173_2022',paragraphs([11])).
contract_provenance_page('c173_2022_main_00011','doc_ocs_173_2022',pages([2])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c173_2022_main_00012','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_173_2022',12,pages([2])).
contract_provenance('c173_2022_main_00012','doc_ocs_173_2022',paragraphs([12])).
contract_provenance_page('c173_2022_main_00012','doc_ocs_173_2022',pages([2])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00013','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c173_2022_main_00013','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',13,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_173_2022',13,pages([3])).
contract_provenance('c173_2022_main_00013','doc_ocs_173_2022',paragraphs([13])).
contract_provenance_page('c173_2022_main_00013','doc_ocs_173_2022',pages([3])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00014','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.033.353,12 (um milhão e trinta e três mil e trezentos e cinquenta e três reais e doze centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c173_2022_main_00014','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',14,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.033.353,12 (um milhão e trinta e três mil e trezentos e cinquenta e três reais e doze centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_173_2022',14,pages([3])).
contract_provenance('c173_2022_main_00014','doc_ocs_173_2022',paragraphs([14])).
contract_provenance_page('c173_2022_main_00014','doc_ocs_173_2022',pages([3])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00015','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c173_2022_main_00015','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',15,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_173_2022',15,pages([3])).
contract_provenance('c173_2022_main_00015','doc_ocs_173_2022',paragraphs([15])).
contract_provenance_page('c173_2022_main_00015','doc_ocs_173_2022',pages([3])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c173_2022_main_00016','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_173_2022',16,pages([3])).
contract_provenance('c173_2022_main_00016','doc_ocs_173_2022',paragraphs([16])).
contract_provenance_page('c173_2022_main_00016','doc_ocs_173_2022',pages([3])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c173_2022_main_00017','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_173_2022',17,pages([3])).
contract_provenance('c173_2022_main_00017','doc_ocs_173_2022',paragraphs([17])).
contract_provenance_page('c173_2022_main_00017','doc_ocs_173_2022',pages([3])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c173_2022_main_00018','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_173_2022',18,pages([3])).
contract_provenance('c173_2022_main_00018','doc_ocs_173_2022',paragraphs([18])).
contract_provenance_page('c173_2022_main_00018','doc_ocs_173_2022',pages([3])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente e de forma antecipada, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no item 4 do Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c173_2022_main_00019','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',19,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente e de forma antecipada, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no item 4 do Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_173_2022',19,pages([3])).
contract_provenance('c173_2022_main_00019','doc_ocs_173_2022',paragraphs([19])).
contract_provenance_page('c173_2022_main_00019','doc_ocs_173_2022',pages([3])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c173_2022_main_00020','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',20,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_173_2022',20,pages([4])).
contract_provenance('c173_2022_main_00020','doc_ocs_173_2022',paragraphs([20])).
contract_provenance_page('c173_2022_main_00020','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c173_2022_main_00021','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_173_2022',21,pages([4])).
contract_provenance('c173_2022_main_00021','doc_ocs_173_2022',paragraphs([21])).
contract_provenance_page('c173_2022_main_00021','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c173_2022_main_00022','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_173_2022',22,pages([4])).
contract_provenance('c173_2022_main_00022','doc_ocs_173_2022',paragraphs([22])).
contract_provenance_page('c173_2022_main_00022','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c173_2022_main_00023','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_173_2022',23,pages([4])).
contract_provenance('c173_2022_main_00023','doc_ocs_173_2022',paragraphs([23])).
contract_provenance_page('c173_2022_main_00023','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c173_2022_main_00024','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',24,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_173_2022',24,pages([4])).
contract_provenance('c173_2022_main_00024','doc_ocs_173_2022',paragraphs([24])).
contract_provenance_page('c173_2022_main_00024','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c173_2022_main_00025','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',25,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_173_2022',25,pages([4])).
contract_provenance('c173_2022_main_00025','doc_ocs_173_2022',paragraphs([25])).
contract_provenance_page('c173_2022_main_00025','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c173_2022_main_00026','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',26,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_173_2022',26,pages([4])).
contract_provenance('c173_2022_main_00026','doc_ocs_173_2022',paragraphs([26])).
contract_provenance_page('c173_2022_main_00026','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c173_2022_main_00027','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',27,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_173_2022',27,pages([4])).
contract_provenance('c173_2022_main_00027','doc_ocs_173_2022',paragraphs([27])).
contract_provenance_page('c173_2022_main_00027','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c173_2022_main_00028','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',28,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_173_2022',28,pages([4])).
contract_provenance('c173_2022_main_00028','doc_ocs_173_2022',paragraphs([28])).
contract_provenance_page('c173_2022_main_00028','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c173_2022_main_00029','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',29,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_173_2022',29,pages([4])).
contract_provenance('c173_2022_main_00029','doc_ocs_173_2022',paragraphs([29])).
contract_provenance_page('c173_2022_main_00029','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c173_2022_main_00030','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',30,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_173_2022',30,pages([4])).
contract_provenance('c173_2022_main_00030','doc_ocs_173_2022',paragraphs([30])).
contract_provenance_page('c173_2022_main_00030','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c173_2022_main_00031','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',31,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_173_2022',31,pages([4])).
contract_provenance('c173_2022_main_00031','doc_ocs_173_2022',paragraphs([31])).
contract_provenance_page('c173_2022_main_00031','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c173_2022_main_00032','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',32,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_173_2022',32,pages([4])).
contract_provenance('c173_2022_main_00032','doc_ocs_173_2022',paragraphs([32])).
contract_provenance_page('c173_2022_main_00032','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c173_2022_main_00033','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',33,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_173_2022',33,pages([4])).
contract_provenance('c173_2022_main_00033','doc_ocs_173_2022',paragraphs([33])).
contract_provenance_page('c173_2022_main_00033','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c173_2022_main_00034','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',34,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_173_2022',34,pages([4])).
contract_provenance('c173_2022_main_00034','doc_ocs_173_2022',paragraphs([34])).
contract_provenance_page('c173_2022_main_00034','doc_ocs_173_2022',pages([4])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c173_2022_main_00035','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',35,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_173_2022',35,pages([5])).
contract_provenance('c173_2022_main_00035','doc_ocs_173_2022',paragraphs([35])).
contract_provenance_page('c173_2022_main_00035','doc_ocs_173_2022',pages([5])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c173_2022_main_00036','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',36,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_173_2022',36,pages([5])).
contract_provenance('c173_2022_main_00036','doc_ocs_173_2022',paragraphs([36])).
contract_provenance_page('c173_2022_main_00036','doc_ocs_173_2022',pages([5])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c173_2022_main_00037','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_173_2022',37,pages([5])).
contract_provenance('c173_2022_main_00037','doc_ocs_173_2022',paragraphs([37])).
contract_provenance_page('c173_2022_main_00037','doc_ocs_173_2022',pages([5])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c173_2022_main_00038','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_173_2022',38,pages([5])).
contract_provenance('c173_2022_main_00038','doc_ocs_173_2022',paragraphs([38])).
contract_provenance_page('c173_2022_main_00038','doc_ocs_173_2022',pages([5])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c173_2022_main_00039','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',39,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_173_2022',39,pages([5])).
contract_provenance('c173_2022_main_00039','doc_ocs_173_2022',paragraphs([39])).
contract_provenance_page('c173_2022_main_00039','doc_ocs_173_2022',pages([5])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c173_2022_main_00040','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',40,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_173_2022',40,pages([5])).
contract_provenance('c173_2022_main_00040','doc_ocs_173_2022',paragraphs([40])).
contract_provenance_page('c173_2022_main_00040','doc_ocs_173_2022',pages([5])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c173_2022_main_00041','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',41,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_173_2022',41,pages([5])).
contract_provenance('c173_2022_main_00041','doc_ocs_173_2022',paragraphs([41])).
contract_provenance_page('c173_2022_main_00041','doc_ocs_173_2022',pages([5])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c173_2022_main_00042','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_173_2022',42,pages([5])).
contract_provenance('c173_2022_main_00042','doc_ocs_173_2022',paragraphs([42])).
contract_provenance_page('c173_2022_main_00042','doc_ocs_173_2022',pages([5])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c173_2022_main_00043','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',43,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_173_2022',43,pages([5])).
contract_provenance('c173_2022_main_00043','doc_ocs_173_2022',paragraphs([43])).
contract_provenance_page('c173_2022_main_00043','doc_ocs_173_2022',pages([5])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c173_2022_main_00044','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',44,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_173_2022',44,pages([5])).
contract_provenance('c173_2022_main_00044','doc_ocs_173_2022',paragraphs([44])).
contract_provenance_page('c173_2022_main_00044','doc_ocs_173_2022',pages([5])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c173_2022_main_00045','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',45,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_173_2022',45,pages([5])).
contract_provenance('c173_2022_main_00045','doc_ocs_173_2022',paragraphs([45])).
contract_provenance_page('c173_2022_main_00045','doc_ocs_173_2022',pages([5])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c173_2022_main_00046','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',46,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_173_2022',46,pages([6])).
contract_provenance('c173_2022_main_00046','doc_ocs_173_2022',paragraphs([46])).
contract_provenance_page('c173_2022_main_00046','doc_ocs_173_2022',pages([6])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c173_2022_main_00047','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',47,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_173_2022',47,pages([6])).
contract_provenance('c173_2022_main_00047','doc_ocs_173_2022',paragraphs([47])).
contract_provenance_page('c173_2022_main_00047','doc_ocs_173_2022',pages([6])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c173_2022_main_00048','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',48,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_173_2022',48,pages([6])).
contract_provenance('c173_2022_main_00048','doc_ocs_173_2022',paragraphs([48])).
contract_provenance_page('c173_2022_main_00048','doc_ocs_173_2022',pages([6])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c173_2022_main_00049','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',49,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_173_2022',49,pages([6])).
contract_provenance('c173_2022_main_00049','doc_ocs_173_2022',paragraphs([49])).
contract_provenance_page('c173_2022_main_00049','doc_ocs_173_2022',pages([6])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c173_2022_main_00050','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_173_2022',50,pages([6])).
contract_provenance('c173_2022_main_00050','doc_ocs_173_2022',paragraphs([50])).
contract_provenance_page('c173_2022_main_00050','doc_ocs_173_2022',pages([6])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00051','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c173_2022_main_00051','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',51,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_173_2022',51,pages([6])).
contract_provenance('c173_2022_main_00051','doc_ocs_173_2022',paragraphs([51])).
contract_provenance_page('c173_2022_main_00051','doc_ocs_173_2022',pages([6])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00052','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 12/07/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI acumulado, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c173_2022_main_00052','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',52,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 12/07/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI acumulado, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_173_2022',52,pages([6])).
contract_provenance('c173_2022_main_00052','doc_ocs_173_2022',paragraphs([52])).
contract_provenance_page('c173_2022_main_00052','doc_ocs_173_2022',pages([6])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea').
clause_of('c173_2022_main_00053','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea').
contract_source_location('doc_ocs_173_2022',53,pages([6])).
contract_provenance('c173_2022_main_00053','doc_ocs_173_2022',paragraphs([53])).
contract_provenance_page('c173_2022_main_00053','doc_ocs_173_2022',pages([6])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c173_2022_main_00054','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_173_2022',54,pages([7])).
contract_provenance('c173_2022_main_00054','doc_ocs_173_2022',paragraphs([54])).
contract_provenance_page('c173_2022_main_00054','doc_ocs_173_2022',pages([7])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c173_2022_main_00055','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_173_2022',55,pages([7])).
contract_provenance('c173_2022_main_00055','doc_ocs_173_2022',paragraphs([55])).
contract_provenance_page('c173_2022_main_00055','doc_ocs_173_2022',pages([7])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c173_2022_main_00056','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_173_2022',56,pages([7])).
contract_provenance('c173_2022_main_00056','doc_ocs_173_2022',paragraphs([56])).
contract_provenance_page('c173_2022_main_00056','doc_ocs_173_2022',pages([7])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c173_2022_main_00057','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_173_2022',57,pages([7])).
contract_provenance('c173_2022_main_00057','doc_ocs_173_2022',paragraphs([57])).
contract_provenance_page('c173_2022_main_00057','doc_ocs_173_2022',pages([7])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c173_2022_main_00058','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_173_2022',58,pages([7])).
contract_provenance('c173_2022_main_00058','doc_ocs_173_2022',paragraphs([58])).
contract_provenance_page('c173_2022_main_00058','doc_ocs_173_2022',pages([7])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c173_2022_main_00059','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_173_2022',59,pages([7])).
contract_provenance('c173_2022_main_00059','doc_ocs_173_2022',paragraphs([59])).
contract_provenance_page('c173_2022_main_00059','doc_ocs_173_2022',pages([7])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c173_2022_main_00060','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_173_2022',60,pages([7])).
contract_provenance('c173_2022_main_00060','doc_ocs_173_2022',paragraphs([60])).
contract_provenance_page('c173_2022_main_00060','doc_ocs_173_2022',pages([7])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c173_2022_main_00061','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_173_2022',61,pages([7])).
contract_provenance('c173_2022_main_00061','doc_ocs_173_2022',paragraphs([61])).
contract_provenance_page('c173_2022_main_00061','doc_ocs_173_2022',pages([7])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c173_2022_main_00062','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_173_2022',62,pages([7])).
contract_provenance('c173_2022_main_00062','doc_ocs_173_2022',paragraphs([62])).
contract_provenance_page('c173_2022_main_00062','doc_ocs_173_2022',pages([7])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c173_2022_main_00063','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_173_2022',63,pages([8])).
contract_provenance('c173_2022_main_00063','doc_ocs_173_2022',paragraphs([63])).
contract_provenance_page('c173_2022_main_00063','doc_ocs_173_2022',pages([8])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c173_2022_main_00064','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_173_2022',64,pages([8])).
contract_provenance('c173_2022_main_00064','doc_ocs_173_2022',paragraphs([64])).
contract_provenance_page('c173_2022_main_00064','doc_ocs_173_2022',pages([8])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c173_2022_main_00065','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_173_2022',65,pages([8])).
contract_provenance('c173_2022_main_00065','doc_ocs_173_2022',paragraphs([65])).
contract_provenance_page('c173_2022_main_00065','doc_ocs_173_2022',pages([8])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c173_2022_main_00066','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_173_2022',66,pages([8])).
contract_provenance('c173_2022_main_00066','doc_ocs_173_2022',paragraphs([66])).
contract_provenance_page('c173_2022_main_00066','doc_ocs_173_2022',pages([8])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c173_2022_main_00067','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_173_2022',67,pages([8])).
contract_provenance('c173_2022_main_00067','doc_ocs_173_2022',paragraphs([67])).
contract_provenance_page('c173_2022_main_00067','doc_ocs_173_2022',pages([8])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00068','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c173_2022_main_00068','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',68,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_173_2022',68,pages([8])).
contract_provenance('c173_2022_main_00068','doc_ocs_173_2022',paragraphs([68])).
contract_provenance_page('c173_2022_main_00068','doc_ocs_173_2022',pages([8])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00069','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c173_2022_main_00069','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',69,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_173_2022',69,pages([8])).
contract_provenance('c173_2022_main_00069','doc_ocs_173_2022',paragraphs([69])).
contract_provenance_page('c173_2022_main_00069','doc_ocs_173_2022',pages([8])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00070','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c173_2022_main_00070','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',70,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_173_2022',70,pages([8])).
contract_provenance('c173_2022_main_00070','doc_ocs_173_2022',paragraphs([70])).
contract_provenance_page('c173_2022_main_00070','doc_ocs_173_2022',pages([8])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00071','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 51.667,65 (cinquenta e um mil, seiscentos e sessenta e sete reais e sessenta e cinco centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c173_2022_main_00071','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',71,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 51.667,65 (cinquenta e um mil, seiscentos e sessenta e sete reais e sessenta e cinco centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_173_2022',71,pages([8])).
contract_provenance('c173_2022_main_00071','doc_ocs_173_2022',paragraphs([71])).
contract_provenance_page('c173_2022_main_00071','doc_ocs_173_2022',pages([8])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00072','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c173_2022_main_00072','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',72,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_173_2022',72,pages([9])).
contract_provenance('c173_2022_main_00072','doc_ocs_173_2022',paragraphs([72])).
contract_provenance_page('c173_2022_main_00072','doc_ocs_173_2022',pages([9])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00073','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c173_2022_main_00073','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',73,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_173_2022',73,pages([9])).
contract_provenance('c173_2022_main_00073','doc_ocs_173_2022',paragraphs([73])).
contract_provenance_page('c173_2022_main_00073','doc_ocs_173_2022',pages([9])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c173_2022_main_00074','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_173_2022',74,pages([9])).
contract_provenance('c173_2022_main_00074','doc_ocs_173_2022',paragraphs([74])).
contract_provenance_page('c173_2022_main_00074','doc_ocs_173_2022',pages([9])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c173_2022_main_00075','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_173_2022',75,pages([9])).
contract_provenance('c173_2022_main_00075','doc_ocs_173_2022',paragraphs([75])).
contract_provenance_page('c173_2022_main_00075','doc_ocs_173_2022',pages([9])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c173_2022_main_00076','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_173_2022',76,pages([9])).
contract_provenance('c173_2022_main_00076','doc_ocs_173_2022',paragraphs([76])).
contract_provenance_page('c173_2022_main_00076','doc_ocs_173_2022',pages([9])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c173_2022_main_00077','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_173_2022',77,pages([10])).
contract_provenance('c173_2022_main_00077','doc_ocs_173_2022',paragraphs([77])).
contract_provenance_page('c173_2022_main_00077','doc_ocs_173_2022',pages([10])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c173_2022_main_00078','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_173_2022',78,pages([10])).
contract_provenance('c173_2022_main_00078','doc_ocs_173_2022',paragraphs([78])).
contract_provenance_page('c173_2022_main_00078','doc_ocs_173_2022',pages([10])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00079','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c173_2022_main_00079','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',79,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_173_2022',79,pages([10])).
contract_provenance('c173_2022_main_00079','doc_ocs_173_2022',paragraphs([79])).
contract_provenance_page('c173_2022_main_00079','doc_ocs_173_2022',pages([10])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00080','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c173_2022_main_00080','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',80,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_173_2022',80,pages([10])).
contract_provenance('c173_2022_main_00080','doc_ocs_173_2022',paragraphs([80])).
contract_provenance_page('c173_2022_main_00080','doc_ocs_173_2022',pages([10])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00081','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c173_2022_main_00081','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',81,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_173_2022',81,pages([10])).
contract_provenance('c173_2022_main_00081','doc_ocs_173_2022',paragraphs([81])).
contract_provenance_page('c173_2022_main_00081','doc_ocs_173_2022',pages([10])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00082','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c173_2022_main_00082','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',82,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_173_2022',82,pages([10])).
contract_provenance('c173_2022_main_00082','doc_ocs_173_2022',paragraphs([82])).
contract_provenance_page('c173_2022_main_00082','doc_ocs_173_2022',pages([10])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00083','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c173_2022_main_00083','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',83,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_173_2022',83,pages([10])).
contract_provenance('c173_2022_main_00083','doc_ocs_173_2022',paragraphs([83])).
contract_provenance_page('c173_2022_main_00083','doc_ocs_173_2022',pages([10])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00084','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c173_2022_main_00084','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',84,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_173_2022',84,pages([10])).
contract_provenance('c173_2022_main_00084','doc_ocs_173_2022',paragraphs([84])).
contract_provenance_page('c173_2022_main_00084','doc_ocs_173_2022',pages([10])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00085','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c173_2022_main_00085','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',85,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_173_2022',85,pages([10])).
contract_provenance('c173_2022_main_00085','doc_ocs_173_2022',paragraphs([85])).
contract_provenance_page('c173_2022_main_00085','doc_ocs_173_2022',pages([10])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00086','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of('c173_2022_main_00086','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',86,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location('doc_ocs_173_2022',86,pages([10])).
contract_provenance('c173_2022_main_00086','doc_ocs_173_2022',paragraphs([86])).
contract_provenance_page('c173_2022_main_00086','doc_ocs_173_2022',pages([10])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00087','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c173_2022_main_00087','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',87,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_173_2022',87,pages([11])).
contract_provenance('c173_2022_main_00087','doc_ocs_173_2022',paragraphs([87])).
contract_provenance_page('c173_2022_main_00087','doc_ocs_173_2022',pages([11])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00088','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c173_2022_main_00088','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',88,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_173_2022',88,pages([11])).
contract_provenance('c173_2022_main_00088','doc_ocs_173_2022',paragraphs([88])).
contract_provenance_page('c173_2022_main_00088','doc_ocs_173_2022',pages([11])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00089','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c173_2022_main_00089','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',89,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_173_2022',89,pages([11])).
contract_provenance('c173_2022_main_00089','doc_ocs_173_2022',paragraphs([89])).
contract_provenance_page('c173_2022_main_00089','doc_ocs_173_2022',pages([11])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c173_2022_main_00090','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',90,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_173_2022',90,pages([11])).
contract_provenance('c173_2022_main_00090','doc_ocs_173_2022',paragraphs([90])).
contract_provenance_page('c173_2022_main_00090','doc_ocs_173_2022',pages([11])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c173_2022_main_00091','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',91,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_173_2022',91,pages([11])).
contract_provenance('c173_2022_main_00091','doc_ocs_173_2022',paragraphs([91])).
contract_provenance_page('c173_2022_main_00091','doc_ocs_173_2022',pages([11])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, inclusive a capacitação dos profissionais de seu sucessor, a fim de que o objeto contratado não seja interrompido;').
clause_of('c173_2022_main_00092','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, inclusive a capacitação dos profissionais de seu sucessor, a fim de que o objeto contratado não seja interrompido;').
contract_source_location('doc_ocs_173_2022',92,pages([11])).
contract_provenance('c173_2022_main_00092','doc_ocs_173_2022',paragraphs([92])).
contract_provenance_page('c173_2022_main_00092','doc_ocs_173_2022',pages([11])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c173_2022_main_00093','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_173_2022',93,pages([11])).
contract_provenance('c173_2022_main_00093','doc_ocs_173_2022',paragraphs([93])).
contract_provenance_page('c173_2022_main_00093','doc_ocs_173_2022',pages([11])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c173_2022_main_00094','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_173_2022',94,pages([11])).
contract_provenance('c173_2022_main_00094','doc_ocs_173_2022',paragraphs([94])).
contract_provenance_page('c173_2022_main_00094','doc_ocs_173_2022',pages([11])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c173_2022_main_00095','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_173_2022',95,pages([11])).
contract_provenance('c173_2022_main_00095','doc_ocs_173_2022',paragraphs([95])).
contract_provenance_page('c173_2022_main_00095','doc_ocs_173_2022',pages([11])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00096','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c173_2022_main_00096','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',96,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_173_2022',96,pages([11])).
contract_provenance('c173_2022_main_00096','doc_ocs_173_2022',paragraphs([96])).
contract_provenance_page('c173_2022_main_00096','doc_ocs_173_2022',pages([11])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00097','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c173_2022_main_00097','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',97,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_173_2022',97,pages([12])).
contract_provenance('c173_2022_main_00097','doc_ocs_173_2022',paragraphs([97])).
contract_provenance_page('c173_2022_main_00097','doc_ocs_173_2022',pages([12])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00098','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c173_2022_main_00098','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',98,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_173_2022',98,pages([12])).
contract_provenance('c173_2022_main_00098','doc_ocs_173_2022',paragraphs([98])).
contract_provenance_page('c173_2022_main_00098','doc_ocs_173_2022',pages([12])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00099','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c173_2022_main_00099','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',99,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_173_2022',99,pages([12])).
contract_provenance('c173_2022_main_00099','doc_ocs_173_2022',paragraphs([99])).
contract_provenance_page('c173_2022_main_00099','doc_ocs_173_2022',pages([12])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00100','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c173_2022_main_00100','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',100,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_173_2022',100,pages([12])).
contract_provenance('c173_2022_main_00100','doc_ocs_173_2022',paragraphs([100])).
contract_provenance_page('c173_2022_main_00100','doc_ocs_173_2022',pages([12])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00101','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c173_2022_main_00101','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',101,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_173_2022',101,pages([12])).
contract_provenance('c173_2022_main_00101','doc_ocs_173_2022',paragraphs([101])).
contract_provenance_page('c173_2022_main_00101','doc_ocs_173_2022',pages([12])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00102','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c173_2022_main_00102','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',102,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_173_2022',102,pages([12])).
contract_provenance('c173_2022_main_00102','doc_ocs_173_2022',paragraphs([102])).
contract_provenance_page('c173_2022_main_00102','doc_ocs_173_2022',pages([12])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00103','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c173_2022_main_00103','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',103,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_173_2022',103,pages([12])).
contract_provenance('c173_2022_main_00103','doc_ocs_173_2022',paragraphs([103])).
contract_provenance_page('c173_2022_main_00103','doc_ocs_173_2022',pages([12])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00104','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c173_2022_main_00104','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',104,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_173_2022',104,pages([12])).
contract_provenance('c173_2022_main_00104','doc_ocs_173_2022',paragraphs([104])).
contract_provenance_page('c173_2022_main_00104','doc_ocs_173_2022',pages([12])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00105','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c173_2022_main_00105','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',105,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_173_2022',105,pages([12])).
contract_provenance('c173_2022_main_00105','doc_ocs_173_2022',paragraphs([105])).
contract_provenance_page('c173_2022_main_00105','doc_ocs_173_2022',pages([12])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00106','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c173_2022_main_00106','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',106,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_173_2022',106,pages([13])).
contract_provenance('c173_2022_main_00106','doc_ocs_173_2022',paragraphs([106])).
contract_provenance_page('c173_2022_main_00106','doc_ocs_173_2022',pages([13])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00107','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c173_2022_main_00107','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',107,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_173_2022',107,pages([13])).
contract_provenance('c173_2022_main_00107','doc_ocs_173_2022',paragraphs([107])).
contract_provenance_page('c173_2022_main_00107','doc_ocs_173_2022',pages([13])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00108','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c173_2022_main_00108','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',108,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_173_2022',108,pages([13])).
contract_provenance('c173_2022_main_00108','doc_ocs_173_2022',paragraphs([108])).
contract_provenance_page('c173_2022_main_00108','doc_ocs_173_2022',pages([13])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00109','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c173_2022_main_00109','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',109,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_173_2022',109,pages([13])).
contract_provenance('c173_2022_main_00109','doc_ocs_173_2022',paragraphs([109])).
contract_provenance_page('c173_2022_main_00109','doc_ocs_173_2022',pages([13])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00110','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c173_2022_main_00110','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',110,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_173_2022',110,pages([13])).
contract_provenance('c173_2022_main_00110','doc_ocs_173_2022',paragraphs([110])).
contract_provenance_page('c173_2022_main_00110','doc_ocs_173_2022',pages([13])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00111','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c173_2022_main_00111','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',111,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_173_2022',111,pages([13])).
contract_provenance('c173_2022_main_00111','doc_ocs_173_2022',paragraphs([111])).
contract_provenance_page('c173_2022_main_00111','doc_ocs_173_2022',pages([13])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00112','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c173_2022_main_00112','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',112,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_173_2022',112,pages([13])).
contract_provenance('c173_2022_main_00112','doc_ocs_173_2022',paragraphs([112])).
contract_provenance_page('c173_2022_main_00112','doc_ocs_173_2022',pages([13])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00113','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c173_2022_main_00113','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',113,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_173_2022',113,pages([13])).
contract_provenance('c173_2022_main_00113','doc_ocs_173_2022',paragraphs([113])).
contract_provenance_page('c173_2022_main_00113','doc_ocs_173_2022',pages([13])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00114','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c173_2022_main_00114','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',114,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_173_2022',114,pages([14])).
contract_provenance('c173_2022_main_00114','doc_ocs_173_2022',paragraphs([114])).
contract_provenance_page('c173_2022_main_00114','doc_ocs_173_2022',pages([14])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00115','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c173_2022_main_00115','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',115,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_173_2022',115,pages([14])).
contract_provenance('c173_2022_main_00115','doc_ocs_173_2022',paragraphs([115])).
contract_provenance_page('c173_2022_main_00115','doc_ocs_173_2022',pages([14])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00116','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c173_2022_main_00116','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',116,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_173_2022',116,pages([14])).
contract_provenance('c173_2022_main_00116','doc_ocs_173_2022',paragraphs([116])).
contract_provenance_page('c173_2022_main_00116','doc_ocs_173_2022',pages([14])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00117','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c173_2022_main_00117','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',117,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_173_2022',117,pages([14])).
contract_provenance('c173_2022_main_00117','doc_ocs_173_2022',paragraphs([117])).
contract_provenance_page('c173_2022_main_00117','doc_ocs_173_2022',pages([14])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00118','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
clause_of('c173_2022_main_00118','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',118,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
contract_source_location('doc_ocs_173_2022',118,pages([14])).
contract_provenance('c173_2022_main_00118','doc_ocs_173_2022',paragraphs([118])).
contract_provenance_page('c173_2022_main_00118','doc_ocs_173_2022',pages([14])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00119','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c173_2022_main_00119','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',119,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_173_2022',119,pages([14])).
contract_provenance('c173_2022_main_00119','doc_ocs_173_2022',paragraphs([119])).
contract_provenance_page('c173_2022_main_00119','doc_ocs_173_2022',pages([14])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00120','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c173_2022_main_00120','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',120,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_173_2022',120,pages([14])).
contract_provenance('c173_2022_main_00120','doc_ocs_173_2022',paragraphs([120])).
contract_provenance_page('c173_2022_main_00120','doc_ocs_173_2022',pages([14])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00121','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c173_2022_main_00121','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',121,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_173_2022',121,pages([14])).
contract_provenance('c173_2022_main_00121','doc_ocs_173_2022',paragraphs([121])).
contract_provenance_page('c173_2022_main_00121','doc_ocs_173_2022',pages([14])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00122','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na').
clause_of('c173_2022_main_00122','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',122,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na').
contract_source_location('doc_ocs_173_2022',122,pages([14])).
contract_provenance('c173_2022_main_00122','doc_ocs_173_2022',paragraphs([122])).
contract_provenance_page('c173_2022_main_00122','doc_ocs_173_2022',pages([14])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00123','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c173_2022_main_00123','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',123,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_173_2022',123,pages([15])).
contract_provenance('c173_2022_main_00123','doc_ocs_173_2022',paragraphs([123])).
contract_provenance_page('c173_2022_main_00123','doc_ocs_173_2022',pages([15])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00124','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c173_2022_main_00124','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',124,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_173_2022',124,pages([15])).
contract_provenance('c173_2022_main_00124','doc_ocs_173_2022',paragraphs([124])).
contract_provenance_page('c173_2022_main_00124','doc_ocs_173_2022',pages([15])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00125','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c173_2022_main_00125','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',125,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_173_2022',125,pages([15])).
contract_provenance('c173_2022_main_00125','doc_ocs_173_2022',paragraphs([125])).
contract_provenance_page('c173_2022_main_00125','doc_ocs_173_2022',pages([15])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00126','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c173_2022_main_00126','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',126,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_173_2022',126,pages([15])).
contract_provenance('c173_2022_main_00126','doc_ocs_173_2022',paragraphs([126])).
contract_provenance_page('c173_2022_main_00126','doc_ocs_173_2022',pages([15])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00127','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c173_2022_main_00127','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',127,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_173_2022',127,pages([15])).
contract_provenance('c173_2022_main_00127','doc_ocs_173_2022',paragraphs([127])).
contract_provenance_page('c173_2022_main_00127','doc_ocs_173_2022',pages([15])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00128','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c173_2022_main_00128','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',128,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_173_2022',128,pages([15])).
contract_provenance('c173_2022_main_00128','doc_ocs_173_2022',paragraphs([128])).
contract_provenance_page('c173_2022_main_00128','doc_ocs_173_2022',pages([15])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00129','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c173_2022_main_00129','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',129,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_173_2022',129,pages([15])).
contract_provenance('c173_2022_main_00129','doc_ocs_173_2022',paragraphs([129])).
contract_provenance_page('c173_2022_main_00129','doc_ocs_173_2022',pages([15])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00130','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c173_2022_main_00130','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',130,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_173_2022',130,pages([15])).
contract_provenance('c173_2022_main_00130','doc_ocs_173_2022',paragraphs([130])).
contract_provenance_page('c173_2022_main_00130','doc_ocs_173_2022',pages([15])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00131','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c173_2022_main_00131','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',131,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_173_2022',131,pages([16])).
contract_provenance('c173_2022_main_00131','doc_ocs_173_2022',paragraphs([131])).
contract_provenance_page('c173_2022_main_00131','doc_ocs_173_2022',pages([16])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00132','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c173_2022_main_00132','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',132,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_173_2022',132,pages([16])).
contract_provenance('c173_2022_main_00132','doc_ocs_173_2022',paragraphs([132])).
contract_provenance_page('c173_2022_main_00132','doc_ocs_173_2022',pages([16])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00133','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c173_2022_main_00133','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',133,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_173_2022',133,pages([16])).
contract_provenance('c173_2022_main_00133','doc_ocs_173_2022',paragraphs([133])).
contract_provenance_page('c173_2022_main_00133','doc_ocs_173_2022',pages([16])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00134','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c173_2022_main_00134','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',134,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_173_2022',134,pages([16])).
contract_provenance('c173_2022_main_00134','doc_ocs_173_2022',paragraphs([134])).
contract_provenance_page('c173_2022_main_00134','doc_ocs_173_2022',pages([16])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00135','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c173_2022_main_00135','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',135,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_173_2022',135,pages([16])).
contract_provenance('c173_2022_main_00135','doc_ocs_173_2022',paragraphs([135])).
contract_provenance_page('c173_2022_main_00135','doc_ocs_173_2022',pages([16])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00136','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c173_2022_main_00136','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',136,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_173_2022',136,pages([16])).
contract_provenance('c173_2022_main_00136','doc_ocs_173_2022',paragraphs([136])).
contract_provenance_page('c173_2022_main_00136','doc_ocs_173_2022',pages([16])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00137','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c173_2022_main_00137','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',137,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_173_2022',137,pages([16])).
contract_provenance('c173_2022_main_00137','doc_ocs_173_2022',paragraphs([137])).
contract_provenance_page('c173_2022_main_00137','doc_ocs_173_2022',pages([16])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00138','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Roberto Paes Nemirovsky, que atualmente exerce a função de Gerente da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c173_2022_main_00138','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',138,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Roberto Paes Nemirovsky, que atualmente exerce a função de Gerente da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_173_2022',138,pages([17])).
contract_provenance('c173_2022_main_00138','doc_ocs_173_2022',paragraphs([138])).
contract_provenance_page('c173_2022_main_00138','doc_ocs_173_2022',pages([17])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00139','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função de gerente;').
clause_of('c173_2022_main_00139','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',139,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função de gerente;').
contract_source_location('doc_ocs_173_2022',139,pages([17])).
contract_provenance('c173_2022_main_00139','doc_ocs_173_2022',paragraphs([139])).
contract_provenance_page('c173_2022_main_00139','doc_ocs_173_2022',pages([17])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00140','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c173_2022_main_00140','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',140,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_173_2022',140,pages([17])).
contract_provenance('c173_2022_main_00140','doc_ocs_173_2022',paragraphs([140])).
contract_provenance_page('c173_2022_main_00140','doc_ocs_173_2022',pages([17])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00141','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c173_2022_main_00141','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',141,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_173_2022',141,pages([17])).
contract_provenance('c173_2022_main_00141','doc_ocs_173_2022',paragraphs([141])).
contract_provenance_page('c173_2022_main_00141','doc_ocs_173_2022',pages([17])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00142','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c173_2022_main_00142','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',142,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_173_2022',142,pages([17])).
contract_provenance('c173_2022_main_00142','doc_ocs_173_2022',paragraphs([142])).
contract_provenance_page('c173_2022_main_00142','doc_ocs_173_2022',pages([17])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00143','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c173_2022_main_00143','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',143,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_173_2022',143,pages([17])).
contract_provenance('c173_2022_main_00143','doc_ocs_173_2022',paragraphs([143])).
contract_provenance_page('c173_2022_main_00143','doc_ocs_173_2022',pages([17])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00144','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c173_2022_main_00144','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',144,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_173_2022',144,pages([17])).
contract_provenance('c173_2022_main_00144','doc_ocs_173_2022',paragraphs([144])).
contract_provenance_page('c173_2022_main_00144','doc_ocs_173_2022',pages([17])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00145','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c173_2022_main_00145','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',145,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_173_2022',145,pages([17])).
contract_provenance('c173_2022_main_00145','doc_ocs_173_2022',paragraphs([145])).
contract_provenance_page('c173_2022_main_00145','doc_ocs_173_2022',pages([17])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00146','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c173_2022_main_00146','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',146,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_173_2022',146,pages([17])).
contract_provenance('c173_2022_main_00146','doc_ocs_173_2022',paragraphs([146])).
contract_provenance_page('c173_2022_main_00146','doc_ocs_173_2022',pages([17])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00147','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser').
clause_of('c173_2022_main_00147','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',147,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser').
contract_source_location('doc_ocs_173_2022',147,pages([17])).
contract_provenance('c173_2022_main_00147','doc_ocs_173_2022',paragraphs([147])).
contract_provenance_page('c173_2022_main_00147','doc_ocs_173_2022',pages([17])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00148','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c173_2022_main_00148','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',148,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_173_2022',148,pages([18])).
contract_provenance('c173_2022_main_00148','doc_ocs_173_2022',paragraphs([148])).
contract_provenance_page('c173_2022_main_00148','doc_ocs_173_2022',pages([18])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00149','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, conforme modelo constante no Anexo VI a este instrumento, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c173_2022_main_00149','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',149,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, conforme modelo constante no Anexo VI a este instrumento, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_173_2022',149,pages([18])).
contract_provenance('c173_2022_main_00149','doc_ocs_173_2022',paragraphs([149])).
contract_provenance_page('c173_2022_main_00149','doc_ocs_173_2022',pages([18])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00150','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c173_2022_main_00150','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',150,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_173_2022',150,pages([18])).
contract_provenance('c173_2022_main_00150','doc_ocs_173_2022',paragraphs([150])).
contract_provenance_page('c173_2022_main_00150','doc_ocs_173_2022',pages([18])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00151','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c173_2022_main_00151','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',151,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_173_2022',151,pages([18])).
contract_provenance('c173_2022_main_00151','doc_ocs_173_2022',paragraphs([151])).
contract_provenance_page('c173_2022_main_00151','doc_ocs_173_2022',pages([18])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00152','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c173_2022_main_00152','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',152,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_173_2022',152,pages([18])).
contract_provenance('c173_2022_main_00152','doc_ocs_173_2022',paragraphs([152])).
contract_provenance_page('c173_2022_main_00152','doc_ocs_173_2022',pages([18])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00153','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c173_2022_main_00153','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',153,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_173_2022',153,pages([18])).
contract_provenance('c173_2022_main_00153','doc_ocs_173_2022',paragraphs([153])).
contract_provenance_page('c173_2022_main_00153','doc_ocs_173_2022',pages([18])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00154','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c173_2022_main_00154','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',154,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_173_2022',154,pages([18])).
contract_provenance('c173_2022_main_00154','doc_ocs_173_2022',paragraphs([154])).
contract_provenance_page('c173_2022_main_00154','doc_ocs_173_2022',pages([18])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00155','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c173_2022_main_00155','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',155,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_173_2022',155,pages([18])).
contract_provenance('c173_2022_main_00155','doc_ocs_173_2022',paragraphs([155])).
contract_provenance_page('c173_2022_main_00155','doc_ocs_173_2022',pages([18])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00156','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c173_2022_main_00156','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',156,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_173_2022',156,pages([18])).
contract_provenance('c173_2022_main_00156','doc_ocs_173_2022',paragraphs([156])).
contract_provenance_page('c173_2022_main_00156','doc_ocs_173_2022',pages([18])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00157','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
clause_of('c173_2022_main_00157','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',157,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_173_2022',157,pages([18])).
contract_provenance('c173_2022_main_00157','doc_ocs_173_2022',paragraphs([157])).
contract_provenance_page('c173_2022_main_00157','doc_ocs_173_2022',pages([18])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00158','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c173_2022_main_00158','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',158,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_173_2022',158,pages([18])).
contract_provenance('c173_2022_main_00158','doc_ocs_173_2022',paragraphs([158])).
contract_provenance_page('c173_2022_main_00158','doc_ocs_173_2022',pages([18])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00159','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c173_2022_main_00159','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',159,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_173_2022',159,pages([19])).
contract_provenance('c173_2022_main_00159','doc_ocs_173_2022',paragraphs([159])).
contract_provenance_page('c173_2022_main_00159','doc_ocs_173_2022',pages([19])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00160','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c173_2022_main_00160','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',160,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_173_2022',160,pages([19])).
contract_provenance('c173_2022_main_00160','doc_ocs_173_2022',paragraphs([160])).
contract_provenance_page('c173_2022_main_00160','doc_ocs_173_2022',pages([19])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00161','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c173_2022_main_00161','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',161,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_173_2022',161,pages([19])).
contract_provenance('c173_2022_main_00161','doc_ocs_173_2022',paragraphs([161])).
contract_provenance_page('c173_2022_main_00161','doc_ocs_173_2022',pages([19])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00162','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c173_2022_main_00162','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',162,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_173_2022',162,pages([19])).
contract_provenance('c173_2022_main_00162','doc_ocs_173_2022',paragraphs([162])).
contract_provenance_page('c173_2022_main_00162','doc_ocs_173_2022',pages([19])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00163','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c173_2022_main_00163','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',163,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_173_2022',163,pages([19])).
contract_provenance('c173_2022_main_00163','doc_ocs_173_2022',paragraphs([163])).
contract_provenance_page('c173_2022_main_00163','doc_ocs_173_2022',pages([19])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00164','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c173_2022_main_00164','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',164,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_173_2022',164,pages([19])).
contract_provenance('c173_2022_main_00164','doc_ocs_173_2022',paragraphs([164])).
contract_provenance_page('c173_2022_main_00164','doc_ocs_173_2022',pages([19])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00165','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
clause_of('c173_2022_main_00165','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',165,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_173_2022',165,pages([19])).
contract_provenance('c173_2022_main_00165','doc_ocs_173_2022',paragraphs([165])).
contract_provenance_page('c173_2022_main_00165','doc_ocs_173_2022',pages([19])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00166','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c173_2022_main_00166','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',166,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_173_2022',166,pages([19])).
contract_provenance('c173_2022_main_00166','doc_ocs_173_2022',paragraphs([166])).
contract_provenance_page('c173_2022_main_00166','doc_ocs_173_2022',pages([19])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00167','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c173_2022_main_00167','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',167,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_173_2022',167,pages([19])).
contract_provenance('c173_2022_main_00167','doc_ocs_173_2022',paragraphs([167])).
contract_provenance_page('c173_2022_main_00167','doc_ocs_173_2022',pages([19])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00168','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c173_2022_main_00168','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',168,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_173_2022',168,pages([19])).
contract_provenance('c173_2022_main_00168','doc_ocs_173_2022',paragraphs([168])).
contract_provenance_page('c173_2022_main_00168','doc_ocs_173_2022',pages([19])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00169','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c173_2022_main_00169','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',169,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_173_2022',169,pages([19])).
contract_provenance('c173_2022_main_00169','doc_ocs_173_2022',paragraphs([169])).
contract_provenance_page('c173_2022_main_00169','doc_ocs_173_2022',pages([19])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00170','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de').
clause_of('c173_2022_main_00170','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',170,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de').
contract_source_location('doc_ocs_173_2022',170,pages([19])).
contract_provenance('c173_2022_main_00170','doc_ocs_173_2022',paragraphs([170])).
contract_provenance_page('c173_2022_main_00170','doc_ocs_173_2022',pages([19])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00171','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','atos ilícitos praticados.').
clause_of('c173_2022_main_00171','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',171,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','atos ilícitos praticados.').
contract_source_location('doc_ocs_173_2022',171,pages([20])).
contract_provenance('c173_2022_main_00171','doc_ocs_173_2022',paragraphs([171])).
contract_provenance_page('c173_2022_main_00171','doc_ocs_173_2022',pages([20])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00172','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c173_2022_main_00172','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',172,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_173_2022',172,pages([20])).
contract_provenance('c173_2022_main_00172','doc_ocs_173_2022',paragraphs([172])).
contract_provenance_page('c173_2022_main_00172','doc_ocs_173_2022',pages([20])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00173','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c173_2022_main_00173','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',173,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_173_2022',173,pages([20])).
contract_provenance('c173_2022_main_00173','doc_ocs_173_2022',paragraphs([173])).
contract_provenance_page('c173_2022_main_00173','doc_ocs_173_2022',pages([20])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00174','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c173_2022_main_00174','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',174,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_173_2022',174,pages([20])).
contract_provenance('c173_2022_main_00174','doc_ocs_173_2022',paragraphs([174])).
contract_provenance_page('c173_2022_main_00174','doc_ocs_173_2022',pages([20])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00175','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c173_2022_main_00175','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',175,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_173_2022',175,pages([20])).
contract_provenance('c173_2022_main_00175','doc_ocs_173_2022',paragraphs([175])).
contract_provenance_page('c173_2022_main_00175','doc_ocs_173_2022',pages([20])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00176','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c173_2022_main_00176','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',176,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_173_2022',176,pages([20])).
contract_provenance('c173_2022_main_00176','doc_ocs_173_2022',paragraphs([176])).
contract_provenance_page('c173_2022_main_00176','doc_ocs_173_2022',pages([20])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00177','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c173_2022_main_00177','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',177,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_173_2022',177,pages([20])).
contract_provenance('c173_2022_main_00177','doc_ocs_173_2022',paragraphs([177])).
contract_provenance_page('c173_2022_main_00177','doc_ocs_173_2022',pages([20])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00178','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c173_2022_main_00178','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',178,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_173_2022',178,pages([20])).
contract_provenance('c173_2022_main_00178','doc_ocs_173_2022',paragraphs([178])).
contract_provenance_page('c173_2022_main_00178','doc_ocs_173_2022',pages([20])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00179','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c173_2022_main_00179','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',179,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_173_2022',179,pages([20])).
contract_provenance('c173_2022_main_00179','doc_ocs_173_2022',paragraphs([179])).
contract_provenance_page('c173_2022_main_00179','doc_ocs_173_2022',pages([20])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00180','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c173_2022_main_00180','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',180,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_173_2022',180,pages([20])).
contract_provenance('c173_2022_main_00180','doc_ocs_173_2022',paragraphs([180])).
contract_provenance_page('c173_2022_main_00180','doc_ocs_173_2022',pages([20])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00181','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário').
clause_of('c173_2022_main_00181','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',181,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário').
contract_source_location('doc_ocs_173_2022',181,pages([20])).
contract_provenance('c173_2022_main_00181','doc_ocs_173_2022',paragraphs([181])).
contract_provenance_page('c173_2022_main_00181','doc_ocs_173_2022',pages([20])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00182','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','para a sua execução, nos prazos contratuais;').
clause_of('c173_2022_main_00182','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',182,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_173_2022',182,pages([21])).
contract_provenance('c173_2022_main_00182','doc_ocs_173_2022',paragraphs([182])).
contract_provenance_page('c173_2022_main_00182','doc_ocs_173_2022',pages([21])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00183','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c173_2022_main_00183','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',183,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_173_2022',183,pages([21])).
contract_provenance('c173_2022_main_00183','doc_ocs_173_2022',paragraphs([183])).
contract_provenance_page('c173_2022_main_00183','doc_ocs_173_2022',pages([21])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00184','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. quando for decretada a falência do CONTRATADO;').
clause_of('c173_2022_main_00184','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',184,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_173_2022',184,pages([21])).
contract_provenance('c173_2022_main_00184','doc_ocs_173_2022',paragraphs([184])).
contract_provenance_page('c173_2022_main_00184','doc_ocs_173_2022',pages([21])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00185','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c173_2022_main_00185','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',185,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_173_2022',185,pages([21])).
contract_provenance('c173_2022_main_00185','doc_ocs_173_2022',paragraphs([185])).
contract_provenance_page('c173_2022_main_00185','doc_ocs_173_2022',pages([21])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00186','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c173_2022_main_00186','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',186,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_173_2022',186,pages([21])).
contract_provenance('c173_2022_main_00186','doc_ocs_173_2022',paragraphs([186])).
contract_provenance_page('c173_2022_main_00186','doc_ocs_173_2022',pages([21])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00187','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c173_2022_main_00187','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',187,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_173_2022',187,pages([21])).
contract_provenance('c173_2022_main_00187','doc_ocs_173_2022',paragraphs([187])).
contract_provenance_page('c173_2022_main_00187','doc_ocs_173_2022',pages([21])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00188','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c173_2022_main_00188','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',188,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_173_2022',188,pages([21])).
contract_provenance('c173_2022_main_00188','doc_ocs_173_2022',paragraphs([188])).
contract_provenance_page('c173_2022_main_00188','doc_ocs_173_2022',pages([21])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00189','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c173_2022_main_00189','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',189,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_173_2022',189,pages([21])).
contract_provenance('c173_2022_main_00189','doc_ocs_173_2022',paragraphs([189])).
contract_provenance_page('c173_2022_main_00189','doc_ocs_173_2022',pages([21])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00190','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. em razão da dissolução do CONTRATADO; e').
clause_of('c173_2022_main_00190','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',190,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. em razão da dissolução do CONTRATADO; e').
contract_source_location('doc_ocs_173_2022',190,pages([21])).
contract_provenance('c173_2022_main_00190','doc_ocs_173_2022',paragraphs([190])).
contract_provenance_page('c173_2022_main_00190','doc_ocs_173_2022',pages([21])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00191','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c173_2022_main_00191','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',191,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_173_2022',191,pages([21])).
contract_provenance('c173_2022_main_00191','doc_ocs_173_2022',paragraphs([191])).
contract_provenance_page('c173_2022_main_00191','doc_ocs_173_2022',pages([21])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00192','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c173_2022_main_00192','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',192,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_173_2022',192,pages([21])).
contract_provenance('c173_2022_main_00192','doc_ocs_173_2022',paragraphs([192])).
contract_provenance_page('c173_2022_main_00192','doc_ocs_173_2022',pages([21])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00193','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c173_2022_main_00193','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',193,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_173_2022',193,pages([21])).
contract_provenance('c173_2022_main_00193','doc_ocs_173_2022',paragraphs([193])).
contract_provenance_page('c173_2022_main_00193','doc_ocs_173_2022',pages([21])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00194','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c173_2022_main_00194','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',194,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_173_2022',194,pages([21])).
contract_provenance('c173_2022_main_00194','doc_ocs_173_2022',paragraphs([194])).
contract_provenance_page('c173_2022_main_00194','doc_ocs_173_2022',pages([21])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00195','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 026/2022 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Declaração de equidade de gênero e valorização da diversidade').
clause_of('c173_2022_main_00195','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',195,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 026/2022 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Declaração de equidade de gênero e valorização da diversidade').
contract_source_location('doc_ocs_173_2022',195,pages([21])).
contract_provenance('c173_2022_main_00195','doc_ocs_173_2022',paragraphs([195])).
contract_provenance_page('c173_2022_main_00195','doc_ocs_173_2022',pages([21])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00196','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c173_2022_main_00196','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',196,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_173_2022',196,pages([22])).
contract_provenance('c173_2022_main_00196','doc_ocs_173_2022',paragraphs([196])).
contract_provenance_page('c173_2022_main_00196','doc_ocs_173_2022',pages([22])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00197','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c173_2022_main_00197','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',197,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_173_2022',197,pages([22])).
contract_provenance('c173_2022_main_00197','doc_ocs_173_2022',paragraphs([197])).
contract_provenance_page('c173_2022_main_00197','doc_ocs_173_2022',pages([22])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00198','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c173_2022_main_00198','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',198,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_173_2022',198,pages([22])).
contract_provenance('c173_2022_main_00198','doc_ocs_173_2022',paragraphs([198])).
contract_provenance_page('c173_2022_main_00198','doc_ocs_173_2022',pages([22])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00199','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES.').
clause_of('c173_2022_main_00199','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',199,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES.').
contract_source_location('doc_ocs_173_2022',199,pages([22])).
contract_provenance('c173_2022_main_00199','doc_ocs_173_2022',paragraphs([199])).
contract_provenance_page('c173_2022_main_00199','doc_ocs_173_2022',pages([22])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00200','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','FERNANDO Assinado de forma digital DIOGO Assinado de forma por FERNANDO PASSERI MORENO PASSERI digital por DIOGO LAVRADO:00486757765 PEREIRA MORENO PEREIRA LAVRADO:0048675 Dados: 2022.07.28 GOMES:09278449741 GOMES:092784 Dados: 2022.07.27 7765 16:11:51 -03''00'' 49741 19:18:49 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c173_2022_main_00200','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',200,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','FERNANDO Assinado de forma digital DIOGO Assinado de forma por FERNANDO PASSERI MORENO PASSERI digital por DIOGO LAVRADO:00486757765 PEREIRA MORENO PEREIRA LAVRADO:0048675 Dados: 2022.07.28 GOMES:09278449741 GOMES:092784 Dados: 2022.07.27 7765 16:11:51 -03''00'' 49741 19:18:49 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_173_2022',200,pages([22])).
contract_provenance('c173_2022_main_00200','doc_ocs_173_2022',paragraphs([200])).
contract_provenance_page('c173_2022_main_00200','doc_ocs_173_2022',pages([22])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00201','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','NEIVA MARIA DA Assinado de forma digital por FRANCISCO Assinado de forma digital por FRANCISCO AUGUSTO SILVA:1578471583 NEIVA MARIA DA SILVA:15784715836 AUGUSTO ZANET:01060268876').
clause_of('c173_2022_main_00201','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',201,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','NEIVA MARIA DA Assinado de forma digital por FRANCISCO Assinado de forma digital por FRANCISCO AUGUSTO SILVA:1578471583 NEIVA MARIA DA SILVA:15784715836 AUGUSTO ZANET:01060268876').
contract_source_location('doc_ocs_173_2022',201,pages([22])).
contract_provenance('c173_2022_main_00201','doc_ocs_173_2022',paragraphs([201])).
contract_provenance_page('c173_2022_main_00201','doc_ocs_173_2022',pages([22])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00202','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Dados: 2022.07.26 15:10:13 ZANET:01060268876 Dados: 2022.07.26 20:19:24 -03''00'' -03''00'' _____________________________________________________________________ INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA').
clause_of('c173_2022_main_00202','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',202,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Dados: 2022.07.26 15:10:13 ZANET:01060268876 Dados: 2022.07.26 20:19:24 -03''00'' -03''00'' _____________________________________________________________________ INGRAM MICRO TECNOLOGIA E INFORMÁTICA LTDA').
contract_source_location('doc_ocs_173_2022',202,pages([22])).
contract_provenance('c173_2022_main_00202','doc_ocs_173_2022',paragraphs([202])).
contract_provenance_page('c173_2022_main_00202','doc_ocs_173_2022',pages([22])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00203','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas: ROBERTO GERO Assinado de forma digital por').
clause_of('c173_2022_main_00203','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',203,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas: ROBERTO GERO Assinado de forma digital por').
contract_source_location('doc_ocs_173_2022',203,pages([22])).
contract_provenance('c173_2022_main_00203','doc_ocs_173_2022',paragraphs([203])).
contract_provenance_page('c173_2022_main_00203','doc_ocs_173_2022',pages([22])).
contract_clause('contrato_ocs_173_2022','c173_2022_main_00204','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Assinado Dados: 2022.07.25 ROBERTO GERO SANTOS:057199818 SANTOS:05719981861 10:22:00 -03''00'' Digitalmente por Denise Souza Dados: 2022.07.27 15:24:40 61 -03''00'' _________________________________ ___________________________').
clause_of('c173_2022_main_00204','contrato_ocs_173_2022').
contract_source_unit('doc_ocs_173_2022',204,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Assinado Dados: 2022.07.25 ROBERTO GERO SANTOS:057199818 SANTOS:05719981861 10:22:00 -03''00'' Digitalmente por Denise Souza Dados: 2022.07.27 15:24:40 61 -03''00'' _________________________________ ___________________________').
contract_source_location('doc_ocs_173_2022',204,pages([22])).
contract_provenance('c173_2022_main_00204','doc_ocs_173_2022',paragraphs([204])).
contract_provenance_page('c173_2022_main_00204','doc_ocs_173_2022',pages([22])).
contract_clause('contrato_ocs_173_2022','c173_2022_et_00001','Preambulo','ANEXO I – ESPECIFICAÇÃO TÉCNICA').
clause_of('c173_2022_et_00001','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',1,'ANEXO I – ESPECIFICAÇÃO TÉCNICA').
et_source_item('et_ocs_173_2022',1,'pagina_23').
et_source_location('et_ocs_173_2022',1,pages([23])).
et_specification('et_ocs_173_2022',1,'windows_server_software_assurance','documented_item','ANEXO I – ESPECIFICAÇÃO TÉCNICA').
et_provenance('c173_2022_et_00001','et_ocs_173_2022',paragraphs([1])).
et_provenance_page('c173_2022_et_00001','et_ocs_173_2022',pages([23])).
et_clause_scope('c173_2022_et_00001','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00002','ET 1','1. OBJETO Contratação de serviço de garantia de atualização e suporte remoto para as licenças listadas na tabela a seguir, conforme as condições constantes destas Especificações Técnicas e de seus Anexos. ''HVFULomR 4QW Serviço de garantia de atualização e suporte remoto para Windows 440 Server Datacenter Serviço de garantia de atualização e suporte remoto para Windows 344 Server Standard * Os quantitativos apresentados representam a quantidade de pares de processadores licenciados pelo BNDES.').
clause_of('c173_2022_et_00002','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',2,'1. OBJETO Contratação de serviço de garantia de atualização e suporte remoto para as licenças listadas na tabela a seguir, conforme as condições constantes destas Especificações Técnicas e de seus Anexos. ''HVFULomR 4QW Serviço de garantia de atualização e suporte remoto para Windows 440 Server Datacenter Serviço de garantia de atualização e suporte remoto para Windows 344 Server Standard * Os quantitativos apresentados representam a quantidade de pares de processadores licenciados pelo BNDES.').
et_source_item('et_ocs_173_2022',2,'1').
et_source_location('et_ocs_173_2022',2,pages([23])).
et_specification('et_ocs_173_2022',2,'windows_server_software_assurance','documented_item','1. OBJETO Contratação de serviço de garantia de atualização e suporte remoto para as licenças listadas na tabela a seguir, conforme as condições constantes destas Especificações Técnicas e de seus Anexos. ''HVFULomR 4QW Serviço de garantia de atualização e suporte remoto para Windows 440 Server Datacenter Serviço de garantia de atualização e suporte remoto para Windows 344 Server Standard * Os quantitativos apresentados representam a quantidade de pares de processadores licenciados pelo BNDES.').
et_provenance('c173_2022_et_00002','et_ocs_173_2022',paragraphs([2])).
et_provenance_page('c173_2022_et_00002','et_ocs_173_2022',pages([23])).
et_clause_scope('c173_2022_et_00002','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00003','ET 2','2. ESPECIFICAÇÕES DO OBJETO O objeto da presente contratação compreende apenas o serviço de garantia de atualização e suporte remoto. O serviço de garantia de atualização e suporte remoto deve contemplar:').
clause_of('c173_2022_et_00003','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',3,'2. ESPECIFICAÇÕES DO OBJETO O objeto da presente contratação compreende apenas o serviço de garantia de atualização e suporte remoto. O serviço de garantia de atualização e suporte remoto deve contemplar:').
et_source_item('et_ocs_173_2022',3,'2').
et_source_location('et_ocs_173_2022',3,pages([23])).
et_specification('et_ocs_173_2022',3,'windows_server_software_assurance','documented_item','2. ESPECIFICAÇÕES DO OBJETO O objeto da presente contratação compreende apenas o serviço de garantia de atualização e suporte remoto. O serviço de garantia de atualização e suporte remoto deve contemplar:').
et_provenance('c173_2022_et_00003','et_ocs_173_2022',paragraphs([3])).
et_provenance_page('c173_2022_et_00003','et_ocs_173_2022',pages([23])).
et_clause_scope('c173_2022_et_00003','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00004','ET 2.2.1','2.2.1. Suporte técnico da Microsoft, prestado de modo remoto, por telefone ou através da internet, para abordar e resolver problemas do sistema operacional e demais componentes relacionados.').
clause_of('c173_2022_et_00004','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',4,'2.2.1. Suporte técnico da Microsoft, prestado de modo remoto, por telefone ou através da internet, para abordar e resolver problemas do sistema operacional e demais componentes relacionados.').
et_source_item('et_ocs_173_2022',4,'2.2.1').
et_source_location('et_ocs_173_2022',4,pages([23])).
et_specification('et_ocs_173_2022',4,'windows_server_software_assurance','documented_item','2.2.1. Suporte técnico da Microsoft, prestado de modo remoto, por telefone ou através da internet, para abordar e resolver problemas do sistema operacional e demais componentes relacionados.').
et_provenance('c173_2022_et_00004','et_ocs_173_2022',paragraphs([4])).
et_provenance_page('c173_2022_et_00004','et_ocs_173_2022',pages([23])).
et_clause_scope('c173_2022_et_00004','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00005','ET 2.2.2','2.2.2. Atualização para novas versões do Windows Server suportados pela Microsoft, inclusive aquelas lançadas após o início da vigência do contrato.').
clause_of('c173_2022_et_00005','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',5,'2.2.2. Atualização para novas versões do Windows Server suportados pela Microsoft, inclusive aquelas lançadas após o início da vigência do contrato.').
et_source_item('et_ocs_173_2022',5,'2.2.2').
et_source_location('et_ocs_173_2022',5,pages([23])).
et_specification('et_ocs_173_2022',5,'windows_server_software_assurance','documented_item','2.2.2. Atualização para novas versões do Windows Server suportados pela Microsoft, inclusive aquelas lançadas após o início da vigência do contrato.').
et_provenance('c173_2022_et_00005','et_ocs_173_2022',paragraphs([5])).
et_provenance_page('c173_2022_et_00005','et_ocs_173_2022',pages([23])).
et_clause_scope('c173_2022_et_00005','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00006','ET 2.2.3','2.2.3. Atualização para correções de software, correções de segurança, aprimoramentos funcionais ou qualquer outra atualização disponível pela Microsoft.').
clause_of('c173_2022_et_00006','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',6,'2.2.3. Atualização para correções de software, correções de segurança, aprimoramentos funcionais ou qualquer outra atualização disponível pela Microsoft.').
et_source_item('et_ocs_173_2022',6,'2.2.3').
et_source_location('et_ocs_173_2022',6,pages([23])).
et_specification('et_ocs_173_2022',6,'windows_server_software_assurance','documented_item','2.2.3. Atualização para correções de software, correções de segurança, aprimoramentos funcionais ou qualquer outra atualização disponível pela Microsoft.').
et_provenance('c173_2022_et_00006','et_ocs_173_2022',paragraphs([6])).
et_provenance_page('c173_2022_et_00006','et_ocs_173_2022',pages([23])).
et_clause_scope('c173_2022_et_00006','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00007','ET 2.2.4','2.2.4. Utilização das licenças em servidores de contingência, os quais são reservados para uso apenas em caso de desastre e não possuem licenças previamente associadas.').
clause_of('c173_2022_et_00007','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',7,'2.2.4. Utilização das licenças em servidores de contingência, os quais são reservados para uso apenas em caso de desastre e não possuem licenças previamente associadas.').
et_source_item('et_ocs_173_2022',7,'2.2.4').
et_source_location('et_ocs_173_2022',7,pages([23])).
et_specification('et_ocs_173_2022',7,'windows_server_software_assurance','documented_item','2.2.4. Utilização das licenças em servidores de contingência, os quais são reservados para uso apenas em caso de desastre e não possuem licenças previamente associadas.').
et_provenance('c173_2022_et_00007','et_ocs_173_2022',paragraphs([7])).
et_provenance_page('c173_2022_et_00007','et_ocs_173_2022',pages([23])).
et_clause_scope('c173_2022_et_00007','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00008','ET 2.2.5','2.2.5. Acesso a documentação oficial através da Internet. Atualmente, o serviço de garantia de atualização e suporte remoto é fornecido pela Microsoft através dos seguintes produtos:').
clause_of('c173_2022_et_00008','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',8,'2.2.5. Acesso a documentação oficial através da Internet. Atualmente, o serviço de garantia de atualização e suporte remoto é fornecido pela Microsoft através dos seguintes produtos:').
et_source_item('et_ocs_173_2022',8,'2.2.5').
et_source_location('et_ocs_173_2022',8,pages([23])).
et_specification('et_ocs_173_2022',8,'windows_server_software_assurance','documented_item','2.2.5. Acesso a documentação oficial através da Internet. Atualmente, o serviço de garantia de atualização e suporte remoto é fornecido pela Microsoft através dos seguintes produtos:').
et_provenance('c173_2022_et_00008','et_ocs_173_2022',paragraphs([8])).
et_provenance_page('c173_2022_et_00008','et_ocs_173_2022',pages([23])).
et_clause_scope('c173_2022_et_00008','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00009','ET 2.3.1','2.3.1. 9EA-00268 – WinSvrDCCore SNGL SA MVL 2Lic CoreLic – Software Assurance para Windows Server Datacenter; e').
clause_of('c173_2022_et_00009','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',9,'2.3.1. 9EA-00268 – WinSvrDCCore SNGL SA MVL 2Lic CoreLic – Software Assurance para Windows Server Datacenter; e').
et_source_item('et_ocs_173_2022',9,'2.3.1').
et_source_location('et_ocs_173_2022',9,pages([24])).
et_specification('et_ocs_173_2022',9,'windows_server_software_assurance','documented_item','2.3.1. 9EA-00268 – WinSvrDCCore SNGL SA MVL 2Lic CoreLic – Software Assurance para Windows Server Datacenter; e').
et_provenance('c173_2022_et_00009','et_ocs_173_2022',paragraphs([9])).
et_provenance_page('c173_2022_et_00009','et_ocs_173_2022',pages([24])).
et_clause_scope('c173_2022_et_00009','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00010','ET 2.3.2','2.3.2. 9EM-00263 – WinSvrSTDCore SNGL SA MVL 2Lic CoreLic – Software Assurance para Windows Server Standard. O serviço de garantia de atualização e suporte remoto para Windows Server é baseado no número de cores dos servidores físicos em que o sistema operacional é executado, sendo que cada licença de Windows Server apresentada na tabela da Seção 1 corresponde a dois cores e o correto licenciamento requer, pelo menos, 8 cores para cada processador físico e 16 cores para cada servidor físico. O serviço de garantia de atualização e suporte remoto permite o uso de servidores virtuais nos servidores físicos licenciados, sendo que os servidores com:').
clause_of('c173_2022_et_00010','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',10,'2.3.2. 9EM-00263 – WinSvrSTDCore SNGL SA MVL 2Lic CoreLic – Software Assurance para Windows Server Standard. O serviço de garantia de atualização e suporte remoto para Windows Server é baseado no número de cores dos servidores físicos em que o sistema operacional é executado, sendo que cada licença de Windows Server apresentada na tabela da Seção 1 corresponde a dois cores e o correto licenciamento requer, pelo menos, 8 cores para cada processador físico e 16 cores para cada servidor físico. O serviço de garantia de atualização e suporte remoto permite o uso de servidores virtuais nos servidores físicos licenciados, sendo que os servidores com:').
et_source_item('et_ocs_173_2022',10,'2.3.2').
et_source_location('et_ocs_173_2022',10,pages([24])).
et_specification('et_ocs_173_2022',10,'windows_server_software_assurance','documented_item','2.3.2. 9EM-00263 – WinSvrSTDCore SNGL SA MVL 2Lic CoreLic – Software Assurance para Windows Server Standard. O serviço de garantia de atualização e suporte remoto para Windows Server é baseado no número de cores dos servidores físicos em que o sistema operacional é executado, sendo que cada licença de Windows Server apresentada na tabela da Seção 1 corresponde a dois cores e o correto licenciamento requer, pelo menos, 8 cores para cada processador físico e 16 cores para cada servidor físico. O serviço de garantia de atualização e suporte remoto permite o uso de servidores virtuais nos servidores físicos licenciados, sendo que os servidores com:').
et_provenance('c173_2022_et_00010','et_ocs_173_2022',paragraphs([10])).
et_provenance_page('c173_2022_et_00010','et_ocs_173_2022',pages([24])).
et_clause_scope('c173_2022_et_00010','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00011','ET 2.5.1','2.5.1. Windows Server Datacenter podem executar número ilimitado de servidores virtuais;').
clause_of('c173_2022_et_00011','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',11,'2.5.1. Windows Server Datacenter podem executar número ilimitado de servidores virtuais;').
et_source_item('et_ocs_173_2022',11,'2.5.1').
et_source_location('et_ocs_173_2022',11,pages([24])).
et_specification('et_ocs_173_2022',11,'windows_server_software_assurance','documented_item','2.5.1. Windows Server Datacenter podem executar número ilimitado de servidores virtuais;').
et_provenance('c173_2022_et_00011','et_ocs_173_2022',paragraphs([11])).
et_provenance_page('c173_2022_et_00011','et_ocs_173_2022',pages([24])).
et_clause_scope('c173_2022_et_00011','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00012','ET 2.5.2','2.5.2. Windows Server Standard podem executar até dois servidores virtuais. Caso sejam necessários mais servidores virtuais, o servidor físico deve ser licenciado novamente para cada 2 novos servidores virtuais. O serviço de garantia de atualização e suporte remoto deve permitir a execução de qualquer versão de Windows Server, incluindo: as versões antigas (ex: Windows Server 2000, 2003 e 2008), as versões atualmente suportadas (ex: Windows Server 2012, 2016 e 2019) e versões que venham a ser lançadas no futuro. O atendimento aos chamados de suporte deve ser prestado 24 horas por dia e 7 dias por semana, incluindo feriados. Será vedada a subcontratação de qualquer parcela do objeto contratual.').
clause_of('c173_2022_et_00012','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',12,'2.5.2. Windows Server Standard podem executar até dois servidores virtuais. Caso sejam necessários mais servidores virtuais, o servidor físico deve ser licenciado novamente para cada 2 novos servidores virtuais. O serviço de garantia de atualização e suporte remoto deve permitir a execução de qualquer versão de Windows Server, incluindo: as versões antigas (ex: Windows Server 2000, 2003 e 2008), as versões atualmente suportadas (ex: Windows Server 2012, 2016 e 2019) e versões que venham a ser lançadas no futuro. O atendimento aos chamados de suporte deve ser prestado 24 horas por dia e 7 dias por semana, incluindo feriados. Será vedada a subcontratação de qualquer parcela do objeto contratual.').
et_source_item('et_ocs_173_2022',12,'2.5.2').
et_source_location('et_ocs_173_2022',12,pages([24])).
et_specification('et_ocs_173_2022',12,'windows_server_software_assurance','documented_item','2.5.2. Windows Server Standard podem executar até dois servidores virtuais. Caso sejam necessários mais servidores virtuais, o servidor físico deve ser licenciado novamente para cada 2 novos servidores virtuais. O serviço de garantia de atualização e suporte remoto deve permitir a execução de qualquer versão de Windows Server, incluindo: as versões antigas (ex: Windows Server 2000, 2003 e 2008), as versões atualmente suportadas (ex: Windows Server 2012, 2016 e 2019) e versões que venham a ser lançadas no futuro. O atendimento aos chamados de suporte deve ser prestado 24 horas por dia e 7 dias por semana, incluindo feriados. Será vedada a subcontratação de qualquer parcela do objeto contratual.').
et_provenance('c173_2022_et_00012','et_ocs_173_2022',paragraphs([12])).
et_provenance_page('c173_2022_et_00012','et_ocs_173_2022',pages([24])).
et_clause_scope('c173_2022_et_00012','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00013','ET 3','3. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO O contrato terá vigência de 36 meses a contar da data de sua assinatura, com possibilidade de prorrogação, até o limite de 60 meses. A prestação do serviço de garantia de atualização e suporte remoto deve se iniciar após a assinatura do contrato, considerando que:').
clause_of('c173_2022_et_00013','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',13,'3. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO O contrato terá vigência de 36 meses a contar da data de sua assinatura, com possibilidade de prorrogação, até o limite de 60 meses. A prestação do serviço de garantia de atualização e suporte remoto deve se iniciar após a assinatura do contrato, considerando que:').
et_source_item('et_ocs_173_2022',13,'3').
et_source_location('et_ocs_173_2022',13,pages([24])).
et_specification('et_ocs_173_2022',13,'windows_server_software_assurance','documented_item','3. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO O contrato terá vigência de 36 meses a contar da data de sua assinatura, com possibilidade de prorrogação, até o limite de 60 meses. A prestação do serviço de garantia de atualização e suporte remoto deve se iniciar após a assinatura do contrato, considerando que:').
et_provenance('c173_2022_et_00013','et_ocs_173_2022',paragraphs([13])).
et_provenance_page('c173_2022_et_00013','et_ocs_173_2022',pages([24])).
et_clause_scope('c173_2022_et_00013','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00014','ET 3.6.1','3.6.1. O Contratado deve ativar o serviço junto à Microsoft em até 10 dias corridos, contados da solicitação do BNDES.').
clause_of('c173_2022_et_00014','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',14,'3.6.1. O Contratado deve ativar o serviço junto à Microsoft em até 10 dias corridos, contados da solicitação do BNDES.').
et_source_item('et_ocs_173_2022',14,'3.6.1').
et_source_location('et_ocs_173_2022',14,pages([24])).
et_specification('et_ocs_173_2022',14,'windows_server_software_assurance','documented_item','3.6.1. O Contratado deve ativar o serviço junto à Microsoft em até 10 dias corridos, contados da solicitação do BNDES.').
et_provenance('c173_2022_et_00014','et_ocs_173_2022',paragraphs([14])).
et_provenance_page('c173_2022_et_00014','et_ocs_173_2022',pages([24])).
et_clause_scope('c173_2022_et_00014','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00015','ET 3.6.2','3.6.2. Após a ativação do serviço, no início de cada um dos três anos contratuais, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para').
clause_of('c173_2022_et_00015','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',15,'3.6.2. Após a ativação do serviço, no início de cada um dos três anos contratuais, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para').
et_source_item('et_ocs_173_2022',15,'3.6.2').
et_source_location('et_ocs_173_2022',15,pages([24])).
et_specification('et_ocs_173_2022',15,'windows_server_software_assurance','documented_item','3.6.2. Após a ativação do serviço, no início de cada um dos três anos contratuais, a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para').
et_provenance('c173_2022_et_00015','et_ocs_173_2022',paragraphs([15])).
et_provenance_page('c173_2022_et_00015','et_ocs_173_2022',pages([24])).
et_clause_scope('c173_2022_et_00015','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00016','ET 3.6.2','verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas.').
clause_of('c173_2022_et_00016','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',16,'verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas.').
et_source_item('et_ocs_173_2022',16,'pagina_25').
et_source_location('et_ocs_173_2022',16,pages([25])).
et_specification('et_ocs_173_2022',16,'windows_server_software_assurance','documented_item','verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente as quantidades ativadas.').
et_provenance('c173_2022_et_00016','et_ocs_173_2022',paragraphs([16])).
et_provenance_page('c173_2022_et_00016','et_ocs_173_2022',pages([25])).
et_clause_scope('c173_2022_et_00016','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00017','ET 3.6.3','3.6.3. O Contratado deve comprovar a autenticidade do serviço de garantia de atualização e suporte remoto por meio de Nota Fiscal ou Guia de Importação, bem como através do sistema de gestão de licenças disponibilizado pela Microsoft, ficando a critério do BNDES a comprovação junto à Microsoft.').
clause_of('c173_2022_et_00017','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',17,'3.6.3. O Contratado deve comprovar a autenticidade do serviço de garantia de atualização e suporte remoto por meio de Nota Fiscal ou Guia de Importação, bem como através do sistema de gestão de licenças disponibilizado pela Microsoft, ficando a critério do BNDES a comprovação junto à Microsoft.').
et_source_item('et_ocs_173_2022',17,'3.6.3').
et_source_location('et_ocs_173_2022',17,pages([25])).
et_specification('et_ocs_173_2022',17,'windows_server_software_assurance','documented_item','3.6.3. O Contratado deve comprovar a autenticidade do serviço de garantia de atualização e suporte remoto por meio de Nota Fiscal ou Guia de Importação, bem como através do sistema de gestão de licenças disponibilizado pela Microsoft, ficando a critério do BNDES a comprovação junto à Microsoft.').
et_provenance('c173_2022_et_00017','et_ocs_173_2022',paragraphs([17])).
et_provenance_page('c173_2022_et_00017','et_ocs_173_2022',pages([25])).
et_clause_scope('c173_2022_et_00017','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00018','ET 3.6.4','3.6.4. Esta comprovação deverá ser emitida a cada período de renovação anual do serviço de garantia de atualização e suporte remoto. O Contratado deve comprovar a condição de Government Partner da Microsoft ao longo de toda a execução do contrato, ficando a critério do BNDES a comprovação junto à Microsoft.').
clause_of('c173_2022_et_00018','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',18,'3.6.4. Esta comprovação deverá ser emitida a cada período de renovação anual do serviço de garantia de atualização e suporte remoto. O Contratado deve comprovar a condição de Government Partner da Microsoft ao longo de toda a execução do contrato, ficando a critério do BNDES a comprovação junto à Microsoft.').
et_source_item('et_ocs_173_2022',18,'3.6.4').
et_source_location('et_ocs_173_2022',18,pages([25])).
et_specification('et_ocs_173_2022',18,'windows_server_software_assurance','documented_item','3.6.4. Esta comprovação deverá ser emitida a cada período de renovação anual do serviço de garantia de atualização e suporte remoto. O Contratado deve comprovar a condição de Government Partner da Microsoft ao longo de toda a execução do contrato, ficando a critério do BNDES a comprovação junto à Microsoft.').
et_provenance('c173_2022_et_00018','et_ocs_173_2022',paragraphs([18])).
et_provenance_page('c173_2022_et_00018','et_ocs_173_2022',pages([25])).
et_clause_scope('c173_2022_et_00018','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00019','ET 4','4. CONDIÇÕES DE PAGAMENTO O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, em três parcelas anuais, conforme abaixo:').
clause_of('c173_2022_et_00019','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',19,'4. CONDIÇÕES DE PAGAMENTO O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, em três parcelas anuais, conforme abaixo:').
et_source_item('et_ocs_173_2022',19,'4').
et_source_location('et_ocs_173_2022',19,pages([25])).
et_specification('et_ocs_173_2022',19,'windows_server_software_assurance','documented_item','4. CONDIÇÕES DE PAGAMENTO O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, em três parcelas anuais, conforme abaixo:').
et_provenance('c173_2022_et_00019','et_ocs_173_2022',paragraphs([19])).
et_provenance_page('c173_2022_et_00019','et_ocs_173_2022',pages([25])).
et_clause_scope('c173_2022_et_00019','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00020','ET 4.1.1','4.1.1. Primeiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
clause_of('c173_2022_et_00020','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',20,'4.1.1. Primeiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_source_item('et_ocs_173_2022',20,'4.1.1').
et_source_location('et_ocs_173_2022',20,pages([25])).
et_specification('et_ocs_173_2022',20,'windows_server_software_assurance','documented_item','4.1.1. Primeiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_provenance('c173_2022_et_00020','et_ocs_173_2022',paragraphs([20])).
et_provenance_page('c173_2022_et_00020','et_ocs_173_2022',pages([25])).
et_clause_scope('c173_2022_et_00020','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00021','ET 4.1.2','4.1.2. Segundo ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
clause_of('c173_2022_et_00021','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',21,'4.1.2. Segundo ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_source_item('et_ocs_173_2022',21,'4.1.2').
et_source_location('et_ocs_173_2022',21,pages([25])).
et_specification('et_ocs_173_2022',21,'windows_server_software_assurance','documented_item','4.1.2. Segundo ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_provenance('c173_2022_et_00021','et_ocs_173_2022',paragraphs([21])).
et_provenance_page('c173_2022_et_00021','et_ocs_173_2022',pages([25])).
et_clause_scope('c173_2022_et_00021','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00022','ET 4.1.3','4.1.3. Terceiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES. Os pagamentos a serem efetuados em favor do Contratado estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo Contratado. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo Contratado.').
clause_of('c173_2022_et_00022','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',22,'4.1.3. Terceiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES. Os pagamentos a serem efetuados em favor do Contratado estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo Contratado. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo Contratado.').
et_source_item('et_ocs_173_2022',22,'4.1.3').
et_source_location('et_ocs_173_2022',22,pages([25])).
et_specification('et_ocs_173_2022',22,'windows_server_software_assurance','documented_item','4.1.3. Terceiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES. Os pagamentos a serem efetuados em favor do Contratado estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo Contratado. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo Contratado.').
et_provenance('c173_2022_et_00022','et_ocs_173_2022',paragraphs([22])).
et_provenance_page('c173_2022_et_00022','et_ocs_173_2022',pages([25])).
et_clause_scope('c173_2022_et_00022','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00023','ET 5','5. NÍVEIS MÍNIMOS DE SERVIÇO O Contratado deverá observar os níveis de serviço conforme os itens que se seguem. Na abertura de um atendimento para suporte técnico, o técnico do BNDES irá informar o nível de severidade atribuído, conforme critérios definidos na tabela a seguir: Severidade Descrição Tempo de Reação A Problemas críticos de software em ambiente de 2 horas produção com impacto no negócio B Problemas ou questões graves que prejudicam a 4 horas operação do produto ou apresentam limitação severa de suas funcionalidades. C Problemas que criam restrições mínimas à 16 horas uteis operação do produto ou dúvidas.').
clause_of('c173_2022_et_00023','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',23,'5. NÍVEIS MÍNIMOS DE SERVIÇO O Contratado deverá observar os níveis de serviço conforme os itens que se seguem. Na abertura de um atendimento para suporte técnico, o técnico do BNDES irá informar o nível de severidade atribuído, conforme critérios definidos na tabela a seguir: Severidade Descrição Tempo de Reação A Problemas críticos de software em ambiente de 2 horas produção com impacto no negócio B Problemas ou questões graves que prejudicam a 4 horas operação do produto ou apresentam limitação severa de suas funcionalidades. C Problemas que criam restrições mínimas à 16 horas uteis operação do produto ou dúvidas.').
et_source_item('et_ocs_173_2022',23,'5').
et_source_location('et_ocs_173_2022',23,pages([26])).
et_specification('et_ocs_173_2022',23,'windows_server_software_assurance','documented_item','5. NÍVEIS MÍNIMOS DE SERVIÇO O Contratado deverá observar os níveis de serviço conforme os itens que se seguem. Na abertura de um atendimento para suporte técnico, o técnico do BNDES irá informar o nível de severidade atribuído, conforme critérios definidos na tabela a seguir: Severidade Descrição Tempo de Reação A Problemas críticos de software em ambiente de 2 horas produção com impacto no negócio B Problemas ou questões graves que prejudicam a 4 horas operação do produto ou apresentam limitação severa de suas funcionalidades. C Problemas que criam restrições mínimas à 16 horas uteis operação do produto ou dúvidas.').
et_provenance('c173_2022_et_00023','et_ocs_173_2022',paragraphs([23])).
et_provenance_page('c173_2022_et_00023','et_ocs_173_2022',pages([26])).
et_clause_scope('c173_2022_et_00023','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00024','ET 5.2.1','5.2.1. O tempo de reação é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da Microsoft, desconsiderando qualquer mensagem automática;').
clause_of('c173_2022_et_00024','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',24,'5.2.1. O tempo de reação é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da Microsoft, desconsiderando qualquer mensagem automática;').
et_source_item('et_ocs_173_2022',24,'5.2.1').
et_source_location('et_ocs_173_2022',24,pages([26])).
et_specification('et_ocs_173_2022',24,'windows_server_software_assurance','documented_item','5.2.1. O tempo de reação é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da Microsoft, desconsiderando qualquer mensagem automática;').
et_provenance('c173_2022_et_00024','et_ocs_173_2022',paragraphs([24])).
et_provenance_page('c173_2022_et_00024','et_ocs_173_2022',pages([26])).
et_clause_scope('c173_2022_et_00024','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00025','ET 5.2.2','5.2.2. Emails automáticos, mensagens telefônicas gravadas ou qualquer outro tipo de comunicação automática não serão contados como tempo de reação.').
clause_of('c173_2022_et_00025','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',25,'5.2.2. Emails automáticos, mensagens telefônicas gravadas ou qualquer outro tipo de comunicação automática não serão contados como tempo de reação.').
et_source_item('et_ocs_173_2022',25,'5.2.2').
et_source_location('et_ocs_173_2022',25,pages([26])).
et_specification('et_ocs_173_2022',25,'windows_server_software_assurance','documented_item','5.2.2. Emails automáticos, mensagens telefônicas gravadas ou qualquer outro tipo de comunicação automática não serão contados como tempo de reação.').
et_provenance('c173_2022_et_00025','et_ocs_173_2022',paragraphs([25])).
et_provenance_page('c173_2022_et_00025','et_ocs_173_2022',pages([26])).
et_clause_scope('c173_2022_et_00025','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00026','ET 5.2.3','5.2.3. As horas úteis consideram o período entre 9:00 e 18:00 em dias úteis, excluindo os finais de semana, feriados nacionais e feriados na Cidade do Rio de Janeiro;').
clause_of('c173_2022_et_00026','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',26,'5.2.3. As horas úteis consideram o período entre 9:00 e 18:00 em dias úteis, excluindo os finais de semana, feriados nacionais e feriados na Cidade do Rio de Janeiro;').
et_source_item('et_ocs_173_2022',26,'5.2.3').
et_source_location('et_ocs_173_2022',26,pages([26])).
et_specification('et_ocs_173_2022',26,'windows_server_software_assurance','documented_item','5.2.3. As horas úteis consideram o período entre 9:00 e 18:00 em dias úteis, excluindo os finais de semana, feriados nacionais e feriados na Cidade do Rio de Janeiro;').
et_provenance('c173_2022_et_00026','et_ocs_173_2022',paragraphs([26])).
et_provenance_page('c173_2022_et_00026','et_ocs_173_2022',pages([26])).
et_clause_scope('c173_2022_et_00026','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00027','ET 5.2.4','5.2.4. Caso o chamado seja reclassificado por erro da classificação inicial, será considerado o tempo de reação da nova classificação;').
clause_of('c173_2022_et_00027','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',27,'5.2.4. Caso o chamado seja reclassificado por erro da classificação inicial, será considerado o tempo de reação da nova classificação;').
et_source_item('et_ocs_173_2022',27,'5.2.4').
et_source_location('et_ocs_173_2022',27,pages([26])).
et_specification('et_ocs_173_2022',27,'windows_server_software_assurance','documented_item','5.2.4. Caso o chamado seja reclassificado por erro da classificação inicial, será considerado o tempo de reação da nova classificação;').
et_provenance('c173_2022_et_00027','et_ocs_173_2022',paragraphs([27])).
et_provenance_page('c173_2022_et_00027','et_ocs_173_2022',pages([26])).
et_clause_scope('c173_2022_et_00027','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00028','ET 5.2.5','5.2.5. Caso o chamado seja reclassificado por que foi realizada solução de contorno que minimiza o problema, mas que ainda exige interação para resolução, continuará valendo o tempo de reação da classificação original. O Contratado deverá apresentar os níveis de serviço alcançados por meio de planilha por ele disponibilizada responsabilizando-se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES. A planilha deve conter, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta do Contratado (tempo de reação) e indicação de nível de serviço atendido ou não. O Contratado deverá permitir ao BNDES meios de apuração dos níveis dos serviços alcançados, inclusive aos sistemas eletrônicos que os registrem.').
clause_of('c173_2022_et_00028','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',28,'5.2.5. Caso o chamado seja reclassificado por que foi realizada solução de contorno que minimiza o problema, mas que ainda exige interação para resolução, continuará valendo o tempo de reação da classificação original. O Contratado deverá apresentar os níveis de serviço alcançados por meio de planilha por ele disponibilizada responsabilizando-se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES. A planilha deve conter, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta do Contratado (tempo de reação) e indicação de nível de serviço atendido ou não. O Contratado deverá permitir ao BNDES meios de apuração dos níveis dos serviços alcançados, inclusive aos sistemas eletrônicos que os registrem.').
et_source_item('et_ocs_173_2022',28,'5.2.5').
et_source_location('et_ocs_173_2022',28,pages([26])).
et_specification('et_ocs_173_2022',28,'windows_server_software_assurance','documented_item','5.2.5. Caso o chamado seja reclassificado por que foi realizada solução de contorno que minimiza o problema, mas que ainda exige interação para resolução, continuará valendo o tempo de reação da classificação original. O Contratado deverá apresentar os níveis de serviço alcançados por meio de planilha por ele disponibilizada responsabilizando-se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES. A planilha deve conter, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta do Contratado (tempo de reação) e indicação de nível de serviço atendido ou não. O Contratado deverá permitir ao BNDES meios de apuração dos níveis dos serviços alcançados, inclusive aos sistemas eletrônicos que os registrem.').
et_provenance('c173_2022_et_00028','et_ocs_173_2022',paragraphs([28])).
et_provenance_page('c173_2022_et_00028','et_ocs_173_2022',pages([26])).
et_clause_scope('c173_2022_et_00028','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00029','ET 6','6. AJUSTES DE PAGAMENTO O BNDES avaliaráo cumprimento pelo Contratado dos níveis de serviço definidos na Seção 5. O não cumprimento desses níveis ensejará aplicação de desconto ao Contratado, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira: Severidade Ajuste A 0,5% por hora B 0,05% por hora C 0,05% por hora útil O tempo de reação e, consequentemente, seu desconto será calculado de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. Caso os ajustes no valor anual ultrapassem o limite permitido no item 6.1, o Contratado estará sujeito também às penalidades descritas na seção 7. Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço. No terceiro e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
clause_of('c173_2022_et_00029','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',29,'6. AJUSTES DE PAGAMENTO O BNDES avaliaráo cumprimento pelo Contratado dos níveis de serviço definidos na Seção 5. O não cumprimento desses níveis ensejará aplicação de desconto ao Contratado, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira: Severidade Ajuste A 0,5% por hora B 0,05% por hora C 0,05% por hora útil O tempo de reação e, consequentemente, seu desconto será calculado de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. Caso os ajustes no valor anual ultrapassem o limite permitido no item 6.1, o Contratado estará sujeito também às penalidades descritas na seção 7. Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço. No terceiro e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
et_source_item('et_ocs_173_2022',29,'6').
et_source_location('et_ocs_173_2022',29,pages([27])).
et_specification('et_ocs_173_2022',29,'windows_server_software_assurance','documented_item','6. AJUSTES DE PAGAMENTO O BNDES avaliaráo cumprimento pelo Contratado dos níveis de serviço definidos na Seção 5. O não cumprimento desses níveis ensejará aplicação de desconto ao Contratado, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira: Severidade Ajuste A 0,5% por hora B 0,05% por hora C 0,05% por hora útil O tempo de reação e, consequentemente, seu desconto será calculado de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. Caso os ajustes no valor anual ultrapassem o limite permitido no item 6.1, o Contratado estará sujeito também às penalidades descritas na seção 7. Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço. No terceiro e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
et_provenance('c173_2022_et_00029','et_ocs_173_2022',paragraphs([29])).
et_provenance_page('c173_2022_et_00029','et_ocs_173_2022',pages([27])).
et_clause_scope('c173_2022_et_00029','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00030','ET 7','7. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o Contratado ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato:').
clause_of('c173_2022_et_00030','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',30,'7. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o Contratado ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato:').
et_source_item('et_ocs_173_2022',30,'7').
et_source_location('et_ocs_173_2022',30,pages([27])).
et_specification('et_ocs_173_2022',30,'windows_server_software_assurance','documented_item','7. PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o Contratado ficará sujeito às seguintes penalidades, observados os limites e condições previstos no Contrato:').
et_provenance('c173_2022_et_00030','et_ocs_173_2022',paragraphs([30])).
et_provenance_page('c173_2022_et_00030','et_ocs_173_2022',pages([27])).
et_clause_scope('c173_2022_et_00030','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00031','ET 7.1.1','7.1.1. Advertência;').
clause_of('c173_2022_et_00031','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',31,'7.1.1. Advertência;').
et_source_item('et_ocs_173_2022',31,'7.1.1').
et_source_location('et_ocs_173_2022',31,pages([27])).
et_specification('et_ocs_173_2022',31,'windows_server_software_assurance','documented_item','7.1.1. Advertência;').
et_provenance('c173_2022_et_00031','et_ocs_173_2022',paragraphs([31])).
et_provenance_page('c173_2022_et_00031','et_ocs_173_2022',pages([27])).
et_clause_scope('c173_2022_et_00031','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00032','ET 7.1.2','7.1.2. Multa de até 0,5% por dia corrido de atraso na ativação do serviço de garantia de atualização e suporte remoto junto à Microsoft, aplicada sobre o valor da parcela contratual descumprida, limitada a 10% do valor global do contrato.').
clause_of('c173_2022_et_00032','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',32,'7.1.2. Multa de até 0,5% por dia corrido de atraso na ativação do serviço de garantia de atualização e suporte remoto junto à Microsoft, aplicada sobre o valor da parcela contratual descumprida, limitada a 10% do valor global do contrato.').
et_source_item('et_ocs_173_2022',32,'7.1.2').
et_source_location('et_ocs_173_2022',32,pages([27])).
et_specification('et_ocs_173_2022',32,'windows_server_software_assurance','documented_item','7.1.2. Multa de até 0,5% por dia corrido de atraso na ativação do serviço de garantia de atualização e suporte remoto junto à Microsoft, aplicada sobre o valor da parcela contratual descumprida, limitada a 10% do valor global do contrato.').
et_provenance('c173_2022_et_00032','et_ocs_173_2022',paragraphs([32])).
et_provenance_page('c173_2022_et_00032','et_ocs_173_2022',pages([27])).
et_clause_scope('c173_2022_et_00032','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00033','ET 7.1.3','7.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre a parcela contratual descumprida, em razão do').
clause_of('c173_2022_et_00033','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',33,'7.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre a parcela contratual descumprida, em razão do').
et_source_item('et_ocs_173_2022',33,'7.1.3').
et_source_location('et_ocs_173_2022',33,pages([27])).
et_specification('et_ocs_173_2022',33,'windows_server_software_assurance','documented_item','7.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre a parcela contratual descumprida, em razão do').
et_provenance('c173_2022_et_00033','et_ocs_173_2022',paragraphs([33])).
et_provenance_page('c173_2022_et_00033','et_ocs_173_2022',pages([27])).
et_clause_scope('c173_2022_et_00033','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00034','ET 7.1.3','descumprimento de outras obrigações contratuais não previstas acima e;').
clause_of('c173_2022_et_00034','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',34,'descumprimento de outras obrigações contratuais não previstas acima e;').
et_source_item('et_ocs_173_2022',34,'pagina_28').
et_source_location('et_ocs_173_2022',34,pages([28])).
et_specification('et_ocs_173_2022',34,'windows_server_software_assurance','documented_item','descumprimento de outras obrigações contratuais não previstas acima e;').
et_provenance('c173_2022_et_00034','et_ocs_173_2022',paragraphs([34])).
et_provenance_page('c173_2022_et_00034','et_ocs_173_2022',pages([28])).
et_clause_scope('c173_2022_et_00034','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00035','ET 7.1.4','7.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
clause_of('c173_2022_et_00035','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',35,'7.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
et_source_item('et_ocs_173_2022',35,'7.1.4').
et_source_location('et_ocs_173_2022',35,pages([28])).
et_specification('et_ocs_173_2022',35,'windows_server_software_assurance','documented_item','7.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. O total das multas aplicadas não poderá exceder o montante de 30% (trinta por cento) do valor global do Contrato durante a vigência contratual.').
et_provenance('c173_2022_et_00035','et_ocs_173_2022',paragraphs([35])).
et_provenance_page('c173_2022_et_00035','et_ocs_173_2022',pages([28])).
et_clause_scope('c173_2022_et_00035','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00036','ET 8','8. EQUILÍBRIO ECONÔMICO-FINANCEIRO Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
clause_of('c173_2022_et_00036','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',36,'8. EQUILÍBRIO ECONÔMICO-FINANCEIRO Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
et_source_item('et_ocs_173_2022',36,'8').
et_source_location('et_ocs_173_2022',36,pages([28])).
et_specification('et_ocs_173_2022',36,'windows_server_software_assurance','documented_item','8. EQUILÍBRIO ECONÔMICO-FINANCEIRO Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
et_provenance('c173_2022_et_00036','et_ocs_173_2022',paragraphs([36])).
et_provenance_page('c173_2022_et_00036','et_ocs_173_2022',pages([28])).
et_clause_scope('c173_2022_et_00036','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00037','ET 9','9. GARANTIA CONTRATUAL O Contratado deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor de 5% do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c173_2022_et_00037','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',37,'9. GARANTIA CONTRATUAL O Contratado deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor de 5% do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
et_source_item('et_ocs_173_2022',37,'9').
et_source_location('et_ocs_173_2022',37,pages([28])).
et_specification('et_ocs_173_2022',37,'windows_server_software_assurance','documented_item','9. GARANTIA CONTRATUAL O Contratado deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor de 5% do valor do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
et_provenance('c173_2022_et_00037','et_ocs_173_2022',paragraphs([37])).
et_provenance_page('c173_2022_et_00037','et_ocs_173_2022',pages([28])).
et_clause_scope('c173_2022_et_00037','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00038','ET 10','10. DOCUMENTAÇÃO RELACIONADA À PROPOSTA O Licitante, quando convocado, deverá apresentar planilha de preços que indique os valores unitários, totais e global, conforme modelo constante a seguir: Valor Unitário Quantidade Valor Anual Valor Total Anual (R$) R$) (R$) Serviço de garantia de A0 440 A1 = A0 x 440 A = A1 x 3 atualização e suporte remoto para Windows Server Datacenter; Serviço de garantia de B0 344 B1 = B0 x 344 B = B1 x 3 atualização e suporte remoto').
clause_of('c173_2022_et_00038','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',38,'10. DOCUMENTAÇÃO RELACIONADA À PROPOSTA O Licitante, quando convocado, deverá apresentar planilha de preços que indique os valores unitários, totais e global, conforme modelo constante a seguir: Valor Unitário Quantidade Valor Anual Valor Total Anual (R$) R$) (R$) Serviço de garantia de A0 440 A1 = A0 x 440 A = A1 x 3 atualização e suporte remoto para Windows Server Datacenter; Serviço de garantia de B0 344 B1 = B0 x 344 B = B1 x 3 atualização e suporte remoto').
et_source_item('et_ocs_173_2022',38,'10').
et_source_location('et_ocs_173_2022',38,pages([28])).
et_specification('et_ocs_173_2022',38,'windows_server_software_assurance','documented_item','10. DOCUMENTAÇÃO RELACIONADA À PROPOSTA O Licitante, quando convocado, deverá apresentar planilha de preços que indique os valores unitários, totais e global, conforme modelo constante a seguir: Valor Unitário Quantidade Valor Anual Valor Total Anual (R$) R$) (R$) Serviço de garantia de A0 440 A1 = A0 x 440 A = A1 x 3 atualização e suporte remoto para Windows Server Datacenter; Serviço de garantia de B0 344 B1 = B0 x 344 B = B1 x 3 atualização e suporte remoto').
et_provenance('c173_2022_et_00038','et_ocs_173_2022',paragraphs([38])).
et_provenance_page('c173_2022_et_00038','et_ocs_173_2022',pages([28])).
et_clause_scope('c173_2022_et_00038','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00039','ET 10','para Windows Server Standard;').
clause_of('c173_2022_et_00039','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',39,'para Windows Server Standard;').
et_source_item('et_ocs_173_2022',39,'pagina_29').
et_source_location('et_ocs_173_2022',39,pages([29])).
et_specification('et_ocs_173_2022',39,'windows_server_software_assurance','documented_item','para Windows Server Standard;').
et_provenance('c173_2022_et_00039','et_ocs_173_2022',paragraphs([39])).
et_provenance_page('c173_2022_et_00039','et_ocs_173_2022',pages([29])).
et_clause_scope('c173_2022_et_00039','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00040','ET 10','Valor Global A+B').
clause_of('c173_2022_et_00040','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',40,'Valor Global A+B').
et_source_item('et_ocs_173_2022',40,'pagina_29').
et_source_location('et_ocs_173_2022',40,pages([29])).
et_specification('et_ocs_173_2022',40,'windows_server_software_assurance','documented_item','Valor Global A+B').
et_provenance('c173_2022_et_00040','et_ocs_173_2022',paragraphs([40])).
et_provenance_page('c173_2022_et_00040','et_ocs_173_2022',pages([29])).
et_clause_scope('c173_2022_et_00040','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00041','ET 10','As descrições constantes na planilha de preços estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta. Deverão ser anexados à proposta, para fins de classificação do Licitante, os seguintes documentos:').
clause_of('c173_2022_et_00041','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',41,'As descrições constantes na planilha de preços estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta. Deverão ser anexados à proposta, para fins de classificação do Licitante, os seguintes documentos:').
et_source_item('et_ocs_173_2022',41,'pagina_29').
et_source_location('et_ocs_173_2022',41,pages([29])).
et_specification('et_ocs_173_2022',41,'windows_server_software_assurance','documented_item','As descrições constantes na planilha de preços estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta. Deverão ser anexados à proposta, para fins de classificação do Licitante, os seguintes documentos:').
et_provenance('c173_2022_et_00041','et_ocs_173_2022',paragraphs([41])).
et_provenance_page('c173_2022_et_00041','et_ocs_173_2022',pages([29])).
et_clause_scope('c173_2022_et_00041','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00042','ET 10.3.1','10.3.1. Declaração do próprio licitante de que possui a condição de Government Partner junto à Microsoft.').
clause_of('c173_2022_et_00042','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',42,'10.3.1. Declaração do próprio licitante de que possui a condição de Government Partner junto à Microsoft.').
et_source_item('et_ocs_173_2022',42,'10.3.1').
et_source_location('et_ocs_173_2022',42,pages([29])).
et_specification('et_ocs_173_2022',42,'windows_server_software_assurance','documented_item','10.3.1. Declaração do próprio licitante de que possui a condição de Government Partner junto à Microsoft.').
et_provenance('c173_2022_et_00042','et_ocs_173_2022',paragraphs([42])).
et_provenance_page('c173_2022_et_00042','et_ocs_173_2022',pages([29])).
et_clause_scope('c173_2022_et_00042','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00043','ET 10.3.2','10.3.2. Declaração do próprio licitante de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
clause_of('c173_2022_et_00043','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',43,'10.3.2. Declaração do próprio licitante de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
et_source_item('et_ocs_173_2022',43,'10.3.2').
et_source_location('et_ocs_173_2022',43,pages([29])).
et_specification('et_ocs_173_2022',43,'windows_server_software_assurance','documented_item','10.3.2. Declaração do próprio licitante de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
et_provenance('c173_2022_et_00043','et_ocs_173_2022',paragraphs([43])).
et_provenance_page('c173_2022_et_00043','et_ocs_173_2022',pages([29])).
et_clause_scope('c173_2022_et_00043','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00044','ET 11','11. CONFIDENCIALIDADE Caso o Contratado venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
clause_of('c173_2022_et_00044','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',44,'11. CONFIDENCIALIDADE Caso o Contratado venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
et_source_item('et_ocs_173_2022',44,'11').
et_source_location('et_ocs_173_2022',44,pages([29])).
et_specification('et_ocs_173_2022',44,'windows_server_software_assurance','documented_item','11. CONFIDENCIALIDADE Caso o Contratado venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
et_provenance('c173_2022_et_00044','et_ocs_173_2022',paragraphs([44])).
et_provenance_page('c173_2022_et_00044','et_ocs_173_2022',pages([29])).
et_clause_scope('c173_2022_et_00044','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00045','ET 12','12. VALOR ESTIMADO DA LICITAÇÃO O valor global máximo estimado para a contratação é de R$ 1.254.020,61 (um milhão, duzentos e cinquenta e quatro mil, vinte reais e sessenta e um centavos). Devem ser observados os valores anuais máximos descritos na tabela seguir:').
clause_of('c173_2022_et_00045','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',45,'12. VALOR ESTIMADO DA LICITAÇÃO O valor global máximo estimado para a contratação é de R$ 1.254.020,61 (um milhão, duzentos e cinquenta e quatro mil, vinte reais e sessenta e um centavos). Devem ser observados os valores anuais máximos descritos na tabela seguir:').
et_source_item('et_ocs_173_2022',45,'12').
et_source_location('et_ocs_173_2022',45,pages([29])).
et_specification('et_ocs_173_2022',45,'windows_server_software_assurance','documented_item','12. VALOR ESTIMADO DA LICITAÇÃO O valor global máximo estimado para a contratação é de R$ 1.254.020,61 (um milhão, duzentos e cinquenta e quatro mil, vinte reais e sessenta e um centavos). Devem ser observados os valores anuais máximos descritos na tabela seguir:').
et_provenance('c173_2022_et_00045','et_ocs_173_2022',paragraphs([45])).
et_provenance_page('c173_2022_et_00045','et_ocs_173_2022',pages([29])).
et_clause_scope('c173_2022_et_00045','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00046','ET 12','Quantidade Valor Anual (R$) Valor Total (R$)').
clause_of('c173_2022_et_00046','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',46,'Quantidade Valor Anual (R$) Valor Total (R$)').
et_source_item('et_ocs_173_2022',46,'pagina_30').
et_source_location('et_ocs_173_2022',46,pages([30])).
et_specification('et_ocs_173_2022',46,'windows_server_software_assurance','documented_item','Quantidade Valor Anual (R$) Valor Total (R$)').
et_provenance('c173_2022_et_00046','et_ocs_173_2022',paragraphs([46])).
et_provenance_page('c173_2022_et_00046','et_ocs_173_2022',pages([30])).
et_clause_scope('c173_2022_et_00046','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00047','ET 12','Serviço de garantia de atualização e suporte 440 372.887,83 1.118.663,49 remoto para Windows').
clause_of('c173_2022_et_00047','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',47,'Serviço de garantia de atualização e suporte 440 372.887,83 1.118.663,49 remoto para Windows').
et_source_item('et_ocs_173_2022',47,'pagina_30').
et_source_location('et_ocs_173_2022',47,pages([30])).
et_specification('et_ocs_173_2022',47,'windows_server_software_assurance','documented_item','Serviço de garantia de atualização e suporte 440 372.887,83 1.118.663,49 remoto para Windows').
et_provenance('c173_2022_et_00047','et_ocs_173_2022',paragraphs([47])).
et_provenance_page('c173_2022_et_00047','et_ocs_173_2022',pages([30])).
et_clause_scope('c173_2022_et_00047','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00048','ET 12','Server Datacenter').
clause_of('c173_2022_et_00048','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',48,'Server Datacenter').
et_source_item('et_ocs_173_2022',48,'pagina_30').
et_source_location('et_ocs_173_2022',48,pages([30])).
et_specification('et_ocs_173_2022',48,'windows_server_software_assurance','documented_item','Server Datacenter').
et_provenance('c173_2022_et_00048','et_ocs_173_2022',paragraphs([48])).
et_provenance_page('c173_2022_et_00048','et_ocs_173_2022',pages([30])).
et_clause_scope('c173_2022_et_00048','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00049','ET 12','Serviço de garantia de').
clause_of('c173_2022_et_00049','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',49,'Serviço de garantia de').
et_source_item('et_ocs_173_2022',49,'pagina_30').
et_source_location('et_ocs_173_2022',49,pages([30])).
et_specification('et_ocs_173_2022',49,'windows_server_software_assurance','documented_item','Serviço de garantia de').
et_provenance('c173_2022_et_00049','et_ocs_173_2022',paragraphs([49])).
et_provenance_page('c173_2022_et_00049','et_ocs_173_2022',pages([30])).
et_clause_scope('c173_2022_et_00049','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00050','ET 12','atualização e suporte 344 45.119,04 135.357,12 remoto para Windows Server Standard').
clause_of('c173_2022_et_00050','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',50,'atualização e suporte 344 45.119,04 135.357,12 remoto para Windows Server Standard').
et_source_item('et_ocs_173_2022',50,'pagina_30').
et_source_location('et_ocs_173_2022',50,pages([30])).
et_specification('et_ocs_173_2022',50,'windows_server_software_assurance','documented_item','atualização e suporte 344 45.119,04 135.357,12 remoto para Windows Server Standard').
et_provenance('c173_2022_et_00050','et_ocs_173_2022',paragraphs([50])).
et_provenance_page('c173_2022_et_00050','et_ocs_173_2022',pages([30])).
et_clause_scope('c173_2022_et_00050','general').
contract_clause('contrato_ocs_173_2022','c173_2022_et_00051','ET 12','Valor Global (R$) 1.254.020,61').
clause_of('c173_2022_et_00051','contrato_ocs_173_2022').
et_source_paragraph('et_ocs_173_2022',51,'Valor Global (R$) 1.254.020,61').
et_source_item('et_ocs_173_2022',51,'pagina_30').
et_source_location('et_ocs_173_2022',51,pages([30])).
et_specification('et_ocs_173_2022',51,'windows_server_software_assurance','documented_item','Valor Global (R$) 1.254.020,61').
et_provenance('c173_2022_et_00051','et_ocs_173_2022',paragraphs([51])).
et_provenance_page('c173_2022_et_00051','et_ocs_173_2022',pages([30])).
et_clause_scope('c173_2022_et_00051','general').
et_document('et_ocs_173_2022','Contrato_OCS_173_2022.pdf','762cb5f45055bdfcbfef702c1da5c8631bf37a95de0a271d61e6ab485622caa9').
et_document_for_contract('et_ocs_173_2022','contrato_ocs_173_2022').
et_document_pdf_pages('et_ocs_173_2022',[23,24,25,26,27,28,29,30]).
et_document_link('et_ocs_173_2022','contrato_ocs_173_2022','c173_2022_main_00004').
annex_document_status('contrato_ocs_173_2022',2,'contract_annex_document').
annex_source_unit('doc_ocs_173_2022',2,'page_31',[31],'Ao BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES Ref. PREGÃO ELETRÔNICO Nº 026/2022 Data e Hora da Sessão: 12/07/2022 às 15h00 LOCAL: https://www.gov.br/compras/pt-br/ OBJETO: Contratação do serviço de garantia de atualização e suporte remoto para as licenças Windows Server em uso no BNDES. PROPOSTA COMERCIAL Razão Social proponente: INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA CNPJ n°: 06.241.557/0001-09 Inscrição Estadual: 206.217.857.115 Inscrição Municipal: 5.43585-8 e-mail: neiva.silva@ingrammicro.com FONE: (011) 2078-4764 /2078-4707/ 2078- sidney.souza@ingrammicro.com 4200 andre.lacerda@ingrammicro.com Endereço: Av. Piracema, 1341, galpões 03 e 04, parte, Tamboré, CEP 06460-030 – Barueri – SP Dados Bancários: Banco: Banco do Brasil Conta Corrente: 105.141-5 Agência: 1914-3 Dados dos representantes legais para assinatura do Contrato/ARP: Francisco Augusto Zanet Nacionalidade: Brasileira Qualificação: Procurador RG: 9447462 – SSP/SP CPF: 010.602.688-76 Fone: (11) 99335-7697 Dados do representante legal para assinatura do Contrato/ARP: Neiva Maria da Silva Nacionalidade: Brasileira Qualificação: Procuradora RG: 24.476.027-5 – SSP/SP CPF: 157.847.158-36 Fone: (11) 99677-1348 ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ/FILIAL): MATRIZ - INGRAM MICRO TECNOLOGIA e INFORMÁTICA LTDA – CNPJ Nº 06.241.557/0001-09 Endereço: Av. Piracema, 1341, galpões 03 e 04, parte, Tamboré, CEP 06460-030 – Barueri – SP DESCRIÇÃO DO OBJETO OFERTADO: contratação do serviço de garantia de atualização e suporte remoto para as licenças Windows Server em uso no BNDES. INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA www.ingrammicro.com.br').
annex_source_unit('doc_ocs_173_2022',2,'page_32',[32],'Valor Unitário Quantid Valor Valor Total ITEM PART ESPECIFICAÇÃO Anual – (R$) ade Anual – (R$) (R$) NUMBER DO(S) SERVIÇO(S) Serviço de garantia de 680,30 440 1 9EA-00268 atualização e suporte 299.332,00 897.996,00 remoto para Windows Server Datacenter Serviço de garantia de 131,16 344 2 9EM-00263 atualização e suporte 45.119,04 135.357,12 remoto para Windows Server Standard Valor Global – R$ 1.033.353,12(um milhão e trinta e três mil e trezentos e cinquenta e três 1.033.353,12 reais e doze centavos) O Licitante INGRAM MICRO TECNOLOGIA e INFORMÁTICA LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 1.033.353,12(um milhão e trinta e três mil e trezentos e cinquenta e três reais e doze centavos), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Declaro que esta proposta foi elaborada de forma independente. Declaramos ainda ser parceiro autorizado a revender Softwares do Fabricante Microsoft, conforme consta no link a seguir, podendo vender licenciamento de Volume sendo parceiro comprovado (Large Solution Partners), e Parceiro GP (Government Program Partner). https://partner.microsoft.com/pt- br/licensing/parceiros%20lsp. Por fim, o Licitante INGRAM MICRO TECNOLOGIA e INFORMÁTICA LTDA informa que a validade da presente proposta é de 60 (sessenta)dias a partir da data de sua apresentação. Barueri/SP, 12 de julho de 2022. INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA Assinado de forma digital por FRANCISCO AUGUSTO FRANCISCO AUGUSTO NEIVA MARIA DA Assinado de forma digital por NEIVA MARIA DA SILVA:15784715836 ZANET:01060268876 ZANET:01060268876 SILVA:15784715836 Dados: 2022.07.14 12:54:37 -03''00'' ___________________________ Dados: 2022.07.14 14:23:40 -03''00'' ___________________________ Francisco Augusto Zanet Neiva Maria da Silva Procurador Procuradora RG 9447462 SSP/SP RG 24.476.027-5 - SSP/SP CPF 010.602.688-76 CPF 157.847.158-36 INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA www.ingrammicro.com.br').
annex_document_status('contrato_ocs_173_2022',3,'contract_annex_document').
annex_source_unit('doc_ocs_173_2022',3,'page_33',[33],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Diligência da Contratada na contratual por culpa da serviços de suporte e orientação execução contratual. Contratada. técnica e aplicação de 02. O pagamento referente ao penalidades. período de 1 ano só é efetuado após a comprovação da ativação do Software Assurance no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de suporte e orientação Contrato próprios do risco técnica. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de suporte e orientação das atividades necessárias a técnica. regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. 33').
annex_source_unit('doc_ocs_173_2022',3,'page_34',[34],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação Aumento do custo do produto 01. Reajuste pelo ICTI. e/ou do serviço. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de parceira Período sem cobertura dos 01. Negociação com fabricante comercial do fabricante por serviços de suporte e orientação para manter a prestação do parte da Contratada técnica. serviço. 02. Convocação do segundo colocado no certame. Alterações no modelo de Possível redução no número de 01. Negociação com fabricante comercialização e prestação do incidentes que podem ser para se adequar ao novo serviço pela fabricante abertos e eventual aumento do modelo. custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação do 01. Mapeamento de atualização e/ou correção software customizações e planejamento fornecida nos termos dos na implementação de melhorias serviços de suporte, em do software decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço 34').
annex_source_unit('doc_ocs_173_2022',3,'page_35',[35],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação com necessário, ou ainda de valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. 35').
annex_document_status('contrato_ocs_173_2022',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_173_2022',4,'page_36',[36],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA – 06.241.557/0001-09, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 173/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 36').
annex_source_unit('doc_ocs_173_2022',4,'page_37',[37],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 173/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 173/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 173/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o 37').
annex_source_unit('doc_ocs_173_2022',4,'page_38',[38],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 173/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada 38').
annex_source_unit('doc_ocs_173_2022',4,'page_39',[39],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 173/2022. DE ACORDO, Rio de Janeiro, 25 de julho de 2022. NEIVA MARIA DA Assinado de forma digital por NEIVA MARIA DA FRANCISCO Assinado de forma digital por FRANCISCO SILVA:157847158 SILVA:15784715836 AUGUSTO AUGUSTO Dados: 2022.07.27 ZANET:01060268 ZANET:01060268876 36 15:16:05 -03''00'' 876 Dados: 2022.07.27 15:45:02 -03''00'' __________________________________________________ RESPONSÁVEL 39').
annex_document_status('contrato_ocs_173_2022',5,'template_only').
annex_source_unit('doc_ocs_173_2022',5,'page_40',[40],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS ______________ , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 173/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 40').
annex_source_unit('doc_ocs_173_2022',5,'page_41',[41],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 173/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 173/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 173/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou 41').
annex_source_unit('doc_ocs_173_2022',5,'page_42',[42],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 173/2022, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, 25 de julho de 2022. ________ RESPONSÁVEL 42').
annex_document_status('contrato_ocs_173_2022',6,'contract_annex_document').
annex_source_unit('doc_ocs_173_2022',6,'page_43',[43],'ANEXO VI – DECLARAÇÃO DE INEXISTÊNCIA DE IMPEDIMENTOS DE PARTICIPAÇÃO E DE CONTRATAÇÃO Ref.: Pregão Eletrônico nº 026/2022 - BNDES INGRAM MICRO TECNOLOGIA E INFORMATICA LTDA, CNPJ nº 06.241.557/0001- 09, sediada em Barueri, Avenida Piracema, nº 1341, Galpões 3 e 4, parte, Tamboré, CEP 06460-030 - Estado de São Paulo, por intermédio de seu Representante Legal, DECLARA, sob as penas da lei, a inexistência de impedimentos normativos à participação em licitação e/ou contratação com o BNDES ou suas subsidiárias (BNDES Participações S/A – BNDESPAR e a Agência Especial de Financiamento Industrial – FINAME), dentre os quais os previstos no art. 38 da Lei nº 13.303/2016, no Decreto nº 7.203/2010, na Política para Transações com Partes Relacionadas das Empresas do Sistema BNDES (Resolução DIR nº 3.567/2019 - BNDES, atualizada pela Decisão C.A. nº 67/2020 - BNDES) e na Política de Equidade de Gênero e Valorização da Diversidade do BNDES, comprometendo-se, inclusive, a manter a inexistência de impedimentos em relação às normas que venham a substituí-los, I) No tocante à inexistência de impedimentos para participação e contratação, declara que: (v) Não está declarado inidôneo para licitar ou contratar com a União Federal, ou não está cumprindo penalidade de impedimento de licitar e contratar com a União Federal; (vi) Não está cumprindo penalidade de suspensão temporária de participação em licitação e impedimento de contratar com o Sistema BNDES; (vii) Não está proibido de licitar e contratar com a Administração Pública, bem como de receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público; (viii) Não possui administrador, diretor ou sócio / titular detentor de mais de 5% (cinco por cento) do capital social que esteja enquadrado nas hipóteses previstas no artigo 38 da Lei nº 13.303/2016; (ix) Não possui administrador ou sócio / titular com poder de direção que seja cônjuge, companheiro ou parente em linha reta ou colateral, por').
annex_source_unit('doc_ocs_173_2022',6,'page_44',[44],'consanguinidade ou afinidade, até o terceiro grau, de detentor de cargo em comissão ou função de confiança lotado na área do BNDES responsável pela demanda ou contratação ou de autoridade a ele hierarquicamente superior; (x) Não designará, para a execução dos serviços ora contratados, profissionais que sejam cônjuge, companheiro(a) ou parente, em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema BNDES; e (xi) Não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos. II) Quanto à Política para Transações com Partes Relacionadas (Res. DIR 3567/2019 – BNDES), declara que: (i) Não possui em seus quadros de Administração, Diretoria, Conselho ou Acionista/Cotista/Sócio, pessoa que seja Superintendente, Diretor ou membro de Órgão Estatutário no Sistema BNDES, ou em relação a qualquer destes, cônjuge, companheiro, parente, consanguíneo ou afim, até o 2º grau; e (ii) não é controlada por qualquer pessoa referida no inciso (i) acima; (iii) Se compromete a observar as regras dispostas na Política para Transações com Partes Relacionadas do BNDES e a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas no tocante aos impedimentos de participação e contratação. III) Em observância à Política de Equidade de Gênero e Valorização da Diversidade do BNDES (Res. CA 08/2020), declara que: (i) inexiste decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, ou importem em crime contra o meio ambiente.').
annex_source_unit('doc_ocs_173_2022',6,'page_45',[45],'IV) Declara, por fim, que: (i) Disporá, no momento da contratação, de todos os recursos humanos e operacionais necessários à execução do objeto contratado; (ii) se compromete a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas acima; (iii) Está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la. Rio de Janeiro, 25 de julho de 2022. Assinado de forma digital por Assinado de forma digital por FRANCISCO NEIVA MARIA DA NEIVA MARIA DA AUGUSTO FRANCISCO AUGUSTO ZANET:01060268876 SILVA:15784715836 SILVA:15784715836 Dados: 2022.07.26 17:29:35 -03''00'' ZANET:01060268876 Dados: 2022.07.26 20:19:50 -03''00'' Assinatura do representante legal.').
document_unit_parent('c173_2022_norm_0001','c173_2022_main_00004').
contract_provenance('c173_2022_norm_0001','doc_ocs_173_2022',paragraphs([4])).
contract_provenance_page('c173_2022_norm_0001','doc_ocs_173_2022',pages([1])).
contract_clause('contrato_ocs_173_2022','c173_2022_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de garantia de atualização e suporte remoto para licenças de Windows Server, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 026/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c173_2022_norm_0001','contrato_ocs_173_2022').
contract_legal_relation('c173_2022_norm_0001','duty_to_act','c173_2022_provider','perform_contracted_service','none','general').
contract_action_target('c173_2022_norm_0001','perform_contracted_service','windows_server_software_assurance').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c173_2022_lm_0001','duty_to_act').
instance_of('c173_2022_lm_0001','hsp_burden_or_lack').
legal_moment_source('c173_2022_lm_0001','c173_2022_norm_0001').
legal_moment_bearer('c173_2022_lm_0001','c173_2022_provider').
legal_moment_action('c173_2022_lm_0001','perform_contracted_service').
legal_moment_condition('c173_2022_lm_0001','none').
legal_moment_part_of_agreement('c173_2022_lm_0001','contrato_ocs_173_2022').
legal_relation_instance('c173_2022_norm_0001','duty_to_act','c173_2022_provider','perform_contracted_service').
document_unit_parent('c173_2022_norm_0002','c173_2022_main_00138').
contract_provenance('c173_2022_norm_0002','doc_ocs_173_2022',paragraphs([138])).
contract_provenance_page('c173_2022_norm_0002','doc_ocs_173_2022',pages([17])).
contract_clause('contrato_ocs_173_2022','c173_2022_norm_0002','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Roberto Paes Nemirovsky, que atualmente exerce a função de Gerente da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c173_2022_norm_0002','contrato_ocs_173_2022').
contract_legal_relation('c173_2022_norm_0002','right_to_action','c173_2022_customer','audit_contract_execution','none','general').
contract_action_target('c173_2022_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c173_2022_lm_0002','right_to_action').
instance_of('c173_2022_lm_0002','sc_entitlement').
legal_moment_source('c173_2022_lm_0002','c173_2022_norm_0002').
legal_moment_bearer('c173_2022_lm_0002','c173_2022_customer').
legal_moment_action('c173_2022_lm_0002','audit_contract_execution').
legal_moment_condition('c173_2022_lm_0002','none').
legal_moment_part_of_agreement('c173_2022_lm_0002','contrato_ocs_173_2022').
legal_relation_instance('c173_2022_norm_0002','right_to_action','c173_2022_customer','audit_contract_execution').
document_unit_parent('c173_2022_norm_0003','c173_2022_main_00113').
contract_provenance('c173_2022_norm_0003','doc_ocs_173_2022',paragraphs([113])).
contract_provenance_page('c173_2022_norm_0003','doc_ocs_173_2022',pages([13])).
contract_clause('contrato_ocs_173_2022','c173_2022_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c173_2022_norm_0003','contrato_ocs_173_2022').
contract_legal_relation('c173_2022_norm_0003','duty_to_act','c173_2022_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c173_2022_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c173_2022_lm_0003','duty_to_act').
instance_of('c173_2022_lm_0003','hsp_burden_or_lack').
legal_moment_source('c173_2022_lm_0003','c173_2022_norm_0003').
legal_moment_bearer('c173_2022_lm_0003','c173_2022_provider').
legal_moment_action('c173_2022_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c173_2022_lm_0003','none').
legal_moment_part_of_agreement('c173_2022_lm_0003','contrato_ocs_173_2022').
legal_relation_instance('c173_2022_norm_0003','duty_to_act','c173_2022_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c173_2022_norm_0004','c173_2022_main_00095').
contract_provenance('c173_2022_norm_0004','doc_ocs_173_2022',paragraphs([95])).
contract_provenance_page('c173_2022_norm_0004','doc_ocs_173_2022',pages([11])).
contract_clause('contrato_ocs_173_2022','c173_2022_norm_0004','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c173_2022_norm_0004','contrato_ocs_173_2022').
contract_legal_relation('c173_2022_norm_0004','duty_to_act','c173_2022_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c173_2022_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c173_2022_lm_0004','duty_to_act').
instance_of('c173_2022_lm_0004','hsp_burden_or_lack').
legal_moment_source('c173_2022_lm_0004','c173_2022_norm_0004').
legal_moment_bearer('c173_2022_lm_0004','c173_2022_provider').
legal_moment_action('c173_2022_lm_0004','return_customer_resources').
legal_moment_condition('c173_2022_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c173_2022_lm_0004','contrato_ocs_173_2022').
document_unit_parent('c173_2022_norm_0005','c173_2022_main_00095').
contract_provenance('c173_2022_norm_0005','doc_ocs_173_2022',paragraphs([95])).
contract_provenance_page('c173_2022_norm_0005','doc_ocs_173_2022',pages([11])).
contract_clause('contrato_ocs_173_2022','c173_2022_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c173_2022_norm_0005','contrato_ocs_173_2022').
contract_legal_relation('c173_2022_norm_0005','duty_to_act','c173_2022_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c173_2022_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c173_2022_lm_0005','duty_to_act').
instance_of('c173_2022_lm_0005','hsp_burden_or_lack').
legal_moment_source('c173_2022_lm_0005','c173_2022_norm_0005').
legal_moment_bearer('c173_2022_lm_0005','c173_2022_provider').
legal_moment_action('c173_2022_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c173_2022_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c173_2022_lm_0005','contrato_ocs_173_2022').
document_unit_parent('c173_2022_norm_0006','c173_2022_main_00095').
contract_provenance('c173_2022_norm_0006','doc_ocs_173_2022',paragraphs([95])).
contract_provenance_page('c173_2022_norm_0006','doc_ocs_173_2022',pages([11])).
contract_clause('contrato_ocs_173_2022','c173_2022_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c173_2022_norm_0006','contrato_ocs_173_2022').
contract_legal_relation('c173_2022_norm_0006','duty_to_act','c173_2022_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c173_2022_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c173_2022_lm_0006','duty_to_act').
instance_of('c173_2022_lm_0006','hsp_burden_or_lack').
legal_moment_source('c173_2022_lm_0006','c173_2022_norm_0006').
legal_moment_bearer('c173_2022_lm_0006','c173_2022_provider').
legal_moment_action('c173_2022_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c173_2022_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c173_2022_lm_0006','contrato_ocs_173_2022').
annex_source_unit('doc_ocs_173_2022',4,'clausula_primeira',[36],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 173/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_173_2022',4,'clausula_primeira','c173_2022_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c173_2022_norm_0007','doc_ocs_173_2022',4,'clausula_primeira',[36]).
contract_clause('contrato_ocs_173_2022','c173_2022_norm_0007','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 173/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c173_2022_norm_0007','contrato_ocs_173_2022').
annex_legal_relation('c173_2022_norm_0007','duty_to_act','c173_2022_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c173_2022_norm_0007','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c173_2022_lm_0007','duty_to_act').
instance_of('c173_2022_lm_0007','hsp_burden_or_lack').
legal_moment_source('c173_2022_lm_0007','c173_2022_norm_0007').
legal_moment_bearer('c173_2022_lm_0007','c173_2022_provider').
legal_moment_action('c173_2022_lm_0007','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c173_2022_lm_0007','none').
legal_moment_part_of_agreement('c173_2022_lm_0007','contrato_ocs_173_2022').
legal_relation_instance('c173_2022_norm_0007','duty_to_act','c173_2022_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c173_2022_norm_0008','c173_2022_main_00004').
contract_provenance('c173_2022_norm_0008','doc_ocs_173_2022',paragraphs([4])).
contract_provenance_page('c173_2022_norm_0008','doc_ocs_173_2022',pages([1])).
contract_clause('contrato_ocs_173_2022','c173_2022_norm_0008','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de garantia de atualização e suporte remoto para licenças de Windows Server, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 026/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c173_2022_norm_0008','contrato_ocs_173_2022').
contract_legal_relation('c173_2022_norm_0008','duty_to_act','c173_2022_provider','provide_software_updates_and_support','none','general').
contract_action_target('c173_2022_norm_0008','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c173_2022_lm_0008','duty_to_act').
instance_of('c173_2022_lm_0008','hsp_burden_or_lack').
legal_moment_source('c173_2022_lm_0008','c173_2022_norm_0008').
legal_moment_bearer('c173_2022_lm_0008','c173_2022_provider').
legal_moment_action('c173_2022_lm_0008','provide_software_updates_and_support').
legal_moment_condition('c173_2022_lm_0008','none').
legal_moment_part_of_agreement('c173_2022_lm_0008','contrato_ocs_173_2022').
legal_relation_instance('c173_2022_norm_0008','duty_to_act','c173_2022_provider','provide_software_updates_and_support').
document_unit_parent('c173_2022_norm_0009','c173_2022_et_00004').
et_provenance('c173_2022_norm_0009','et_ocs_173_2022',paragraphs([4])).
et_provenance_page('c173_2022_norm_0009','et_ocs_173_2022',pages([23])).
et_clause_scope('c173_2022_norm_0009','general').
contract_clause('contrato_ocs_173_2022','c173_2022_norm_0009','ET 2.2.1','2.2.1. Suporte técnico da Microsoft, prestado de modo remoto, por telefone ou através da internet, para abordar e resolver problemas do sistema operacional e demais componentes relacionados.').
clause_of('c173_2022_norm_0009','contrato_ocs_173_2022').
et_legal_relation('c173_2022_norm_0009','duty_to_act','c173_2022_provider','provide_technical_support','none','general').
et_action_target('c173_2022_norm_0009','provide_technical_support','customer_systems').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c173_2022_lm_0009','duty_to_act').
instance_of('c173_2022_lm_0009','hsp_burden_or_lack').
legal_moment_source('c173_2022_lm_0009','c173_2022_norm_0009').
legal_moment_bearer('c173_2022_lm_0009','c173_2022_provider').
legal_moment_action('c173_2022_lm_0009','provide_technical_support').
legal_moment_condition('c173_2022_lm_0009','none').
legal_moment_part_of_agreement('c173_2022_lm_0009','contrato_ocs_173_2022').
legal_relation_instance('c173_2022_norm_0009','duty_to_act','c173_2022_provider','provide_technical_support').
document_unit_parent('c173_2022_norm_0010','c173_2022_et_00005').
et_provenance('c173_2022_norm_0010','et_ocs_173_2022',paragraphs([5])).
et_provenance_page('c173_2022_norm_0010','et_ocs_173_2022',pages([23])).
et_clause_scope('c173_2022_norm_0010','general').
contract_clause('contrato_ocs_173_2022','c173_2022_norm_0010','ET 2.2.2','2.2.2. Atualização para novas versões do Windows Server suportados pela Microsoft, inclusive aquelas lançadas após o início da vigência do contrato.').
clause_of('c173_2022_norm_0010','contrato_ocs_173_2022').
et_legal_relation('c173_2022_norm_0010','duty_to_act','c173_2022_provider','provide_software_updates_and_support','none','general').
et_action_target('c173_2022_norm_0010','provide_software_updates_and_support','customer_software_platform').
instance_of('c173_2022_lm_0010','duty_to_act').
instance_of('c173_2022_lm_0010','hsp_burden_or_lack').
legal_moment_source('c173_2022_lm_0010','c173_2022_norm_0010').
legal_moment_bearer('c173_2022_lm_0010','c173_2022_provider').
legal_moment_action('c173_2022_lm_0010','provide_software_updates_and_support').
legal_moment_condition('c173_2022_lm_0010','none').
legal_moment_part_of_agreement('c173_2022_lm_0010','contrato_ocs_173_2022').
legal_relation_instance('c173_2022_norm_0010','duty_to_act','c173_2022_provider','provide_software_updates_and_support').
document_unit_parent('c173_2022_norm_0011','c173_2022_et_00006').
et_provenance('c173_2022_norm_0011','et_ocs_173_2022',paragraphs([6])).
et_provenance_page('c173_2022_norm_0011','et_ocs_173_2022',pages([23])).
et_clause_scope('c173_2022_norm_0011','general').
contract_clause('contrato_ocs_173_2022','c173_2022_norm_0011','ET 2.2.3','2.2.3. Atualização para correções de software, correções de segurança, aprimoramentos funcionais ou qualquer outra atualização disponível pela Microsoft.').
clause_of('c173_2022_norm_0011','contrato_ocs_173_2022').
et_legal_relation('c173_2022_norm_0011','duty_to_act','c173_2022_provider','make_security_updates_available','none','general').
et_action_target('c173_2022_norm_0011','make_security_updates_available','customer_operating_systems').
action_type('make_security_updates_available').
action_label('make_security_updates_available','make security updates available').
instance_of('c173_2022_lm_0011','duty_to_act').
instance_of('c173_2022_lm_0011','hsp_burden_or_lack').
legal_moment_source('c173_2022_lm_0011','c173_2022_norm_0011').
legal_moment_bearer('c173_2022_lm_0011','c173_2022_provider').
legal_moment_action('c173_2022_lm_0011','make_security_updates_available').
legal_moment_condition('c173_2022_lm_0011','none').
legal_moment_part_of_agreement('c173_2022_lm_0011','contrato_ocs_173_2022').
legal_relation_instance('c173_2022_norm_0011','duty_to_act','c173_2022_provider','make_security_updates_available').
document_unit_parent('c173_2022_norm_0012','c173_2022_et_00014').
et_provenance('c173_2022_norm_0012','et_ocs_173_2022',paragraphs([14])).
et_provenance_page('c173_2022_norm_0012','et_ocs_173_2022',pages([24])).
et_clause_scope('c173_2022_norm_0012','general').
contract_clause('contrato_ocs_173_2022','c173_2022_norm_0012','ET 3.6.1','3.6.1. O Contratado deve ativar o serviço junto à Microsoft em até 10 dias corridos, contados da solicitação do BNDES.').
clause_of('c173_2022_norm_0012','contrato_ocs_173_2022').
et_legal_relation('c173_2022_norm_0012','duty_to_act','c173_2022_provider','activate_software_assurance_service','upon_customer_request','general').
et_action_target('c173_2022_norm_0012','activate_software_assurance_service','customer_software_licenses').
action_type('activate_software_assurance_service').
action_label('activate_software_assurance_service','activate software assurance service').
instance_of('c173_2022_lm_0012','duty_to_act').
instance_of('c173_2022_lm_0012','hsp_burden_or_lack').
legal_moment_source('c173_2022_lm_0012','c173_2022_norm_0012').
legal_moment_bearer('c173_2022_lm_0012','c173_2022_provider').
legal_moment_action('c173_2022_lm_0012','activate_software_assurance_service').
legal_moment_condition('c173_2022_lm_0012','upon_customer_request').
legal_moment_part_of_agreement('c173_2022_lm_0012','contrato_ocs_173_2022').
document_unit_parent('c173_2022_norm_0013','c173_2022_et_00012').
et_provenance('c173_2022_norm_0013','et_ocs_173_2022',paragraphs([12])).
et_provenance_page('c173_2022_norm_0013','et_ocs_173_2022',pages([24])).
et_clause_scope('c173_2022_norm_0013','general').
contract_clause('contrato_ocs_173_2022','c173_2022_norm_0013','ET 2.5.2','2.5.2. Windows Server Standard podem executar até dois servidores virtuais. Caso sejam necessários mais servidores virtuais, o servidor físico deve ser licenciado novamente para cada 2 novos servidores virtuais. O serviço de garantia de atualização e suporte remoto deve permitir a execução de qualquer versão de Windows Server, incluindo: as versões antigas (ex: Windows Server 2000, 2003 e 2008), as versões atualmente suportadas (ex: Windows Server 2012, 2016 e 2019) e versões que venham a ser lançadas no futuro. O atendimento aos chamados de suporte deve ser prestado 24 horas por dia e 7 dias por semana, incluindo feriados. Será vedada a subcontratação de qualquer parcela do objeto contratual.').
clause_of('c173_2022_norm_0013','contrato_ocs_173_2022').
et_legal_relation('c173_2022_norm_0013','duty_to_omit','c173_2022_provider','subcontract_contracted_service','none','general').
et_action_target('c173_2022_norm_0013','subcontract_contracted_service','contracted_service').
action_type('subcontract_contracted_service').
action_label('subcontract_contracted_service','subcontract contracted service').
instance_of('c173_2022_lm_0013','duty_to_omit').
instance_of('c173_2022_lm_0013','hsp_burden_or_lack').
legal_moment_source('c173_2022_lm_0013','c173_2022_norm_0013').
legal_moment_bearer('c173_2022_lm_0013','c173_2022_provider').
legal_moment_action('c173_2022_lm_0013','subcontract_contracted_service').
legal_moment_condition('c173_2022_lm_0013','none').
legal_moment_part_of_agreement('c173_2022_lm_0013','contrato_ocs_173_2022').
legal_relation_instance('c173_2022_norm_0013','duty_to_omit','c173_2022_provider','subcontract_contracted_service').
document_unit_parent('c173_2022_norm_0014','c173_2022_et_00028').
et_provenance('c173_2022_norm_0014','et_ocs_173_2022',paragraphs([28])).
et_provenance_page('c173_2022_norm_0014','et_ocs_173_2022',pages([26])).
et_clause_scope('c173_2022_norm_0014','general').
contract_clause('contrato_ocs_173_2022','c173_2022_norm_0014','ET 5.2.5','5.2.5. Caso o chamado seja reclassificado por que foi realizada solução de contorno que minimiza o problema, mas que ainda exige interação para resolução, continuará valendo o tempo de reação da classificação original. O Contratado deverá apresentar os níveis de serviço alcançados por meio de planilha por ele disponibilizada responsabilizando-se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES. A planilha deve conter, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta do Contratado (tempo de reação) e indicação de nível de serviço atendido ou não. O Contratado deverá permitir ao BNDES meios de apuração dos níveis dos serviços alcançados, inclusive aos sistemas eletrônicos que os registrem.').
clause_of('c173_2022_norm_0014','contrato_ocs_173_2022').
et_legal_relation('c173_2022_norm_0014','duty_to_act','c173_2022_provider','report_service_levels','none','general').
et_action_target('c173_2022_norm_0014','report_service_levels','contracted_service').
action_type('report_service_levels').
action_label('report_service_levels','report service levels').
instance_of('c173_2022_lm_0014','duty_to_act').
instance_of('c173_2022_lm_0014','hsp_burden_or_lack').
legal_moment_source('c173_2022_lm_0014','c173_2022_norm_0014').
legal_moment_bearer('c173_2022_lm_0014','c173_2022_provider').
legal_moment_action('c173_2022_lm_0014','report_service_levels').
legal_moment_condition('c173_2022_lm_0014','none').
legal_moment_part_of_agreement('c173_2022_lm_0014','contrato_ocs_173_2022').
legal_relation_instance('c173_2022_norm_0014','duty_to_act','c173_2022_provider','report_service_levels').
contract_risk_allocation('contrato_ocs_173_2022','risk_173_2022_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','01. Diligência da Contratada na execução contratual. 02. O pagamento referente ao período de 1 ano só é efetuado após a comprovação da ativação do Software Assurance no sistema de licenciamento do fabricante.','Contratada').
contract_risk_allocation_source('risk_173_2022_001','doc_ocs_173_2022',33,102).
contract_risk_allocation('contrato_ocs_173_2022','risk_173_2022_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_173_2022_002','doc_ocs_173_2022',33,103).
contract_risk_allocation('contrato_ocs_173_2022','risk_173_2022_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Cumprimento pelo BNDES das atividades necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço.','BNDES').
contract_risk_allocation_source('risk_173_2022_003','doc_ocs_173_2022',33,202).
contract_risk_allocation('contrato_ocs_173_2022','risk_173_2022_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','01. Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_173_2022_004','doc_ocs_173_2022',33,203).
contract_risk_allocation('contrato_ocs_173_2022','risk_173_2022_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','01. Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_173_2022_005','doc_ocs_173_2022',34,102).
contract_risk_allocation('contrato_ocs_173_2022','risk_173_2022_006','Risco da Atividade Empresarial','Variação da inflação','Aumento do custo do produto e/ou do serviço.','01. Reajuste pelo ICTI.','Contratada').
contract_risk_allocation_source('risk_173_2022_006','doc_ocs_173_2022',34,103).
contract_risk_allocation('contrato_ocs_173_2022','risk_173_2022_007','Risco da Atividade Empresarial','Perda da condição de parceira comercial do fabricante por parte da Contratada','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Negociação com fabricante para manter a prestação do serviço. 02. Convocação do segundo colocado no certame.','BNDES').
contract_risk_allocation_source('risk_173_2022_007','doc_ocs_173_2022',34,202).
contract_risk_allocation('contrato_ocs_173_2022','risk_173_2022_008','Risco da Atividade Empresarial','Alterações no modelo de comercialização e prestação do serviço pela fabricante','Possível redução no número de incidentes que podem ser abertos e eventual aumento do custo para prestação do serviço.','01. Negociação com fabricante para se adequar ao novo modelo.','BNDES').
contract_risk_allocation_source('risk_173_2022_008','doc_ocs_173_2022',34,203).
contract_risk_allocation('contrato_ocs_173_2022','risk_173_2022_009','Risco Técnico e/ou Operacional','Impossibilidade de instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço','Problemas na operação do software','01. Mapeamento de customizações e planejamento na implementação de melhorias do software','BNDES').
contract_risk_allocation_source('risk_173_2022_009','doc_ocs_173_2022',34,302).
contract_risk_allocation('contrato_ocs_173_2022','risk_173_2022_010','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','01. Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_173_2022_010','doc_ocs_173_2022',35,102).
