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

% === ABox: OCS 113/2021 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_113_2021','Contrato_OCS_113_2021.pdf','01ee5cce3a84a2d750c758534ccc11bb69a27f323a1586466609903e772b9fd4',69).
fkm_document_for_contract('doc_ocs_113_2021','contrato_ocs_113_2021').
source_page('doc_ocs_113_2021',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 113/2021 CONTRATO SAP Nº 4400004653 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ALGAR SOLUÇÕES EM TIC S/A, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ALGAR SOLUÇÕES EM TIC S/A, com sede em Rua José Alves Garcia, nº 415, Bloco A, Bairro Brasil, Uberlândia, Minas Gerais, CEP 38400-668, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 22.166.193/0001-98, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 024/2021 - BNDES, autorizado em 03/05/2021, por intermédio da IP ATI/DESET nº 009/2021, de 27/04/2021, conforme previsão orçamentária sob rubrica (s) n° 3101300003 e 3101300099, centro de custo nº BN00004000 -CCTI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo a implantação e o remanejamento dos canais de comunicação de dados (Item II), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 24/2021 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. Contrato OCS nº 113/2021 1 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá a duração da seguinte forma: a) até 12 (doze) meses, contados da assinatura do contrato, no que concerne ao prazo para demanda pelo BNDES para início da implantação pela Contratada, bem como ao prazo para a implantação propriamente dita, incluindo todas as fases até a emissão do Termo de Recebimento da Implantação; e b) até 60 (sessenta) meses, contados a partir da emissão do Termo de Recebimento Definitivo da Implantação, no que concerne ao serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo o remanejamento dos canais de comunicação de dados, conforme consta nas Especificações Técnicas. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 29.400,00 (vinte e nove mil e quatrocentos reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Contrato OCS nº 113/2021 2 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Contrato OCS nº 113/2021 3 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s). Parágrafo Sétimo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES Contrato OCS nº 113/2021 4 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Oitavo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Nono Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Décimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Primeiro Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Contrato OCS nº 113/2021 5 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Décimo Segundo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Terceiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Quarto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 17/05/2021, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do índice ICTI (Índice de Custo de Tecnologia da Informação) acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no Contrato OCS nº 113/2021 6 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, Contrato OCS nº 113/2021 7 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 1.470,00 (mil, quatrocentos e setenta reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; Contrato OCS nº 113/2021 8 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; Contrato OCS nº 113/2021 9 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. Manter organizados e devidamente identificados seus equipamentos e canais de comunicação, atendendo sempre às exigências técnicas necessárias à operação normal (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6 do Termo de Referência); e XII. A desinstalação da infraestrutura e retirada dos equipamentos de cada CONTRATADA, em fase posterior à de Implantação no endereço de origem é, em caso de Remanejamento, bem como no término da vigência contratual, de responsabilidade da CONTRATADA, e deverá ocorrer em até 30 (trinta) dias corridos após assinatura do respectivo Termo de Recebimento do Remanejamento ou do término da vigência contratual e mediante autorização específica emitida pelo BNDES. Convém ressaltar que, após o término deste prazo, o BNDES não mais se responsabiliza pela guarda destes equipamentos, bem como poderá aplicar a penalidade descrita no subitem 8.1.3. XIII. Proceder a novas instalações de canais de comunicação e outros serviços, que porventura sejam solicitados durante a vigência do CONTRATO, desde que estes sejam pertinentes ao objeto; XIV. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); Contrato OCS nº 113/2021 10 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XV. Manter, durante toda a vigência do CONTRATO, o “escalation list” atualizada (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); XVI. Informar o CPF, nome completo e informações para contato atualizadas acerca do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); XVII. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente e prestar os esclarecimentos necessários; XVIII. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos da subcontratada; XIX. Durante a fase de encerramento do CONTRATO, atender a todas as solicitações do BNDES, relativas à implantação do novo serviço; XX. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO; XXI. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; XXII. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os da subcontratada alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XXIII. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO; XXIV. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; XXV. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz; XXVI. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; XXVII. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; XXVIII. Indicar seus dados de endereço, telefone e endereço de e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); Contrato OCS nº 113/2021 11 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XXIX. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto; XXX. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da CONTRATADA a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal; XXXII. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XXXIV. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; Contrato OCS nº 113/2021 12 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando- se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES. Parágrafo Único Assim que solicitado pelo Gestor do Contrato, o CONTRATADO deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a Contrato OCS nº 113/2021 13 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer os parâmetros previstos na legislação; V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. Contrato OCS nº 113/2021 14 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.. XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Contrato OCS nº 113/2021 15 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, José Wilson Freire, empregado da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; V. designar a Comissão de Recebimento, a quem caberá dar suporte ao gestor para o recebimento do objeto; VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; Contrato OCS nº 113/2021 16 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato referente à última milha, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios. Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES. Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada. Contrato OCS nº 113/2021 17 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Sexta Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo IV (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados. CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Contrato OCS nº 113/2021 18 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e Contrato OCS nº 113/2021 19 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência do CONTRATADO; V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; X. em razão da dissolução do CONTRATADO; XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Contrato OCS nº 113/2021 20 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 024/2021 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA PRIMEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. E por estarem justos e contratados, firmam o presente para um só efeito. A assinatura dos representantes do BNDES e dos representantes do CONTRATADO se dará de forma digital. As folhas deste Contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, apenas para a verificação de sua redação, por autorização do representante legal que o assina. Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES. Contrato OCS nº 113/2021 21 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 FOLHA DE ASSINATURA DO CONTRATO OCS 113/2021 FERNANDO Assinado de forma digital HERILMAR Assinado de forma digital por PASSERI por FERNANDO PASSERI HERILMAR POMPERMAYER LAVRADO:00486757765 POMPERMAYER FREIRE:00181257785 LAVRADO:004867 Dados: 2021.07.26 FREIRE:00181257785 Dados: 2021.07.26 10:00:25 -03''00'' 57765 11:13:11 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES Assinado de forma digital Assinado de forma MARIANA por MARIANA BERNARDES digital por BERNARDES FERREIRA DE JEANKARLO FERREIRA DE SOUZA:10836400623 RODRIGUES DA SOUZA:10836400623 Dados: 2021.07.21 15:48:26 -03''00'' CUNHA:04739992698 _____________________________________________________________________ ALGAR SOLUÇÕES EM TIC S/A Testemunhas: Assinado de forma digital por FLAVIA DUARTE Assinado de forma digital por EMMANUEL COUTO EMMANUEL COUTO CUPELLO:8916468779 FLAVIA DUARTE CUPELLO:89164687791 SILVA:01320487440 SILVA:01320487440 Dados: 2021.07.26 13:30:49 -03''00'' _________________________________ 1 Dados: 2021.07.26 15:17:07 -03''00'' _________________________________ Contrato OCS nº 113/2021 22 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: ALGAR Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_113_2021',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1. Contratação de serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo a implantação e o remanejamento dos canais de comunicação de dados, nos termos destas especificações técnicas. Esse conjunto de serviços, doravante denominado ACESSO BLOOMBERG, será contratado pelo prazo de vigência de 60 (sessenta) meses consecutivos. 1.2. O objeto será contratado em 2 (dois) itens, correspondendo cada item a 1 (um) ACESSO BLOOMBERG distinto, com vistas a permitir que haja redundância e independência das redes a serem contratadas: 1.2.1. ITEM 1 - ACESSO BLOOMBERG através de 1 (um) Circuito MetroEthernet Layer2 de 20 Mbps, entre a rede do BNDES em seu Data Center Principal e a rede da Agência de Notícias Bloomberg; 1.2.2. ITEM 2 - ACESSO BLOOMBERG através de 1 (um) Circuito MetroEthernet Layer2 de 20 Mbps, entre a rede do BNDES em seu Data Center de Contingência e a rede da Agência de Notícias Bloomberg. 1.3. O ITEM 1 e o ITEM 2 deverão ser arrematados por LICITANTES distintas, com estrutura física independente, sendo vedado o compartilhamento de serviços ou de infraestrutura em qualquer nível até o endereço da interface de entrega na ponta Bloomberg especificada nos subitens 4.3.1.1 e 4.3.1.2, para que a redundância estabelecida pelo subitem 1.2, possa ser garantida por intermédio da utilização de redes de dados de LICITANTES com infraestruturas diferentes para esta comunicação de dados. 1.3.1. O disposto no subitem 1.3, entretanto, não veda a possibilidade de as LICITANTES ofertarem proposta para ambos os itens. 1.4. Considerando a necessidade de redundância e a busca da condição mais vantajosa para a Administração Pública, somente será aceito o conjunto de propostas que componham o menor custo total de contratação, considerando-se a soma dos custos de ambos os itens 1 e 2. Assim, caso um mesmo LICITANTE oferte as menores propostas para os dois itens 1 e 2, será automaticamente desclassificada a proposta que resulte no maior valor da soma dos custos de ambos os itens 1 e 2, considerando-se os preços do segundo colocado a ser convocado. 1.4.1. Para que não haja dúvidas quanto ao critério de julgamento constante do subitem 1.4, segue exemplo ilustrativo de como o mesmo seria utilizado em uma dada situação fictícia: Item 1º. Colocado e preço 2º. Colocado e preço 23').
source_page('doc_ocs_113_2021',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 1 Licitante X R$7,00 Licitante Y R$9,00 2 Licitante X R$5,00 Licitante Z R$6,00 1.4.2. No exemplo fictício acima, no caso dos itens 1 e 2, o mesmo licitante (Licitante “X”) apresentou a melhor proposta para ambos os itens. De forma a obter a condição mais vantajosa para a Administração Pública, a proposta B da Licitante “X” seria desclassificada, já que, considerando-se os preços do segundo colocado a ser convocado neste item (Licitante “Z”), obter-se-ia o menor custo total para contratação, levando-se em conta a soma dos custos de ambos os itens 1 e 2 o que é o objetivo do BNDES. 1.5. Todos os serviços deverão ser prestados de forma contínua, com exceção do serviço de implantação e do serviço de remanejamento do canal de comunicações. 1.5.1. O serviço de remanejamento do canal de comunicações será demandado conforme as condições estabelecidas no subitem 4.7. 1.6. Será permitida a subcontratação do fornecimento do meio de transmissão entre o backbone de cada CONTRATADA e a respectiva unidade do BNDES (“last mile”) – Última Milha. No caso de opção pela subcontratação, as CONTRATADAS não poderão indicar a mesma empresa para prestar os serviços subcontratados. Desta forma, os serviços de subcontratação também deverão respeitar o disposto no item 1.3 deste TERMO DE REFERENCIA. 2. DESCRIÇÃO 2.1. Neste anexo estão incluídas todas as especificações e informações adicionais referentes à licitação da prestação de serviço de comunicação de dados, entre a rede do BNDES, nas localidades definidas, e a rede da Agência de Notícias Bloomberg, definido como objeto destas Especificações Técnicas. 2.2. O edifício de serviços do BNDES no Rio de Janeiro (EDSERJ), onde fica localizado o Data Center Principal, e o edifício de contingência no Rio de Janeiro, onde fica localizado o Data Center de Contingência, serão doravante denominados como Unidades Funcionais (individualmente ou em conjunto). 2.3. Qualquer mudança de endereço do edifício de contingência no Rio de Janeiro será notificada à CONTRATADA com antecedência mínima de, pelo menos, 30 (trinta) dias. 2.4. Cada rede de acesso que fará parte do ITEM 1 (instalação na Localidade A, conforme item 3) ou do ITEM 2 (instalação na Localidade B, conforme item 3) é uma rede de acesso à Agência de Notícias Bloomberg, doravante denominada REDE BLOOMBERG, a qual permite a comunicação do BNDES com a Agência de Notícias Bloomberg e aos serviços que esta disponibiliza ao BNDES. 24').
source_page('doc_ocs_113_2021',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 2.5. GLOSSÁRIO 2.5.1. Backbone: rede de dados do provedor de acesso, formada pela interligação de dois ou mais nós principais desta rede, sendo constituída pelos roteadores de borda e pelos roteadores de núcleo do provedor de acesso. 2.5.2. CPE (Customer Premises Equipment): equipamento, ou conjunto de equipamentos, instalados no ambiente físico do cliente e necessário para promover a interconexão entre o ambiente de rede local do cliente e o backbone do provedor de acesso. 2.5.3. ECD (Equipamento de Comunicação de Dados): equipamento que se destina a prover todas as funções necessárias para estabelecer, manter e liberar uma conexão, proceder ao ajuste e codificação do sinal, entre a interface do terminal de dados e a linha telefônica. 2.5.4. Equipe Técnica de Acompanhamento dos Serviços: Equipe de profissionais do BNDES que auxiliará o Gestor a garantir a adequada execução do Contrato. Esta equipe será formalmente indicada pelo Gestor do Contrato e poderá abrir e acompanhar chamados técnicos junto à Contratada. 2.5.5. LAN (Local Area Network): rede local de computadores. 2.5.6. Router ou Roteador: equipamento utilizado entre redes distintas, é utilizado também nos nós de rede para processar o roteamento do tráfego IP. 2.5.7. RFC (Request for Comments): é um documento ou conjunto de documentos de referência que descrevem, especificam ou auxiliam a aplicação de métodos, pesquisas e inovações na área de redes Internet, objetivando a consolidação de padrões através de esforços conjuntos de entidades como a IETF (Internet Engineering Task Force) e W3C (World Wide Web Consortium). 2.5.8. Last Mile ou Última Milha: canal de comunicação dedicado entre o roteador de borda do provedor de acesso e o roteador ou switch existente nas dependências do cliente (CPE). 3. UNIDADES FUNCIONAIS DO BNDES Endereço de Instalação Localidade A. Data Center Principal – EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100, Subsolo 2 Centro - CEP: 20031-917 - Rio de Janeiro – RJ Localidade B. Data Center de Contingência – TIVIT Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111 4. SERVIÇO DE ACESSO BLOOMBERG 25').
source_page('doc_ocs_113_2021',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 4.1. CONDIÇÕES GERAIS 4.1.1. Caberá à cada CONTRATADA, além das responsabilidades resultantes do respectivo CONTRATO, as da Lei n.º 9.472/97, do contrato de concessão ou autorização assinado com a ANATEL, e demais disposições regulamentares pertinentes aos serviços a serem prestados. 4.1.2. As condições descritas ao longo deste documento contém especificações técnicas que representam os requisitos essenciais exigidos pelo BNDES, cabendo a cada CONTRATADA fornecer todos os componentes de hardware e software necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus para o BNDES, componentes com recursos adicionais e até mesmo superiores para os serviços a serem prestados, desde que não haja prejuízo de nenhuma das funcionalidades especificadas, e que seja previamente autorizado pelo BNDES. 4.1.3. Os serviços de ACESSO BLOOMBERG serão acompanhados e monitorados pelo Gestor do Contrato ou pelos membros da Equipe Técnica de Acompanhamento dos Serviços. 4.1.4. Cada CONTRATADA deverá manter o Gestor do Contrato e os membros da Equipe Técnica de Acompanhamento dos Serviços informados a respeito das ocorrências de ordem técnica relativas aos serviços de ACESSO BLOOMBERG. 4.2. CONDIÇÕES TÉCNICAS 4.2.1. Cada CONTRATADA deverá fornecer toda infraestrutura necessária, incluindo os equipamentos e canais de comunicação necessários à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos mesmos, assegurando os níveis de serviço especificados no item 4.4 até a porta WAN de seus ECDs conectados à rede do BNDES, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES. 4.2.2. Todos os equipamentos e canais de comunicação instalados pelas CONTRATADAS, nas suas condições de fabricação, operação, manutenção, configuração, funcionamento, alimentação e instalação, deverão obedecer rigorosamente às normas e recomendações em vigor elaboradas por órgãos oficiais competentes ou entidades autônomas reconhecidas na área – ABNT (Associação Brasileira de Normas Técnicas) e ANATEL (Agência Nacional de Telecomunicações) e entidades de padrões reconhecidas internacionalmente – ITU-T (International Telecommunication Union), ISO (International Standardization Organization), IEEE (Institute of Electrical and Electronics Engineers) e EIA/TIA (Electronics Industry Alliance and Telecomumnication Industry Association). 4.2.3. Todos os equipamentos alocados pelas CONTRATADAS para a prestação dos serviços deverão ser instalados em racks de 19 26').
source_page('doc_ocs_113_2021',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 (dezenove) polegadas de largura (padrão EIA-310-D), os quais serão fornecidos pelo BNDES. 4.2.4. Além disto, todos os equipamentos instalados pelas CONTRATADAS para a prestação dos serviços deverão possuir fontes de alimentação redundantes (1+1) com entradas independentes, com alimentação elétrica de 220 Volts (Corrente Alternada) bifásica com frequência de 60 Hz e utilizarem tomadas do tipo C14 com capacidade de suportar, no mínimo, 10A. 4.2.5. Todos os equipamentos e canais de comunicação cedidos por cada CONTRATADA para prestação dos serviços poderão ocupar, em cada localidade do item 3, no máximo, 4 (quatro) unidades de rack (“4U”). 4.2.6. Os custos de cada CONTRATADA relativos à disponibilização de ECDs, canais de comunicação, mão de obra, matéria-prima e serviços necessários ao estabelecimento da comunicação com o backbone serão assumidos pela própria. 4.2.7. Também caberá, a cada CONTRATADA, realizar as instalações, nos locais informados, de todos os ECDs e canais de comunicação, assumindo todos os custos e qualquer outra responsabilidade decorrente de condições especiais de implantação que porventura os mesmos possam exigir. 4.2.8. Cada CONTRATADA deverá utilizar, nos locais informados, somente materiais não suscetíveis à propagação de fogo. 4.2.9. Os equipamentos e canais de comunicação deverão ser instalados nas respectivas localidades do item 3. 4.2.10. Caberá a cada CONTRATADA fornecer todos os recursos detalhados ao longo destas especificações, possibilitando, assim, a comunicação entre a rede do BNDES e a REDE BLOOMBERG. 4.2.11. Cada CONTRATADA deverá disponibilizar todas as informações necessárias, para que a Equipe Técnica de Acompanhamento dos Serviços possa fazer o acompanhamento do respectivo CONTRATO. 4.2.12. O serviço de gerência proativa deverá incluir a disponibilização de uma Central de Atendimento para acompanhamento dos serviços de ACESSO BLOOMBERG, conforme descrito no subitem 4.5. 4.3. REDE BLOOMBERG 4.3.1. Cada CONTRATADA deverá fornecer um canal de comunicação distinto, com sua respectiva largura de banda de ACESSO BLOOMBERG e meio físico de acesso conforme definido a seguir: 4.3.1.1. 1 (um) canal de comunicação MetroEthernet Layer2 de acordo com especificações Carrier Ethernet do MEF (Metro Ethernet Forum) de 20 Mbps (vinte Megabits por segundo) com MTU de 1500 bytes sendo a interface de entrega na ponta BNDES (Localidade A do item 3), do tipo elétrica RJ45 ou óptica do tio LC Duplex, com capacidade de 1Gbps (um 27').
source_page('doc_ocs_113_2021',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Gigabit por segundo) com a auto negociação habilitada e a interface de entrega na ponta Bloomberg (Data Center Equinix, Rua Voluntários da Pátria, 360, 7º andar, Botafogo, Rio de Janeiro - RJ) configurada como uma VLAN dentro de um trunk de, no mínimo, 1Gbps (um Gigabit por segundo) ou 100Mbps (cem Megabits por segundo), já existente, conectado à Bloomberg, ou sobre novo trunk, caso a operadora não possua um instalado, sendo em ambos os casos este circuito compartilhado com outros clientes Bloomberg que utilizem a mesma operadora – ITEM 1, e; 4.3.1.1.1. Caso a operadora não tenha um trunk MetroEthernet já instalado na Bloomberg, deverá entregar na ponta da Bloomberg um circuito no Meet-me room do Data Center Equinix e informar a porta que será utilizada para interconexão com a sala da Bloomberg. A operadora deverá possuir dupla abordagem através de fibras redundantes no Data Center Equinix e a interface óptica em fibra monomodo com conector LC com capacidade mínima de 1Gbps (um Gigabit por segundo) 4.3.1.2. 1 (um) canal de comunicação MetroEthernet Layer2 de acordo com especificações Carrier Ethernet do MEF (Metro Ethernet Forum) de 20 Mbps (vinte Megabits por segundo) com MTU de 1500 bytes sendo a interface de entrega na ponta BNDES (Localidade B do item 3), do tipo elétrica RJ45 ou óptica do tipo LC Duplex, com capacidade de 1Gpbs (um Gigabit por segundo) com a auto negociação habilitada e a interface de entrega na ponta Bloomberg (Data Center Equinix, Rua Voluntários da Pátria, 360, 7º andar, Botafogo, Rio de Janeiro - RJ) configurada como uma VLAN dentro de um trunk de, no mínimo, 1Gbps (um Gigabit por segundo) ou 100Mbps (cem Megabits por segundo), já existente, conectado à Bloomberg, ou sobre novo trunk, caso a operadora não possua um instalado, sendo em ambos os casos este circuito compartilhado com outros clientes Bloomberg que utilizem a mesma operadora – ITEM 2, e; 4.3.1.2.1. Caso a operadora não tenha um trunk MetroEthernet já instalado na Bloomberg, deverá entregar na ponta da Bloomberg um circuito no Meet-me room do Data Center Equinix e informar a porta que será utilizada para interconexão com a sala da Bloomberg. A operadora deverá possuir dupla abordagem através de fibras redundantes no Data Center Equinix e a interface óptica em fibra monomodo com conector LC com 28').
source_page('doc_ocs_113_2021',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 capacidade mínima de 1Gbps (um Gigabit por segundo) 4.3.2. As larguras de banda de ACESSO BLOOMBERG listadas no subitem 4.3.1 são os valores líquidos que deverão ser entregues ao BNDES, na porta WAN, do respectivo roteador, considerando o overhead do padrão Ethernet. 4.3.3. Qualquer overhead da porta WAN e do backbone deverá ser contemplado por cada CONTRATADA como banda adicional. 4.3.4. As CONTRATADAS não poderão realizar qualquer limitação de tipo de tráfego ou banda por tipo de tráfego sem solicitação do BNDES. 4.3.5. Não será necessário o fornecimento de roteadores, apenas do canal de comunicação ponto a ponto fornecido por cada CONTRATADA. 4.4. NÍVEIS DE SERVIÇO (NS) 4.4.1. CONDIÇÕES GERAIS 4.4.1.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento. 4.4.1.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a execução dos serviços de ACESSO BLOOMBERG, com os respectivos descontos, tanto para os casos de inconformidade com os indicadores de desempenho enumerados no subitem 4.4.1.4, como para os casos de inconformidade dos chamados para manutenção destes serviços a que se refere o subitem 4.4.1.5. 4.4.1.3. A inobservância das metas a que se referem os indicadores de desempenho da REDE BLOOMBERG citados no subitem 4.4.1.4 e a inobservância da Prioridade e ao Tempo de Resolução da tabela do subitem 4.4.1.6 implicam aplicação dos ajustes de pagamento citados no subitem 4.8.1. 4.4.1.4. O serviço de ACESSO BLOOMBERG implantado por cada CONTRATADA deve respeitar as metas estabelecidas nos indicadores de desempenho Índice de Disponibilidade (subitem 4.4.3) que estão previstos nestas especificações técnicas. 4.4.1.5. Além dos indicadores de desempenho, os Níveis de Serviço estabelecidos apresentam faixas com referência à Prioridade e ao Tempo de Resolução dos chamados, quer sejam abertos diretamente pelo BNDES, quer sejam abertos indiretamente via o serviço de gerência proativa. 29').
source_page('doc_ocs_113_2021',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 4.4.1.6. Os critérios que serão utilizados pela Equipe Técnica de Acompanhamento dos Serviços para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Tempo de Resolução Nível 0 Até 6 (seis) horas corridas Nível 1 Até 1 (um) dia corrido Nível 2 Até 3 (três) dias corridos Nível 3 Até 30 (trinta) dias corridos Nível 4 Até 60 (sessenta) dias corridos 4.4.1.6.1. A coluna Tempo de Resolução indica o tempo máximo para a resolução do problema, a partir da abertura do chamado pelo BNDES. 4.4.1.7. Os chamados relacionados na tabela apresentada no subitem 4.4.1.6 foram definidos segundo prioridades crescentes que variam de 0 a 4, as quais foram categorizadas pelo BNDES para atender às suas necessidades de Tempo de Resolução. Quanto mais prioritário for o chamado, menor será o Tempo de Resolução. A interrupção do serviço será considerada como chamado de Prioridade Nível 0, conforme tabela do item 4.5.5. 4.4.1.8. Os chamados de nível 2 a 4, baseados em dias corridos, consideram que o dia de abertura do chamado deverá ser computado como 1 (um) dia corrido, qualquer que seja o horário de sua abertura. 4.4.1.9. As CONTRATADAS, durante o Tempo de Resolução dos chamados, não estarão desobrigadas do cumprimento dos indicadores de desempenho citados no subitem 4.4.1.4, bem como não poderão considerar qualquer parcela deste tempo para mudança na apuração e avaliação destes indicadores ou de suas metas. 4.4.1.10. Na abertura do chamado, as CONTRATADAS não poderão questionar a classificação inicial realizada pelo BNDES, devendo observar o Tempo de Resolução elencado. 4.4.1.11. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 4.4.1.12. A extensão do tempo de atendimento do chamado poderá ser autorizada e realizada, a critério do BNDES, também após justificativas formais da CONTRATADA ou necessidade do BNDES. 4.4.1.13. O tempo de resolução de um chamado corresponde ao prazo máximo para a solução de qualquer problema de 30').
source_page('doc_ocs_113_2021',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 inoperância nos canais de comunicação do ponto de acesso, seja ele decorrente de defeito físico do próprio canal ou de configuração de equipamentos de comunicação de dados, sendo considerado como um chamado de Nível 0, a partir da comunicação formal do BNDES à CONTRATADA ou pelo serviço de gerência proativa da respectiva CONTRATADA, e a sua conclusão. 4.4.1.13.1. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) Falha em algum equipamento de propriedade do BNDES; b) Falha decorrente de procedimentos operacionais executados pelo BNDES; c) Falha de qualquer equipamento das CONTRATADAS que não possa ser corrigida por impossibilidade de acesso físico causada pelo BNDES (só deverá ser desconsiderado o tempo decorrido enquanto o BNDES não possibilitou o acesso); e d) Eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente negociada entre cada CONTRATADA e o BNDES. 4.4.1.14. Os tempos estabelecidos nos Níveis de Serviço têm como base, para fins de contabilização, o tempo consumido dentro do horário estabelecido, na forma do subitem 4.4.2.1. 4.4.1.15. No momento de encerramento de cada chamado, a respectiva CONTRATADA deverá notificar o Gestor do Contrato ou um dos membros da Equipe Técnica de Acompanhamento dos Serviços, por meio de uma mensagem de correio eletrônico e por meio de contato telefônico. O gestor irá fornecer um ou mais e-mails e telefones para esse fim. Poderá incluir telefones e e-mails da Central de Monitoração do BNDES. 4.4.2. REGIME DE OPERAÇÃO 4.4.2.1. O serviço de ACESSO BLOOMBERG deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados. 4.4.2.2. Caso haja necessidade de realizar manutenção preventiva com a presença de um técnico da CONTRATADA nas instalações do BNDES, a CONTRATADA deverá avisar ao BNDES com 5 (cinco) dias úteis de antecedência da 31').
source_page('doc_ocs_113_2021',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 data proposta para a realização do serviço, data que deverá ser ratificada por um dos membros da Equipe Técnica de Acompanhamento dos Serviços. 4.4.3. ÍNDICE DE DISPONIBILIDADE DOS SERVIÇOS 4.4.3.1. O Índice de Disponibilidade Mensal de cada porta dos pontos de acesso dos canais de comunicação descritos no subitem 4.3.1 deverá ser de, no mínimo, 90% (noventa por cento). 4.4.3.2. O Índice de Disponibilidade Mensal do ponto de acesso será calculado através da seguinte fórmula: Ti D = 1 − × 100 Tm Onde: D Índice de Disponibilidade Mensal da porta de comunicação - subitem 4.4.3.1; Ti Somatório dos Períodos de Indisponibilidade, em minutos, da porta de comunicação no mês de faturamento; e Tm Tempo Total Mensal de operação em minutos, no mês de faturamento. 4.4.3.3. Não serão computadas no cálculo do Índice de Disponibilidade Mensal até 4 (quatro) interrupções anuais do serviço, nos termos do subitem 4.4.2.2, a serem utilizadas como janelas para manutenção preventiva e de predição. Essas interrupções serão realizadas nos finais de semana ou em feriados, sempre com a concordância prévia do BNDES. 4.4.3.4. Entende-se como Período de Indisponibilidade o tempo em minutos entre a detecção da falha e o completo retorno à operação de acordo com os parâmetros destas especificações técnicas. O retorno à operação deverá ser imediatamente comunicado ao BNDES. 4.4.3.5. A porta de comunicação será considerada indisponível quando ocorrer qualquer tipo de problema no ponto de acesso do canal de comunicação e ECDs ou no backbone que impeça a transmissão ou a recepção de pacotes através dela. 4.4.3.6. Para o cálculo do Índice de Disponibilidade Mensal, nos meses de ativação e de desativação da porta de comunicação, o Tempo Total Mensal será calculado a partir do total de dias da prestação do serviço vezes 1.440 (mil, quatrocentos e quarenta) minutos. Para os demais meses, o valor do Tempo Total Mensal será sempre o número de dias do mês vezes 1.440 (mil, quatrocentos e quarenta) minutos. 32').
source_page('doc_ocs_113_2021',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 4.4.3.7. O BNDES utilizará o sistema que vier a ser disponibilizado pela Bloomberg para aferição da disponibilidade do serviço de comunicação. 4.4.3.8. Durante toda a vigência de cada CONTRATO, a respectiva CONTRATADA deverá manter registro dos eventos que porventura tenham provocado interrupções nas portas de comunicação, a fim de justificar a não consideração de qualquer Período de Indisponibilidade perante o BNDES. 4.4.3.9. Alterações no Índice de Disponibilidade Mensal, identificadas e aprovadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados, serão validadas e contempladas na fatura subsequente. 4.4.3.10. Quando não houver acordo entre as partes prevalecerá o entendimento do BNDES. 4.5. GERÊNCIA PROATIVA DO SERVIÇO 4.5.1. Caberá a cada CONTRATADA o monitoramento e gerenciamento proativo da REDE BLOOMBERG implantada no BNDES, desde o backbone até a porta WAN dos roteadores instalados, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, garantindo os níveis de serviço estabelecidos no subitem 4.4. 4.5.2. O gerenciamento proativo inclui a disponibilização de uma Central de Atendimento, que também deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, fazendo o registro, acompanhamento, resolução de problemas e esclarecimento de dúvidas. 4.5.3. A Central de Atendimento deverá estar disponível para contato através de mensagens de correio eletrônico e ligações telefônicas gratuitas (0800) a serem realizadas pelos técnicos do BNDES, sendo imprescindível que os funcionários de atendimento das CONTRATADAS conheçam as características da Rede de ACESSO BLOOMBERG do BNDES e dos serviços contratados, bem como estejam aptos a fornecer as informações relevantes sobre o serviço. 4.5.4. Na ocorrência de qualquer falha no backbone, na rede de acesso ou em ECDs instalados no BNDES, caberá a cada CONTRATADA iniciar de forma proativa o processo de recuperação de falhas, fazendo o registro dos chamados e mantendo o histórico de todos os eventos até a completa resolução do problema. 4.5.5. Os chamados abertos pelas CONTRATADAS deverão ser imediatamente enquadrados em uma categoria de prioridade, de acordo com a situação informada pelo BNDES e conforme especificado na tabela abaixo. As CONTRATADAS deverão atender aos prazos especificados no item 4.4.1.6. 33').
source_page('doc_ocs_113_2021',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Prioridade Situações cobertas Nível 0 Interrupção da comunicação. Nível 1 Degradação; perda de monitoração e outros. Nível 2 Alteração da atual configuração. 4.5.6. O BNDES poderá fazer registros referentes à ocorrências e à qualidade dos serviços prestados, não só através de ligações telefônicas como também através do envio de mensagens de correio eletrônico à CONTRATADA. 4.6. IMPLANTAÇÃO DO ACESSO BLOOMBERG 4.6.1. O BNDES poderá aguardar o prazo de até 6 (seis) meses para convocar a CONTRATADA para iniciar a implantação dos serviços que se referem ao ITEM 2 desta contratação. 4.6.2. Plano de Implantação do Serviço 4.6.2.1. Cada CONTRATADA deverá apresentar, em até 10 (dez) dias corridos após a convocação do BNDES, um Plano de Implantação do Serviço, que deverá contemplar os seguintes requisitos: a) O cronograma com as datas e ações necessárias para estabelecimento do canal de comunicações da REDE BLOOMBERG; b) Os dados de contato e escalation list de atendimento da Central de Atendimento; c) O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e d) Indicação dos técnicos responsáveis pela implantação dos serviços, incluindo informações necessárias para realizar os contatos. 4.6.2.2. Incorreções no Plano de Implantação do Serviço detectadas pelo Gestor do Contrato serão formalmente encaminhadas a cada CONTRATADA para que proceda com as correções. 4.6.2.2.1. Tais Incorreções deverão ser corrigidas em até 5 (cinco) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES à respectiva CONTRATADA. 4.6.2.3. A aprovação do Plano de Implantação do Serviço dar-se-á de acordo com os critérios estabelecidos no subitem 4.6.2.1, devendo o Gestor do Contrato notificar formalmente a cada CONTRATADA a data de aprovação do respectivo Plano de Implantação do Serviço, o que ocorrerá no prazo de até 5 (cinco) dias corridos, a contar da apresentação do referido plano, desde que não haja incorreções. 4.6.3. Implantação do Serviço 34').
source_page('doc_ocs_113_2021',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 4.6.3.1. A fase de implantação será iniciada imediatamente após aprovação do Plano de Implantação do Serviço na forma do subitem 4.6.2.3 e cada CONTRATADA terá até 90 (noventa) dias corridos para implantar o Serviço de ACESSO BLOOMBERG previsto nestas especificações técnicas. 4.6.3.2. A implantação do serviço de ACESSO BLOOMBERG somente será considerada aceita após sua aprovação pelo Gestor do Contrato, que ocorrerá em até 45 (quarenta e cinco) dias corridos após a notificação de cada CONTRATADA da conclusão da implantação do serviço. 4.6.3.2.1. Durante o período acima, o BNDES solicitará a Bloomberg a migração dos seus ECDs para o circuito de comunicação instalado pela CONTRATADA para verificação do pleno funcionamento do serviços de acordo com os requisitos previstos nas especificações técnicas. 4.6.3.2.2. Incorreções na implantação do serviço de ACESSO BLOOMBERG detectadas pela Equipe Técnica de Acompanhamento dos Serviços serão formalmente encaminhadas a cada CONTRATADA, para que proceda com as correções em até 10 (dez) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES. 4.6.3.3. O BNDES emitirá o Termo de Recebimento de Implantação do Serviço, para cada CONTRATADA, somente quando, sempre dentro dos níveis de serviço estabelecidos em cada CONTRATO, simultaneamente: 4.6.3.3.1. A Central de Atendimento da respectiva CONTRATADA puder ser contatada pela gerência de rede do BNDES através de ligação telefônica gratuita (0800), mencionado no subitem 4.5.3. 4.6.3.4. O Termo de Recebimento Definitivo da Implantação do Serviço será emitido no prazo de 5 (cinco) dias corridos, a contar do término dos testes e validações previstos no item 4.6.3.2. 4.6.3.5. O serviço contínuo de ACESSO BLOOMBERG terá vigência de 60 (sessenta) meses contados a partir da emissão do Termo de Recebimento Definitivo da Implantação do Serviço, conforme item 4.6.3.4. 4.6.4. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 15 desde que o prazo total da implantação não seja ultrapassado e a alteração não prejudique as atividades do BNDES e o prazo final estabelecido para a CONTRATADA. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação ou dificuldade em determinadas fases, por exemplo. 35').
source_page('doc_ocs_113_2021',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 4.7. REMANEJAMENTO DOS CANAIS DE COMUNICAÇÃO 4.7.1. O BNDES poderá solicitar a cada CONTRATADA, a qualquer tempo, a alteração do local de instalação dos equipamentos e dos canais de comunicação fornecidos. A solicitação será formalizada pelo Gestor do Contrato e a CONTRATADA deverá considerar esta solicitação como um chamado com Prioridade Nível 4, conforme a tabela do subitem 4.4.1.6, para executar o remanejamento sem interrupção do serviço por período superior a 1 (uma) hora e em data acordada com o BNDES. 4.7.2. A atividade de remanejamento só será solicitada até o limite máximo de 3 (três) remanejamentos em toda a vigência do CONTRATO. 4.7.3. O remanejamento poderá ocorrer dentro das instalações, entre as localidades citadas no item 3 ou ainda, em caso de mudança da localização do(s) Data Center(s) do BNDES, para o novo endereço do(s) Data Center(s), desde que o remanejamento esteja a, no máximo, um raio de 100km do Centro do Rio de Janeiro. 4.7.4. O remanejamento poderá eventualmente ser solicitado, na vigência do contrato, em qualquer das localidades, e a qualquer tempo. Além disso, pode ser solicitada a alteração do endereço da implantação inicial, sempre nos termos definidos pelo item 4.7; 4.7.4.1. Caso a troca do endereço ocorra antes da implantação inicial, não será considerado como um remanejamento, mas fará parte do serviço de implantação. 4.7.5. Após a execução do remanejamento, este serviço deverá ser aprovado pelo BNDES, em até 45 (quarenta e cinco) dias corridos, sendo emitido, então, o Termo de Recebimento do Remanejamento. O Gestor do Contrato notificará formalmente à CONTRATADA a data de emissão deste Termo. 4.7.5.1. Durante o período acima, o BNDES solicitará a Bloomberg a migração dos seus ECDs para o circuito de comunicação instalado pela CONTRATADA para verificação do pleno funcionamento dos serviços de acordo com os requisitos previstos nas especificações técnicas. 4.7.6. Apenas após a emissão do Termo de Recebimento do Remanejamento, por parte do BNDES, a CONTRATADA poderá efetuar a cobrança pela realização do respectivo serviço, de acordo com o valor estipulado na Planilhas de Formação de Preços, sem custos adicionais e desativação da conexão na localidade original. 4.8. AJUSTES DE PAGAMENTO 4.8.1. Na hipótese do não atendimento dos prazos estabelecidos no item 4.6, fica fixada a seguinte regra de ajuste no pagamento da instalação/implantação: 36').
source_page('doc_ocs_113_2021',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Período de Ajuste no pagamento do serviço de descumprimento implantação De 1(um) até 30 (trinta) Redução de 0,5% (cinco décimos por cento) do dias corridos de atraso pagamento referente ao valor da implantação por dia corrido de atraso. Superior a 30 (trinta) dias Redução de 15% (quinze por cento) do corridos de atraso pagamento referente ao valor da implantação e multa – subitem 8.1.2. 4.8.2. Na hipótese de as CONTRATADAS deixarem de garantir o Tempo de Resolução previsto para os chamados de manutenção dos Serviços de ACESSO BLOOMBERG citados no subitem 4.4.1.6, por problemas alheios ao BNDES, estas ficarão sujeitas à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, por chamado que tenha violado o NMS, calculados sobre o valor total da fatura, na forma da tabela abaixo: Prioridade Percentual de Desconto Inicial Nível 0 3,0% (três por cento) Nível 1 3,0% (três por cento) Nível 2 5% (cinco por cento) Nível 3 10% (dez por cento) Nível 4 15% (quinze por cento) 4.8.2.1. Caso qualquer chamado de manutenção dos Serviços de ACESSO BLOOMBERG ultrapasse seu Tempo de Resolução previsto no subitem 4.4.1.6, deverá ser acrescido 1,00% (um por cento) de desconto do valor mensal da fatura/nota fiscal do mês de ocorrência do descumprimento, por unidade de tempo do respectivo chamado, ou seja, a cada hora para chamados Nível 0 e a cada dia por chamados do Nível 1 ao Nível 4. Tal percentual irá se somar ao Percentual de Desconto Inicial da tabela acima. Sendo assim, por exemplo, caso um chamado de Prioridade Nível 0 ultrapasse seu Tempo de Resolução previsto em 3 horas, o desconto total será de 3% + 3% = 6%. 4.8.2.2. Caso o chamado persista aberto por 30 dias ou mais, será efetuado o desconto no mês de referência e às 0h do dia primeiro do mês subsequente será iniciada nova contagem de tempo para o desconto a que se refere o item 0, sem que seja acrescido, no entanto, o Percentual de Desconto da tabela acima. 4.8.3. Os prazos máximos estipulados no item 4.8.1 poderão ser estendidos pelo Gestor do Contrato, caso julgue necessário. Na hipótese de as CONTRATADAS deixarem de garantir a meta do Índice de Disponibilidade estabelecida no subitem 4.4.3.1 por problemas alheios ao BNDES, ficarão sujeitas à aplicação dos seguintes descontos na fatura 37').
source_page('doc_ocs_113_2021',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 mensal de cobrança dos serviços contratados, calculados sobre o valor total da fatura, na forma da tabela abaixo: Disponibilidade Média Percentual de Desconto Maior ou igual a 80,00% e menor que 90,00% 20% (vinte por cento) Maior ou igual a 70,00% e menor que 80,00% 25% (vinte e cinco por cento) Maior ou igual a 60,00% e menor que 70,00% 30% (trinta por cento) Menor que 60,00% 30% (trinta por cento) e multa – subitem 8.1.2 4.8.4. Caso o somatório dos percentuais de desconto relacionados aos serviços mencionados nos subitens 4.8.1 e 4.8.3 ultrapassem 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço, a CONTRATADA terá o desconto de 30% no valor mensal e estará sujeita, além dos ajustes de pagamentos, à multa prevista no item 8.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: 4.8.4.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; 4.8.4.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado. 4.8.5. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 4.9. OBRIGAÇÕES DA CONTRATADA 4.9.1. As CONTRATADAS estarão obrigadas a cumprir as seguintes exigências, sempre que houver necessidade de instalação de equipamentos de sua propriedade em unidade do BNDES: 4.9.1.1. Manter organizados e devidamente identificados seus equipamentos e canais de comunicação, atendendo sempre às exigências técnicas necessárias à operação normal (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); e 4.9.1.2. A desinstalação da infraestrutura e retirada dos equipamentos de cada CONTRATADA, em fase posterior 38').
source_page('doc_ocs_113_2021',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 à de Implantação no endereço de origem é, em caso de Remanejamento, bem como no término da vigência contratual, de responsabilidade da CONTRATADA, e deverá ocorrer em até 30 (trinta) dias corridos após assinatura do respectivo Termo de Recebimento do Remanejamento ou do término da vigência contratual e mediante autorização específica emitida pelo BNDES. Convém ressaltar que, após o término deste prazo, o BNDES não mais se responsabiliza pela guarda destes equipamentos, bem como poderá aplicar a penalidade descrita no subitem 8.1.3. 4.9.2. Cada CONTRATADA deverá também: 4.9.2.1. Proceder a novas instalações de canais de comunicação e outros serviços, que porventura sejam solicitados durante a vigência do CONTRATO, desde que estes sejam pertinentes ao objeto; 4.9.2.2. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); 4.9.2.3. Manter, durante toda a vigência do CONTRATO, o “escalation list” atualizada (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); 4.9.2.4. Informar o CPF, nome completo e informações para contato atualizadas acerca do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); 4.9.2.5. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente e prestar os esclarecimentos necessários; 4.9.2.6. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos da subcontratada; 4.9.2.7. Durante a fase de encerramento do CONTRATO, atender a todas as solicitações do BNDES, relativas à implantação do novo serviço; 4.9.2.8. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO; 4.9.2.9. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; 4.9.2.10. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos 39').
source_page('doc_ocs_113_2021',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 seus profissionais e os da subcontratada alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; 4.9.2.11. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO; 4.9.2.12. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 4.9.2.13. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz; 4.9.2.14. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 4.9.2.15. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; 4.9.2.16. Indicar seus dados de endereço, telefone e endereço de e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); 4.9.2.17. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto; 4.9.2.18. Manter durante a vigência do Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES, e 4.9.2.19. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da CONTRATADA a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal; 40').
source_page('doc_ocs_113_2021',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 5. VISTORIA FACULTATIVA 5.1. É facultado às LICITANTES vistoriar as instalações de cada Unidade Funcional, citada no item 3, com o objetivo de avaliar as condições da execução dos serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando a uma adequada formulação da proposta. 5.2. Em nenhuma hipótese a LICITANTE poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas. 5.3. As LICITANTES poderão vistoriar os locais de instalação e prestação dos serviços, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados. 5.4. Durante a vistoria, as LICITANTES serão acompanhadas por um empregado do BNDES, devendo marcar previamente, com uma antecedência mínima de 1 (um) dia útil, a visita pelo e-mail licitacoes.infra@bndes.gov.br. 5.5. Todas as vistorias das instalações de cada Unidade Funcional, citada no item 3, deverão ocorrer até dois dias úteis anteriores à data da sessão pública. 5.6. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias. 5.7. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, dentro do prazo previsto no subitem 5.5, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado. 5.8. Durante a vistoria de cada Unidade Funcional, citada no item 3, não será permitido o porte de ímãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes. 5.9. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria deverão ser previamente autorizados pelo BNDES ou por profissional por ele designado. 6. PROPOSTA DE PREÇOS 6.1. Cada LICITANTE deverá cotar, para o(s) ITEM(NS) que optar, em valores unitários e globais, na forma das planilhas de formação de preços do item 16, todos os componentes necessários para atender às exigências do edital e seus anexos. 41').
source_page('doc_ocs_113_2021',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 6.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados: 6.2.1. Descrição do OBJETO; 6.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ; 6.2.3. Identificação do responsável, com seu CPF; 6.2.4. Data e assinatura do responsável; 6.2.5. Prazo de validade da proposta; 6.2.6. Descrição das características dos equipamentos e canais de comunicações que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada. 6.3. Deverá ser apresentada uma Proposta de Preços para cada ITEM de interesse da LICITANTE. 6.4. Para cada ITEM, os preços deverão ser preenchidos conforme o respectivo modelo de planilha constante no item 16, cabendo à equipe do BNDES responsável pela análise técnica das propostas a validação dos resultados dos cálculos apresentados pela LICITANTE. Em caso de incorreções, a Equipe de Apoio ao Pregoeiro apresentará ao Pregoeiro os cálculos corretos, obtidos a partir dos valores unitários cotados. 6.5. As descrições constantes no item 16 estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição do material, equipamentos e serviços a serem fornecidos. 6.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, custos diretos e indiretos, transporte, seguro, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 6.7. A Proposta de Preços para cada ITEM deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada e assinada pelo representante legal, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 6.8. A Proposta de Preços deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura da licitação. 6.9. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados. 7. PAGAMENTOS 7.1. Os pagamentos dos serviços de instalação e implantação estarão condicionados à emissão do Termo de Recebimento de Implantação no âmbito de cada CONTRATO, conforme estabelecido no subitem 4.6.3.3. 42').
source_page('doc_ocs_113_2021',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 7.1.1. O início dos pagamentos mensais, segundo os valores e as condições definidas nos CONTRATOS, dar-se-á a partir do mês seguinte da data da emissão do respectivo Termo de Recebimento de Implantação. 7.2. O pagamento do valor da fatura mensal do primeiro mês, será cobrado proporcionalmente ao tempo utilizado para o serviço (pro rata). 7.3. Os vencimentos dos faturamentos relativos aos serviços de ACESSO BLOOMBERG coincidirão com as datas de emissão dos respectivos Termos de Recebimento da Implantação, e seus pagamentos em parcelas mensais ocorrerão após ateste do Gestor do Contrato, em até 10 (dez) dias úteis após o recebimento pelo BNDES da nota fiscal / fatura dos serviços. 7.4. Os pagamentos relativos ao remanejamento dos canais de comunicação, quando solicitado, serão efetuados somente após a emissão do Termo de Recebimento do Remanejamento, conforme definido no subitem 4.7.5 e a respectiva cobrança deverá ser incluída na fatura do mês subsequente à data da emissão deste termo. 8. PENALIDADES 8.1. Em caso de descumprimento parcial ou total dos CONTRATOS, as CONTRATADAS ficarão sujeitas às seguintes penalidades, garantida a prévia defesa no prazo de 5 (cinco) dias úteis, contados da notificação do BNDES, sem prejuízo da aplicação do disposto no artigo 7º da Lei 10.520/02: 8.1.1. Advertência; 8.1.2. Multa de até 0,5% (cinco décimos por cento) sobre o valor mensal do CONTRATO, por dia, em caso de inadimplemento de qualquer obrigação contratual que envolva cumprimento de prazos estabelecidos nestas especificações técnicas, até o adimplemento da obrigação, exceto aquelas já abrangidas pelos Ajustes de Pagamento. O valor desta multa é limitado em 10% (dez por cento) do valor global do CONTRATO; 8.1.3. Multa de até 5 % (cinco por cento) sobre o valor global do CONTRATO no caso em que a média do total dos ajustes de pagamentos que forem aplicados por descumprimento dos Níveis de Serviço (itens 4.8.1 e 4.8.3), nas faturas dos três meses imediatamente antecessores ao mês corrente dos serviços, seja superior a 15% (quinze por cento); 8.1.4. Multa de até 10% (dez por cento) do valor global do CONTRATO para outros descumprimentos; 8.1.5. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e da gravidade da infração cometida. 8.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global de cada CONTRATO. 8.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa. 43').
source_page('doc_ocs_113_2021',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 8.4. A aplicação das sanções previstas não impede a rescisão l do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. 9. GARANTIA CONTRATUAL E TERMOS DE CONFIDENCIALIDADE 9.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis após a convocação pelo Gestor do CONTRATO, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016, sob pena de aplicação de penalidades nos termos do Contrato. 9.2. A CONTRATADA, por ocasião da formalização do Contrato, deverá apresentar o(s) Termo(s) de Confidencialidade, sob pena de aplicação de penalidades nos termos do Contrato, conforme as instruções abaixo: 9.2.1. Termo de Confidencialidade – Modelo A (Representante Legal), assinado pelo representante(s) legal(is) da Licitante vencedora. 9.2.2. Termo de Confidencialidade – Modelo B (Representante Legal Subcontratada), assinado pelo(s) representante(s) legal(is) de cada subcontratada. 10. VIGÊNCIA CONTRATUAL 10.1. A vigência de cada CONTRATO será composta da seguinte forma: 10.1.1. Até 11 (dez) meses, contados da assinatura do contrato, no que concerne ao prazo para demanda pelo BNDES para início da implantação pela Contratada, bem como ao prazo para a implantação propriamente dita, incluindo todas as fases até a emissão do Termo de Recebimento da Implantação 10.1.2. A implantação deverá ocorrer em até 170 (cento e setenta) dias, a partir da solicitação formal do BNDES, para conclusão da Instalação do ACESSO BLOOMBERG, finalizando com a emissão do Termo de Recebimento da Implantação, compostos da seguinte forma: 10.1.2.1. Até 10 (dez) dias corridos para a apresentação do Plano de Implantação do Serviço de ACESSO BLOOMBERG por parte de cada Contratada, a partir da solicitação formal do BNDES; 10.1.2.2. Até 5 (cinco) dias corridos para aprovação do Plano de Implantação do Serviço pelo BNDES; 10.1.2.3. Até 5 (cinco) dias corridos para eventuais ajustes no Plano de Implantação do Serviço por parte de cada Contratada; 10.1.2.4. Até 90 (noventa) dias corridos para a implantação do Serviço de ACESSO BLOOMBERG, a contar da aprovação do Plano de Implantação do Serviço; 44').
source_page('doc_ocs_113_2021',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 10.1.2.5. Até 45 (quarenta e cinco) dias corridos para a aprovação da Implantação após a notificação por parte de cada CONTRATADA da conclusão da implantação do serviço; 10.1.2.6. Até 10 (dez) dias corridos para eventual correção de problemas na Implantação do Serviço; 10.1.2.7. Até 5 (cinco) dias corridos para a emissão do Termo de Recebimento da Implantação, a contar do término dos testes e validações previstos no item 4.6.3.2. 10.1.3. até 60 (sessenta) meses, contados a partir da emissão do Termo de Recebimento Definitivo da Implantação, no que concerne ao serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo o remanejamento dos canais de comunicação de dados, conforme consta nestas Especificações Técnicas. 11. REAJUSTE 11.1. O CONTRATO poderá ser reajustado anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior. 11.2. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. 12. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA 12.1. O licitante detentor do menor preço deverá apresentar: 12.1.1. Planilha de preços, conforme modelo constante no item 16; 12.1.2. Descrição das características dos equipamentos e canais de comunicação que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada; 12.1.3. Declaração da própria Licitante de que está autorizada pela Bloomberg a prestar o serviço de comunicação de dados. 12.2. O BNDES, se entender conveniente, poderá efetuar visita técnica e/ou solicitar validação junto à Bloomberg, com o objetivo de comprovar a autenticidade das informações. 13. VALOR ESTIMADO DA CONTRATAÇÃO 13.1. O valor global máximo estimado para esta contratação é de até R$ 478.941,96 (quatrocentos e setenta e oito mil, novecentos e quarenta e um reais e noventa e seis centavos), sendo o valor de até R$ 239.470,98 (duzentos e trinta e nove mil, quatrocentos e setenta reais e noventa e oito centavos) para o ITEM 1 e de até R$ 239.470,98 (duzentos e trinta e nove mil, 45').
source_page('doc_ocs_113_2021',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 quatrocentos e setenta reais e noventa e oito centavos) para o item ITEM 2, conforme o quadro abaixo: 13.2. ITEM 1 – 20 Mbps Valor Máximo Valor Máximo Total Descrição Qtd Unitário/ Mensal Estimado Estimado Utilização dos Circuitos de Comunicação 60 meses R$ 3.793,53 R$ 227.611,80 20mbps -Serv. Mensal Última milha 20mbps-Serv. Mensal 60 meses Implantação inicial do canal de 1 R$ 6.069,75 R$ 6.069,75 comunicação Remanejamento 3 R$ 1.929,81 R$ 3.793,53 Total R$ 239.470,98 ITEM 2 - 20 Mbps Valor Máximo Valor Máximo Total Descrição Qtd Unitário/ Mensal Estimado Estimado Utilização dos Circuitos de Comunicação 60 meses 3.793,53 R$ 227.611,80 20mbps -Serv. Mensal Última milha 20mbps-Serv. Mensal 60 meses Implantação inicial do canal de 1 R$ 6.069,75 R$ 6.069,75 comunicação Remanejamento 3 R$ 1.929,81 R$ 3.793,53 Valor Global Máximo R$ 239.470,98 13.3. Os valores unitários de cada serviço listado na tabela acima são valores estimados e o “Valor Global Máximo” será o valor máximo admitido na licitação. 14. SUBCONTRATAÇÃO DA ÚLTIMA MILHA 14.1. Devido às características do mercado no qual o serviço objeto destas Especificações Técnicas encontra-se inserido, será permitida a subcontratação de empresas terceiras para o fornecimento do meio de transmissão entre o backbone de cada CONTRATADA e a respectiva Unidade do BNDES (Last Mile) – Última Milha. 14.1.1. A subcontratação de que trata o item em epígrafe não poderá, sob nenhuma hipótese, exceder a 30% (trinta por cento) do custo total do valor contratado. 14.1.2. É vedada a subcontratação dos demais serviços. 14.1.3. Cada CONTRATADA deverá subcontratar empresas diferentes, em atenção ao disposto no item 1.3 deste TERMO DE REFERENCIA. 14.2. Registre-se que a subcontratação não transferirá a esta a responsabilidade pela disponibilização dos referidos serviços. A responsabilidade integral pelo serviço objeto desta especificação permanece com cada 46').
source_page('doc_ocs_113_2021',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATADA independentemente da realização de subcontratação de parcela do serviço. 14.3. Em caso de subcontratação da última milha, na fase de apresentação da proposta, cada CONTRATADA deverá informar o valor total da subcontratação, de forma que seja limitado a 30% do preço global do CONTRATO, No caso de subcontratação, devem ser observadas, ainda, as seguintes condições: 14.3.1. A CONTRATADA se obriga a exigir da subcontratada a assinatura do Termo de Confidencialidade do Representante Legal da subcontratada que este venha a designar para a disponibilização de recursos; 14.3.2. A CONTRATADA se obriga a exigir de cada subcontratada que seus profissionais respeitem as mesmas condições que os profissionais da CONTRATADA deverão observar; 14.3.3. A CONTRATADA deverá propor e justificar previamente ao BNDES a devida autorização para a subcontratação a ser realizada, bem como para qualquer substituição de subcontratada(s), no curso da vigência do contrato. 47').
source_page('doc_ocs_113_2021',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 15. SEQUÊNCIA DE ATIVIDADES Descrição da Dias 5 10 15 20 25 30 35 40 45 50 55 60 65 70 75 80 85 90 95 100 105 110 115 120 125 130 135 140 145 150 155 160 165 170 Atividade Corridos Plano de Implantação 10 (4.6.2.1) Avaliação/Aprovação 5 do Plano (4.6.2.3) Ajustes/Aprovação 5 no Plano (4.6.2.2.1) Implantação do 90 Serviço (4.6.3.1) Aprovação da Implantação 45 (4.6.3.2) Ajustes na Implantação 10 (4.6.3.2.2) Termo de Recebimento 5 (4.6.3.4) 48').
source_page('doc_ocs_113_2021',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 16. PLANILHAS DE FORMAÇÃO DE PREÇOS 16.1. Planilha de Formação de Preços do ITEM 1 ITEM 1 Valor mensal Valor Total Quantidade unitário Mensal (A1) Serviço de Comunicação de Dados (Megabit) R$ 20 Mbps R$ Valor mensal Valor Total Quantidade unitário Mensal (A2) Última milha (Megabit) R$ 20 Mbps R$ <Valor unitário numérico> (A3) Implantação inicial do canal de comunicação R$ Valor Quantidade Valor Total (A4) Remanejamento unitário R$ 5 R$ <Valor numérico> Valor Global do ITEM 1 A = (A1 + A2)*60 +(A3 + A4) R$ 49').
source_page('doc_ocs_113_2021',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 16.2. Planilha de Formação de Preços do ITEM 2 ITEM 2 Valor mensal Valor Total Quantidade unitário Mensal (B1) Serviço de Comunicação de Dados (Megabit) R$ 20 Mbps R$ Valor mensal Valor Total Quantidade unitário Mensal (B2) Última milha (Megabit) R$ 20 Mbps R$ <Valor unitário numérico> (B3) Implantação inicial do canal de comunicação R$ Valor Quantidade Valor Total (B4) Remanejamento unitário R$ 5 R$ <Valor numérico> Valor Global do ITEM 2 B = (B1 + B2)*60 +(B3 + B4) R$ 50').
source_page('doc_ocs_113_2021',51,'PREGÃO ELETRÔNICO Nº 024/2020 TIPO DE LICITAÇÃO: Pregão Eletrônico nº 024/2021 DATA:ALGAR 17/05/2021 SOLUÇÕES EM TIC S/A CNPJ nº 22.166.193/0001-98 HORÁRIO: Rua José15:00h Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_113_2021',52,'PREGAO ELETRONICO N2 024/2020 estamos: . Tecnologia de ponta e plataformas sofisticadas de gerenciamento. . A Algar Telecom é Full Service Provider nas areas de Telecomunicac6es e TI. . Pioneiros no uso do Next Generation Network. . Mais de 80 mil quilémetros de rede dptica. ° Mais de 65 anos de mercado atuando de forma sustentavel. . Mais de 94% de clientes corporativos satisfeitos. . Mais de 1,4 milhdes de clientes, com atendimento préximo e agil. AMERICA LATINA ALGAR SOLUGOES EM TIC S/A CNPJ n° 22.166.193/0001-98 Rua José Alves Garcia, n° 415 Bairro: Brasil, CEP: 38.400-668 p> Uberléndia/MG >» Telecom').
source_page('doc_ocs_113_2021',53,'PREGÃO ELETRÔNICO Nº 024/2020 Nossa qualidade é reconhecida ALGAR SOLUÇÕES EM TIC S/A CNPJ nº 22.166.193/0001-98 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_113_2021',54,'PREGÃO ELETRÔNICO Nº 024/2020 Sumário 1. Especificação do objeto 2. Proposta comercial e tabela de preço 3. Declarações 4. Condições comerciais 5. Dados completos da empresa e representantes ALGAR SOLUÇÕES EM TIC S/A CNPJ nº 22.166.193/0001-98 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_113_2021',55,'PREGAO ELETRONICO N2 024/2020 Ao Ao Banco Nacional de Desenvolvimento Econémico Social BNDES Prezados Senhores, A empresa ALGAR SOLUGOES EM TIC S/A, inscrita no CNPJ sob o numero 22.166.193/0001-98, com sede na Rua José Alves Garcia, n° 415, Bairro Brasil, Uberlandia/MG, representada pela Sr. Raphael Olimpio Ferreira, portador da Carteira de Identidade nO MG 16.500.586 PC/MG e do CPF n° 118.579.136-12, nos termos do presente Preg&o e de acordo com as caracteristicas descritas no Termo de Referéncia, apresenta a seguinte proposta conforme abaixo: 1 - ESPECIFICACAO DO OBJETO: 2 - PROPOSTA COMERCIAL E TABELA DE PRECOS ITEM 2 - 20 Mbps Valor Maximo Valor Maximo d < Qt Unitario/ Mensal Total Estimado Estimado Utilizac&o dos Circuitos de Comunicacao| _ 20mbps -Serv. Mensai Ultima milha 20mbps-Serv. Mensa! 60 meses implantac&o inicial do canal de ar RS - |RS - lcomunicacao Remanejamento 3 RS - |RS 7 Valor Global Maximo RS 29.400,00 VALOR TOTAL: R$ 29.400,00 (Vinte e nove mil e quatrocentos reais). ALGAR SOLUGOES EM TIC S/A CNPJ n° 22.166.193/0001-98 Rua José Alves Garcia, n° 415 Bairro: Brasil, CEP: 38.400-668 p> Uberléndia/MG >> Telecom').
source_page('doc_ocs_113_2021',56,'PREGÃO ELETRÔNICO Nº 024/2020 3 – DECLARAÇÕES - O Licitante Algar Soluções em Tic S/A declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 29.400,00 ( vinte e nove mil e quatrocentos reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s)planilha(s) acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. . 4 - CONDIÇÕES COMERCIAIS 4.1 - Validade da proposta: O prazo de validade da proposta é de 60 (sessenta) dias corridos, contados da data de sua apresentação. 5 – DADOS COMPLETOS DA EMPRESA E REPRESENTANTES 5.1 - Dados completos da empresa: Razão Social: ALGAR SOLUÇOES EM TIC S/A CNPJ: 22.166.193/0001-98 Inscrição Estadual: 002.711.986.0089 Inscrição Municipal: 0463.7400 Endereço: Rua José Alves Garcia, n° 415, Bairro Brasil, CEP: 38.400-668, Uberlândia/MG 5.2 - Os pagamentos deverão ser creditados à Conta-Corrente: Banco: Banco do Brasil Nº do Banco: 001 Agência: 1893-7 Conta corrente: 7344-X ALGAR SOLUÇÕES EM TIC S/A CNPJ nº 22.166.193/0001-98 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_113_2021',57,'PREGÃO ELETRÔNICO Nº 024/2020 5.3 - Consultor designado para atendimento ao Cliente (PREPOSTO): Nome: Evandro Santos – Gerente de Contas Telefone: 21 98030-1533 E-mail: evandrods@algartelecom.com.br 5.4 - SAC Atendimento Governo/empresas: 0800 941 2822 (24 x 7). 5.5 – Dados dos representantes legais da empresa para ASSINATURA DO CONTRATO: 1 - Nome: Jeankarlo Rodrigues da Cunha CPF/MF: 047.399.926-98 Cart. Ident. Nº: M 9.043.997 SSP/MG Cargo/Função: Coordenador de Vendas Governo 2 - Nome: Raphael Olimpio Ferreira CPF/MF: 118.579.136-12 Cart. Ident. nº MG 16.500.586 PC/MG Cargo/Função: Consultor de Vendas Governo 5.6 – Enviar o contrato para assinatura por parte desta empresa, para o seguinte destinatário: ALGAR TELECOM S/A A/C: Gestão de Contratos Governo – Gerência de Negócios Governo Rua José Alves Garcia, nº 415, Bairro: Brasil CEP: 38.400-668, Uberlândia/MG ALGAR SOLUÇÕES EM TIC S/A CNPJ nº 22.166.193/0001-98 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
source_page('doc_ocs_113_2021',58,'PREGAO ELETRONICO N2 024/2020 Contatos: Nome: Karlla Christina Ferreira Martins / Barbara Costa Araujo Telefone: (34) 99643-0013 / (34) 99174-0612 E-mail: contratosgoverno@algartelecom.com.br Uberlandia, 17 de Maio de 2021 Lopdod Wsmpie Farner Raphael Olimpio Ferreira Analista de Negdécios RG: MG - 16.500.586 CPF: 118.579.136-12 ALGAR SOLUGOES EM TIC S/A CNPJ n° 22.166.193/0001-98 Rua José Alves Garcia, n° 415 Bairro: Brasil, CEP: 38.400-668 p> Uberléndia/MG >> Telecom').
source_page('doc_ocs_113_2021',59,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 113/2021 - BNDES ANEXO III – MATRIZ DE RISCOS Categoria do Descrição Consequência Medidas Mitigadoras Alocação Risco do Risco Atraso na Indisponibilidade do Fornecimento de todas Contratada celebração do serviço aos usuários as informações objeto contratual finais do BNDES. necessárias à (serviço de acesso contratação de forma à Internet) por tempestiva. culpa da Contratada. Atraso na Indisponibilidade do Priorização das ações BNDES execução do objeto serviço aos usuários necessárias à contratual (serviço finais do BNDES. contratação. Risco Atinente de acesso à Ao Tempo da Internet) por culpa Execução do BNDES. Atraso na Indisponibilidade do Elaboração do Plano Contratada implantação do serviço aos usuários de Implantação pela objeto contratado finais do BNDES. Contratada com (serviço de acesso entrega em até 10 dias à Internet) por corridos após culpa da assinatura do contrato Contratada. (com tempo hábil para verificar possíveis falhas) Alteração de Aumento ou diminuição Planejamento tributário. Contratada enquadramento do lucro da Contratada. tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de Risco da incidência Atividade tributária. Empresarial Elevação dos Aumento do custo do Por opção da Contratada custos produto e/ou do Contratada, há cláusula operacionais para serviço. de reajuste de preços o desenvolvimento prevista nas da atividade Especificações empresarial em Técnicas de acordo geral e para a com os índices de execução do objeto inflação. em particular, tais como aumento de preço de insumos, prestadores de serviço e mão-de- obra 59').
source_page('doc_ocs_113_2021',60,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Responsabilização Débito ou crédito Ressarcimento, pela Contratada. do BNDES por tributário ou fiscal (não Contratada, ou recolhimento tributário). retenção de pagamento indevido em valor e compensação com Risco menor ou maior valores a esta devidos, Tributário e que o necessário, da quantia despendida Fiscal (não ou ainda de pelo BNDES. tributário). ausência de recolhimento, quando devido, sem que haja culpa do BNDES. 60').
source_page('doc_ocs_113_2021',61,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 113/2021 - BNDES ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ALGAR SOLUÇÕES EM TIC S/A, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES (Contrato OCS nº 113/2021 - SRM 4400004653), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e 61').
source_page('doc_ocs_113_2021',62,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 113/2021. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 113/2021, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 113/2021, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 113/2021, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. 62').
source_page('doc_ocs_113_2021',63,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete, no âmbito do CONTRATO objeto do presente Termo, a apresentar às EMPRESAS DO SISTEMA BNDES declaração individual de adesão e aceitação das Cláusulas do TERMO DE CONFIDENCIALIDADE para Profissionais, de cada integrante ou participante da Equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 113/2021. De Acordo, Rio de Janeiro, ___ de julho de 2021. Representante Legal do Contratado: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 63').
source_page('doc_ocs_113_2021',64,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 113/2021 - BNDES ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS _____, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES (Contrato OCS nº 113/2021 - SRM 4400004653, celebrado em ___/___/___), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por sociedade que preste serviço às EMPRESAS DO SISTEMA BNDES; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos e serviços, desenvolvidas pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e 64').
source_page('doc_ocs_113_2021',65,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 113/2021. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 113/2021, a tratá-la diferentemente. Em hipótese alguma, a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 113/2021, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. 65').
source_page('doc_ocs_113_2021',66,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 113/2021, e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de julho de 2021. Profissionais da Equipe: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 66').
source_page('doc_ocs_113_2021',67,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 013/2021 - BNDES ANEXO VI – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL DO SUBCONTRATADO _____, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade _____ para a prestação de parcela(s) dos serviços do Contrato OCS nº 113/2021 (SRM 4400004653) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e 67').
source_page('doc_ocs_113_2021',68,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 113/2021. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 113/2021, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 113/2021, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 113/2021, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. 68').
source_page('doc_ocs_113_2021',69,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade _____ e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de julho de 2021. Representante Legal do Subcontratado: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 69').
source_page_extraction_method('doc_ocs_113_2021',52,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_113_2021',55,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_113_2021',58,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_113_2021','legal_service_agreement').
instance_of('c113_2021_provider','agent').
instance_of('c113_2021_customer','agent').
contract('contrato_ocs_113_2021').
plays_role('c113_2021_provider','hired_service_provider_role','contrato_ocs_113_2021').
plays_role('c113_2021_customer','service_customer_role','contrato_ocs_113_2021').
contract_metadata('contrato_ocs_113_2021','numero_ocs','113/2021').
contract_metadata_source('contrato_ocs_113_2021','numero_ocs','doc_ocs_113_2021',1).
contract_metadata('contrato_ocs_113_2021','numero_sap','4400004653').
contract_metadata_source('contrato_ocs_113_2021','numero_sap','doc_ocs_113_2021',1).
contract_metadata('contrato_ocs_113_2021','contratado','ALGAR SOLUÇÕES EM TIC S/A').
contract_metadata_source('contrato_ocs_113_2021','contratado','doc_ocs_113_2021',1).
contract_metadata('contrato_ocs_113_2021','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_113_2021','contratante','doc_ocs_113_2021',1).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00001','Preambulo','CONTRATO SAP Nº 4400004653').
clause_of('c113_2021_main_00001','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',1,'Preambulo','CONTRATO SAP Nº 4400004653').
contract_source_location('doc_ocs_113_2021',1,pages([1])).
contract_provenance('c113_2021_main_00001','doc_ocs_113_2021',paragraphs([1])).
contract_provenance_page('c113_2021_main_00001','doc_ocs_113_2021',pages([1])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ALGAR SOLUÇÕES EM TIC S/A, NA FORMA ABAIXO:').
clause_of('c113_2021_main_00002','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ALGAR SOLUÇÕES EM TIC S/A, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_113_2021',2,pages([1])).
contract_provenance('c113_2021_main_00002','doc_ocs_113_2021',paragraphs([2])).
contract_provenance_page('c113_2021_main_00002','doc_ocs_113_2021',pages([1])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ALGAR SOLUÇÕES EM TIC S/A, com sede em Rua José Alves Garcia, nº 415, Bloco A, Bairro Brasil, Uberlândia, Minas Gerais, CEP 38400-668, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 22.166.193/0001-98, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 024/2021 - BNDES, autorizado em 03/05/2021, por intermédio da IP ATI/DESET nº 009/2021, de 27/04/2021, conforme previsão orçamentária sob rubrica (s) n° 3101300003 e 3101300099, centro de custo nº BN00004000 -CCTI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c113_2021_main_00003','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ALGAR SOLUÇÕES EM TIC S/A, com sede em Rua José Alves Garcia, nº 415, Bloco A, Bairro Brasil, Uberlândia, Minas Gerais, CEP 38400-668, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 22.166.193/0001-98, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 024/2021 - BNDES, autorizado em 03/05/2021, por intermédio da IP ATI/DESET nº 009/2021, de 27/04/2021, conforme previsão orçamentária sob rubrica (s) n° 3101300003 e 3101300099, centro de custo nº BN00004000 -CCTI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_113_2021',3,pages([1])).
contract_provenance('c113_2021_main_00003','doc_ocs_113_2021',paragraphs([3])).
contract_provenance_page('c113_2021_main_00003','doc_ocs_113_2021',pages([1])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo a implantação e o remanejamento dos canais de comunicação de dados (Item II), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 24/2021 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c113_2021_main_00004','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo a implantação e o remanejamento dos canais de comunicação de dados (Item II), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 24/2021 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_113_2021',4,pages([1])).
contract_provenance('c113_2021_main_00004','doc_ocs_113_2021',paragraphs([4])).
contract_provenance_page('c113_2021_main_00004','doc_ocs_113_2021',pages([1])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00005','CLÁUSULA PRIMEIRA – OBJETO','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00005','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',5,'CLÁUSULA PRIMEIRA – OBJETO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',5,pages([1])).
contract_provenance('c113_2021_main_00005','doc_ocs_113_2021',paragraphs([5])).
contract_provenance_page('c113_2021_main_00005','doc_ocs_113_2021',pages([1])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá a duração da seguinte forma:').
clause_of('c113_2021_main_00006','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá a duração da seguinte forma:').
contract_source_location('doc_ocs_113_2021',6,pages([2])).
contract_provenance('c113_2021_main_00006','doc_ocs_113_2021',paragraphs([6])).
contract_provenance_page('c113_2021_main_00006','doc_ocs_113_2021',pages([2])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','a) até 12 (doze) meses, contados da assinatura do contrato, no que concerne ao prazo para demanda pelo BNDES para início da implantação pela Contratada, bem como ao prazo para a implantação propriamente dita, incluindo todas as fases até a emissão do Termo de Recebimento da Implantação; e').
clause_of('c113_2021_main_00007','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','a) até 12 (doze) meses, contados da assinatura do contrato, no que concerne ao prazo para demanda pelo BNDES para início da implantação pela Contratada, bem como ao prazo para a implantação propriamente dita, incluindo todas as fases até a emissão do Termo de Recebimento da Implantação; e').
contract_source_location('doc_ocs_113_2021',7,pages([2])).
contract_provenance('c113_2021_main_00007','doc_ocs_113_2021',paragraphs([7])).
contract_provenance_page('c113_2021_main_00007','doc_ocs_113_2021',pages([2])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','b) até 60 (sessenta) meses, contados a partir da emissão do Termo de Recebimento Definitivo da Implantação, no que concerne ao serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo o remanejamento dos canais de comunicação de dados, conforme consta nas Especificações Técnicas.').
clause_of('c113_2021_main_00008','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','b) até 60 (sessenta) meses, contados a partir da emissão do Termo de Recebimento Definitivo da Implantação, no que concerne ao serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo o remanejamento dos canais de comunicação de dados, conforme consta nas Especificações Técnicas.').
contract_source_location('doc_ocs_113_2021',8,pages([2])).
contract_provenance('c113_2021_main_00008','doc_ocs_113_2021',paragraphs([8])).
contract_provenance_page('c113_2021_main_00008','doc_ocs_113_2021',pages([2])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00009','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO','A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c113_2021_main_00009','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',9,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO','A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_113_2021',9,pages([2])).
contract_provenance('c113_2021_main_00009','doc_ocs_113_2021',paragraphs([9])).
contract_provenance_page('c113_2021_main_00009','doc_ocs_113_2021',pages([2])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00010','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c113_2021_main_00010','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',10,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_113_2021',10,pages([2])).
contract_provenance('c113_2021_main_00010','doc_ocs_113_2021',paragraphs([10])).
contract_provenance_page('c113_2021_main_00010','doc_ocs_113_2021',pages([2])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c113_2021_main_00011','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_113_2021',11,pages([2])).
contract_provenance('c113_2021_main_00011','doc_ocs_113_2021',paragraphs([11])).
contract_provenance_page('c113_2021_main_00011','doc_ocs_113_2021',pages([2])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00012','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c113_2021_main_00012','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',12,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_113_2021',12,pages([2])).
contract_provenance('c113_2021_main_00012','doc_ocs_113_2021',paragraphs([12])).
contract_provenance_page('c113_2021_main_00012','doc_ocs_113_2021',pages([2])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00013','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 29.400,00 (vinte e nove mil e quatrocentos reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c113_2021_main_00013','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',13,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 29.400,00 (vinte e nove mil e quatrocentos reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_113_2021',13,pages([2])).
contract_provenance('c113_2021_main_00013','doc_ocs_113_2021',paragraphs([13])).
contract_provenance_page('c113_2021_main_00013','doc_ocs_113_2021',pages([2])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00014','CLÁUSULA SEXTA – PREÇO','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00014','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',14,'CLÁUSULA SEXTA – PREÇO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',14,pages([2])).
contract_provenance('c113_2021_main_00014','doc_ocs_113_2021',paragraphs([14])).
contract_provenance_page('c113_2021_main_00014','doc_ocs_113_2021',pages([2])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00015','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c113_2021_main_00015','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',15,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_113_2021',15,pages([3])).
contract_provenance('c113_2021_main_00015','doc_ocs_113_2021',paragraphs([15])).
contract_provenance_page('c113_2021_main_00015','doc_ocs_113_2021',pages([3])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c113_2021_main_00016','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_113_2021',16,pages([3])).
contract_provenance('c113_2021_main_00016','doc_ocs_113_2021',paragraphs([16])).
contract_provenance_page('c113_2021_main_00016','doc_ocs_113_2021',pages([3])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c113_2021_main_00017','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_113_2021',17,pages([3])).
contract_provenance('c113_2021_main_00017','doc_ocs_113_2021',paragraphs([17])).
contract_provenance_page('c113_2021_main_00017','doc_ocs_113_2021',pages([3])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c113_2021_main_00018','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_113_2021',18,pages([3])).
contract_provenance('c113_2021_main_00018','doc_ocs_113_2021',paragraphs([18])).
contract_provenance_page('c113_2021_main_00018','doc_ocs_113_2021',pages([3])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c113_2021_main_00019','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',19,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_113_2021',19,pages([3])).
contract_provenance('c113_2021_main_00019','doc_ocs_113_2021',paragraphs([19])).
contract_provenance_page('c113_2021_main_00019','doc_ocs_113_2021',pages([3])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c113_2021_main_00020','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',20,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_113_2021',20,pages([3])).
contract_provenance('c113_2021_main_00020','doc_ocs_113_2021',paragraphs([20])).
contract_provenance_page('c113_2021_main_00020','doc_ocs_113_2021',pages([3])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c113_2021_main_00021','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_113_2021',21,pages([3])).
contract_provenance('c113_2021_main_00021','doc_ocs_113_2021',paragraphs([21])).
contract_provenance_page('c113_2021_main_00021','doc_ocs_113_2021',pages([3])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00022','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',22,'CLÁUSULA SÉTIMA – PAGAMENTO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',22,pages([3])).
contract_provenance('c113_2021_main_00022','doc_ocs_113_2021',paragraphs([22])).
contract_provenance_page('c113_2021_main_00022','doc_ocs_113_2021',pages([3])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c113_2021_main_00023','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_113_2021',23,pages([4])).
contract_provenance('c113_2021_main_00023','doc_ocs_113_2021',paragraphs([23])).
contract_provenance_page('c113_2021_main_00023','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c113_2021_main_00024','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_113_2021',24,pages([4])).
contract_provenance('c113_2021_main_00024','doc_ocs_113_2021',paragraphs([24])).
contract_provenance_page('c113_2021_main_00024','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c113_2021_main_00025','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_113_2021',25,pages([4])).
contract_provenance('c113_2021_main_00025','doc_ocs_113_2021',paragraphs([25])).
contract_provenance_page('c113_2021_main_00025','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s).').
clause_of('c113_2021_main_00026','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',26,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s).').
contract_source_location('doc_ocs_113_2021',26,pages([4])).
contract_provenance('c113_2021_main_00026','doc_ocs_113_2021',paragraphs([26])).
contract_provenance_page('c113_2021_main_00026','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c113_2021_main_00027','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',27,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_113_2021',27,pages([4])).
contract_provenance('c113_2021_main_00027','doc_ocs_113_2021',paragraphs([27])).
contract_provenance_page('c113_2021_main_00027','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c113_2021_main_00028','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',28,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_113_2021',28,pages([4])).
contract_provenance('c113_2021_main_00028','doc_ocs_113_2021',paragraphs([28])).
contract_provenance_page('c113_2021_main_00028','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c113_2021_main_00029','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',29,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_113_2021',29,pages([4])).
contract_provenance('c113_2021_main_00029','doc_ocs_113_2021',paragraphs([29])).
contract_provenance_page('c113_2021_main_00029','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c113_2021_main_00030','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',30,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_113_2021',30,pages([4])).
contract_provenance('c113_2021_main_00030','doc_ocs_113_2021',paragraphs([30])).
contract_provenance_page('c113_2021_main_00030','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c113_2021_main_00031','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',31,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_113_2021',31,pages([4])).
contract_provenance('c113_2021_main_00031','doc_ocs_113_2021',paragraphs([31])).
contract_provenance_page('c113_2021_main_00031','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c113_2021_main_00032','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',32,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_113_2021',32,pages([4])).
contract_provenance('c113_2021_main_00032','doc_ocs_113_2021',paragraphs([32])).
contract_provenance_page('c113_2021_main_00032','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c113_2021_main_00033','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_113_2021',33,pages([4])).
contract_provenance('c113_2021_main_00033','doc_ocs_113_2021',paragraphs([33])).
contract_provenance_page('c113_2021_main_00033','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c113_2021_main_00034','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',34,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_113_2021',34,pages([4])).
contract_provenance('c113_2021_main_00034','doc_ocs_113_2021',paragraphs([34])).
contract_provenance_page('c113_2021_main_00034','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c113_2021_main_00035','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',35,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_113_2021',35,pages([4])).
contract_provenance('c113_2021_main_00035','doc_ocs_113_2021',paragraphs([35])).
contract_provenance_page('c113_2021_main_00035','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c113_2021_main_00036','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',36,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_113_2021',36,pages([4])).
contract_provenance('c113_2021_main_00036','doc_ocs_113_2021',paragraphs([36])).
contract_provenance_page('c113_2021_main_00036','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES').
clause_of('c113_2021_main_00037','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',37,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES').
contract_source_location('doc_ocs_113_2021',37,pages([4])).
contract_provenance('c113_2021_main_00037','doc_ocs_113_2021',paragraphs([37])).
contract_provenance_page('c113_2021_main_00037','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00038','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',38,'CLÁUSULA SÉTIMA – PAGAMENTO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',38,pages([4])).
contract_provenance('c113_2021_main_00038','doc_ocs_113_2021',paragraphs([38])).
contract_provenance_page('c113_2021_main_00038','doc_ocs_113_2021',pages([4])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c113_2021_main_00039','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_113_2021',39,pages([5])).
contract_provenance('c113_2021_main_00039','doc_ocs_113_2021',paragraphs([39])).
contract_provenance_page('c113_2021_main_00039','doc_ocs_113_2021',pages([5])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c113_2021_main_00040','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',40,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_113_2021',40,pages([5])).
contract_provenance('c113_2021_main_00040','doc_ocs_113_2021',paragraphs([40])).
contract_provenance_page('c113_2021_main_00040','doc_ocs_113_2021',pages([5])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c113_2021_main_00041','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',41,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_113_2021',41,pages([5])).
contract_provenance('c113_2021_main_00041','doc_ocs_113_2021',paragraphs([41])).
contract_provenance_page('c113_2021_main_00041','doc_ocs_113_2021',pages([5])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c113_2021_main_00042','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',42,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_113_2021',42,pages([5])).
contract_provenance('c113_2021_main_00042','doc_ocs_113_2021',paragraphs([42])).
contract_provenance_page('c113_2021_main_00042','doc_ocs_113_2021',pages([5])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c113_2021_main_00043','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',43,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_113_2021',43,pages([5])).
contract_provenance('c113_2021_main_00043','doc_ocs_113_2021',paragraphs([43])).
contract_provenance_page('c113_2021_main_00043','doc_ocs_113_2021',pages([5])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c113_2021_main_00044','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',44,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_113_2021',44,pages([5])).
contract_provenance('c113_2021_main_00044','doc_ocs_113_2021',paragraphs([44])).
contract_provenance_page('c113_2021_main_00044','doc_ocs_113_2021',pages([5])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c113_2021_main_00045','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',45,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_113_2021',45,pages([5])).
contract_provenance('c113_2021_main_00045','doc_ocs_113_2021',paragraphs([45])).
contract_provenance_page('c113_2021_main_00045','doc_ocs_113_2021',pages([5])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c113_2021_main_00046','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',46,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_113_2021',46,pages([5])).
contract_provenance('c113_2021_main_00046','doc_ocs_113_2021',paragraphs([46])).
contract_provenance_page('c113_2021_main_00046','doc_ocs_113_2021',pages([5])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c113_2021_main_00047','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',47,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_113_2021',47,pages([5])).
contract_provenance('c113_2021_main_00047','doc_ocs_113_2021',paragraphs([47])).
contract_provenance_page('c113_2021_main_00047','doc_ocs_113_2021',pages([5])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c113_2021_main_00048','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',48,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_113_2021',48,pages([5])).
contract_provenance('c113_2021_main_00048','doc_ocs_113_2021',paragraphs([48])).
contract_provenance_page('c113_2021_main_00048','doc_ocs_113_2021',pages([5])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c113_2021_main_00049','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',49,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_113_2021',49,pages([5])).
contract_provenance('c113_2021_main_00049','doc_ocs_113_2021',paragraphs([49])).
contract_provenance_page('c113_2021_main_00049','doc_ocs_113_2021',pages([5])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c113_2021_main_00050','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',50,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_113_2021',50,pages([5])).
contract_provenance('c113_2021_main_00050','doc_ocs_113_2021',paragraphs([50])).
contract_provenance_page('c113_2021_main_00050','doc_ocs_113_2021',pages([5])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00051','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',51,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',51,pages([5])).
contract_provenance('c113_2021_main_00051','doc_ocs_113_2021',paragraphs([51])).
contract_provenance_page('c113_2021_main_00051','doc_ocs_113_2021',pages([5])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00052','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c113_2021_main_00052','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',52,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_113_2021',52,pages([6])).
contract_provenance('c113_2021_main_00052','doc_ocs_113_2021',paragraphs([52])).
contract_provenance_page('c113_2021_main_00052','doc_ocs_113_2021',pages([6])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00053','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c113_2021_main_00053','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',53,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_113_2021',53,pages([6])).
contract_provenance('c113_2021_main_00053','doc_ocs_113_2021',paragraphs([53])).
contract_provenance_page('c113_2021_main_00053','doc_ocs_113_2021',pages([6])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00054','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c113_2021_main_00054','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',54,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_113_2021',54,pages([6])).
contract_provenance('c113_2021_main_00054','doc_ocs_113_2021',paragraphs([54])).
contract_provenance_page('c113_2021_main_00054','doc_ocs_113_2021',pages([6])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00055','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c113_2021_main_00055','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',55,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_113_2021',55,pages([6])).
contract_provenance('c113_2021_main_00055','doc_ocs_113_2021',paragraphs([55])).
contract_provenance_page('c113_2021_main_00055','doc_ocs_113_2021',pages([6])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c113_2021_main_00056','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_113_2021',56,pages([6])).
contract_provenance('c113_2021_main_00056','doc_ocs_113_2021',paragraphs([56])).
contract_provenance_page('c113_2021_main_00056','doc_ocs_113_2021',pages([6])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 17/05/2021, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do índice ICTI (Índice de Custo de Tecnologia da Informação) acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c113_2021_main_00057','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 17/05/2021, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do índice ICTI (Índice de Custo de Tecnologia da Informação) acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_113_2021',57,pages([6])).
contract_provenance('c113_2021_main_00057','doc_ocs_113_2021',paragraphs([57])).
contract_provenance_page('c113_2021_main_00057','doc_ocs_113_2021',pages([6])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no').
clause_of('c113_2021_main_00058','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no').
contract_source_location('doc_ocs_113_2021',58,pages([6])).
contract_provenance('c113_2021_main_00058','doc_ocs_113_2021',paragraphs([58])).
contract_provenance_page('c113_2021_main_00058','doc_ocs_113_2021',pages([6])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00059','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',59,pages([6])).
contract_provenance('c113_2021_main_00059','doc_ocs_113_2021',paragraphs([59])).
contract_provenance_page('c113_2021_main_00059','doc_ocs_113_2021',pages([6])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c113_2021_main_00060','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_113_2021',60,pages([7])).
contract_provenance('c113_2021_main_00060','doc_ocs_113_2021',paragraphs([60])).
contract_provenance_page('c113_2021_main_00060','doc_ocs_113_2021',pages([7])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c113_2021_main_00061','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_113_2021',61,pages([7])).
contract_provenance('c113_2021_main_00061','doc_ocs_113_2021',paragraphs([61])).
contract_provenance_page('c113_2021_main_00061','doc_ocs_113_2021',pages([7])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c113_2021_main_00062','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_113_2021',62,pages([7])).
contract_provenance('c113_2021_main_00062','doc_ocs_113_2021',paragraphs([62])).
contract_provenance_page('c113_2021_main_00062','doc_ocs_113_2021',pages([7])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c113_2021_main_00063','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_113_2021',63,pages([7])).
contract_provenance('c113_2021_main_00063','doc_ocs_113_2021',paragraphs([63])).
contract_provenance_page('c113_2021_main_00063','doc_ocs_113_2021',pages([7])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c113_2021_main_00064','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_113_2021',64,pages([7])).
contract_provenance('c113_2021_main_00064','doc_ocs_113_2021',paragraphs([64])).
contract_provenance_page('c113_2021_main_00064','doc_ocs_113_2021',pages([7])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c113_2021_main_00065','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_113_2021',65,pages([7])).
contract_provenance('c113_2021_main_00065','doc_ocs_113_2021',paragraphs([65])).
contract_provenance_page('c113_2021_main_00065','doc_ocs_113_2021',pages([7])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c113_2021_main_00066','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_113_2021',66,pages([7])).
contract_provenance('c113_2021_main_00066','doc_ocs_113_2021',paragraphs([66])).
contract_provenance_page('c113_2021_main_00066','doc_ocs_113_2021',pages([7])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c113_2021_main_00067','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_113_2021',67,pages([7])).
contract_provenance('c113_2021_main_00067','doc_ocs_113_2021',paragraphs([67])).
contract_provenance_page('c113_2021_main_00067','doc_ocs_113_2021',pages([7])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c113_2021_main_00068','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_113_2021',68,pages([7])).
contract_provenance('c113_2021_main_00068','doc_ocs_113_2021',paragraphs([68])).
contract_provenance_page('c113_2021_main_00068','doc_ocs_113_2021',pages([7])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c113_2021_main_00069','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_113_2021',69,pages([7])).
contract_provenance('c113_2021_main_00069','doc_ocs_113_2021',paragraphs([69])).
contract_provenance_page('c113_2021_main_00069','doc_ocs_113_2021',pages([7])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00070','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00070','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',70,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',70,pages([7])).
contract_provenance('c113_2021_main_00070','doc_ocs_113_2021',paragraphs([70])).
contract_provenance_page('c113_2021_main_00070','doc_ocs_113_2021',pages([7])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00071','CLÁUSULA NONA – MATRIZ DE RISCOS','identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c113_2021_main_00071','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',71,'CLÁUSULA NONA – MATRIZ DE RISCOS','identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_113_2021',71,pages([8])).
contract_provenance('c113_2021_main_00071','doc_ocs_113_2021',paragraphs([71])).
contract_provenance_page('c113_2021_main_00071','doc_ocs_113_2021',pages([8])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00072','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c113_2021_main_00072','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',72,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_113_2021',72,pages([8])).
contract_provenance('c113_2021_main_00072','doc_ocs_113_2021',paragraphs([72])).
contract_provenance_page('c113_2021_main_00072','doc_ocs_113_2021',pages([8])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00073','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c113_2021_main_00073','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',73,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_113_2021',73,pages([8])).
contract_provenance('c113_2021_main_00073','doc_ocs_113_2021',paragraphs([73])).
contract_provenance_page('c113_2021_main_00073','doc_ocs_113_2021',pages([8])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 1.470,00 (mil, quatrocentos e setenta reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c113_2021_main_00074','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 1.470,00 (mil, quatrocentos e setenta reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_113_2021',74,pages([8])).
contract_provenance('c113_2021_main_00074','doc_ocs_113_2021',paragraphs([74])).
contract_provenance_page('c113_2021_main_00074','doc_ocs_113_2021',pages([8])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c113_2021_main_00075','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_113_2021',75,pages([8])).
contract_provenance('c113_2021_main_00075','doc_ocs_113_2021',paragraphs([75])).
contract_provenance_page('c113_2021_main_00075','doc_ocs_113_2021',pages([8])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c113_2021_main_00076','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_113_2021',76,pages([8])).
contract_provenance('c113_2021_main_00076','doc_ocs_113_2021',paragraphs([76])).
contract_provenance_page('c113_2021_main_00076','doc_ocs_113_2021',pages([8])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual;').
clause_of('c113_2021_main_00077','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual;').
contract_source_location('doc_ocs_113_2021',77,pages([8])).
contract_provenance('c113_2021_main_00077','doc_ocs_113_2021',paragraphs([77])).
contract_provenance_page('c113_2021_main_00077','doc_ocs_113_2021',pages([8])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00078','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',78,pages([8])).
contract_provenance('c113_2021_main_00078','doc_ocs_113_2021',paragraphs([78])).
contract_provenance_page('c113_2021_main_00078','doc_ocs_113_2021',pages([8])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c113_2021_main_00079','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_113_2021',79,pages([9])).
contract_provenance('c113_2021_main_00079','doc_ocs_113_2021',paragraphs([79])).
contract_provenance_page('c113_2021_main_00079','doc_ocs_113_2021',pages([9])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c113_2021_main_00080','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_113_2021',80,pages([9])).
contract_provenance('c113_2021_main_00080','doc_ocs_113_2021',paragraphs([80])).
contract_provenance_page('c113_2021_main_00080','doc_ocs_113_2021',pages([9])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c113_2021_main_00081','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_113_2021',81,pages([9])).
contract_provenance('c113_2021_main_00081','doc_ocs_113_2021',paragraphs([81])).
contract_provenance_page('c113_2021_main_00081','doc_ocs_113_2021',pages([9])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c113_2021_main_00082','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_113_2021',82,pages([9])).
contract_provenance('c113_2021_main_00082','doc_ocs_113_2021',paragraphs([82])).
contract_provenance_page('c113_2021_main_00082','doc_ocs_113_2021',pages([9])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c113_2021_main_00083','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_113_2021',83,pages([9])).
contract_provenance('c113_2021_main_00083','doc_ocs_113_2021',paragraphs([83])).
contract_provenance_page('c113_2021_main_00083','doc_ocs_113_2021',pages([9])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00084','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c113_2021_main_00084','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',84,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_113_2021',84,pages([9])).
contract_provenance('c113_2021_main_00084','doc_ocs_113_2021',paragraphs([84])).
contract_provenance_page('c113_2021_main_00084','doc_ocs_113_2021',pages([9])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00085','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c113_2021_main_00085','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',85,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_113_2021',85,pages([9])).
contract_provenance('c113_2021_main_00085','doc_ocs_113_2021',paragraphs([85])).
contract_provenance_page('c113_2021_main_00085','doc_ocs_113_2021',pages([9])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00086','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c113_2021_main_00086','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',86,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_113_2021',86,pages([9])).
contract_provenance('c113_2021_main_00086','doc_ocs_113_2021',paragraphs([86])).
contract_provenance_page('c113_2021_main_00086','doc_ocs_113_2021',pages([9])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00087','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c113_2021_main_00087','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',87,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_113_2021',87,pages([9])).
contract_provenance('c113_2021_main_00087','doc_ocs_113_2021',paragraphs([87])).
contract_provenance_page('c113_2021_main_00087','doc_ocs_113_2021',pages([9])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00088','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00088','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',88,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',88,pages([9])).
contract_provenance('c113_2021_main_00088','doc_ocs_113_2021',paragraphs([88])).
contract_provenance_page('c113_2021_main_00088','doc_ocs_113_2021',pages([9])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00089','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c113_2021_main_00089','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',89,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_113_2021',89,pages([10])).
contract_provenance('c113_2021_main_00089','doc_ocs_113_2021',paragraphs([89])).
contract_provenance_page('c113_2021_main_00089','doc_ocs_113_2021',pages([10])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c113_2021_main_00090','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',90,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_113_2021',90,pages([10])).
contract_provenance('c113_2021_main_00090','doc_ocs_113_2021',paragraphs([90])).
contract_provenance_page('c113_2021_main_00090','doc_ocs_113_2021',pages([10])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c113_2021_main_00091','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',91,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_113_2021',91,pages([10])).
contract_provenance('c113_2021_main_00091','doc_ocs_113_2021',paragraphs([91])).
contract_provenance_page('c113_2021_main_00091','doc_ocs_113_2021',pages([10])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c113_2021_main_00092','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_113_2021',92,pages([10])).
contract_provenance('c113_2021_main_00092','doc_ocs_113_2021',paragraphs([92])).
contract_provenance_page('c113_2021_main_00092','doc_ocs_113_2021',pages([10])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c113_2021_main_00093','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_113_2021',93,pages([10])).
contract_provenance('c113_2021_main_00093','doc_ocs_113_2021',paragraphs([93])).
contract_provenance_page('c113_2021_main_00093','doc_ocs_113_2021',pages([10])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c113_2021_main_00094','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_113_2021',94,pages([10])).
contract_provenance('c113_2021_main_00094','doc_ocs_113_2021',paragraphs([94])).
contract_provenance_page('c113_2021_main_00094','doc_ocs_113_2021',pages([10])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c113_2021_main_00095','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_113_2021',95,pages([10])).
contract_provenance('c113_2021_main_00095','doc_ocs_113_2021',paragraphs([95])).
contract_provenance_page('c113_2021_main_00095','doc_ocs_113_2021',pages([10])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. Manter organizados e devidamente identificados seus equipamentos e canais de comunicação, atendendo sempre às exigências técnicas necessárias à operação normal (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6 do Termo de Referência); e').
clause_of('c113_2021_main_00096','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. Manter organizados e devidamente identificados seus equipamentos e canais de comunicação, atendendo sempre às exigências técnicas necessárias à operação normal (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6 do Termo de Referência); e').
contract_source_location('doc_ocs_113_2021',96,pages([10])).
contract_provenance('c113_2021_main_00096','doc_ocs_113_2021',paragraphs([96])).
contract_provenance_page('c113_2021_main_00096','doc_ocs_113_2021',pages([10])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. A desinstalação da infraestrutura e retirada dos equipamentos de cada CONTRATADA, em fase posterior à de Implantação no endereço de origem é, em caso de Remanejamento, bem como no término da vigência contratual, de responsabilidade da CONTRATADA, e deverá ocorrer em até 30 (trinta) dias corridos após assinatura do respectivo Termo de Recebimento do Remanejamento ou do término da vigência contratual e mediante autorização específica emitida pelo BNDES. Convém ressaltar que, após o término deste prazo, o BNDES não mais se responsabiliza pela guarda destes equipamentos, bem como poderá aplicar a penalidade descrita no subitem 8.1.3.').
clause_of('c113_2021_main_00097','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. A desinstalação da infraestrutura e retirada dos equipamentos de cada CONTRATADA, em fase posterior à de Implantação no endereço de origem é, em caso de Remanejamento, bem como no término da vigência contratual, de responsabilidade da CONTRATADA, e deverá ocorrer em até 30 (trinta) dias corridos após assinatura do respectivo Termo de Recebimento do Remanejamento ou do término da vigência contratual e mediante autorização específica emitida pelo BNDES. Convém ressaltar que, após o término deste prazo, o BNDES não mais se responsabiliza pela guarda destes equipamentos, bem como poderá aplicar a penalidade descrita no subitem 8.1.3.').
contract_source_location('doc_ocs_113_2021',97,pages([10])).
contract_provenance('c113_2021_main_00097','doc_ocs_113_2021',paragraphs([97])).
contract_provenance_page('c113_2021_main_00097','doc_ocs_113_2021',pages([10])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. Proceder a novas instalações de canais de comunicação e outros serviços, que porventura sejam solicitados durante a vigência do CONTRATO, desde que estes sejam pertinentes ao objeto;').
clause_of('c113_2021_main_00098','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. Proceder a novas instalações de canais de comunicação e outros serviços, que porventura sejam solicitados durante a vigência do CONTRATO, desde que estes sejam pertinentes ao objeto;').
contract_source_location('doc_ocs_113_2021',98,pages([10])).
contract_provenance('c113_2021_main_00098','doc_ocs_113_2021',paragraphs([98])).
contract_provenance_page('c113_2021_main_00098','doc_ocs_113_2021',pages([10])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
clause_of('c113_2021_main_00099','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
contract_source_location('doc_ocs_113_2021',99,pages([10])).
contract_provenance('c113_2021_main_00099','doc_ocs_113_2021',paragraphs([99])).
contract_provenance_page('c113_2021_main_00099','doc_ocs_113_2021',pages([10])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00100','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',100,pages([10])).
contract_provenance('c113_2021_main_00100','doc_ocs_113_2021',paragraphs([100])).
contract_provenance_page('c113_2021_main_00100','doc_ocs_113_2021',pages([10])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. Manter, durante toda a vigência do CONTRATO, o “escalation list” atualizada (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
clause_of('c113_2021_main_00101','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. Manter, durante toda a vigência do CONTRATO, o “escalation list” atualizada (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
contract_source_location('doc_ocs_113_2021',101,pages([11])).
contract_provenance('c113_2021_main_00101','doc_ocs_113_2021',paragraphs([101])).
contract_provenance_page('c113_2021_main_00101','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVI. Informar o CPF, nome completo e informações para contato atualizadas acerca do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
clause_of('c113_2021_main_00102','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVI. Informar o CPF, nome completo e informações para contato atualizadas acerca do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
contract_source_location('doc_ocs_113_2021',102,pages([11])).
contract_provenance('c113_2021_main_00102','doc_ocs_113_2021',paragraphs([102])).
contract_provenance_page('c113_2021_main_00102','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVII. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente e prestar os esclarecimentos necessários;').
clause_of('c113_2021_main_00103','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVII. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente e prestar os esclarecimentos necessários;').
contract_source_location('doc_ocs_113_2021',103,pages([11])).
contract_provenance('c113_2021_main_00103','doc_ocs_113_2021',paragraphs([103])).
contract_provenance_page('c113_2021_main_00103','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVIII. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos da subcontratada;').
clause_of('c113_2021_main_00104','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVIII. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos da subcontratada;').
contract_source_location('doc_ocs_113_2021',104,pages([11])).
contract_provenance('c113_2021_main_00104','doc_ocs_113_2021',paragraphs([104])).
contract_provenance_page('c113_2021_main_00104','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00105','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIX. Durante a fase de encerramento do CONTRATO, atender a todas as solicitações do BNDES, relativas à implantação do novo serviço;').
clause_of('c113_2021_main_00105','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',105,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIX. Durante a fase de encerramento do CONTRATO, atender a todas as solicitações do BNDES, relativas à implantação do novo serviço;').
contract_source_location('doc_ocs_113_2021',105,pages([11])).
contract_provenance('c113_2021_main_00105','doc_ocs_113_2021',paragraphs([105])).
contract_provenance_page('c113_2021_main_00105','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00106','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XX. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO;').
clause_of('c113_2021_main_00106','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',106,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XX. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO;').
contract_source_location('doc_ocs_113_2021',106,pages([11])).
contract_provenance('c113_2021_main_00106','doc_ocs_113_2021',paragraphs([106])).
contract_provenance_page('c113_2021_main_00106','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00107','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXI. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c113_2021_main_00107','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',107,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXI. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_113_2021',107,pages([11])).
contract_provenance('c113_2021_main_00107','doc_ocs_113_2021',paragraphs([107])).
contract_provenance_page('c113_2021_main_00107','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00108','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXII. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os da subcontratada alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c113_2021_main_00108','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',108,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXII. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais e os da subcontratada alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_113_2021',108,pages([11])).
contract_provenance('c113_2021_main_00108','doc_ocs_113_2021',paragraphs([108])).
contract_provenance_page('c113_2021_main_00108','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00109','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIII. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO;').
clause_of('c113_2021_main_00109','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',109,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIII. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO;').
contract_source_location('doc_ocs_113_2021',109,pages([11])).
contract_provenance('c113_2021_main_00109','doc_ocs_113_2021',paragraphs([109])).
contract_provenance_page('c113_2021_main_00109','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00110','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIV. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c113_2021_main_00110','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',110,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIV. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
contract_source_location('doc_ocs_113_2021',110,pages([11])).
contract_provenance('c113_2021_main_00110','doc_ocs_113_2021',paragraphs([110])).
contract_provenance_page('c113_2021_main_00110','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00111','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXV. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
clause_of('c113_2021_main_00111','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',111,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXV. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
contract_source_location('doc_ocs_113_2021',111,pages([11])).
contract_provenance('c113_2021_main_00111','doc_ocs_113_2021',paragraphs([111])).
contract_provenance_page('c113_2021_main_00111','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00112','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXVI. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c113_2021_main_00112','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',112,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXVI. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
contract_source_location('doc_ocs_113_2021',112,pages([11])).
contract_provenance('c113_2021_main_00112','doc_ocs_113_2021',paragraphs([112])).
contract_provenance_page('c113_2021_main_00112','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00113','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXVII. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c113_2021_main_00113','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',113,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXVII. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
contract_source_location('doc_ocs_113_2021',113,pages([11])).
contract_provenance('c113_2021_main_00113','doc_ocs_113_2021',paragraphs([113])).
contract_provenance_page('c113_2021_main_00113','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00114','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXVIII. Indicar seus dados de endereço, telefone e endereço de e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
clause_of('c113_2021_main_00114','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',114,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXVIII. Indicar seus dados de endereço, telefone e endereço de e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
contract_source_location('doc_ocs_113_2021',114,pages([11])).
contract_provenance('c113_2021_main_00114','doc_ocs_113_2021',paragraphs([114])).
contract_provenance_page('c113_2021_main_00114','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00115','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00115','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',115,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',115,pages([11])).
contract_provenance('c113_2021_main_00115','doc_ocs_113_2021',paragraphs([115])).
contract_provenance_page('c113_2021_main_00115','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00116','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIX. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
clause_of('c113_2021_main_00116','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',116,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIX. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
contract_source_location('doc_ocs_113_2021',116,pages([12])).
contract_provenance('c113_2021_main_00116','doc_ocs_113_2021',paragraphs([116])).
contract_provenance_page('c113_2021_main_00116','doc_ocs_113_2021',pages([12])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00117','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXX. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da CONTRATADA a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal;').
clause_of('c113_2021_main_00117','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',117,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXX. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da CONTRATADA a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal;').
contract_source_location('doc_ocs_113_2021',117,pages([12])).
contract_provenance('c113_2021_main_00117','doc_ocs_113_2021',paragraphs([117])).
contract_provenance_page('c113_2021_main_00117','doc_ocs_113_2021',pages([12])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00118','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXXII. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c113_2021_main_00118','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',118,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXXII. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_113_2021',118,pages([12])).
contract_provenance('c113_2021_main_00118','doc_ocs_113_2021',paragraphs([118])).
contract_provenance_page('c113_2021_main_00118','doc_ocs_113_2021',pages([12])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00119','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXXIV. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c113_2021_main_00119','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',119,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXXIV. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_113_2021',119,pages([12])).
contract_provenance('c113_2021_main_00119','doc_ocs_113_2021',paragraphs([119])).
contract_provenance_page('c113_2021_main_00119','doc_ocs_113_2021',pages([12])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00120','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c113_2021_main_00120','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',120,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_113_2021',120,pages([12])).
contract_provenance('c113_2021_main_00120','doc_ocs_113_2021',paragraphs([120])).
contract_provenance_page('c113_2021_main_00120','doc_ocs_113_2021',pages([12])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00121','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c113_2021_main_00121','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',121,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_113_2021',121,pages([12])).
contract_provenance('c113_2021_main_00121','doc_ocs_113_2021',paragraphs([121])).
contract_provenance_page('c113_2021_main_00121','doc_ocs_113_2021',pages([12])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00122','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c113_2021_main_00122','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',122,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_113_2021',122,pages([12])).
contract_provenance('c113_2021_main_00122','doc_ocs_113_2021',paragraphs([122])).
contract_provenance_page('c113_2021_main_00122','doc_ocs_113_2021',pages([12])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00123','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c113_2021_main_00123','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',123,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_113_2021',123,pages([12])).
contract_provenance('c113_2021_main_00123','doc_ocs_113_2021',paragraphs([123])).
contract_provenance_page('c113_2021_main_00123','doc_ocs_113_2021',pages([12])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00124','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c113_2021_main_00124','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',124,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_113_2021',124,pages([12])).
contract_provenance('c113_2021_main_00124','doc_ocs_113_2021',paragraphs([124])).
contract_provenance_page('c113_2021_main_00124','doc_ocs_113_2021',pages([12])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00125','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00125','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',125,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',125,pages([12])).
contract_provenance('c113_2021_main_00125','doc_ocs_113_2021',paragraphs([125])).
contract_provenance_page('c113_2021_main_00125','doc_ocs_113_2021',pages([12])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00126','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','IV. observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando- se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c113_2021_main_00126','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',126,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','IV. observar o Código de Ética do Sistema BNDES vigente ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando- se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_113_2021',126,pages([13])).
contract_provenance('c113_2021_main_00126','doc_ocs_113_2021',paragraphs([126])).
contract_provenance_page('c113_2021_main_00126','doc_ocs_113_2021',pages([13])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00127','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c113_2021_main_00127','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',127,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_113_2021',127,pages([13])).
contract_provenance('c113_2021_main_00127','doc_ocs_113_2021',paragraphs([127])).
contract_provenance_page('c113_2021_main_00127','doc_ocs_113_2021',pages([13])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00128','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c113_2021_main_00128','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',128,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_113_2021',128,pages([13])).
contract_provenance('c113_2021_main_00128','doc_ocs_113_2021',paragraphs([128])).
contract_provenance_page('c113_2021_main_00128','doc_ocs_113_2021',pages([13])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00129','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c113_2021_main_00129','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',129,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_113_2021',129,pages([13])).
contract_provenance('c113_2021_main_00129','doc_ocs_113_2021',paragraphs([129])).
contract_provenance_page('c113_2021_main_00129','doc_ocs_113_2021',pages([13])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00130','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c113_2021_main_00130','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',130,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_113_2021',130,pages([13])).
contract_provenance('c113_2021_main_00130','doc_ocs_113_2021',paragraphs([130])).
contract_provenance_page('c113_2021_main_00130','doc_ocs_113_2021',pages([13])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00131','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c113_2021_main_00131','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',131,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_113_2021',131,pages([13])).
contract_provenance('c113_2021_main_00131','doc_ocs_113_2021',paragraphs([131])).
contract_provenance_page('c113_2021_main_00131','doc_ocs_113_2021',pages([13])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00132','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
clause_of('c113_2021_main_00132','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',132,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Caso o CONTRATADO venha a ter acesso a dados, materiais, documentos e informações de natureza sigilosa, direta ou indiretamente, em decorrência da execução do objeto contratual, deverá manter o sigilo dos mesmos, bem como orientar os profissionais envolvidos a cumprir esta obrigação, respeitando-se as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES.').
contract_source_location('doc_ocs_113_2021',132,pages([13])).
contract_provenance('c113_2021_main_00132','doc_ocs_113_2021',paragraphs([132])).
contract_provenance_page('c113_2021_main_00132','doc_ocs_113_2021',pages([13])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00133','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Parágrafo Único Assim que solicitado pelo Gestor do Contrato, o CONTRATADO deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00133','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',133,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Parágrafo Único Assim que solicitado pelo Gestor do Contrato, o CONTRATADO deverá providenciar a assinatura, por seu representante legal e pelos profissionais que tiverem acesso a AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',133,pages([13])).
contract_provenance('c113_2021_main_00133','doc_ocs_113_2021',paragraphs([133])).
contract_provenance_page('c113_2021_main_00133','doc_ocs_113_2021',pages([13])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00134','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
clause_of('c113_2021_main_00134','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',134,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','informações sigilosas, dos Termos de Confidencialidade a serem disponibilizados pelo BNDES.').
contract_source_location('doc_ocs_113_2021',134,pages([14])).
contract_provenance('c113_2021_main_00134','doc_ocs_113_2021',paragraphs([134])).
contract_provenance_page('c113_2021_main_00134','doc_ocs_113_2021',pages([14])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00135','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c113_2021_main_00135','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',135,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_113_2021',135,pages([14])).
contract_provenance('c113_2021_main_00135','doc_ocs_113_2021',paragraphs([135])).
contract_provenance_page('c113_2021_main_00135','doc_ocs_113_2021',pages([14])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00136','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c113_2021_main_00136','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',136,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_113_2021',136,pages([14])).
contract_provenance('c113_2021_main_00136','doc_ocs_113_2021',paragraphs([136])).
contract_provenance_page('c113_2021_main_00136','doc_ocs_113_2021',pages([14])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00137','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c113_2021_main_00137','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',137,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_113_2021',137,pages([14])).
contract_provenance('c113_2021_main_00137','doc_ocs_113_2021',paragraphs([137])).
contract_provenance_page('c113_2021_main_00137','doc_ocs_113_2021',pages([14])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00138','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c113_2021_main_00138','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',138,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_113_2021',138,pages([14])).
contract_provenance('c113_2021_main_00138','doc_ocs_113_2021',paragraphs([138])).
contract_provenance_page('c113_2021_main_00138','doc_ocs_113_2021',pages([14])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00139','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer os parâmetros previstos na legislação;').
clause_of('c113_2021_main_00139','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',139,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer os parâmetros previstos na legislação;').
contract_source_location('doc_ocs_113_2021',139,pages([14])).
contract_provenance('c113_2021_main_00139','doc_ocs_113_2021',paragraphs([139])).
contract_provenance_page('c113_2021_main_00139','doc_ocs_113_2021',pages([14])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00140','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c113_2021_main_00140','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',140,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_113_2021',140,pages([14])).
contract_provenance('c113_2021_main_00140','doc_ocs_113_2021',paragraphs([140])).
contract_provenance_page('c113_2021_main_00140','doc_ocs_113_2021',pages([14])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00141','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c113_2021_main_00141','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',141,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_113_2021',141,pages([14])).
contract_provenance('c113_2021_main_00141','doc_ocs_113_2021',paragraphs([141])).
contract_provenance_page('c113_2021_main_00141','doc_ocs_113_2021',pages([14])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00142','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00142','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',142,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',142,pages([14])).
contract_provenance('c113_2021_main_00142','doc_ocs_113_2021',paragraphs([142])).
contract_provenance_page('c113_2021_main_00142','doc_ocs_113_2021',pages([14])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00143','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c113_2021_main_00143','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',143,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_113_2021',143,pages([15])).
contract_provenance('c113_2021_main_00143','doc_ocs_113_2021',paragraphs([143])).
contract_provenance_page('c113_2021_main_00143','doc_ocs_113_2021',pages([15])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00144','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c113_2021_main_00144','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',144,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_113_2021',144,pages([15])).
contract_provenance('c113_2021_main_00144','doc_ocs_113_2021',paragraphs([144])).
contract_provenance_page('c113_2021_main_00144','doc_ocs_113_2021',pages([15])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00145','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c113_2021_main_00145','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',145,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_113_2021',145,pages([15])).
contract_provenance('c113_2021_main_00145','doc_ocs_113_2021',paragraphs([145])).
contract_provenance_page('c113_2021_main_00145','doc_ocs_113_2021',pages([15])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00146','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c113_2021_main_00146','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',146,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_113_2021',146,pages([15])).
contract_provenance('c113_2021_main_00146','doc_ocs_113_2021',paragraphs([146])).
contract_provenance_page('c113_2021_main_00146','doc_ocs_113_2021',pages([15])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00147','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais..').
clause_of('c113_2021_main_00147','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',147,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais..').
contract_source_location('doc_ocs_113_2021',147,pages([15])).
contract_provenance('c113_2021_main_00147','doc_ocs_113_2021',paragraphs([147])).
contract_provenance_page('c113_2021_main_00147','doc_ocs_113_2021',pages([15])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00148','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c113_2021_main_00148','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',148,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_113_2021',148,pages([15])).
contract_provenance('c113_2021_main_00148','doc_ocs_113_2021',paragraphs([148])).
contract_provenance_page('c113_2021_main_00148','doc_ocs_113_2021',pages([15])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00149','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c113_2021_main_00149','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',149,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_113_2021',149,pages([15])).
contract_provenance('c113_2021_main_00149','doc_ocs_113_2021',paragraphs([149])).
contract_provenance_page('c113_2021_main_00149','doc_ocs_113_2021',pages([15])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00150','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c113_2021_main_00150','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',150,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_113_2021',150,pages([15])).
contract_provenance('c113_2021_main_00150','doc_ocs_113_2021',paragraphs([150])).
contract_provenance_page('c113_2021_main_00150','doc_ocs_113_2021',pages([15])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00151','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00151','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',151,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',151,pages([15])).
contract_provenance('c113_2021_main_00151','doc_ocs_113_2021',paragraphs([151])).
contract_provenance_page('c113_2021_main_00151','doc_ocs_113_2021',pages([15])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00152','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c113_2021_main_00152','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',152,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_113_2021',152,pages([16])).
contract_provenance('c113_2021_main_00152','doc_ocs_113_2021',paragraphs([152])).
contract_provenance_page('c113_2021_main_00152','doc_ocs_113_2021',pages([16])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00153','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c113_2021_main_00153','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',153,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_113_2021',153,pages([16])).
contract_provenance('c113_2021_main_00153','doc_ocs_113_2021',paragraphs([153])).
contract_provenance_page('c113_2021_main_00153','doc_ocs_113_2021',pages([16])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00154','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c113_2021_main_00154','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',154,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_113_2021',154,pages([16])).
contract_provenance('c113_2021_main_00154','doc_ocs_113_2021',paragraphs([154])).
contract_provenance_page('c113_2021_main_00154','doc_ocs_113_2021',pages([16])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00155','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c113_2021_main_00155','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',155,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_113_2021',155,pages([16])).
contract_provenance('c113_2021_main_00155','doc_ocs_113_2021',paragraphs([155])).
contract_provenance_page('c113_2021_main_00155','doc_ocs_113_2021',pages([16])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00156','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, José Wilson Freire, empregado da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c113_2021_main_00156','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',156,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, José Wilson Freire, empregado da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_113_2021',156,pages([16])).
contract_provenance('c113_2021_main_00156','doc_ocs_113_2021',paragraphs([156])).
contract_provenance_page('c113_2021_main_00156','doc_ocs_113_2021',pages([16])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00157','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c113_2021_main_00157','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',157,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_113_2021',157,pages([16])).
contract_provenance('c113_2021_main_00157','doc_ocs_113_2021',paragraphs([157])).
contract_provenance_page('c113_2021_main_00157','doc_ocs_113_2021',pages([16])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00158','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c113_2021_main_00158','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',158,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_113_2021',158,pages([16])).
contract_provenance('c113_2021_main_00158','doc_ocs_113_2021',paragraphs([158])).
contract_provenance_page('c113_2021_main_00158','doc_ocs_113_2021',pages([16])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00159','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar a Comissão de Recebimento, a quem caberá dar suporte ao gestor para o recebimento do objeto;').
clause_of('c113_2021_main_00159','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',159,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar a Comissão de Recebimento, a quem caberá dar suporte ao gestor para o recebimento do objeto;').
contract_source_location('doc_ocs_113_2021',159,pages([16])).
contract_provenance('c113_2021_main_00159','doc_ocs_113_2021',paragraphs([159])).
contract_provenance_page('c113_2021_main_00159','doc_ocs_113_2021',pages([16])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00160','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c113_2021_main_00160','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',160,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_113_2021',160,pages([16])).
contract_provenance('c113_2021_main_00160','doc_ocs_113_2021',paragraphs([160])).
contract_provenance_page('c113_2021_main_00160','doc_ocs_113_2021',pages([16])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00161','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c113_2021_main_00161','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',161,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_113_2021',161,pages([16])).
contract_provenance('c113_2021_main_00161','doc_ocs_113_2021',paragraphs([161])).
contract_provenance_page('c113_2021_main_00161','doc_ocs_113_2021',pages([16])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00162','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c113_2021_main_00162','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',162,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_113_2021',162,pages([16])).
contract_provenance('c113_2021_main_00162','doc_ocs_113_2021',paragraphs([162])).
contract_provenance_page('c113_2021_main_00162','doc_ocs_113_2021',pages([16])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00163','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00163','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',163,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',163,pages([16])).
contract_provenance('c113_2021_main_00163','doc_ocs_113_2021',paragraphs([163])).
contract_provenance_page('c113_2021_main_00163','doc_ocs_113_2021',pages([16])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00164','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c113_2021_main_00164','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',164,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_113_2021',164,pages([17])).
contract_provenance('c113_2021_main_00164','doc_ocs_113_2021',paragraphs([164])).
contract_provenance_page('c113_2021_main_00164','doc_ocs_113_2021',pages([17])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00165','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c113_2021_main_00165','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',165,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_113_2021',165,pages([17])).
contract_provenance('c113_2021_main_00165','doc_ocs_113_2021',paragraphs([165])).
contract_provenance_page('c113_2021_main_00165','doc_ocs_113_2021',pages([17])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00166','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c113_2021_main_00166','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',166,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_113_2021',166,pages([17])).
contract_provenance('c113_2021_main_00166','doc_ocs_113_2021',paragraphs([166])).
contract_provenance_page('c113_2021_main_00166','doc_ocs_113_2021',pages([17])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00167','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c113_2021_main_00167','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',167,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_113_2021',167,pages([17])).
contract_provenance('c113_2021_main_00167','doc_ocs_113_2021',paragraphs([167])).
contract_provenance_page('c113_2021_main_00167','doc_ocs_113_2021',pages([17])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00168','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c113_2021_main_00168','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',168,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_113_2021',168,pages([17])).
contract_provenance('c113_2021_main_00168','doc_ocs_113_2021',paragraphs([168])).
contract_provenance_page('c113_2021_main_00168','doc_ocs_113_2021',pages([17])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00169','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
clause_of('c113_2021_main_00169','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',169,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_113_2021',169,pages([17])).
contract_provenance('c113_2021_main_00169','doc_ocs_113_2021',paragraphs([169])).
contract_provenance_page('c113_2021_main_00169','doc_ocs_113_2021',pages([17])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00170','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato referente à última milha, condicionada aos seguintes requisitos:').
clause_of('c113_2021_main_00170','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',170,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato referente à última milha, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_113_2021',170,pages([17])).
contract_provenance('c113_2021_main_00170','doc_ocs_113_2021',paragraphs([170])).
contract_provenance_page('c113_2021_main_00170','doc_ocs_113_2021',pages([17])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00171','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
clause_of('c113_2021_main_00171','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',171,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
contract_source_location('doc_ocs_113_2021',171,pages([17])).
contract_provenance('c113_2021_main_00171','doc_ocs_113_2021',paragraphs([171])).
contract_provenance_page('c113_2021_main_00171','doc_ocs_113_2021',pages([17])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00172','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
clause_of('c113_2021_main_00172','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',172,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
contract_source_location('doc_ocs_113_2021',172,pages([17])).
contract_provenance('c113_2021_main_00172','doc_ocs_113_2021',paragraphs([172])).
contract_provenance_page('c113_2021_main_00172','doc_ocs_113_2021',pages([17])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00173','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES.').
clause_of('c113_2021_main_00173','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',173,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES.').
contract_source_location('doc_ocs_113_2021',173,pages([17])).
contract_provenance('c113_2021_main_00173','doc_ocs_113_2021',paragraphs([173])).
contract_provenance_page('c113_2021_main_00173','doc_ocs_113_2021',pages([17])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00174','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada. AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00174','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',174,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada. AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',174,pages([17])).
contract_provenance('c113_2021_main_00174','doc_ocs_113_2021',paragraphs([174])).
contract_provenance_page('c113_2021_main_00174','doc_ocs_113_2021',pages([17])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00175','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Sexta Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo IV (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
clause_of('c113_2021_main_00175','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',175,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Sexta Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo IV (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
contract_source_location('doc_ocs_113_2021',175,pages([18])).
contract_provenance('c113_2021_main_00175','doc_ocs_113_2021',paragraphs([175])).
contract_provenance_page('c113_2021_main_00175','doc_ocs_113_2021',pages([18])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00176','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c113_2021_main_00176','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',176,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_113_2021',176,pages([18])).
contract_provenance('c113_2021_main_00176','doc_ocs_113_2021',paragraphs([176])).
contract_provenance_page('c113_2021_main_00176','doc_ocs_113_2021',pages([18])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00177','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
clause_of('c113_2021_main_00177','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',177,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_113_2021',177,pages([18])).
contract_provenance('c113_2021_main_00177','doc_ocs_113_2021',paragraphs([177])).
contract_provenance_page('c113_2021_main_00177','doc_ocs_113_2021',pages([18])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00178','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c113_2021_main_00178','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',178,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_113_2021',178,pages([18])).
contract_provenance('c113_2021_main_00178','doc_ocs_113_2021',paragraphs([178])).
contract_provenance_page('c113_2021_main_00178','doc_ocs_113_2021',pages([18])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00179','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c113_2021_main_00179','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',179,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_113_2021',179,pages([18])).
contract_provenance('c113_2021_main_00179','doc_ocs_113_2021',paragraphs([179])).
contract_provenance_page('c113_2021_main_00179','doc_ocs_113_2021',pages([18])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00180','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c113_2021_main_00180','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',180,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_113_2021',180,pages([18])).
contract_provenance('c113_2021_main_00180','doc_ocs_113_2021',paragraphs([180])).
contract_provenance_page('c113_2021_main_00180','doc_ocs_113_2021',pages([18])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00181','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c113_2021_main_00181','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',181,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_113_2021',181,pages([18])).
contract_provenance('c113_2021_main_00181','doc_ocs_113_2021',paragraphs([181])).
contract_provenance_page('c113_2021_main_00181','doc_ocs_113_2021',pages([18])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00182','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c113_2021_main_00182','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',182,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_113_2021',182,pages([18])).
contract_provenance('c113_2021_main_00182','doc_ocs_113_2021',paragraphs([182])).
contract_provenance_page('c113_2021_main_00182','doc_ocs_113_2021',pages([18])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00183','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c113_2021_main_00183','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',183,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_113_2021',183,pages([18])).
contract_provenance('c113_2021_main_00183','doc_ocs_113_2021',paragraphs([183])).
contract_provenance_page('c113_2021_main_00183','doc_ocs_113_2021',pages([18])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00184','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c113_2021_main_00184','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',184,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_113_2021',184,pages([18])).
contract_provenance('c113_2021_main_00184','doc_ocs_113_2021',paragraphs([184])).
contract_provenance_page('c113_2021_main_00184','doc_ocs_113_2021',pages([18])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00185','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00185','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',185,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',185,pages([18])).
contract_provenance('c113_2021_main_00185','doc_ocs_113_2021',paragraphs([185])).
contract_provenance_page('c113_2021_main_00185','doc_ocs_113_2021',pages([18])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00186','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
clause_of('c113_2021_main_00186','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',186,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_113_2021',186,pages([19])).
contract_provenance('c113_2021_main_00186','doc_ocs_113_2021',paragraphs([186])).
contract_provenance_page('c113_2021_main_00186','doc_ocs_113_2021',pages([19])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00187','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c113_2021_main_00187','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',187,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_113_2021',187,pages([19])).
contract_provenance('c113_2021_main_00187','doc_ocs_113_2021',paragraphs([187])).
contract_provenance_page('c113_2021_main_00187','doc_ocs_113_2021',pages([19])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00188','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c113_2021_main_00188','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',188,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_113_2021',188,pages([19])).
contract_provenance('c113_2021_main_00188','doc_ocs_113_2021',paragraphs([188])).
contract_provenance_page('c113_2021_main_00188','doc_ocs_113_2021',pages([19])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00189','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c113_2021_main_00189','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',189,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_113_2021',189,pages([19])).
contract_provenance('c113_2021_main_00189','doc_ocs_113_2021',paragraphs([189])).
contract_provenance_page('c113_2021_main_00189','doc_ocs_113_2021',pages([19])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00190','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c113_2021_main_00190','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',190,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_113_2021',190,pages([19])).
contract_provenance('c113_2021_main_00190','doc_ocs_113_2021',paragraphs([190])).
contract_provenance_page('c113_2021_main_00190','doc_ocs_113_2021',pages([19])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00191','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c113_2021_main_00191','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',191,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_113_2021',191,pages([19])).
contract_provenance('c113_2021_main_00191','doc_ocs_113_2021',paragraphs([191])).
contract_provenance_page('c113_2021_main_00191','doc_ocs_113_2021',pages([19])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00192','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c113_2021_main_00192','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',192,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_113_2021',192,pages([19])).
contract_provenance('c113_2021_main_00192','doc_ocs_113_2021',paragraphs([192])).
contract_provenance_page('c113_2021_main_00192','doc_ocs_113_2021',pages([19])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00193','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c113_2021_main_00193','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',193,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_113_2021',193,pages([19])).
contract_provenance('c113_2021_main_00193','doc_ocs_113_2021',paragraphs([193])).
contract_provenance_page('c113_2021_main_00193','doc_ocs_113_2021',pages([19])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00194','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c113_2021_main_00194','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',194,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_113_2021',194,pages([19])).
contract_provenance('c113_2021_main_00194','doc_ocs_113_2021',paragraphs([194])).
contract_provenance_page('c113_2021_main_00194','doc_ocs_113_2021',pages([19])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00195','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c113_2021_main_00195','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',195,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_113_2021',195,pages([19])).
contract_provenance('c113_2021_main_00195','doc_ocs_113_2021',paragraphs([195])).
contract_provenance_page('c113_2021_main_00195','doc_ocs_113_2021',pages([19])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00196','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no').
clause_of('c113_2021_main_00196','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',196,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no').
contract_source_location('doc_ocs_113_2021',196,pages([19])).
contract_provenance('c113_2021_main_00196','doc_ocs_113_2021',paragraphs([196])).
contract_provenance_page('c113_2021_main_00196','doc_ocs_113_2021',pages([19])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00197','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c113_2021_main_00197','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',197,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_113_2021',197,pages([19])).
contract_provenance('c113_2021_main_00197','doc_ocs_113_2021',paragraphs([197])).
contract_provenance_page('c113_2021_main_00197','doc_ocs_113_2021',pages([19])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00198','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00198','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',198,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',198,pages([19])).
contract_provenance('c113_2021_main_00198','doc_ocs_113_2021',paragraphs([198])).
contract_provenance_page('c113_2021_main_00198','doc_ocs_113_2021',pages([19])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00199','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c113_2021_main_00199','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',199,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_113_2021',199,pages([20])).
contract_provenance('c113_2021_main_00199','doc_ocs_113_2021',paragraphs([199])).
contract_provenance_page('c113_2021_main_00199','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00200','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c113_2021_main_00200','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',200,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_113_2021',200,pages([20])).
contract_provenance('c113_2021_main_00200','doc_ocs_113_2021',paragraphs([200])).
contract_provenance_page('c113_2021_main_00200','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00201','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c113_2021_main_00201','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',201,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_113_2021',201,pages([20])).
contract_provenance('c113_2021_main_00201','doc_ocs_113_2021',paragraphs([201])).
contract_provenance_page('c113_2021_main_00201','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00202','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c113_2021_main_00202','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',202,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_113_2021',202,pages([20])).
contract_provenance('c113_2021_main_00202','doc_ocs_113_2021',paragraphs([202])).
contract_provenance_page('c113_2021_main_00202','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00203','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c113_2021_main_00203','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',203,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_113_2021',203,pages([20])).
contract_provenance('c113_2021_main_00203','doc_ocs_113_2021',paragraphs([203])).
contract_provenance_page('c113_2021_main_00203','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00204','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c113_2021_main_00204','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',204,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_113_2021',204,pages([20])).
contract_provenance('c113_2021_main_00204','doc_ocs_113_2021',paragraphs([204])).
contract_provenance_page('c113_2021_main_00204','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00205','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. quando for decretada a falência do CONTRATADO;').
clause_of('c113_2021_main_00205','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',205,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_113_2021',205,pages([20])).
contract_provenance('c113_2021_main_00205','doc_ocs_113_2021',paragraphs([205])).
contract_provenance_page('c113_2021_main_00205','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00206','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c113_2021_main_00206','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',206,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_113_2021',206,pages([20])).
contract_provenance('c113_2021_main_00206','doc_ocs_113_2021',paragraphs([206])).
contract_provenance_page('c113_2021_main_00206','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00207','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c113_2021_main_00207','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',207,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_113_2021',207,pages([20])).
contract_provenance('c113_2021_main_00207','doc_ocs_113_2021',paragraphs([207])).
contract_provenance_page('c113_2021_main_00207','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00208','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c113_2021_main_00208','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',208,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_113_2021',208,pages([20])).
contract_provenance('c113_2021_main_00208','doc_ocs_113_2021',paragraphs([208])).
contract_provenance_page('c113_2021_main_00208','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00209','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c113_2021_main_00209','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',209,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_113_2021',209,pages([20])).
contract_provenance('c113_2021_main_00209','doc_ocs_113_2021',paragraphs([209])).
contract_provenance_page('c113_2021_main_00209','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00210','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c113_2021_main_00210','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',210,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_113_2021',210,pages([20])).
contract_provenance('c113_2021_main_00210','doc_ocs_113_2021',paragraphs([210])).
contract_provenance_page('c113_2021_main_00210','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00211','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. em razão da dissolução do CONTRATADO;').
clause_of('c113_2021_main_00211','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',211,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_113_2021',211,pages([20])).
contract_provenance('c113_2021_main_00211','doc_ocs_113_2021',paragraphs([211])).
contract_provenance_page('c113_2021_main_00211','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00212','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e').
clause_of('c113_2021_main_00212','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',212,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e').
contract_source_location('doc_ocs_113_2021',212,pages([20])).
contract_provenance('c113_2021_main_00212','doc_ocs_113_2021',paragraphs([212])).
contract_provenance_page('c113_2021_main_00212','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00213','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c113_2021_main_00213','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',213,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_113_2021',213,pages([20])).
contract_provenance('c113_2021_main_00213','doc_ocs_113_2021',paragraphs([213])).
contract_provenance_page('c113_2021_main_00213','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00214','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00214','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',214,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',214,pages([20])).
contract_provenance('c113_2021_main_00214','doc_ocs_113_2021',paragraphs([214])).
contract_provenance_page('c113_2021_main_00214','doc_ocs_113_2021',pages([20])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00215','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c113_2021_main_00215','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',215,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_113_2021',215,pages([21])).
contract_provenance('c113_2021_main_00215','doc_ocs_113_2021',paragraphs([215])).
contract_provenance_page('c113_2021_main_00215','doc_ocs_113_2021',pages([21])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00216','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c113_2021_main_00216','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',216,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_113_2021',216,pages([21])).
contract_provenance('c113_2021_main_00216','doc_ocs_113_2021',paragraphs([216])).
contract_provenance_page('c113_2021_main_00216','doc_ocs_113_2021',pages([21])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00217','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 024/2021 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
clause_of('c113_2021_main_00217','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',217,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 024/2021 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
contract_source_location('doc_ocs_113_2021',217,pages([21])).
contract_provenance('c113_2021_main_00217','doc_ocs_113_2021',paragraphs([217])).
contract_provenance_page('c113_2021_main_00217','doc_ocs_113_2021',pages([21])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00218','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c113_2021_main_00218','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',218,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_113_2021',218,pages([21])).
contract_provenance('c113_2021_main_00218','doc_ocs_113_2021',paragraphs([218])).
contract_provenance_page('c113_2021_main_00218','doc_ocs_113_2021',pages([21])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00219','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c113_2021_main_00219','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',219,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_113_2021',219,pages([21])).
contract_provenance('c113_2021_main_00219','doc_ocs_113_2021',paragraphs([219])).
contract_provenance_page('c113_2021_main_00219','doc_ocs_113_2021',pages([21])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00220','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','E por estarem justos e contratados, firmam o presente para um só efeito. A assinatura dos representantes do BNDES e dos representantes do CONTRATADO se dará de forma digital.').
clause_of('c113_2021_main_00220','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',220,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','E por estarem justos e contratados, firmam o presente para um só efeito. A assinatura dos representantes do BNDES e dos representantes do CONTRATADO se dará de forma digital.').
contract_source_location('doc_ocs_113_2021',220,pages([21])).
contract_provenance('c113_2021_main_00220','doc_ocs_113_2021',paragraphs([220])).
contract_provenance_page('c113_2021_main_00220','doc_ocs_113_2021',pages([21])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00221','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste Contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, apenas para a verificação de sua redação, por autorização do representante legal que o assina.').
clause_of('c113_2021_main_00221','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',221,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste Contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, apenas para a verificação de sua redação, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_113_2021',221,pages([21])).
contract_provenance('c113_2021_main_00221','doc_ocs_113_2021',paragraphs([221])).
contract_provenance_page('c113_2021_main_00221','doc_ocs_113_2021',pages([21])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00222','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES.').
clause_of('c113_2021_main_00222','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',222,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES.').
contract_source_location('doc_ocs_113_2021',222,pages([21])).
contract_provenance('c113_2021_main_00222','doc_ocs_113_2021',paragraphs([222])).
contract_provenance_page('c113_2021_main_00222','doc_ocs_113_2021',pages([21])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00223','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00223','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',223,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',223,pages([21])).
contract_provenance('c113_2021_main_00223','doc_ocs_113_2021',paragraphs([223])).
contract_provenance_page('c113_2021_main_00223','doc_ocs_113_2021',pages([21])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00224','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','FOLHA DE ASSINATURA DO CONTRATO OCS 113/2021').
clause_of('c113_2021_main_00224','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',224,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','FOLHA DE ASSINATURA DO CONTRATO OCS 113/2021').
contract_source_location('doc_ocs_113_2021',224,pages([22])).
contract_provenance('c113_2021_main_00224','doc_ocs_113_2021',paragraphs([224])).
contract_provenance_page('c113_2021_main_00224','doc_ocs_113_2021',pages([22])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00225','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','FERNANDO Assinado de forma digital HERILMAR Assinado de forma digital por PASSERI por FERNANDO PASSERI HERILMAR POMPERMAYER LAVRADO:00486757765 POMPERMAYER FREIRE:00181257785 LAVRADO:004867 Dados: 2021.07.26 FREIRE:00181257785 Dados: 2021.07.26 10:00:25 -03''00'' 57765 11:13:11 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c113_2021_main_00225','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',225,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','FERNANDO Assinado de forma digital HERILMAR Assinado de forma digital por PASSERI por FERNANDO PASSERI HERILMAR POMPERMAYER LAVRADO:00486757765 POMPERMAYER FREIRE:00181257785 LAVRADO:004867 Dados: 2021.07.26 FREIRE:00181257785 Dados: 2021.07.26 10:00:25 -03''00'' 57765 11:13:11 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_113_2021',225,pages([22])).
contract_provenance('c113_2021_main_00225','doc_ocs_113_2021',paragraphs([225])).
contract_provenance_page('c113_2021_main_00225','doc_ocs_113_2021',pages([22])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00226','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Assinado de forma digital Assinado de forma MARIANA por MARIANA BERNARDES digital por BERNARDES FERREIRA DE JEANKARLO FERREIRA DE SOUZA:10836400623 RODRIGUES DA SOUZA:10836400623 Dados: 2021.07.21 15:48:26 -03''00'' CUNHA:04739992698 _____________________________________________________________________ ALGAR SOLUÇÕES EM TIC S/A').
clause_of('c113_2021_main_00226','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',226,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Assinado de forma digital Assinado de forma MARIANA por MARIANA BERNARDES digital por BERNARDES FERREIRA DE JEANKARLO FERREIRA DE SOUZA:10836400623 RODRIGUES DA SOUZA:10836400623 Dados: 2021.07.21 15:48:26 -03''00'' CUNHA:04739992698 _____________________________________________________________________ ALGAR SOLUÇÕES EM TIC S/A').
contract_source_location('doc_ocs_113_2021',226,pages([22])).
contract_provenance('c113_2021_main_00226','doc_ocs_113_2021',paragraphs([226])).
contract_provenance_page('c113_2021_main_00226','doc_ocs_113_2021',pages([22])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00227','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas: Assinado de forma digital por FLAVIA DUARTE Assinado de forma digital por EMMANUEL COUTO EMMANUEL COUTO CUPELLO:8916468779 FLAVIA DUARTE CUPELLO:89164687791 SILVA:01320487440 SILVA:01320487440 Dados: 2021.07.26 13:30:49 -03''00'' _________________________________ 1 Dados: 2021.07.26 15:17:07 -03''00'' _________________________________').
clause_of('c113_2021_main_00227','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',227,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas: Assinado de forma digital por FLAVIA DUARTE Assinado de forma digital por EMMANUEL COUTO EMMANUEL COUTO CUPELLO:8916468779 FLAVIA DUARTE CUPELLO:89164687791 SILVA:01320487440 SILVA:01320487440 Dados: 2021.07.26 13:30:49 -03''00'' _________________________________ 1 Dados: 2021.07.26 15:17:07 -03''00'' _________________________________').
contract_source_location('doc_ocs_113_2021',227,pages([22])).
contract_provenance('c113_2021_main_00227','doc_ocs_113_2021',paragraphs([227])).
contract_provenance_page('c113_2021_main_00227','doc_ocs_113_2021',pages([22])).
contract_clause('contrato_ocs_113_2021','c113_2021_main_00228','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','AJ1/JULIC/GLIC3').
clause_of('c113_2021_main_00228','contrato_ocs_113_2021').
contract_source_unit('doc_ocs_113_2021',228,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_113_2021',228,pages([22])).
contract_provenance('c113_2021_main_00228','doc_ocs_113_2021',paragraphs([228])).
contract_provenance_page('c113_2021_main_00228','doc_ocs_113_2021',pages([22])).
contract_clause('contrato_ocs_113_2021','c113_2021_et_00001','Preambulo','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c113_2021_et_00001','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',1,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_113_2021',1,'pagina_23').
et_source_location('et_ocs_113_2021',1,pages([23])).
et_specification('et_ocs_113_2021',1,'dedicated_bloomberg_access_network','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c113_2021_et_00001','et_ocs_113_2021',paragraphs([1])).
et_provenance_page('c113_2021_et_00001','et_ocs_113_2021',pages([23])).
et_clause_scope('c113_2021_et_00001','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00002','ET 1','1. OBJETO').
clause_of('c113_2021_et_00002','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',2,'1. OBJETO').
et_source_item('et_ocs_113_2021',2,'1').
et_source_location('et_ocs_113_2021',2,pages([23])).
et_specification('et_ocs_113_2021',2,'dedicated_bloomberg_access_network','documented_item','1. OBJETO').
et_provenance('c113_2021_et_00002','et_ocs_113_2021',paragraphs([2])).
et_provenance_page('c113_2021_et_00002','et_ocs_113_2021',pages([23])).
et_clause_scope('c113_2021_et_00002','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00003','ET 1.1','1.1. Contratação de serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo a implantação e o remanejamento dos canais de comunicação de dados, nos termos destas especificações técnicas. Esse conjunto de serviços, doravante denominado ACESSO BLOOMBERG, será contratado pelo prazo de vigência de 60 (sessenta) meses consecutivos.').
clause_of('c113_2021_et_00003','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',3,'1.1. Contratação de serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo a implantação e o remanejamento dos canais de comunicação de dados, nos termos destas especificações técnicas. Esse conjunto de serviços, doravante denominado ACESSO BLOOMBERG, será contratado pelo prazo de vigência de 60 (sessenta) meses consecutivos.').
et_source_item('et_ocs_113_2021',3,'1.1').
et_source_location('et_ocs_113_2021',3,pages([23])).
et_specification('et_ocs_113_2021',3,'dedicated_bloomberg_access_network','documented_item','1.1. Contratação de serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo a implantação e o remanejamento dos canais de comunicação de dados, nos termos destas especificações técnicas. Esse conjunto de serviços, doravante denominado ACESSO BLOOMBERG, será contratado pelo prazo de vigência de 60 (sessenta) meses consecutivos.').
et_provenance('c113_2021_et_00003','et_ocs_113_2021',paragraphs([3])).
et_provenance_page('c113_2021_et_00003','et_ocs_113_2021',pages([23])).
et_clause_scope('c113_2021_et_00003','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00004','ET 1.2','1.2. O objeto será contratado em 2 (dois) itens, correspondendo cada item a 1 (um) ACESSO BLOOMBERG distinto, com vistas a permitir que haja redundância e independência das redes a serem contratadas:').
clause_of('c113_2021_et_00004','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',4,'1.2. O objeto será contratado em 2 (dois) itens, correspondendo cada item a 1 (um) ACESSO BLOOMBERG distinto, com vistas a permitir que haja redundância e independência das redes a serem contratadas:').
et_source_item('et_ocs_113_2021',4,'1.2').
et_source_location('et_ocs_113_2021',4,pages([23])).
et_specification('et_ocs_113_2021',4,'dedicated_bloomberg_access_network','documented_item','1.2. O objeto será contratado em 2 (dois) itens, correspondendo cada item a 1 (um) ACESSO BLOOMBERG distinto, com vistas a permitir que haja redundância e independência das redes a serem contratadas:').
et_provenance('c113_2021_et_00004','et_ocs_113_2021',paragraphs([4])).
et_provenance_page('c113_2021_et_00004','et_ocs_113_2021',pages([23])).
et_clause_scope('c113_2021_et_00004','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00005','ET 1.2.1','1.2.1. ITEM 1 - ACESSO BLOOMBERG através de 1 (um) Circuito MetroEthernet Layer2 de 20 Mbps, entre a rede do BNDES em seu Data Center Principal e a rede da Agência de Notícias Bloomberg;').
clause_of('c113_2021_et_00005','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',5,'1.2.1. ITEM 1 - ACESSO BLOOMBERG através de 1 (um) Circuito MetroEthernet Layer2 de 20 Mbps, entre a rede do BNDES em seu Data Center Principal e a rede da Agência de Notícias Bloomberg;').
et_source_item('et_ocs_113_2021',5,'1.2.1').
et_source_location('et_ocs_113_2021',5,pages([23])).
et_specification('et_ocs_113_2021',5,'dedicated_bloomberg_access_network','documented_item','1.2.1. ITEM 1 - ACESSO BLOOMBERG através de 1 (um) Circuito MetroEthernet Layer2 de 20 Mbps, entre a rede do BNDES em seu Data Center Principal e a rede da Agência de Notícias Bloomberg;').
et_provenance('c113_2021_et_00005','et_ocs_113_2021',paragraphs([5])).
et_provenance_page('c113_2021_et_00005','et_ocs_113_2021',pages([23])).
et_clause_scope('c113_2021_et_00005','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00006','ET 1.2.2','1.2.2. ITEM 2 - ACESSO BLOOMBERG através de 1 (um) Circuito MetroEthernet Layer2 de 20 Mbps, entre a rede do BNDES em seu Data Center de Contingência e a rede da Agência de Notícias Bloomberg.').
clause_of('c113_2021_et_00006','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',6,'1.2.2. ITEM 2 - ACESSO BLOOMBERG através de 1 (um) Circuito MetroEthernet Layer2 de 20 Mbps, entre a rede do BNDES em seu Data Center de Contingência e a rede da Agência de Notícias Bloomberg.').
et_source_item('et_ocs_113_2021',6,'1.2.2').
et_source_location('et_ocs_113_2021',6,pages([23])).
et_specification('et_ocs_113_2021',6,'dedicated_bloomberg_access_network','documented_item','1.2.2. ITEM 2 - ACESSO BLOOMBERG através de 1 (um) Circuito MetroEthernet Layer2 de 20 Mbps, entre a rede do BNDES em seu Data Center de Contingência e a rede da Agência de Notícias Bloomberg.').
et_provenance('c113_2021_et_00006','et_ocs_113_2021',paragraphs([6])).
et_provenance_page('c113_2021_et_00006','et_ocs_113_2021',pages([23])).
et_clause_scope('c113_2021_et_00006','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00007','ET 1.3','1.3. O ITEM 1 e o ITEM 2 deverão ser arrematados por LICITANTES distintas, com estrutura física independente, sendo vedado o compartilhamento de serviços ou de infraestrutura em qualquer nível até o endereço da interface de entrega na ponta Bloomberg especificada nos subitens 4.3.1.1 e 4.3.1.2, para que a redundância estabelecida pelo subitem 1.2, possa ser garantida por intermédio da utilização de redes de dados de LICITANTES com infraestruturas diferentes para esta comunicação de dados.').
clause_of('c113_2021_et_00007','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',7,'1.3. O ITEM 1 e o ITEM 2 deverão ser arrematados por LICITANTES distintas, com estrutura física independente, sendo vedado o compartilhamento de serviços ou de infraestrutura em qualquer nível até o endereço da interface de entrega na ponta Bloomberg especificada nos subitens 4.3.1.1 e 4.3.1.2, para que a redundância estabelecida pelo subitem 1.2, possa ser garantida por intermédio da utilização de redes de dados de LICITANTES com infraestruturas diferentes para esta comunicação de dados.').
et_source_item('et_ocs_113_2021',7,'1.3').
et_source_location('et_ocs_113_2021',7,pages([23])).
et_specification('et_ocs_113_2021',7,'dedicated_bloomberg_access_network','documented_item','1.3. O ITEM 1 e o ITEM 2 deverão ser arrematados por LICITANTES distintas, com estrutura física independente, sendo vedado o compartilhamento de serviços ou de infraestrutura em qualquer nível até o endereço da interface de entrega na ponta Bloomberg especificada nos subitens 4.3.1.1 e 4.3.1.2, para que a redundância estabelecida pelo subitem 1.2, possa ser garantida por intermédio da utilização de redes de dados de LICITANTES com infraestruturas diferentes para esta comunicação de dados.').
et_provenance('c113_2021_et_00007','et_ocs_113_2021',paragraphs([7])).
et_provenance_page('c113_2021_et_00007','et_ocs_113_2021',pages([23])).
et_clause_scope('c113_2021_et_00007','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00008','ET 1.3.1','1.3.1. O disposto no subitem 1.3, entretanto, não veda a possibilidade de as LICITANTES ofertarem proposta para ambos os itens.').
clause_of('c113_2021_et_00008','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',8,'1.3.1. O disposto no subitem 1.3, entretanto, não veda a possibilidade de as LICITANTES ofertarem proposta para ambos os itens.').
et_source_item('et_ocs_113_2021',8,'1.3.1').
et_source_location('et_ocs_113_2021',8,pages([23])).
et_specification('et_ocs_113_2021',8,'dedicated_bloomberg_access_network','documented_item','1.3.1. O disposto no subitem 1.3, entretanto, não veda a possibilidade de as LICITANTES ofertarem proposta para ambos os itens.').
et_provenance('c113_2021_et_00008','et_ocs_113_2021',paragraphs([8])).
et_provenance_page('c113_2021_et_00008','et_ocs_113_2021',pages([23])).
et_clause_scope('c113_2021_et_00008','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00009','ET 1.4','1.4. Considerando a necessidade de redundância e a busca da condição mais vantajosa para a Administração Pública, somente será aceito o conjunto de propostas que componham o menor custo total de contratação, considerando-se a soma dos custos de ambos os itens 1 e').
clause_of('c113_2021_et_00009','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',9,'1.4. Considerando a necessidade de redundância e a busca da condição mais vantajosa para a Administração Pública, somente será aceito o conjunto de propostas que componham o menor custo total de contratação, considerando-se a soma dos custos de ambos os itens 1 e').
et_source_item('et_ocs_113_2021',9,'1.4').
et_source_location('et_ocs_113_2021',9,pages([23])).
et_specification('et_ocs_113_2021',9,'dedicated_bloomberg_access_network','documented_item','1.4. Considerando a necessidade de redundância e a busca da condição mais vantajosa para a Administração Pública, somente será aceito o conjunto de propostas que componham o menor custo total de contratação, considerando-se a soma dos custos de ambos os itens 1 e').
et_provenance('c113_2021_et_00009','et_ocs_113_2021',paragraphs([9])).
et_provenance_page('c113_2021_et_00009','et_ocs_113_2021',pages([23])).
et_clause_scope('c113_2021_et_00009','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00010','ET 2','2. Assim, caso um mesmo LICITANTE oferte as menores propostas para os dois itens 1 e 2, será automaticamente desclassificada a proposta que resulte no maior valor da soma dos custos de ambos os itens 1 e 2, considerando-se os preços do segundo colocado a ser convocado.').
clause_of('c113_2021_et_00010','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',10,'2. Assim, caso um mesmo LICITANTE oferte as menores propostas para os dois itens 1 e 2, será automaticamente desclassificada a proposta que resulte no maior valor da soma dos custos de ambos os itens 1 e 2, considerando-se os preços do segundo colocado a ser convocado.').
et_source_item('et_ocs_113_2021',10,'2').
et_source_location('et_ocs_113_2021',10,pages([23])).
et_specification('et_ocs_113_2021',10,'dedicated_bloomberg_access_network','documented_item','2. Assim, caso um mesmo LICITANTE oferte as menores propostas para os dois itens 1 e 2, será automaticamente desclassificada a proposta que resulte no maior valor da soma dos custos de ambos os itens 1 e 2, considerando-se os preços do segundo colocado a ser convocado.').
et_provenance('c113_2021_et_00010','et_ocs_113_2021',paragraphs([10])).
et_provenance_page('c113_2021_et_00010','et_ocs_113_2021',pages([23])).
et_clause_scope('c113_2021_et_00010','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00011','ET 1.4.1','1.4.1. Para que não haja dúvidas quanto ao critério de julgamento constante do subitem 1.4, segue exemplo ilustrativo de como o mesmo seria utilizado em uma dada situação fictícia: Item 1º. Colocado e preço 2º. Colocado e preço').
clause_of('c113_2021_et_00011','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',11,'1.4.1. Para que não haja dúvidas quanto ao critério de julgamento constante do subitem 1.4, segue exemplo ilustrativo de como o mesmo seria utilizado em uma dada situação fictícia: Item 1º. Colocado e preço 2º. Colocado e preço').
et_source_item('et_ocs_113_2021',11,'1.4.1').
et_source_location('et_ocs_113_2021',11,pages([23])).
et_specification('et_ocs_113_2021',11,'dedicated_bloomberg_access_network','documented_item','1.4.1. Para que não haja dúvidas quanto ao critério de julgamento constante do subitem 1.4, segue exemplo ilustrativo de como o mesmo seria utilizado em uma dada situação fictícia: Item 1º. Colocado e preço 2º. Colocado e preço').
et_provenance('c113_2021_et_00011','et_ocs_113_2021',paragraphs([11])).
et_provenance_page('c113_2021_et_00011','et_ocs_113_2021',pages([23])).
et_clause_scope('c113_2021_et_00011','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00012','ET 1.4.1','1 Licitante X R$7,00 Licitante Y R$9,00').
clause_of('c113_2021_et_00012','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',12,'1 Licitante X R$7,00 Licitante Y R$9,00').
et_source_item('et_ocs_113_2021',12,'pagina_24').
et_source_location('et_ocs_113_2021',12,pages([24])).
et_specification('et_ocs_113_2021',12,'dedicated_bloomberg_access_network','documented_item','1 Licitante X R$7,00 Licitante Y R$9,00').
et_provenance('c113_2021_et_00012','et_ocs_113_2021',paragraphs([12])).
et_provenance_page('c113_2021_et_00012','et_ocs_113_2021',pages([24])).
et_clause_scope('c113_2021_et_00012','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00013','ET 1.4.1','2 Licitante X R$5,00 Licitante Z R$6,00').
clause_of('c113_2021_et_00013','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',13,'2 Licitante X R$5,00 Licitante Z R$6,00').
et_source_item('et_ocs_113_2021',13,'pagina_24').
et_source_location('et_ocs_113_2021',13,pages([24])).
et_specification('et_ocs_113_2021',13,'dedicated_bloomberg_access_network','documented_item','2 Licitante X R$5,00 Licitante Z R$6,00').
et_provenance('c113_2021_et_00013','et_ocs_113_2021',paragraphs([13])).
et_provenance_page('c113_2021_et_00013','et_ocs_113_2021',pages([24])).
et_clause_scope('c113_2021_et_00013','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00014','ET 1.4.2','1.4.2. No exemplo fictício acima, no caso dos itens 1 e 2, o mesmo licitante (Licitante “X”) apresentou a melhor proposta para ambos os itens. De forma a obter a condição mais vantajosa para a Administração Pública, a proposta B da Licitante “X” seria desclassificada, já que, considerando-se os preços do segundo colocado a ser convocado neste item (Licitante “Z”), obter-se-ia o menor custo total para contratação, levando-se em conta a soma dos custos de ambos os itens 1 e 2 o que é o objetivo do BNDES.').
clause_of('c113_2021_et_00014','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',14,'1.4.2. No exemplo fictício acima, no caso dos itens 1 e 2, o mesmo licitante (Licitante “X”) apresentou a melhor proposta para ambos os itens. De forma a obter a condição mais vantajosa para a Administração Pública, a proposta B da Licitante “X” seria desclassificada, já que, considerando-se os preços do segundo colocado a ser convocado neste item (Licitante “Z”), obter-se-ia o menor custo total para contratação, levando-se em conta a soma dos custos de ambos os itens 1 e 2 o que é o objetivo do BNDES.').
et_source_item('et_ocs_113_2021',14,'1.4.2').
et_source_location('et_ocs_113_2021',14,pages([24])).
et_specification('et_ocs_113_2021',14,'dedicated_bloomberg_access_network','documented_item','1.4.2. No exemplo fictício acima, no caso dos itens 1 e 2, o mesmo licitante (Licitante “X”) apresentou a melhor proposta para ambos os itens. De forma a obter a condição mais vantajosa para a Administração Pública, a proposta B da Licitante “X” seria desclassificada, já que, considerando-se os preços do segundo colocado a ser convocado neste item (Licitante “Z”), obter-se-ia o menor custo total para contratação, levando-se em conta a soma dos custos de ambos os itens 1 e 2 o que é o objetivo do BNDES.').
et_provenance('c113_2021_et_00014','et_ocs_113_2021',paragraphs([14])).
et_provenance_page('c113_2021_et_00014','et_ocs_113_2021',pages([24])).
et_clause_scope('c113_2021_et_00014','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00015','ET 1.5','1.5. Todos os serviços deverão ser prestados de forma contínua, com exceção do serviço de implantação e do serviço de remanejamento do canal de comunicações.').
clause_of('c113_2021_et_00015','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',15,'1.5. Todos os serviços deverão ser prestados de forma contínua, com exceção do serviço de implantação e do serviço de remanejamento do canal de comunicações.').
et_source_item('et_ocs_113_2021',15,'1.5').
et_source_location('et_ocs_113_2021',15,pages([24])).
et_specification('et_ocs_113_2021',15,'dedicated_bloomberg_access_network','documented_item','1.5. Todos os serviços deverão ser prestados de forma contínua, com exceção do serviço de implantação e do serviço de remanejamento do canal de comunicações.').
et_provenance('c113_2021_et_00015','et_ocs_113_2021',paragraphs([15])).
et_provenance_page('c113_2021_et_00015','et_ocs_113_2021',pages([24])).
et_clause_scope('c113_2021_et_00015','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00016','ET 1.5.1','1.5.1. O serviço de remanejamento do canal de comunicações será demandado conforme as condições estabelecidas no subitem 4.7.').
clause_of('c113_2021_et_00016','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',16,'1.5.1. O serviço de remanejamento do canal de comunicações será demandado conforme as condições estabelecidas no subitem 4.7.').
et_source_item('et_ocs_113_2021',16,'1.5.1').
et_source_location('et_ocs_113_2021',16,pages([24])).
et_specification('et_ocs_113_2021',16,'dedicated_bloomberg_access_network','documented_item','1.5.1. O serviço de remanejamento do canal de comunicações será demandado conforme as condições estabelecidas no subitem 4.7.').
et_provenance('c113_2021_et_00016','et_ocs_113_2021',paragraphs([16])).
et_provenance_page('c113_2021_et_00016','et_ocs_113_2021',pages([24])).
et_clause_scope('c113_2021_et_00016','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00017','ET 1.6','1.6. Será permitida a subcontratação do fornecimento do meio de transmissão entre o backbone de cada CONTRATADA e a respectiva unidade do BNDES (“last mile”) – Última Milha. No caso de opção pela subcontratação, as CONTRATADAS não poderão indicar a mesma empresa para prestar os serviços subcontratados. Desta forma, os serviços de subcontratação também deverão respeitar o disposto no item 1.3 deste TERMO DE REFERENCIA.').
clause_of('c113_2021_et_00017','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',17,'1.6. Será permitida a subcontratação do fornecimento do meio de transmissão entre o backbone de cada CONTRATADA e a respectiva unidade do BNDES (“last mile”) – Última Milha. No caso de opção pela subcontratação, as CONTRATADAS não poderão indicar a mesma empresa para prestar os serviços subcontratados. Desta forma, os serviços de subcontratação também deverão respeitar o disposto no item 1.3 deste TERMO DE REFERENCIA.').
et_source_item('et_ocs_113_2021',17,'1.6').
et_source_location('et_ocs_113_2021',17,pages([24])).
et_specification('et_ocs_113_2021',17,'dedicated_bloomberg_access_network','documented_item','1.6. Será permitida a subcontratação do fornecimento do meio de transmissão entre o backbone de cada CONTRATADA e a respectiva unidade do BNDES (“last mile”) – Última Milha. No caso de opção pela subcontratação, as CONTRATADAS não poderão indicar a mesma empresa para prestar os serviços subcontratados. Desta forma, os serviços de subcontratação também deverão respeitar o disposto no item 1.3 deste TERMO DE REFERENCIA.').
et_provenance('c113_2021_et_00017','et_ocs_113_2021',paragraphs([17])).
et_provenance_page('c113_2021_et_00017','et_ocs_113_2021',pages([24])).
et_clause_scope('c113_2021_et_00017','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00018','ET 2','2. DESCRIÇÃO').
clause_of('c113_2021_et_00018','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',18,'2. DESCRIÇÃO').
et_source_item('et_ocs_113_2021',18,'2').
et_source_location('et_ocs_113_2021',18,pages([24])).
et_specification('et_ocs_113_2021',18,'dedicated_bloomberg_access_network','documented_item','2. DESCRIÇÃO').
et_provenance('c113_2021_et_00018','et_ocs_113_2021',paragraphs([18])).
et_provenance_page('c113_2021_et_00018','et_ocs_113_2021',pages([24])).
et_clause_scope('c113_2021_et_00018','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00019','ET 2.1','2.1. Neste anexo estão incluídas todas as especificações e informações adicionais referentes à licitação da prestação de serviço de comunicação de dados, entre a rede do BNDES, nas localidades definidas, e a rede da Agência de Notícias Bloomberg, definido como objeto destas Especificações Técnicas.').
clause_of('c113_2021_et_00019','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',19,'2.1. Neste anexo estão incluídas todas as especificações e informações adicionais referentes à licitação da prestação de serviço de comunicação de dados, entre a rede do BNDES, nas localidades definidas, e a rede da Agência de Notícias Bloomberg, definido como objeto destas Especificações Técnicas.').
et_source_item('et_ocs_113_2021',19,'2.1').
et_source_location('et_ocs_113_2021',19,pages([24])).
et_specification('et_ocs_113_2021',19,'dedicated_bloomberg_access_network','documented_item','2.1. Neste anexo estão incluídas todas as especificações e informações adicionais referentes à licitação da prestação de serviço de comunicação de dados, entre a rede do BNDES, nas localidades definidas, e a rede da Agência de Notícias Bloomberg, definido como objeto destas Especificações Técnicas.').
et_provenance('c113_2021_et_00019','et_ocs_113_2021',paragraphs([19])).
et_provenance_page('c113_2021_et_00019','et_ocs_113_2021',pages([24])).
et_clause_scope('c113_2021_et_00019','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00020','ET 2.2','2.2. O edifício de serviços do BNDES no Rio de Janeiro (EDSERJ), onde fica localizado o Data Center Principal, e o edifício de contingência no Rio de Janeiro, onde fica localizado o Data Center de Contingência, serão doravante denominados como Unidades Funcionais (individualmente ou em conjunto).').
clause_of('c113_2021_et_00020','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',20,'2.2. O edifício de serviços do BNDES no Rio de Janeiro (EDSERJ), onde fica localizado o Data Center Principal, e o edifício de contingência no Rio de Janeiro, onde fica localizado o Data Center de Contingência, serão doravante denominados como Unidades Funcionais (individualmente ou em conjunto).').
et_source_item('et_ocs_113_2021',20,'2.2').
et_source_location('et_ocs_113_2021',20,pages([24])).
et_specification('et_ocs_113_2021',20,'dedicated_bloomberg_access_network','documented_item','2.2. O edifício de serviços do BNDES no Rio de Janeiro (EDSERJ), onde fica localizado o Data Center Principal, e o edifício de contingência no Rio de Janeiro, onde fica localizado o Data Center de Contingência, serão doravante denominados como Unidades Funcionais (individualmente ou em conjunto).').
et_provenance('c113_2021_et_00020','et_ocs_113_2021',paragraphs([20])).
et_provenance_page('c113_2021_et_00020','et_ocs_113_2021',pages([24])).
et_clause_scope('c113_2021_et_00020','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00021','ET 2.3','2.3. Qualquer mudança de endereço do edifício de contingência no Rio de Janeiro será notificada à CONTRATADA com antecedência mínima de, pelo menos, 30 (trinta) dias.').
clause_of('c113_2021_et_00021','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',21,'2.3. Qualquer mudança de endereço do edifício de contingência no Rio de Janeiro será notificada à CONTRATADA com antecedência mínima de, pelo menos, 30 (trinta) dias.').
et_source_item('et_ocs_113_2021',21,'2.3').
et_source_location('et_ocs_113_2021',21,pages([24])).
et_specification('et_ocs_113_2021',21,'dedicated_bloomberg_access_network','documented_item','2.3. Qualquer mudança de endereço do edifício de contingência no Rio de Janeiro será notificada à CONTRATADA com antecedência mínima de, pelo menos, 30 (trinta) dias.').
et_provenance('c113_2021_et_00021','et_ocs_113_2021',paragraphs([21])).
et_provenance_page('c113_2021_et_00021','et_ocs_113_2021',pages([24])).
et_clause_scope('c113_2021_et_00021','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00022','ET 2.4','2.4. Cada rede de acesso que fará parte do ITEM 1 (instalação na Localidade A, conforme item 3) ou do ITEM 2 (instalação na Localidade B, conforme item 3) é uma rede de acesso à Agência de Notícias Bloomberg, doravante denominada REDE BLOOMBERG, a qual permite a comunicação do BNDES com a Agência de Notícias Bloomberg e aos serviços que esta disponibiliza ao BNDES.').
clause_of('c113_2021_et_00022','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',22,'2.4. Cada rede de acesso que fará parte do ITEM 1 (instalação na Localidade A, conforme item 3) ou do ITEM 2 (instalação na Localidade B, conforme item 3) é uma rede de acesso à Agência de Notícias Bloomberg, doravante denominada REDE BLOOMBERG, a qual permite a comunicação do BNDES com a Agência de Notícias Bloomberg e aos serviços que esta disponibiliza ao BNDES.').
et_source_item('et_ocs_113_2021',22,'2.4').
et_source_location('et_ocs_113_2021',22,pages([24])).
et_specification('et_ocs_113_2021',22,'dedicated_bloomberg_access_network','documented_item','2.4. Cada rede de acesso que fará parte do ITEM 1 (instalação na Localidade A, conforme item 3) ou do ITEM 2 (instalação na Localidade B, conforme item 3) é uma rede de acesso à Agência de Notícias Bloomberg, doravante denominada REDE BLOOMBERG, a qual permite a comunicação do BNDES com a Agência de Notícias Bloomberg e aos serviços que esta disponibiliza ao BNDES.').
et_provenance('c113_2021_et_00022','et_ocs_113_2021',paragraphs([22])).
et_provenance_page('c113_2021_et_00022','et_ocs_113_2021',pages([24])).
et_clause_scope('c113_2021_et_00022','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00023','ET 2.5','2.5. GLOSSÁRIO').
clause_of('c113_2021_et_00023','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',23,'2.5. GLOSSÁRIO').
et_source_item('et_ocs_113_2021',23,'2.5').
et_source_location('et_ocs_113_2021',23,pages([25])).
et_specification('et_ocs_113_2021',23,'dedicated_bloomberg_access_network','documented_item','2.5. GLOSSÁRIO').
et_provenance('c113_2021_et_00023','et_ocs_113_2021',paragraphs([23])).
et_provenance_page('c113_2021_et_00023','et_ocs_113_2021',pages([25])).
et_clause_scope('c113_2021_et_00023','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00024','ET 2.5.1','2.5.1. Backbone: rede de dados do provedor de acesso, formada pela interligação de dois ou mais nós principais desta rede, sendo constituída pelos roteadores de borda e pelos roteadores de núcleo do provedor de acesso.').
clause_of('c113_2021_et_00024','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',24,'2.5.1. Backbone: rede de dados do provedor de acesso, formada pela interligação de dois ou mais nós principais desta rede, sendo constituída pelos roteadores de borda e pelos roteadores de núcleo do provedor de acesso.').
et_source_item('et_ocs_113_2021',24,'2.5.1').
et_source_location('et_ocs_113_2021',24,pages([25])).
et_specification('et_ocs_113_2021',24,'dedicated_bloomberg_access_network','documented_item','2.5.1. Backbone: rede de dados do provedor de acesso, formada pela interligação de dois ou mais nós principais desta rede, sendo constituída pelos roteadores de borda e pelos roteadores de núcleo do provedor de acesso.').
et_provenance('c113_2021_et_00024','et_ocs_113_2021',paragraphs([24])).
et_provenance_page('c113_2021_et_00024','et_ocs_113_2021',pages([25])).
et_clause_scope('c113_2021_et_00024','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00025','ET 2.5.2','2.5.2. CPE (Customer Premises Equipment): equipamento, ou conjunto de equipamentos, instalados no ambiente físico do cliente e necessário para promover a interconexão entre o ambiente de rede local do cliente e o backbone do provedor de acesso.').
clause_of('c113_2021_et_00025','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',25,'2.5.2. CPE (Customer Premises Equipment): equipamento, ou conjunto de equipamentos, instalados no ambiente físico do cliente e necessário para promover a interconexão entre o ambiente de rede local do cliente e o backbone do provedor de acesso.').
et_source_item('et_ocs_113_2021',25,'2.5.2').
et_source_location('et_ocs_113_2021',25,pages([25])).
et_specification('et_ocs_113_2021',25,'dedicated_bloomberg_access_network','documented_item','2.5.2. CPE (Customer Premises Equipment): equipamento, ou conjunto de equipamentos, instalados no ambiente físico do cliente e necessário para promover a interconexão entre o ambiente de rede local do cliente e o backbone do provedor de acesso.').
et_provenance('c113_2021_et_00025','et_ocs_113_2021',paragraphs([25])).
et_provenance_page('c113_2021_et_00025','et_ocs_113_2021',pages([25])).
et_clause_scope('c113_2021_et_00025','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00026','ET 2.5.3','2.5.3. ECD (Equipamento de Comunicação de Dados): equipamento que se destina a prover todas as funções necessárias para estabelecer, manter e liberar uma conexão, proceder ao ajuste e codificação do sinal, entre a interface do terminal de dados e a linha telefônica.').
clause_of('c113_2021_et_00026','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',26,'2.5.3. ECD (Equipamento de Comunicação de Dados): equipamento que se destina a prover todas as funções necessárias para estabelecer, manter e liberar uma conexão, proceder ao ajuste e codificação do sinal, entre a interface do terminal de dados e a linha telefônica.').
et_source_item('et_ocs_113_2021',26,'2.5.3').
et_source_location('et_ocs_113_2021',26,pages([25])).
et_specification('et_ocs_113_2021',26,'dedicated_bloomberg_access_network','documented_item','2.5.3. ECD (Equipamento de Comunicação de Dados): equipamento que se destina a prover todas as funções necessárias para estabelecer, manter e liberar uma conexão, proceder ao ajuste e codificação do sinal, entre a interface do terminal de dados e a linha telefônica.').
et_provenance('c113_2021_et_00026','et_ocs_113_2021',paragraphs([26])).
et_provenance_page('c113_2021_et_00026','et_ocs_113_2021',pages([25])).
et_clause_scope('c113_2021_et_00026','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00027','ET 2.5.4','2.5.4. Equipe Técnica de Acompanhamento dos Serviços: Equipe de profissionais do BNDES que auxiliará o Gestor a garantir a adequada execução do Contrato. Esta equipe será formalmente indicada pelo Gestor do Contrato e poderá abrir e acompanhar chamados técnicos junto à Contratada.').
clause_of('c113_2021_et_00027','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',27,'2.5.4. Equipe Técnica de Acompanhamento dos Serviços: Equipe de profissionais do BNDES que auxiliará o Gestor a garantir a adequada execução do Contrato. Esta equipe será formalmente indicada pelo Gestor do Contrato e poderá abrir e acompanhar chamados técnicos junto à Contratada.').
et_source_item('et_ocs_113_2021',27,'2.5.4').
et_source_location('et_ocs_113_2021',27,pages([25])).
et_specification('et_ocs_113_2021',27,'dedicated_bloomberg_access_network','documented_item','2.5.4. Equipe Técnica de Acompanhamento dos Serviços: Equipe de profissionais do BNDES que auxiliará o Gestor a garantir a adequada execução do Contrato. Esta equipe será formalmente indicada pelo Gestor do Contrato e poderá abrir e acompanhar chamados técnicos junto à Contratada.').
et_provenance('c113_2021_et_00027','et_ocs_113_2021',paragraphs([27])).
et_provenance_page('c113_2021_et_00027','et_ocs_113_2021',pages([25])).
et_clause_scope('c113_2021_et_00027','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00028','ET 2.5.5','2.5.5. LAN (Local Area Network): rede local de computadores.').
clause_of('c113_2021_et_00028','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',28,'2.5.5. LAN (Local Area Network): rede local de computadores.').
et_source_item('et_ocs_113_2021',28,'2.5.5').
et_source_location('et_ocs_113_2021',28,pages([25])).
et_specification('et_ocs_113_2021',28,'dedicated_bloomberg_access_network','documented_item','2.5.5. LAN (Local Area Network): rede local de computadores.').
et_provenance('c113_2021_et_00028','et_ocs_113_2021',paragraphs([28])).
et_provenance_page('c113_2021_et_00028','et_ocs_113_2021',pages([25])).
et_clause_scope('c113_2021_et_00028','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00029','ET 2.5.6','2.5.6. Router ou Roteador: equipamento utilizado entre redes distintas, é utilizado também nos nós de rede para processar o roteamento do tráfego IP.').
clause_of('c113_2021_et_00029','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',29,'2.5.6. Router ou Roteador: equipamento utilizado entre redes distintas, é utilizado também nos nós de rede para processar o roteamento do tráfego IP.').
et_source_item('et_ocs_113_2021',29,'2.5.6').
et_source_location('et_ocs_113_2021',29,pages([25])).
et_specification('et_ocs_113_2021',29,'dedicated_bloomberg_access_network','documented_item','2.5.6. Router ou Roteador: equipamento utilizado entre redes distintas, é utilizado também nos nós de rede para processar o roteamento do tráfego IP.').
et_provenance('c113_2021_et_00029','et_ocs_113_2021',paragraphs([29])).
et_provenance_page('c113_2021_et_00029','et_ocs_113_2021',pages([25])).
et_clause_scope('c113_2021_et_00029','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00030','ET 2.5.7','2.5.7. RFC (Request for Comments): é um documento ou conjunto de documentos de referência que descrevem, especificam ou auxiliam a aplicação de métodos, pesquisas e inovações na área de redes Internet, objetivando a consolidação de padrões através de esforços conjuntos de entidades como a IETF (Internet Engineering Task Force) e W3C (World Wide Web Consortium).').
clause_of('c113_2021_et_00030','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',30,'2.5.7. RFC (Request for Comments): é um documento ou conjunto de documentos de referência que descrevem, especificam ou auxiliam a aplicação de métodos, pesquisas e inovações na área de redes Internet, objetivando a consolidação de padrões através de esforços conjuntos de entidades como a IETF (Internet Engineering Task Force) e W3C (World Wide Web Consortium).').
et_source_item('et_ocs_113_2021',30,'2.5.7').
et_source_location('et_ocs_113_2021',30,pages([25])).
et_specification('et_ocs_113_2021',30,'dedicated_bloomberg_access_network','documented_item','2.5.7. RFC (Request for Comments): é um documento ou conjunto de documentos de referência que descrevem, especificam ou auxiliam a aplicação de métodos, pesquisas e inovações na área de redes Internet, objetivando a consolidação de padrões através de esforços conjuntos de entidades como a IETF (Internet Engineering Task Force) e W3C (World Wide Web Consortium).').
et_provenance('c113_2021_et_00030','et_ocs_113_2021',paragraphs([30])).
et_provenance_page('c113_2021_et_00030','et_ocs_113_2021',pages([25])).
et_clause_scope('c113_2021_et_00030','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00031','ET 2.5.8','2.5.8. Last Mile ou Última Milha: canal de comunicação dedicado entre o roteador de borda do provedor de acesso e o roteador ou switch existente nas dependências do cliente (CPE).').
clause_of('c113_2021_et_00031','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',31,'2.5.8. Last Mile ou Última Milha: canal de comunicação dedicado entre o roteador de borda do provedor de acesso e o roteador ou switch existente nas dependências do cliente (CPE).').
et_source_item('et_ocs_113_2021',31,'2.5.8').
et_source_location('et_ocs_113_2021',31,pages([25])).
et_specification('et_ocs_113_2021',31,'dedicated_bloomberg_access_network','documented_item','2.5.8. Last Mile ou Última Milha: canal de comunicação dedicado entre o roteador de borda do provedor de acesso e o roteador ou switch existente nas dependências do cliente (CPE).').
et_provenance('c113_2021_et_00031','et_ocs_113_2021',paragraphs([31])).
et_provenance_page('c113_2021_et_00031','et_ocs_113_2021',pages([25])).
et_clause_scope('c113_2021_et_00031','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00032','ET 3','3. UNIDADES FUNCIONAIS DO BNDES Endereço de Instalação Localidade A. Data Center Principal – EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100, Subsolo 2 Centro - CEP: 20031-917 - Rio de Janeiro – RJ Localidade B. Data Center de Contingência – TIVIT Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111').
clause_of('c113_2021_et_00032','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',32,'3. UNIDADES FUNCIONAIS DO BNDES Endereço de Instalação Localidade A. Data Center Principal – EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100, Subsolo 2 Centro - CEP: 20031-917 - Rio de Janeiro – RJ Localidade B. Data Center de Contingência – TIVIT Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111').
et_source_item('et_ocs_113_2021',32,'3').
et_source_location('et_ocs_113_2021',32,pages([25])).
et_specification('et_ocs_113_2021',32,'dedicated_bloomberg_access_network','documented_item','3. UNIDADES FUNCIONAIS DO BNDES Endereço de Instalação Localidade A. Data Center Principal – EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100, Subsolo 2 Centro - CEP: 20031-917 - Rio de Janeiro – RJ Localidade B. Data Center de Contingência – TIVIT Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111').
et_provenance('c113_2021_et_00032','et_ocs_113_2021',paragraphs([32])).
et_provenance_page('c113_2021_et_00032','et_ocs_113_2021',pages([25])).
et_clause_scope('c113_2021_et_00032','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00033','ET 4','4. SERVIÇO DE ACESSO BLOOMBERG').
clause_of('c113_2021_et_00033','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',33,'4. SERVIÇO DE ACESSO BLOOMBERG').
et_source_item('et_ocs_113_2021',33,'4').
et_source_location('et_ocs_113_2021',33,pages([25])).
et_specification('et_ocs_113_2021',33,'dedicated_bloomberg_access_network','documented_item','4. SERVIÇO DE ACESSO BLOOMBERG').
et_provenance('c113_2021_et_00033','et_ocs_113_2021',paragraphs([33])).
et_provenance_page('c113_2021_et_00033','et_ocs_113_2021',pages([25])).
et_clause_scope('c113_2021_et_00033','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00034','ET 4.1','4.1. CONDIÇÕES GERAIS').
clause_of('c113_2021_et_00034','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',34,'4.1. CONDIÇÕES GERAIS').
et_source_item('et_ocs_113_2021',34,'4.1').
et_source_location('et_ocs_113_2021',34,pages([26])).
et_specification('et_ocs_113_2021',34,'dedicated_bloomberg_access_network','documented_item','4.1. CONDIÇÕES GERAIS').
et_provenance('c113_2021_et_00034','et_ocs_113_2021',paragraphs([34])).
et_provenance_page('c113_2021_et_00034','et_ocs_113_2021',pages([26])).
et_clause_scope('c113_2021_et_00034','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00035','ET 4.1.1','4.1.1. Caberá à cada CONTRATADA, além das responsabilidades resultantes do respectivo CONTRATO, as da Lei n.º 9.472/97, do contrato de concessão ou autorização assinado com a ANATEL, e demais disposições regulamentares pertinentes aos serviços a serem prestados.').
clause_of('c113_2021_et_00035','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',35,'4.1.1. Caberá à cada CONTRATADA, além das responsabilidades resultantes do respectivo CONTRATO, as da Lei n.º 9.472/97, do contrato de concessão ou autorização assinado com a ANATEL, e demais disposições regulamentares pertinentes aos serviços a serem prestados.').
et_source_item('et_ocs_113_2021',35,'4.1.1').
et_source_location('et_ocs_113_2021',35,pages([26])).
et_specification('et_ocs_113_2021',35,'dedicated_bloomberg_access_network','documented_item','4.1.1. Caberá à cada CONTRATADA, além das responsabilidades resultantes do respectivo CONTRATO, as da Lei n.º 9.472/97, do contrato de concessão ou autorização assinado com a ANATEL, e demais disposições regulamentares pertinentes aos serviços a serem prestados.').
et_provenance('c113_2021_et_00035','et_ocs_113_2021',paragraphs([35])).
et_provenance_page('c113_2021_et_00035','et_ocs_113_2021',pages([26])).
et_clause_scope('c113_2021_et_00035','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00036','ET 4.1.2','4.1.2. As condições descritas ao longo deste documento contém especificações técnicas que representam os requisitos essenciais exigidos pelo BNDES, cabendo a cada CONTRATADA fornecer todos os componentes de hardware e software necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus para o BNDES, componentes com recursos adicionais e até mesmo superiores para os serviços a serem prestados, desde que não haja prejuízo de nenhuma das funcionalidades especificadas, e que seja previamente autorizado pelo BNDES.').
clause_of('c113_2021_et_00036','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',36,'4.1.2. As condições descritas ao longo deste documento contém especificações técnicas que representam os requisitos essenciais exigidos pelo BNDES, cabendo a cada CONTRATADA fornecer todos os componentes de hardware e software necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus para o BNDES, componentes com recursos adicionais e até mesmo superiores para os serviços a serem prestados, desde que não haja prejuízo de nenhuma das funcionalidades especificadas, e que seja previamente autorizado pelo BNDES.').
et_source_item('et_ocs_113_2021',36,'4.1.2').
et_source_location('et_ocs_113_2021',36,pages([26])).
et_specification('et_ocs_113_2021',36,'dedicated_bloomberg_access_network','documented_item','4.1.2. As condições descritas ao longo deste documento contém especificações técnicas que representam os requisitos essenciais exigidos pelo BNDES, cabendo a cada CONTRATADA fornecer todos os componentes de hardware e software necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus para o BNDES, componentes com recursos adicionais e até mesmo superiores para os serviços a serem prestados, desde que não haja prejuízo de nenhuma das funcionalidades especificadas, e que seja previamente autorizado pelo BNDES.').
et_provenance('c113_2021_et_00036','et_ocs_113_2021',paragraphs([36])).
et_provenance_page('c113_2021_et_00036','et_ocs_113_2021',pages([26])).
et_clause_scope('c113_2021_et_00036','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00037','ET 4.1.3','4.1.3. Os serviços de ACESSO BLOOMBERG serão acompanhados e monitorados pelo Gestor do Contrato ou pelos membros da Equipe Técnica de Acompanhamento dos Serviços.').
clause_of('c113_2021_et_00037','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',37,'4.1.3. Os serviços de ACESSO BLOOMBERG serão acompanhados e monitorados pelo Gestor do Contrato ou pelos membros da Equipe Técnica de Acompanhamento dos Serviços.').
et_source_item('et_ocs_113_2021',37,'4.1.3').
et_source_location('et_ocs_113_2021',37,pages([26])).
et_specification('et_ocs_113_2021',37,'dedicated_bloomberg_access_network','documented_item','4.1.3. Os serviços de ACESSO BLOOMBERG serão acompanhados e monitorados pelo Gestor do Contrato ou pelos membros da Equipe Técnica de Acompanhamento dos Serviços.').
et_provenance('c113_2021_et_00037','et_ocs_113_2021',paragraphs([37])).
et_provenance_page('c113_2021_et_00037','et_ocs_113_2021',pages([26])).
et_clause_scope('c113_2021_et_00037','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00038','ET 4.1.4','4.1.4. Cada CONTRATADA deverá manter o Gestor do Contrato e os membros da Equipe Técnica de Acompanhamento dos Serviços informados a respeito das ocorrências de ordem técnica relativas aos serviços de ACESSO BLOOMBERG.').
clause_of('c113_2021_et_00038','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',38,'4.1.4. Cada CONTRATADA deverá manter o Gestor do Contrato e os membros da Equipe Técnica de Acompanhamento dos Serviços informados a respeito das ocorrências de ordem técnica relativas aos serviços de ACESSO BLOOMBERG.').
et_source_item('et_ocs_113_2021',38,'4.1.4').
et_source_location('et_ocs_113_2021',38,pages([26])).
et_specification('et_ocs_113_2021',38,'dedicated_bloomberg_access_network','documented_item','4.1.4. Cada CONTRATADA deverá manter o Gestor do Contrato e os membros da Equipe Técnica de Acompanhamento dos Serviços informados a respeito das ocorrências de ordem técnica relativas aos serviços de ACESSO BLOOMBERG.').
et_provenance('c113_2021_et_00038','et_ocs_113_2021',paragraphs([38])).
et_provenance_page('c113_2021_et_00038','et_ocs_113_2021',pages([26])).
et_clause_scope('c113_2021_et_00038','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00039','ET 4.2','4.2. CONDIÇÕES TÉCNICAS').
clause_of('c113_2021_et_00039','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',39,'4.2. CONDIÇÕES TÉCNICAS').
et_source_item('et_ocs_113_2021',39,'4.2').
et_source_location('et_ocs_113_2021',39,pages([26])).
et_specification('et_ocs_113_2021',39,'dedicated_bloomberg_access_network','documented_item','4.2. CONDIÇÕES TÉCNICAS').
et_provenance('c113_2021_et_00039','et_ocs_113_2021',paragraphs([39])).
et_provenance_page('c113_2021_et_00039','et_ocs_113_2021',pages([26])).
et_clause_scope('c113_2021_et_00039','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00040','ET 4.2.1','4.2.1. Cada CONTRATADA deverá fornecer toda infraestrutura necessária, incluindo os equipamentos e canais de comunicação necessários à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos mesmos, assegurando os níveis de serviço especificados no item 4.4 até a porta WAN de seus ECDs conectados à rede do BNDES, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES.').
clause_of('c113_2021_et_00040','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',40,'4.2.1. Cada CONTRATADA deverá fornecer toda infraestrutura necessária, incluindo os equipamentos e canais de comunicação necessários à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos mesmos, assegurando os níveis de serviço especificados no item 4.4 até a porta WAN de seus ECDs conectados à rede do BNDES, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES.').
et_source_item('et_ocs_113_2021',40,'4.2.1').
et_source_location('et_ocs_113_2021',40,pages([26])).
et_specification('et_ocs_113_2021',40,'dedicated_bloomberg_access_network','documented_item','4.2.1. Cada CONTRATADA deverá fornecer toda infraestrutura necessária, incluindo os equipamentos e canais de comunicação necessários à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos mesmos, assegurando os níveis de serviço especificados no item 4.4 até a porta WAN de seus ECDs conectados à rede do BNDES, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES.').
et_provenance('c113_2021_et_00040','et_ocs_113_2021',paragraphs([40])).
et_provenance_page('c113_2021_et_00040','et_ocs_113_2021',pages([26])).
et_clause_scope('c113_2021_et_00040','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00041','ET 4.2.2','4.2.2. Todos os equipamentos e canais de comunicação instalados pelas CONTRATADAS, nas suas condições de fabricação, operação, manutenção, configuração, funcionamento, alimentação e instalação, deverão obedecer rigorosamente às normas e recomendações em vigor elaboradas por órgãos oficiais competentes ou entidades autônomas reconhecidas na área – ABNT (Associação Brasileira de Normas Técnicas) e ANATEL (Agência Nacional de Telecomunicações) e entidades de padrões reconhecidas internacionalmente – ITU-T (International Telecommunication Union), ISO (International Standardization Organization), IEEE (Institute of Electrical and Electronics Engineers) e EIA/TIA (Electronics Industry Alliance and Telecomumnication Industry Association).').
clause_of('c113_2021_et_00041','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',41,'4.2.2. Todos os equipamentos e canais de comunicação instalados pelas CONTRATADAS, nas suas condições de fabricação, operação, manutenção, configuração, funcionamento, alimentação e instalação, deverão obedecer rigorosamente às normas e recomendações em vigor elaboradas por órgãos oficiais competentes ou entidades autônomas reconhecidas na área – ABNT (Associação Brasileira de Normas Técnicas) e ANATEL (Agência Nacional de Telecomunicações) e entidades de padrões reconhecidas internacionalmente – ITU-T (International Telecommunication Union), ISO (International Standardization Organization), IEEE (Institute of Electrical and Electronics Engineers) e EIA/TIA (Electronics Industry Alliance and Telecomumnication Industry Association).').
et_source_item('et_ocs_113_2021',41,'4.2.2').
et_source_location('et_ocs_113_2021',41,pages([26])).
et_specification('et_ocs_113_2021',41,'dedicated_bloomberg_access_network','documented_item','4.2.2. Todos os equipamentos e canais de comunicação instalados pelas CONTRATADAS, nas suas condições de fabricação, operação, manutenção, configuração, funcionamento, alimentação e instalação, deverão obedecer rigorosamente às normas e recomendações em vigor elaboradas por órgãos oficiais competentes ou entidades autônomas reconhecidas na área – ABNT (Associação Brasileira de Normas Técnicas) e ANATEL (Agência Nacional de Telecomunicações) e entidades de padrões reconhecidas internacionalmente – ITU-T (International Telecommunication Union), ISO (International Standardization Organization), IEEE (Institute of Electrical and Electronics Engineers) e EIA/TIA (Electronics Industry Alliance and Telecomumnication Industry Association).').
et_provenance('c113_2021_et_00041','et_ocs_113_2021',paragraphs([41])).
et_provenance_page('c113_2021_et_00041','et_ocs_113_2021',pages([26])).
et_clause_scope('c113_2021_et_00041','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00042','ET 4.2.3','4.2.3. Todos os equipamentos alocados pelas CONTRATADAS para a prestação dos serviços deverão ser instalados em racks de 19').
clause_of('c113_2021_et_00042','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',42,'4.2.3. Todos os equipamentos alocados pelas CONTRATADAS para a prestação dos serviços deverão ser instalados em racks de 19').
et_source_item('et_ocs_113_2021',42,'4.2.3').
et_source_location('et_ocs_113_2021',42,pages([26])).
et_specification('et_ocs_113_2021',42,'dedicated_bloomberg_access_network','documented_item','4.2.3. Todos os equipamentos alocados pelas CONTRATADAS para a prestação dos serviços deverão ser instalados em racks de 19').
et_provenance('c113_2021_et_00042','et_ocs_113_2021',paragraphs([42])).
et_provenance_page('c113_2021_et_00042','et_ocs_113_2021',pages([26])).
et_clause_scope('c113_2021_et_00042','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00043','ET 4.2.3','(dezenove) polegadas de largura (padrão EIA-310-D), os quais serão fornecidos pelo BNDES.').
clause_of('c113_2021_et_00043','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',43,'(dezenove) polegadas de largura (padrão EIA-310-D), os quais serão fornecidos pelo BNDES.').
et_source_item('et_ocs_113_2021',43,'pagina_27').
et_source_location('et_ocs_113_2021',43,pages([27])).
et_specification('et_ocs_113_2021',43,'dedicated_bloomberg_access_network','documented_item','(dezenove) polegadas de largura (padrão EIA-310-D), os quais serão fornecidos pelo BNDES.').
et_provenance('c113_2021_et_00043','et_ocs_113_2021',paragraphs([43])).
et_provenance_page('c113_2021_et_00043','et_ocs_113_2021',pages([27])).
et_clause_scope('c113_2021_et_00043','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00044','ET 4.2.4','4.2.4. Além disto, todos os equipamentos instalados pelas CONTRATADAS para a prestação dos serviços deverão possuir fontes de alimentação redundantes (1+1) com entradas independentes, com alimentação elétrica de 220 Volts (Corrente Alternada) bifásica com frequência de 60 Hz e utilizarem tomadas do tipo C14 com capacidade de suportar, no mínimo, 10A.').
clause_of('c113_2021_et_00044','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',44,'4.2.4. Além disto, todos os equipamentos instalados pelas CONTRATADAS para a prestação dos serviços deverão possuir fontes de alimentação redundantes (1+1) com entradas independentes, com alimentação elétrica de 220 Volts (Corrente Alternada) bifásica com frequência de 60 Hz e utilizarem tomadas do tipo C14 com capacidade de suportar, no mínimo, 10A.').
et_source_item('et_ocs_113_2021',44,'4.2.4').
et_source_location('et_ocs_113_2021',44,pages([27])).
et_specification('et_ocs_113_2021',44,'dedicated_bloomberg_access_network','documented_item','4.2.4. Além disto, todos os equipamentos instalados pelas CONTRATADAS para a prestação dos serviços deverão possuir fontes de alimentação redundantes (1+1) com entradas independentes, com alimentação elétrica de 220 Volts (Corrente Alternada) bifásica com frequência de 60 Hz e utilizarem tomadas do tipo C14 com capacidade de suportar, no mínimo, 10A.').
et_provenance('c113_2021_et_00044','et_ocs_113_2021',paragraphs([44])).
et_provenance_page('c113_2021_et_00044','et_ocs_113_2021',pages([27])).
et_clause_scope('c113_2021_et_00044','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00045','ET 4.2.5','4.2.5. Todos os equipamentos e canais de comunicação cedidos por cada CONTRATADA para prestação dos serviços poderão ocupar, em cada localidade do item 3, no máximo, 4 (quatro) unidades de rack (“4U”).').
clause_of('c113_2021_et_00045','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',45,'4.2.5. Todos os equipamentos e canais de comunicação cedidos por cada CONTRATADA para prestação dos serviços poderão ocupar, em cada localidade do item 3, no máximo, 4 (quatro) unidades de rack (“4U”).').
et_source_item('et_ocs_113_2021',45,'4.2.5').
et_source_location('et_ocs_113_2021',45,pages([27])).
et_specification('et_ocs_113_2021',45,'dedicated_bloomberg_access_network','documented_item','4.2.5. Todos os equipamentos e canais de comunicação cedidos por cada CONTRATADA para prestação dos serviços poderão ocupar, em cada localidade do item 3, no máximo, 4 (quatro) unidades de rack (“4U”).').
et_provenance('c113_2021_et_00045','et_ocs_113_2021',paragraphs([45])).
et_provenance_page('c113_2021_et_00045','et_ocs_113_2021',pages([27])).
et_clause_scope('c113_2021_et_00045','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00046','ET 4.2.6','4.2.6. Os custos de cada CONTRATADA relativos à disponibilização de ECDs, canais de comunicação, mão de obra, matéria-prima e serviços necessários ao estabelecimento da comunicação com o backbone serão assumidos pela própria.').
clause_of('c113_2021_et_00046','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',46,'4.2.6. Os custos de cada CONTRATADA relativos à disponibilização de ECDs, canais de comunicação, mão de obra, matéria-prima e serviços necessários ao estabelecimento da comunicação com o backbone serão assumidos pela própria.').
et_source_item('et_ocs_113_2021',46,'4.2.6').
et_source_location('et_ocs_113_2021',46,pages([27])).
et_specification('et_ocs_113_2021',46,'dedicated_bloomberg_access_network','documented_item','4.2.6. Os custos de cada CONTRATADA relativos à disponibilização de ECDs, canais de comunicação, mão de obra, matéria-prima e serviços necessários ao estabelecimento da comunicação com o backbone serão assumidos pela própria.').
et_provenance('c113_2021_et_00046','et_ocs_113_2021',paragraphs([46])).
et_provenance_page('c113_2021_et_00046','et_ocs_113_2021',pages([27])).
et_clause_scope('c113_2021_et_00046','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00047','ET 4.2.7','4.2.7. Também caberá, a cada CONTRATADA, realizar as instalações, nos locais informados, de todos os ECDs e canais de comunicação, assumindo todos os custos e qualquer outra responsabilidade decorrente de condições especiais de implantação que porventura os mesmos possam exigir.').
clause_of('c113_2021_et_00047','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',47,'4.2.7. Também caberá, a cada CONTRATADA, realizar as instalações, nos locais informados, de todos os ECDs e canais de comunicação, assumindo todos os custos e qualquer outra responsabilidade decorrente de condições especiais de implantação que porventura os mesmos possam exigir.').
et_source_item('et_ocs_113_2021',47,'4.2.7').
et_source_location('et_ocs_113_2021',47,pages([27])).
et_specification('et_ocs_113_2021',47,'dedicated_bloomberg_access_network','documented_item','4.2.7. Também caberá, a cada CONTRATADA, realizar as instalações, nos locais informados, de todos os ECDs e canais de comunicação, assumindo todos os custos e qualquer outra responsabilidade decorrente de condições especiais de implantação que porventura os mesmos possam exigir.').
et_provenance('c113_2021_et_00047','et_ocs_113_2021',paragraphs([47])).
et_provenance_page('c113_2021_et_00047','et_ocs_113_2021',pages([27])).
et_clause_scope('c113_2021_et_00047','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00048','ET 4.2.8','4.2.8. Cada CONTRATADA deverá utilizar, nos locais informados, somente materiais não suscetíveis à propagação de fogo.').
clause_of('c113_2021_et_00048','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',48,'4.2.8. Cada CONTRATADA deverá utilizar, nos locais informados, somente materiais não suscetíveis à propagação de fogo.').
et_source_item('et_ocs_113_2021',48,'4.2.8').
et_source_location('et_ocs_113_2021',48,pages([27])).
et_specification('et_ocs_113_2021',48,'dedicated_bloomberg_access_network','documented_item','4.2.8. Cada CONTRATADA deverá utilizar, nos locais informados, somente materiais não suscetíveis à propagação de fogo.').
et_provenance('c113_2021_et_00048','et_ocs_113_2021',paragraphs([48])).
et_provenance_page('c113_2021_et_00048','et_ocs_113_2021',pages([27])).
et_clause_scope('c113_2021_et_00048','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00049','ET 4.2.9','4.2.9. Os equipamentos e canais de comunicação deverão ser instalados nas respectivas localidades do item 3.').
clause_of('c113_2021_et_00049','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',49,'4.2.9. Os equipamentos e canais de comunicação deverão ser instalados nas respectivas localidades do item 3.').
et_source_item('et_ocs_113_2021',49,'4.2.9').
et_source_location('et_ocs_113_2021',49,pages([27])).
et_specification('et_ocs_113_2021',49,'dedicated_bloomberg_access_network','documented_item','4.2.9. Os equipamentos e canais de comunicação deverão ser instalados nas respectivas localidades do item 3.').
et_provenance('c113_2021_et_00049','et_ocs_113_2021',paragraphs([49])).
et_provenance_page('c113_2021_et_00049','et_ocs_113_2021',pages([27])).
et_clause_scope('c113_2021_et_00049','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00050','ET 4.2.10','4.2.10. Caberá a cada CONTRATADA fornecer todos os recursos detalhados ao longo destas especificações, possibilitando, assim, a comunicação entre a rede do BNDES e a REDE BLOOMBERG.').
clause_of('c113_2021_et_00050','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',50,'4.2.10. Caberá a cada CONTRATADA fornecer todos os recursos detalhados ao longo destas especificações, possibilitando, assim, a comunicação entre a rede do BNDES e a REDE BLOOMBERG.').
et_source_item('et_ocs_113_2021',50,'4.2.10').
et_source_location('et_ocs_113_2021',50,pages([27])).
et_specification('et_ocs_113_2021',50,'dedicated_bloomberg_access_network','documented_item','4.2.10. Caberá a cada CONTRATADA fornecer todos os recursos detalhados ao longo destas especificações, possibilitando, assim, a comunicação entre a rede do BNDES e a REDE BLOOMBERG.').
et_provenance('c113_2021_et_00050','et_ocs_113_2021',paragraphs([50])).
et_provenance_page('c113_2021_et_00050','et_ocs_113_2021',pages([27])).
et_clause_scope('c113_2021_et_00050','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00051','ET 4.2.11','4.2.11. Cada CONTRATADA deverá disponibilizar todas as informações necessárias, para que a Equipe Técnica de Acompanhamento dos Serviços possa fazer o acompanhamento do respectivo CONTRATO.').
clause_of('c113_2021_et_00051','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',51,'4.2.11. Cada CONTRATADA deverá disponibilizar todas as informações necessárias, para que a Equipe Técnica de Acompanhamento dos Serviços possa fazer o acompanhamento do respectivo CONTRATO.').
et_source_item('et_ocs_113_2021',51,'4.2.11').
et_source_location('et_ocs_113_2021',51,pages([27])).
et_specification('et_ocs_113_2021',51,'dedicated_bloomberg_access_network','documented_item','4.2.11. Cada CONTRATADA deverá disponibilizar todas as informações necessárias, para que a Equipe Técnica de Acompanhamento dos Serviços possa fazer o acompanhamento do respectivo CONTRATO.').
et_provenance('c113_2021_et_00051','et_ocs_113_2021',paragraphs([51])).
et_provenance_page('c113_2021_et_00051','et_ocs_113_2021',pages([27])).
et_clause_scope('c113_2021_et_00051','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00052','ET 4.2.12','4.2.12. O serviço de gerência proativa deverá incluir a disponibilização de uma Central de Atendimento para acompanhamento dos serviços de ACESSO BLOOMBERG, conforme descrito no subitem 4.5.').
clause_of('c113_2021_et_00052','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',52,'4.2.12. O serviço de gerência proativa deverá incluir a disponibilização de uma Central de Atendimento para acompanhamento dos serviços de ACESSO BLOOMBERG, conforme descrito no subitem 4.5.').
et_source_item('et_ocs_113_2021',52,'4.2.12').
et_source_location('et_ocs_113_2021',52,pages([27])).
et_specification('et_ocs_113_2021',52,'dedicated_bloomberg_access_network','documented_item','4.2.12. O serviço de gerência proativa deverá incluir a disponibilização de uma Central de Atendimento para acompanhamento dos serviços de ACESSO BLOOMBERG, conforme descrito no subitem 4.5.').
et_provenance('c113_2021_et_00052','et_ocs_113_2021',paragraphs([52])).
et_provenance_page('c113_2021_et_00052','et_ocs_113_2021',pages([27])).
et_clause_scope('c113_2021_et_00052','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00053','ET 4.3','4.3. REDE BLOOMBERG').
clause_of('c113_2021_et_00053','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',53,'4.3. REDE BLOOMBERG').
et_source_item('et_ocs_113_2021',53,'4.3').
et_source_location('et_ocs_113_2021',53,pages([27])).
et_specification('et_ocs_113_2021',53,'dedicated_bloomberg_access_network','documented_item','4.3. REDE BLOOMBERG').
et_provenance('c113_2021_et_00053','et_ocs_113_2021',paragraphs([53])).
et_provenance_page('c113_2021_et_00053','et_ocs_113_2021',pages([27])).
et_clause_scope('c113_2021_et_00053','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00054','ET 4.3.1','4.3.1. Cada CONTRATADA deverá fornecer um canal de comunicação distinto, com sua respectiva largura de banda de ACESSO BLOOMBERG e meio físico de acesso conforme definido a seguir:').
clause_of('c113_2021_et_00054','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',54,'4.3.1. Cada CONTRATADA deverá fornecer um canal de comunicação distinto, com sua respectiva largura de banda de ACESSO BLOOMBERG e meio físico de acesso conforme definido a seguir:').
et_source_item('et_ocs_113_2021',54,'4.3.1').
et_source_location('et_ocs_113_2021',54,pages([27])).
et_specification('et_ocs_113_2021',54,'dedicated_bloomberg_access_network','documented_item','4.3.1. Cada CONTRATADA deverá fornecer um canal de comunicação distinto, com sua respectiva largura de banda de ACESSO BLOOMBERG e meio físico de acesso conforme definido a seguir:').
et_provenance('c113_2021_et_00054','et_ocs_113_2021',paragraphs([54])).
et_provenance_page('c113_2021_et_00054','et_ocs_113_2021',pages([27])).
et_clause_scope('c113_2021_et_00054','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00055','ET 4.3.1.1','4.3.1.1. 1 (um) canal de comunicação MetroEthernet Layer2 de acordo com especificações Carrier Ethernet do MEF (Metro Ethernet Forum) de 20 Mbps (vinte Megabits por segundo) com MTU de 1500 bytes sendo a interface de entrega na ponta BNDES (Localidade A do item 3), do tipo elétrica RJ45 ou óptica do tio LC Duplex, com capacidade de 1Gbps (um').
clause_of('c113_2021_et_00055','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',55,'4.3.1.1. 1 (um) canal de comunicação MetroEthernet Layer2 de acordo com especificações Carrier Ethernet do MEF (Metro Ethernet Forum) de 20 Mbps (vinte Megabits por segundo) com MTU de 1500 bytes sendo a interface de entrega na ponta BNDES (Localidade A do item 3), do tipo elétrica RJ45 ou óptica do tio LC Duplex, com capacidade de 1Gbps (um').
et_source_item('et_ocs_113_2021',55,'4.3.1.1').
et_source_location('et_ocs_113_2021',55,pages([27])).
et_specification('et_ocs_113_2021',55,'dedicated_bloomberg_access_network','documented_item','4.3.1.1. 1 (um) canal de comunicação MetroEthernet Layer2 de acordo com especificações Carrier Ethernet do MEF (Metro Ethernet Forum) de 20 Mbps (vinte Megabits por segundo) com MTU de 1500 bytes sendo a interface de entrega na ponta BNDES (Localidade A do item 3), do tipo elétrica RJ45 ou óptica do tio LC Duplex, com capacidade de 1Gbps (um').
et_provenance('c113_2021_et_00055','et_ocs_113_2021',paragraphs([55])).
et_provenance_page('c113_2021_et_00055','et_ocs_113_2021',pages([27])).
et_clause_scope('c113_2021_et_00055','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00056','ET 4.3.1.1','Gigabit por segundo) com a auto negociação habilitada e a interface de entrega na ponta Bloomberg (Data Center Equinix, Rua Voluntários da Pátria, 360, 7º andar, Botafogo, Rio de Janeiro - RJ) configurada como uma VLAN dentro de um trunk de, no mínimo, 1Gbps (um Gigabit por segundo) ou 100Mbps (cem Megabits por segundo), já existente, conectado à Bloomberg, ou sobre novo trunk, caso a operadora não possua um instalado, sendo em ambos os casos este circuito compartilhado com outros clientes Bloomberg que utilizem a mesma operadora – ITEM 1, e;').
clause_of('c113_2021_et_00056','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',56,'Gigabit por segundo) com a auto negociação habilitada e a interface de entrega na ponta Bloomberg (Data Center Equinix, Rua Voluntários da Pátria, 360, 7º andar, Botafogo, Rio de Janeiro - RJ) configurada como uma VLAN dentro de um trunk de, no mínimo, 1Gbps (um Gigabit por segundo) ou 100Mbps (cem Megabits por segundo), já existente, conectado à Bloomberg, ou sobre novo trunk, caso a operadora não possua um instalado, sendo em ambos os casos este circuito compartilhado com outros clientes Bloomberg que utilizem a mesma operadora – ITEM 1, e;').
et_source_item('et_ocs_113_2021',56,'pagina_28').
et_source_location('et_ocs_113_2021',56,pages([28])).
et_specification('et_ocs_113_2021',56,'dedicated_bloomberg_access_network','documented_item','Gigabit por segundo) com a auto negociação habilitada e a interface de entrega na ponta Bloomberg (Data Center Equinix, Rua Voluntários da Pátria, 360, 7º andar, Botafogo, Rio de Janeiro - RJ) configurada como uma VLAN dentro de um trunk de, no mínimo, 1Gbps (um Gigabit por segundo) ou 100Mbps (cem Megabits por segundo), já existente, conectado à Bloomberg, ou sobre novo trunk, caso a operadora não possua um instalado, sendo em ambos os casos este circuito compartilhado com outros clientes Bloomberg que utilizem a mesma operadora – ITEM 1, e;').
et_provenance('c113_2021_et_00056','et_ocs_113_2021',paragraphs([56])).
et_provenance_page('c113_2021_et_00056','et_ocs_113_2021',pages([28])).
et_clause_scope('c113_2021_et_00056','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00057','ET 4.3.1.1.1','4.3.1.1.1. Caso a operadora não tenha um trunk MetroEthernet já instalado na Bloomberg, deverá entregar na ponta da Bloomberg um circuito no Meet-me room do Data Center Equinix e informar a porta que será utilizada para interconexão com a sala da Bloomberg. A operadora deverá possuir dupla abordagem através de fibras redundantes no Data Center Equinix e a interface óptica em fibra monomodo com conector LC com capacidade mínima de 1Gbps (um Gigabit por segundo)').
clause_of('c113_2021_et_00057','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',57,'4.3.1.1.1. Caso a operadora não tenha um trunk MetroEthernet já instalado na Bloomberg, deverá entregar na ponta da Bloomberg um circuito no Meet-me room do Data Center Equinix e informar a porta que será utilizada para interconexão com a sala da Bloomberg. A operadora deverá possuir dupla abordagem através de fibras redundantes no Data Center Equinix e a interface óptica em fibra monomodo com conector LC com capacidade mínima de 1Gbps (um Gigabit por segundo)').
et_source_item('et_ocs_113_2021',57,'4.3.1.1.1').
et_source_location('et_ocs_113_2021',57,pages([28])).
et_specification('et_ocs_113_2021',57,'dedicated_bloomberg_access_network','documented_item','4.3.1.1.1. Caso a operadora não tenha um trunk MetroEthernet já instalado na Bloomberg, deverá entregar na ponta da Bloomberg um circuito no Meet-me room do Data Center Equinix e informar a porta que será utilizada para interconexão com a sala da Bloomberg. A operadora deverá possuir dupla abordagem através de fibras redundantes no Data Center Equinix e a interface óptica em fibra monomodo com conector LC com capacidade mínima de 1Gbps (um Gigabit por segundo)').
et_provenance('c113_2021_et_00057','et_ocs_113_2021',paragraphs([57])).
et_provenance_page('c113_2021_et_00057','et_ocs_113_2021',pages([28])).
et_clause_scope('c113_2021_et_00057','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00058','ET 4.3.1.2','4.3.1.2. 1 (um) canal de comunicação MetroEthernet Layer2 de acordo com especificações Carrier Ethernet do MEF (Metro Ethernet Forum) de 20 Mbps (vinte Megabits por segundo) com MTU de 1500 bytes sendo a interface de entrega na ponta BNDES (Localidade B do item 3), do tipo elétrica RJ45 ou óptica do tipo LC Duplex, com capacidade de 1Gpbs (um Gigabit por segundo) com a auto negociação habilitada e a interface de entrega na ponta Bloomberg (Data Center Equinix, Rua Voluntários da Pátria, 360, 7º andar, Botafogo, Rio de Janeiro - RJ) configurada como uma VLAN dentro de um trunk de, no mínimo, 1Gbps (um Gigabit por segundo) ou 100Mbps (cem Megabits por segundo), já existente, conectado à Bloomberg, ou sobre novo trunk, caso a operadora não possua um instalado, sendo em ambos os casos este circuito compartilhado com outros clientes Bloomberg que utilizem a mesma operadora – ITEM 2, e;').
clause_of('c113_2021_et_00058','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',58,'4.3.1.2. 1 (um) canal de comunicação MetroEthernet Layer2 de acordo com especificações Carrier Ethernet do MEF (Metro Ethernet Forum) de 20 Mbps (vinte Megabits por segundo) com MTU de 1500 bytes sendo a interface de entrega na ponta BNDES (Localidade B do item 3), do tipo elétrica RJ45 ou óptica do tipo LC Duplex, com capacidade de 1Gpbs (um Gigabit por segundo) com a auto negociação habilitada e a interface de entrega na ponta Bloomberg (Data Center Equinix, Rua Voluntários da Pátria, 360, 7º andar, Botafogo, Rio de Janeiro - RJ) configurada como uma VLAN dentro de um trunk de, no mínimo, 1Gbps (um Gigabit por segundo) ou 100Mbps (cem Megabits por segundo), já existente, conectado à Bloomberg, ou sobre novo trunk, caso a operadora não possua um instalado, sendo em ambos os casos este circuito compartilhado com outros clientes Bloomberg que utilizem a mesma operadora – ITEM 2, e;').
et_source_item('et_ocs_113_2021',58,'4.3.1.2').
et_source_location('et_ocs_113_2021',58,pages([28])).
et_specification('et_ocs_113_2021',58,'dedicated_bloomberg_access_network','documented_item','4.3.1.2. 1 (um) canal de comunicação MetroEthernet Layer2 de acordo com especificações Carrier Ethernet do MEF (Metro Ethernet Forum) de 20 Mbps (vinte Megabits por segundo) com MTU de 1500 bytes sendo a interface de entrega na ponta BNDES (Localidade B do item 3), do tipo elétrica RJ45 ou óptica do tipo LC Duplex, com capacidade de 1Gpbs (um Gigabit por segundo) com a auto negociação habilitada e a interface de entrega na ponta Bloomberg (Data Center Equinix, Rua Voluntários da Pátria, 360, 7º andar, Botafogo, Rio de Janeiro - RJ) configurada como uma VLAN dentro de um trunk de, no mínimo, 1Gbps (um Gigabit por segundo) ou 100Mbps (cem Megabits por segundo), já existente, conectado à Bloomberg, ou sobre novo trunk, caso a operadora não possua um instalado, sendo em ambos os casos este circuito compartilhado com outros clientes Bloomberg que utilizem a mesma operadora – ITEM 2, e;').
et_provenance('c113_2021_et_00058','et_ocs_113_2021',paragraphs([58])).
et_provenance_page('c113_2021_et_00058','et_ocs_113_2021',pages([28])).
et_clause_scope('c113_2021_et_00058','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00059','ET 4.3.1.2.1','4.3.1.2.1. Caso a operadora não tenha um trunk MetroEthernet já instalado na Bloomberg, deverá entregar na ponta da Bloomberg um circuito no Meet-me room do Data Center Equinix e informar a porta que será utilizada para interconexão com a sala da Bloomberg. A operadora deverá possuir dupla abordagem através de fibras redundantes no Data Center Equinix e a interface óptica em fibra monomodo com conector LC com').
clause_of('c113_2021_et_00059','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',59,'4.3.1.2.1. Caso a operadora não tenha um trunk MetroEthernet já instalado na Bloomberg, deverá entregar na ponta da Bloomberg um circuito no Meet-me room do Data Center Equinix e informar a porta que será utilizada para interconexão com a sala da Bloomberg. A operadora deverá possuir dupla abordagem através de fibras redundantes no Data Center Equinix e a interface óptica em fibra monomodo com conector LC com').
et_source_item('et_ocs_113_2021',59,'4.3.1.2.1').
et_source_location('et_ocs_113_2021',59,pages([28])).
et_specification('et_ocs_113_2021',59,'dedicated_bloomberg_access_network','documented_item','4.3.1.2.1. Caso a operadora não tenha um trunk MetroEthernet já instalado na Bloomberg, deverá entregar na ponta da Bloomberg um circuito no Meet-me room do Data Center Equinix e informar a porta que será utilizada para interconexão com a sala da Bloomberg. A operadora deverá possuir dupla abordagem através de fibras redundantes no Data Center Equinix e a interface óptica em fibra monomodo com conector LC com').
et_provenance('c113_2021_et_00059','et_ocs_113_2021',paragraphs([59])).
et_provenance_page('c113_2021_et_00059','et_ocs_113_2021',pages([28])).
et_clause_scope('c113_2021_et_00059','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00060','ET 4.3.1.2.1','capacidade mínima de 1Gbps (um Gigabit por segundo)').
clause_of('c113_2021_et_00060','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',60,'capacidade mínima de 1Gbps (um Gigabit por segundo)').
et_source_item('et_ocs_113_2021',60,'pagina_29').
et_source_location('et_ocs_113_2021',60,pages([29])).
et_specification('et_ocs_113_2021',60,'dedicated_bloomberg_access_network','documented_item','capacidade mínima de 1Gbps (um Gigabit por segundo)').
et_provenance('c113_2021_et_00060','et_ocs_113_2021',paragraphs([60])).
et_provenance_page('c113_2021_et_00060','et_ocs_113_2021',pages([29])).
et_clause_scope('c113_2021_et_00060','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00061','ET 4.3.2','4.3.2. As larguras de banda de ACESSO BLOOMBERG listadas no subitem').
clause_of('c113_2021_et_00061','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',61,'4.3.2. As larguras de banda de ACESSO BLOOMBERG listadas no subitem').
et_source_item('et_ocs_113_2021',61,'4.3.2').
et_source_location('et_ocs_113_2021',61,pages([29])).
et_specification('et_ocs_113_2021',61,'dedicated_bloomberg_access_network','documented_item','4.3.2. As larguras de banda de ACESSO BLOOMBERG listadas no subitem').
et_provenance('c113_2021_et_00061','et_ocs_113_2021',paragraphs([61])).
et_provenance_page('c113_2021_et_00061','et_ocs_113_2021',pages([29])).
et_clause_scope('c113_2021_et_00061','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00062','ET 4.3.1','4.3.1 são os valores líquidos que deverão ser entregues ao BNDES, na porta WAN, do respectivo roteador, considerando o overhead do padrão Ethernet.').
clause_of('c113_2021_et_00062','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',62,'4.3.1 são os valores líquidos que deverão ser entregues ao BNDES, na porta WAN, do respectivo roteador, considerando o overhead do padrão Ethernet.').
et_source_item('et_ocs_113_2021',62,'4.3.1').
et_source_location('et_ocs_113_2021',62,pages([29])).
et_specification('et_ocs_113_2021',62,'dedicated_bloomberg_access_network','documented_item','4.3.1 são os valores líquidos que deverão ser entregues ao BNDES, na porta WAN, do respectivo roteador, considerando o overhead do padrão Ethernet.').
et_provenance('c113_2021_et_00062','et_ocs_113_2021',paragraphs([62])).
et_provenance_page('c113_2021_et_00062','et_ocs_113_2021',pages([29])).
et_clause_scope('c113_2021_et_00062','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00063','ET 4.3.3','4.3.3. Qualquer overhead da porta WAN e do backbone deverá ser contemplado por cada CONTRATADA como banda adicional.').
clause_of('c113_2021_et_00063','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',63,'4.3.3. Qualquer overhead da porta WAN e do backbone deverá ser contemplado por cada CONTRATADA como banda adicional.').
et_source_item('et_ocs_113_2021',63,'4.3.3').
et_source_location('et_ocs_113_2021',63,pages([29])).
et_specification('et_ocs_113_2021',63,'dedicated_bloomberg_access_network','documented_item','4.3.3. Qualquer overhead da porta WAN e do backbone deverá ser contemplado por cada CONTRATADA como banda adicional.').
et_provenance('c113_2021_et_00063','et_ocs_113_2021',paragraphs([63])).
et_provenance_page('c113_2021_et_00063','et_ocs_113_2021',pages([29])).
et_clause_scope('c113_2021_et_00063','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00064','ET 4.3.4','4.3.4. As CONTRATADAS não poderão realizar qualquer limitação de tipo de tráfego ou banda por tipo de tráfego sem solicitação do BNDES.').
clause_of('c113_2021_et_00064','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',64,'4.3.4. As CONTRATADAS não poderão realizar qualquer limitação de tipo de tráfego ou banda por tipo de tráfego sem solicitação do BNDES.').
et_source_item('et_ocs_113_2021',64,'4.3.4').
et_source_location('et_ocs_113_2021',64,pages([29])).
et_specification('et_ocs_113_2021',64,'dedicated_bloomberg_access_network','documented_item','4.3.4. As CONTRATADAS não poderão realizar qualquer limitação de tipo de tráfego ou banda por tipo de tráfego sem solicitação do BNDES.').
et_provenance('c113_2021_et_00064','et_ocs_113_2021',paragraphs([64])).
et_provenance_page('c113_2021_et_00064','et_ocs_113_2021',pages([29])).
et_clause_scope('c113_2021_et_00064','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00065','ET 4.3.5','4.3.5. Não será necessário o fornecimento de roteadores, apenas do canal de comunicação ponto a ponto fornecido por cada CONTRATADA.').
clause_of('c113_2021_et_00065','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',65,'4.3.5. Não será necessário o fornecimento de roteadores, apenas do canal de comunicação ponto a ponto fornecido por cada CONTRATADA.').
et_source_item('et_ocs_113_2021',65,'4.3.5').
et_source_location('et_ocs_113_2021',65,pages([29])).
et_specification('et_ocs_113_2021',65,'dedicated_bloomberg_access_network','documented_item','4.3.5. Não será necessário o fornecimento de roteadores, apenas do canal de comunicação ponto a ponto fornecido por cada CONTRATADA.').
et_provenance('c113_2021_et_00065','et_ocs_113_2021',paragraphs([65])).
et_provenance_page('c113_2021_et_00065','et_ocs_113_2021',pages([29])).
et_clause_scope('c113_2021_et_00065','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00066','ET 4.4','4.4. NÍVEIS DE SERVIÇO (NS)').
clause_of('c113_2021_et_00066','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',66,'4.4. NÍVEIS DE SERVIÇO (NS)').
et_source_item('et_ocs_113_2021',66,'4.4').
et_source_location('et_ocs_113_2021',66,pages([29])).
et_specification('et_ocs_113_2021',66,'dedicated_bloomberg_access_network','documented_item','4.4. NÍVEIS DE SERVIÇO (NS)').
et_provenance('c113_2021_et_00066','et_ocs_113_2021',paragraphs([66])).
et_provenance_page('c113_2021_et_00066','et_ocs_113_2021',pages([29])).
et_clause_scope('c113_2021_et_00066','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00067','ET 4.4.1','4.4.1. CONDIÇÕES GERAIS').
clause_of('c113_2021_et_00067','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',67,'4.4.1. CONDIÇÕES GERAIS').
et_source_item('et_ocs_113_2021',67,'4.4.1').
et_source_location('et_ocs_113_2021',67,pages([29])).
et_specification('et_ocs_113_2021',67,'dedicated_bloomberg_access_network','documented_item','4.4.1. CONDIÇÕES GERAIS').
et_provenance('c113_2021_et_00067','et_ocs_113_2021',paragraphs([67])).
et_provenance_page('c113_2021_et_00067','et_ocs_113_2021',pages([29])).
et_clause_scope('c113_2021_et_00067','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00068','ET 4.4.1.1','4.4.1.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
clause_of('c113_2021_et_00068','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',68,'4.4.1.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
et_source_item('et_ocs_113_2021',68,'4.4.1.1').
et_source_location('et_ocs_113_2021',68,pages([29])).
et_specification('et_ocs_113_2021',68,'dedicated_bloomberg_access_network','documented_item','4.4.1.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
et_provenance('c113_2021_et_00068','et_ocs_113_2021',paragraphs([68])).
et_provenance_page('c113_2021_et_00068','et_ocs_113_2021',pages([29])).
et_clause_scope('c113_2021_et_00068','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00069','ET 4.4.1.2','4.4.1.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a execução dos serviços de ACESSO BLOOMBERG, com os respectivos descontos, tanto para os casos de inconformidade com os indicadores de desempenho enumerados no subitem 4.4.1.4, como para os casos de inconformidade dos chamados para manutenção destes serviços a que se refere o subitem').
clause_of('c113_2021_et_00069','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',69,'4.4.1.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a execução dos serviços de ACESSO BLOOMBERG, com os respectivos descontos, tanto para os casos de inconformidade com os indicadores de desempenho enumerados no subitem 4.4.1.4, como para os casos de inconformidade dos chamados para manutenção destes serviços a que se refere o subitem').
et_source_item('et_ocs_113_2021',69,'4.4.1.2').
et_source_location('et_ocs_113_2021',69,pages([29])).
et_specification('et_ocs_113_2021',69,'dedicated_bloomberg_access_network','documented_item','4.4.1.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a execução dos serviços de ACESSO BLOOMBERG, com os respectivos descontos, tanto para os casos de inconformidade com os indicadores de desempenho enumerados no subitem 4.4.1.4, como para os casos de inconformidade dos chamados para manutenção destes serviços a que se refere o subitem').
et_provenance('c113_2021_et_00069','et_ocs_113_2021',paragraphs([69])).
et_provenance_page('c113_2021_et_00069','et_ocs_113_2021',pages([29])).
et_clause_scope('c113_2021_et_00069','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00070','ET 4.4.1.5','4.4.1.5.').
clause_of('c113_2021_et_00070','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',70,'4.4.1.5.').
et_source_item('et_ocs_113_2021',70,'4.4.1.5').
et_source_location('et_ocs_113_2021',70,pages([29])).
et_specification('et_ocs_113_2021',70,'dedicated_bloomberg_access_network','documented_item','4.4.1.5.').
et_provenance('c113_2021_et_00070','et_ocs_113_2021',paragraphs([70])).
et_provenance_page('c113_2021_et_00070','et_ocs_113_2021',pages([29])).
et_clause_scope('c113_2021_et_00070','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00071','ET 4.4.1.3','4.4.1.3. A inobservância das metas a que se referem os indicadores de desempenho da REDE BLOOMBERG citados no subitem 4.4.1.4 e a inobservância da Prioridade e ao Tempo de Resolução da tabela do subitem 4.4.1.6 implicam aplicação dos ajustes de pagamento citados no subitem 4.8.1.').
clause_of('c113_2021_et_00071','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',71,'4.4.1.3. A inobservância das metas a que se referem os indicadores de desempenho da REDE BLOOMBERG citados no subitem 4.4.1.4 e a inobservância da Prioridade e ao Tempo de Resolução da tabela do subitem 4.4.1.6 implicam aplicação dos ajustes de pagamento citados no subitem 4.8.1.').
et_source_item('et_ocs_113_2021',71,'4.4.1.3').
et_source_location('et_ocs_113_2021',71,pages([29])).
et_specification('et_ocs_113_2021',71,'dedicated_bloomberg_access_network','documented_item','4.4.1.3. A inobservância das metas a que se referem os indicadores de desempenho da REDE BLOOMBERG citados no subitem 4.4.1.4 e a inobservância da Prioridade e ao Tempo de Resolução da tabela do subitem 4.4.1.6 implicam aplicação dos ajustes de pagamento citados no subitem 4.8.1.').
et_provenance('c113_2021_et_00071','et_ocs_113_2021',paragraphs([71])).
et_provenance_page('c113_2021_et_00071','et_ocs_113_2021',pages([29])).
et_clause_scope('c113_2021_et_00071','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00072','ET 4.4.1.4','4.4.1.4. O serviço de ACESSO BLOOMBERG implantado por cada CONTRATADA deve respeitar as metas estabelecidas nos indicadores de desempenho Índice de Disponibilidade (subitem 4.4.3) que estão previstos nestas especificações técnicas.').
clause_of('c113_2021_et_00072','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',72,'4.4.1.4. O serviço de ACESSO BLOOMBERG implantado por cada CONTRATADA deve respeitar as metas estabelecidas nos indicadores de desempenho Índice de Disponibilidade (subitem 4.4.3) que estão previstos nestas especificações técnicas.').
et_source_item('et_ocs_113_2021',72,'4.4.1.4').
et_source_location('et_ocs_113_2021',72,pages([29])).
et_specification('et_ocs_113_2021',72,'dedicated_bloomberg_access_network','documented_item','4.4.1.4. O serviço de ACESSO BLOOMBERG implantado por cada CONTRATADA deve respeitar as metas estabelecidas nos indicadores de desempenho Índice de Disponibilidade (subitem 4.4.3) que estão previstos nestas especificações técnicas.').
et_provenance('c113_2021_et_00072','et_ocs_113_2021',paragraphs([72])).
et_provenance_page('c113_2021_et_00072','et_ocs_113_2021',pages([29])).
et_clause_scope('c113_2021_et_00072','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00073','ET 4.4.1.5','4.4.1.5. Além dos indicadores de desempenho, os Níveis de Serviço estabelecidos apresentam faixas com referência à Prioridade e ao Tempo de Resolução dos chamados, quer sejam abertos diretamente pelo BNDES, quer sejam abertos indiretamente via o serviço de gerência proativa.').
clause_of('c113_2021_et_00073','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',73,'4.4.1.5. Além dos indicadores de desempenho, os Níveis de Serviço estabelecidos apresentam faixas com referência à Prioridade e ao Tempo de Resolução dos chamados, quer sejam abertos diretamente pelo BNDES, quer sejam abertos indiretamente via o serviço de gerência proativa.').
et_source_item('et_ocs_113_2021',73,'4.4.1.5').
et_source_location('et_ocs_113_2021',73,pages([29])).
et_specification('et_ocs_113_2021',73,'dedicated_bloomberg_access_network','documented_item','4.4.1.5. Além dos indicadores de desempenho, os Níveis de Serviço estabelecidos apresentam faixas com referência à Prioridade e ao Tempo de Resolução dos chamados, quer sejam abertos diretamente pelo BNDES, quer sejam abertos indiretamente via o serviço de gerência proativa.').
et_provenance('c113_2021_et_00073','et_ocs_113_2021',paragraphs([73])).
et_provenance_page('c113_2021_et_00073','et_ocs_113_2021',pages([29])).
et_clause_scope('c113_2021_et_00073','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00074','ET 4.4.1.6','4.4.1.6. Os critérios que serão utilizados pela Equipe Técnica de Acompanhamento dos Serviços para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Tempo de Resolução Nível 0 Até 6 (seis) horas corridas Nível 1 Até 1 (um) dia corrido Nível 2 Até 3 (três) dias corridos Nível 3 Até 30 (trinta) dias corridos Nível 4 Até 60 (sessenta) dias corridos').
clause_of('c113_2021_et_00074','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',74,'4.4.1.6. Os critérios que serão utilizados pela Equipe Técnica de Acompanhamento dos Serviços para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Tempo de Resolução Nível 0 Até 6 (seis) horas corridas Nível 1 Até 1 (um) dia corrido Nível 2 Até 3 (três) dias corridos Nível 3 Até 30 (trinta) dias corridos Nível 4 Até 60 (sessenta) dias corridos').
et_source_item('et_ocs_113_2021',74,'4.4.1.6').
et_source_location('et_ocs_113_2021',74,pages([30])).
et_specification('et_ocs_113_2021',74,'dedicated_bloomberg_access_network','documented_item','4.4.1.6. Os critérios que serão utilizados pela Equipe Técnica de Acompanhamento dos Serviços para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Tempo de Resolução Nível 0 Até 6 (seis) horas corridas Nível 1 Até 1 (um) dia corrido Nível 2 Até 3 (três) dias corridos Nível 3 Até 30 (trinta) dias corridos Nível 4 Até 60 (sessenta) dias corridos').
et_provenance('c113_2021_et_00074','et_ocs_113_2021',paragraphs([74])).
et_provenance_page('c113_2021_et_00074','et_ocs_113_2021',pages([30])).
et_clause_scope('c113_2021_et_00074','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00075','ET 4.4.1.6.1','4.4.1.6.1. A coluna Tempo de Resolução indica o tempo máximo para a resolução do problema, a partir da abertura do chamado pelo BNDES.').
clause_of('c113_2021_et_00075','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',75,'4.4.1.6.1. A coluna Tempo de Resolução indica o tempo máximo para a resolução do problema, a partir da abertura do chamado pelo BNDES.').
et_source_item('et_ocs_113_2021',75,'4.4.1.6.1').
et_source_location('et_ocs_113_2021',75,pages([30])).
et_specification('et_ocs_113_2021',75,'dedicated_bloomberg_access_network','documented_item','4.4.1.6.1. A coluna Tempo de Resolução indica o tempo máximo para a resolução do problema, a partir da abertura do chamado pelo BNDES.').
et_provenance('c113_2021_et_00075','et_ocs_113_2021',paragraphs([75])).
et_provenance_page('c113_2021_et_00075','et_ocs_113_2021',pages([30])).
et_clause_scope('c113_2021_et_00075','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00076','ET 4.4.1.7','4.4.1.7. Os chamados relacionados na tabela apresentada no subitem 4.4.1.6 foram definidos segundo prioridades crescentes que variam de 0 a 4, as quais foram categorizadas pelo BNDES para atender às suas necessidades de Tempo de Resolução. Quanto mais prioritário for o chamado, menor será o Tempo de Resolução. A interrupção do serviço será considerada como chamado de Prioridade Nível 0, conforme tabela do item 4.5.5.').
clause_of('c113_2021_et_00076','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',76,'4.4.1.7. Os chamados relacionados na tabela apresentada no subitem 4.4.1.6 foram definidos segundo prioridades crescentes que variam de 0 a 4, as quais foram categorizadas pelo BNDES para atender às suas necessidades de Tempo de Resolução. Quanto mais prioritário for o chamado, menor será o Tempo de Resolução. A interrupção do serviço será considerada como chamado de Prioridade Nível 0, conforme tabela do item 4.5.5.').
et_source_item('et_ocs_113_2021',76,'4.4.1.7').
et_source_location('et_ocs_113_2021',76,pages([30])).
et_specification('et_ocs_113_2021',76,'dedicated_bloomberg_access_network','documented_item','4.4.1.7. Os chamados relacionados na tabela apresentada no subitem 4.4.1.6 foram definidos segundo prioridades crescentes que variam de 0 a 4, as quais foram categorizadas pelo BNDES para atender às suas necessidades de Tempo de Resolução. Quanto mais prioritário for o chamado, menor será o Tempo de Resolução. A interrupção do serviço será considerada como chamado de Prioridade Nível 0, conforme tabela do item 4.5.5.').
et_provenance('c113_2021_et_00076','et_ocs_113_2021',paragraphs([76])).
et_provenance_page('c113_2021_et_00076','et_ocs_113_2021',pages([30])).
et_clause_scope('c113_2021_et_00076','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00077','ET 4.4.1.8','4.4.1.8. Os chamados de nível 2 a 4, baseados em dias corridos, consideram que o dia de abertura do chamado deverá ser computado como 1 (um) dia corrido, qualquer que seja o horário de sua abertura.').
clause_of('c113_2021_et_00077','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',77,'4.4.1.8. Os chamados de nível 2 a 4, baseados em dias corridos, consideram que o dia de abertura do chamado deverá ser computado como 1 (um) dia corrido, qualquer que seja o horário de sua abertura.').
et_source_item('et_ocs_113_2021',77,'4.4.1.8').
et_source_location('et_ocs_113_2021',77,pages([30])).
et_specification('et_ocs_113_2021',77,'dedicated_bloomberg_access_network','documented_item','4.4.1.8. Os chamados de nível 2 a 4, baseados em dias corridos, consideram que o dia de abertura do chamado deverá ser computado como 1 (um) dia corrido, qualquer que seja o horário de sua abertura.').
et_provenance('c113_2021_et_00077','et_ocs_113_2021',paragraphs([77])).
et_provenance_page('c113_2021_et_00077','et_ocs_113_2021',pages([30])).
et_clause_scope('c113_2021_et_00077','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00078','ET 4.4.1.9','4.4.1.9. As CONTRATADAS, durante o Tempo de Resolução dos chamados, não estarão desobrigadas do cumprimento dos indicadores de desempenho citados no subitem 4.4.1.4, bem como não poderão considerar qualquer parcela deste tempo para mudança na apuração e avaliação destes indicadores ou de suas metas.').
clause_of('c113_2021_et_00078','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',78,'4.4.1.9. As CONTRATADAS, durante o Tempo de Resolução dos chamados, não estarão desobrigadas do cumprimento dos indicadores de desempenho citados no subitem 4.4.1.4, bem como não poderão considerar qualquer parcela deste tempo para mudança na apuração e avaliação destes indicadores ou de suas metas.').
et_source_item('et_ocs_113_2021',78,'4.4.1.9').
et_source_location('et_ocs_113_2021',78,pages([30])).
et_specification('et_ocs_113_2021',78,'dedicated_bloomberg_access_network','documented_item','4.4.1.9. As CONTRATADAS, durante o Tempo de Resolução dos chamados, não estarão desobrigadas do cumprimento dos indicadores de desempenho citados no subitem 4.4.1.4, bem como não poderão considerar qualquer parcela deste tempo para mudança na apuração e avaliação destes indicadores ou de suas metas.').
et_provenance('c113_2021_et_00078','et_ocs_113_2021',paragraphs([78])).
et_provenance_page('c113_2021_et_00078','et_ocs_113_2021',pages([30])).
et_clause_scope('c113_2021_et_00078','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00079','ET 4.4.1.10','4.4.1.10. Na abertura do chamado, as CONTRATADAS não poderão questionar a classificação inicial realizada pelo BNDES, devendo observar o Tempo de Resolução elencado.').
clause_of('c113_2021_et_00079','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',79,'4.4.1.10. Na abertura do chamado, as CONTRATADAS não poderão questionar a classificação inicial realizada pelo BNDES, devendo observar o Tempo de Resolução elencado.').
et_source_item('et_ocs_113_2021',79,'4.4.1.10').
et_source_location('et_ocs_113_2021',79,pages([30])).
et_specification('et_ocs_113_2021',79,'dedicated_bloomberg_access_network','documented_item','4.4.1.10. Na abertura do chamado, as CONTRATADAS não poderão questionar a classificação inicial realizada pelo BNDES, devendo observar o Tempo de Resolução elencado.').
et_provenance('c113_2021_et_00079','et_ocs_113_2021',paragraphs([79])).
et_provenance_page('c113_2021_et_00079','et_ocs_113_2021',pages([30])).
et_clause_scope('c113_2021_et_00079','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00080','ET 4.4.1.11','4.4.1.11. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c113_2021_et_00080','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',80,'4.4.1.11. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_113_2021',80,'4.4.1.11').
et_source_location('et_ocs_113_2021',80,pages([30])).
et_specification('et_ocs_113_2021',80,'dedicated_bloomberg_access_network','documented_item','4.4.1.11. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_provenance('c113_2021_et_00080','et_ocs_113_2021',paragraphs([80])).
et_provenance_page('c113_2021_et_00080','et_ocs_113_2021',pages([30])).
et_clause_scope('c113_2021_et_00080','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00081','ET 4.4.1.12','4.4.1.12. A extensão do tempo de atendimento do chamado poderá ser autorizada e realizada, a critério do BNDES, também após justificativas formais da CONTRATADA ou necessidade do BNDES.').
clause_of('c113_2021_et_00081','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',81,'4.4.1.12. A extensão do tempo de atendimento do chamado poderá ser autorizada e realizada, a critério do BNDES, também após justificativas formais da CONTRATADA ou necessidade do BNDES.').
et_source_item('et_ocs_113_2021',81,'4.4.1.12').
et_source_location('et_ocs_113_2021',81,pages([30])).
et_specification('et_ocs_113_2021',81,'dedicated_bloomberg_access_network','documented_item','4.4.1.12. A extensão do tempo de atendimento do chamado poderá ser autorizada e realizada, a critério do BNDES, também após justificativas formais da CONTRATADA ou necessidade do BNDES.').
et_provenance('c113_2021_et_00081','et_ocs_113_2021',paragraphs([81])).
et_provenance_page('c113_2021_et_00081','et_ocs_113_2021',pages([30])).
et_clause_scope('c113_2021_et_00081','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00082','ET 4.4.1.13','4.4.1.13. O tempo de resolução de um chamado corresponde ao prazo máximo para a solução de qualquer problema de').
clause_of('c113_2021_et_00082','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',82,'4.4.1.13. O tempo de resolução de um chamado corresponde ao prazo máximo para a solução de qualquer problema de').
et_source_item('et_ocs_113_2021',82,'4.4.1.13').
et_source_location('et_ocs_113_2021',82,pages([30])).
et_specification('et_ocs_113_2021',82,'dedicated_bloomberg_access_network','documented_item','4.4.1.13. O tempo de resolução de um chamado corresponde ao prazo máximo para a solução de qualquer problema de').
et_provenance('c113_2021_et_00082','et_ocs_113_2021',paragraphs([82])).
et_provenance_page('c113_2021_et_00082','et_ocs_113_2021',pages([30])).
et_clause_scope('c113_2021_et_00082','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00083','ET 4.4.1.13','inoperância nos canais de comunicação do ponto de acesso, seja ele decorrente de defeito físico do próprio canal ou de configuração de equipamentos de comunicação de dados, sendo considerado como um chamado de Nível 0, a partir da comunicação formal do BNDES à CONTRATADA ou pelo serviço de gerência proativa da respectiva CONTRATADA, e a sua conclusão.').
clause_of('c113_2021_et_00083','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',83,'inoperância nos canais de comunicação do ponto de acesso, seja ele decorrente de defeito físico do próprio canal ou de configuração de equipamentos de comunicação de dados, sendo considerado como um chamado de Nível 0, a partir da comunicação formal do BNDES à CONTRATADA ou pelo serviço de gerência proativa da respectiva CONTRATADA, e a sua conclusão.').
et_source_item('et_ocs_113_2021',83,'pagina_31').
et_source_location('et_ocs_113_2021',83,pages([31])).
et_specification('et_ocs_113_2021',83,'dedicated_bloomberg_access_network','documented_item','inoperância nos canais de comunicação do ponto de acesso, seja ele decorrente de defeito físico do próprio canal ou de configuração de equipamentos de comunicação de dados, sendo considerado como um chamado de Nível 0, a partir da comunicação formal do BNDES à CONTRATADA ou pelo serviço de gerência proativa da respectiva CONTRATADA, e a sua conclusão.').
et_provenance('c113_2021_et_00083','et_ocs_113_2021',paragraphs([83])).
et_provenance_page('c113_2021_et_00083','et_ocs_113_2021',pages([31])).
et_clause_scope('c113_2021_et_00083','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00084','ET 4.4.1.13.1','4.4.1.13.1. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) Falha em algum equipamento de propriedade do BNDES; b) Falha decorrente de procedimentos operacionais executados pelo BNDES; c) Falha de qualquer equipamento das CONTRATADAS que não possa ser corrigida por impossibilidade de acesso físico causada pelo BNDES (só deverá ser desconsiderado o tempo decorrido enquanto o BNDES não possibilitou o acesso); e d) Eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente negociada entre cada CONTRATADA e o BNDES.').
clause_of('c113_2021_et_00084','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',84,'4.4.1.13.1. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) Falha em algum equipamento de propriedade do BNDES; b) Falha decorrente de procedimentos operacionais executados pelo BNDES; c) Falha de qualquer equipamento das CONTRATADAS que não possa ser corrigida por impossibilidade de acesso físico causada pelo BNDES (só deverá ser desconsiderado o tempo decorrido enquanto o BNDES não possibilitou o acesso); e d) Eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente negociada entre cada CONTRATADA e o BNDES.').
et_source_item('et_ocs_113_2021',84,'4.4.1.13.1').
et_source_location('et_ocs_113_2021',84,pages([31])).
et_specification('et_ocs_113_2021',84,'dedicated_bloomberg_access_network','documented_item','4.4.1.13.1. A violação de qualquer um dos níveis de serviço só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: a) Falha em algum equipamento de propriedade do BNDES; b) Falha decorrente de procedimentos operacionais executados pelo BNDES; c) Falha de qualquer equipamento das CONTRATADAS que não possa ser corrigida por impossibilidade de acesso físico causada pelo BNDES (só deverá ser desconsiderado o tempo decorrido enquanto o BNDES não possibilitou o acesso); e d) Eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente negociada entre cada CONTRATADA e o BNDES.').
et_provenance('c113_2021_et_00084','et_ocs_113_2021',paragraphs([84])).
et_provenance_page('c113_2021_et_00084','et_ocs_113_2021',pages([31])).
et_clause_scope('c113_2021_et_00084','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00085','ET 4.4.1.14','4.4.1.14. Os tempos estabelecidos nos Níveis de Serviço têm como base, para fins de contabilização, o tempo consumido dentro do horário estabelecido, na forma do subitem').
clause_of('c113_2021_et_00085','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',85,'4.4.1.14. Os tempos estabelecidos nos Níveis de Serviço têm como base, para fins de contabilização, o tempo consumido dentro do horário estabelecido, na forma do subitem').
et_source_item('et_ocs_113_2021',85,'4.4.1.14').
et_source_location('et_ocs_113_2021',85,pages([31])).
et_specification('et_ocs_113_2021',85,'dedicated_bloomberg_access_network','documented_item','4.4.1.14. Os tempos estabelecidos nos Níveis de Serviço têm como base, para fins de contabilização, o tempo consumido dentro do horário estabelecido, na forma do subitem').
et_provenance('c113_2021_et_00085','et_ocs_113_2021',paragraphs([85])).
et_provenance_page('c113_2021_et_00085','et_ocs_113_2021',pages([31])).
et_clause_scope('c113_2021_et_00085','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00086','ET 4.4.2.1','4.4.2.1.').
clause_of('c113_2021_et_00086','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',86,'4.4.2.1.').
et_source_item('et_ocs_113_2021',86,'4.4.2.1').
et_source_location('et_ocs_113_2021',86,pages([31])).
et_specification('et_ocs_113_2021',86,'dedicated_bloomberg_access_network','documented_item','4.4.2.1.').
et_provenance('c113_2021_et_00086','et_ocs_113_2021',paragraphs([86])).
et_provenance_page('c113_2021_et_00086','et_ocs_113_2021',pages([31])).
et_clause_scope('c113_2021_et_00086','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00087','ET 4.4.1.15','4.4.1.15. No momento de encerramento de cada chamado, a respectiva CONTRATADA deverá notificar o Gestor do Contrato ou um dos membros da Equipe Técnica de Acompanhamento dos Serviços, por meio de uma mensagem de correio eletrônico e por meio de contato telefônico. O gestor irá fornecer um ou mais e-mails e telefones para esse fim. Poderá incluir telefones e e-mails da Central de Monitoração do BNDES.').
clause_of('c113_2021_et_00087','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',87,'4.4.1.15. No momento de encerramento de cada chamado, a respectiva CONTRATADA deverá notificar o Gestor do Contrato ou um dos membros da Equipe Técnica de Acompanhamento dos Serviços, por meio de uma mensagem de correio eletrônico e por meio de contato telefônico. O gestor irá fornecer um ou mais e-mails e telefones para esse fim. Poderá incluir telefones e e-mails da Central de Monitoração do BNDES.').
et_source_item('et_ocs_113_2021',87,'4.4.1.15').
et_source_location('et_ocs_113_2021',87,pages([31])).
et_specification('et_ocs_113_2021',87,'dedicated_bloomberg_access_network','documented_item','4.4.1.15. No momento de encerramento de cada chamado, a respectiva CONTRATADA deverá notificar o Gestor do Contrato ou um dos membros da Equipe Técnica de Acompanhamento dos Serviços, por meio de uma mensagem de correio eletrônico e por meio de contato telefônico. O gestor irá fornecer um ou mais e-mails e telefones para esse fim. Poderá incluir telefones e e-mails da Central de Monitoração do BNDES.').
et_provenance('c113_2021_et_00087','et_ocs_113_2021',paragraphs([87])).
et_provenance_page('c113_2021_et_00087','et_ocs_113_2021',pages([31])).
et_clause_scope('c113_2021_et_00087','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00088','ET 4.4.2','4.4.2. REGIME DE OPERAÇÃO').
clause_of('c113_2021_et_00088','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',88,'4.4.2. REGIME DE OPERAÇÃO').
et_source_item('et_ocs_113_2021',88,'4.4.2').
et_source_location('et_ocs_113_2021',88,pages([31])).
et_specification('et_ocs_113_2021',88,'dedicated_bloomberg_access_network','documented_item','4.4.2. REGIME DE OPERAÇÃO').
et_provenance('c113_2021_et_00088','et_ocs_113_2021',paragraphs([88])).
et_provenance_page('c113_2021_et_00088','et_ocs_113_2021',pages([31])).
et_clause_scope('c113_2021_et_00088','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00089','ET 4.4.2.1','4.4.2.1. O serviço de ACESSO BLOOMBERG deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados.').
clause_of('c113_2021_et_00089','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',89,'4.4.2.1. O serviço de ACESSO BLOOMBERG deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados.').
et_source_item('et_ocs_113_2021',89,'4.4.2.1').
et_source_location('et_ocs_113_2021',89,pages([31])).
et_specification('et_ocs_113_2021',89,'dedicated_bloomberg_access_network','documented_item','4.4.2.1. O serviço de ACESSO BLOOMBERG deverá estar em operação 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados.').
et_provenance('c113_2021_et_00089','et_ocs_113_2021',paragraphs([89])).
et_provenance_page('c113_2021_et_00089','et_ocs_113_2021',pages([31])).
et_clause_scope('c113_2021_et_00089','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00090','ET 4.4.2.2','4.4.2.2. Caso haja necessidade de realizar manutenção preventiva com a presença de um técnico da CONTRATADA nas instalações do BNDES, a CONTRATADA deverá avisar ao BNDES com 5 (cinco) dias úteis de antecedência da').
clause_of('c113_2021_et_00090','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',90,'4.4.2.2. Caso haja necessidade de realizar manutenção preventiva com a presença de um técnico da CONTRATADA nas instalações do BNDES, a CONTRATADA deverá avisar ao BNDES com 5 (cinco) dias úteis de antecedência da').
et_source_item('et_ocs_113_2021',90,'4.4.2.2').
et_source_location('et_ocs_113_2021',90,pages([31])).
et_specification('et_ocs_113_2021',90,'dedicated_bloomberg_access_network','documented_item','4.4.2.2. Caso haja necessidade de realizar manutenção preventiva com a presença de um técnico da CONTRATADA nas instalações do BNDES, a CONTRATADA deverá avisar ao BNDES com 5 (cinco) dias úteis de antecedência da').
et_provenance('c113_2021_et_00090','et_ocs_113_2021',paragraphs([90])).
et_provenance_page('c113_2021_et_00090','et_ocs_113_2021',pages([31])).
et_clause_scope('c113_2021_et_00090','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00091','ET 4.4.2.2','data proposta para a realização do serviço, data que deverá ser ratificada por um dos membros da Equipe Técnica de Acompanhamento dos Serviços.').
clause_of('c113_2021_et_00091','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',91,'data proposta para a realização do serviço, data que deverá ser ratificada por um dos membros da Equipe Técnica de Acompanhamento dos Serviços.').
et_source_item('et_ocs_113_2021',91,'pagina_32').
et_source_location('et_ocs_113_2021',91,pages([32])).
et_specification('et_ocs_113_2021',91,'dedicated_bloomberg_access_network','documented_item','data proposta para a realização do serviço, data que deverá ser ratificada por um dos membros da Equipe Técnica de Acompanhamento dos Serviços.').
et_provenance('c113_2021_et_00091','et_ocs_113_2021',paragraphs([91])).
et_provenance_page('c113_2021_et_00091','et_ocs_113_2021',pages([32])).
et_clause_scope('c113_2021_et_00091','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00092','ET 4.4.3','4.4.3. ÍNDICE DE DISPONIBILIDADE DOS SERVIÇOS').
clause_of('c113_2021_et_00092','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',92,'4.4.3. ÍNDICE DE DISPONIBILIDADE DOS SERVIÇOS').
et_source_item('et_ocs_113_2021',92,'4.4.3').
et_source_location('et_ocs_113_2021',92,pages([32])).
et_specification('et_ocs_113_2021',92,'dedicated_bloomberg_access_network','documented_item','4.4.3. ÍNDICE DE DISPONIBILIDADE DOS SERVIÇOS').
et_provenance('c113_2021_et_00092','et_ocs_113_2021',paragraphs([92])).
et_provenance_page('c113_2021_et_00092','et_ocs_113_2021',pages([32])).
et_clause_scope('c113_2021_et_00092','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00093','ET 4.4.3.1','4.4.3.1. O Índice de Disponibilidade Mensal de cada porta dos pontos de acesso dos canais de comunicação descritos no subitem 4.3.1 deverá ser de, no mínimo, 90% (noventa por cento).').
clause_of('c113_2021_et_00093','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',93,'4.4.3.1. O Índice de Disponibilidade Mensal de cada porta dos pontos de acesso dos canais de comunicação descritos no subitem 4.3.1 deverá ser de, no mínimo, 90% (noventa por cento).').
et_source_item('et_ocs_113_2021',93,'4.4.3.1').
et_source_location('et_ocs_113_2021',93,pages([32])).
et_specification('et_ocs_113_2021',93,'dedicated_bloomberg_access_network','documented_item','4.4.3.1. O Índice de Disponibilidade Mensal de cada porta dos pontos de acesso dos canais de comunicação descritos no subitem 4.3.1 deverá ser de, no mínimo, 90% (noventa por cento).').
et_provenance('c113_2021_et_00093','et_ocs_113_2021',paragraphs([93])).
et_provenance_page('c113_2021_et_00093','et_ocs_113_2021',pages([32])).
et_clause_scope('c113_2021_et_00093','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00094','ET 4.4.3.2','4.4.3.2. O Índice de Disponibilidade Mensal do ponto de acesso será calculado através da seguinte fórmula: Ti D = 1 − × 100 Tm Onde: D Índice de Disponibilidade Mensal da porta de comunicação - subitem 4.4.3.1; Ti Somatório dos Períodos de Indisponibilidade, em minutos, da porta de comunicação no mês de faturamento; e Tm Tempo Total Mensal de operação em minutos, no mês de faturamento.').
clause_of('c113_2021_et_00094','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',94,'4.4.3.2. O Índice de Disponibilidade Mensal do ponto de acesso será calculado através da seguinte fórmula: Ti D = 1 − × 100 Tm Onde: D Índice de Disponibilidade Mensal da porta de comunicação - subitem 4.4.3.1; Ti Somatório dos Períodos de Indisponibilidade, em minutos, da porta de comunicação no mês de faturamento; e Tm Tempo Total Mensal de operação em minutos, no mês de faturamento.').
et_source_item('et_ocs_113_2021',94,'4.4.3.2').
et_source_location('et_ocs_113_2021',94,pages([32])).
et_specification('et_ocs_113_2021',94,'dedicated_bloomberg_access_network','documented_item','4.4.3.2. O Índice de Disponibilidade Mensal do ponto de acesso será calculado através da seguinte fórmula: Ti D = 1 − × 100 Tm Onde: D Índice de Disponibilidade Mensal da porta de comunicação - subitem 4.4.3.1; Ti Somatório dos Períodos de Indisponibilidade, em minutos, da porta de comunicação no mês de faturamento; e Tm Tempo Total Mensal de operação em minutos, no mês de faturamento.').
et_provenance('c113_2021_et_00094','et_ocs_113_2021',paragraphs([94])).
et_provenance_page('c113_2021_et_00094','et_ocs_113_2021',pages([32])).
et_clause_scope('c113_2021_et_00094','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00095','ET 4.4.3.3','4.4.3.3. Não serão computadas no cálculo do Índice de Disponibilidade Mensal até 4 (quatro) interrupções anuais do serviço, nos termos do subitem 4.4.2.2, a serem utilizadas como janelas para manutenção preventiva e de predição. Essas interrupções serão realizadas nos finais de semana ou em feriados, sempre com a concordância prévia do BNDES.').
clause_of('c113_2021_et_00095','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',95,'4.4.3.3. Não serão computadas no cálculo do Índice de Disponibilidade Mensal até 4 (quatro) interrupções anuais do serviço, nos termos do subitem 4.4.2.2, a serem utilizadas como janelas para manutenção preventiva e de predição. Essas interrupções serão realizadas nos finais de semana ou em feriados, sempre com a concordância prévia do BNDES.').
et_source_item('et_ocs_113_2021',95,'4.4.3.3').
et_source_location('et_ocs_113_2021',95,pages([32])).
et_specification('et_ocs_113_2021',95,'dedicated_bloomberg_access_network','documented_item','4.4.3.3. Não serão computadas no cálculo do Índice de Disponibilidade Mensal até 4 (quatro) interrupções anuais do serviço, nos termos do subitem 4.4.2.2, a serem utilizadas como janelas para manutenção preventiva e de predição. Essas interrupções serão realizadas nos finais de semana ou em feriados, sempre com a concordância prévia do BNDES.').
et_provenance('c113_2021_et_00095','et_ocs_113_2021',paragraphs([95])).
et_provenance_page('c113_2021_et_00095','et_ocs_113_2021',pages([32])).
et_clause_scope('c113_2021_et_00095','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00096','ET 4.4.3.4','4.4.3.4. Entende-se como Período de Indisponibilidade o tempo em minutos entre a detecção da falha e o completo retorno à operação de acordo com os parâmetros destas especificações técnicas. O retorno à operação deverá ser imediatamente comunicado ao BNDES.').
clause_of('c113_2021_et_00096','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',96,'4.4.3.4. Entende-se como Período de Indisponibilidade o tempo em minutos entre a detecção da falha e o completo retorno à operação de acordo com os parâmetros destas especificações técnicas. O retorno à operação deverá ser imediatamente comunicado ao BNDES.').
et_source_item('et_ocs_113_2021',96,'4.4.3.4').
et_source_location('et_ocs_113_2021',96,pages([32])).
et_specification('et_ocs_113_2021',96,'dedicated_bloomberg_access_network','documented_item','4.4.3.4. Entende-se como Período de Indisponibilidade o tempo em minutos entre a detecção da falha e o completo retorno à operação de acordo com os parâmetros destas especificações técnicas. O retorno à operação deverá ser imediatamente comunicado ao BNDES.').
et_provenance('c113_2021_et_00096','et_ocs_113_2021',paragraphs([96])).
et_provenance_page('c113_2021_et_00096','et_ocs_113_2021',pages([32])).
et_clause_scope('c113_2021_et_00096','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00097','ET 4.4.3.5','4.4.3.5. A porta de comunicação será considerada indisponível quando ocorrer qualquer tipo de problema no ponto de acesso do canal de comunicação e ECDs ou no backbone que impeça a transmissão ou a recepção de pacotes através dela.').
clause_of('c113_2021_et_00097','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',97,'4.4.3.5. A porta de comunicação será considerada indisponível quando ocorrer qualquer tipo de problema no ponto de acesso do canal de comunicação e ECDs ou no backbone que impeça a transmissão ou a recepção de pacotes através dela.').
et_source_item('et_ocs_113_2021',97,'4.4.3.5').
et_source_location('et_ocs_113_2021',97,pages([32])).
et_specification('et_ocs_113_2021',97,'dedicated_bloomberg_access_network','documented_item','4.4.3.5. A porta de comunicação será considerada indisponível quando ocorrer qualquer tipo de problema no ponto de acesso do canal de comunicação e ECDs ou no backbone que impeça a transmissão ou a recepção de pacotes através dela.').
et_provenance('c113_2021_et_00097','et_ocs_113_2021',paragraphs([97])).
et_provenance_page('c113_2021_et_00097','et_ocs_113_2021',pages([32])).
et_clause_scope('c113_2021_et_00097','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00098','ET 4.4.3.6','4.4.3.6. Para o cálculo do Índice de Disponibilidade Mensal, nos meses de ativação e de desativação da porta de comunicação, o Tempo Total Mensal será calculado a partir do total de dias da prestação do serviço vezes 1.440 (mil, quatrocentos e quarenta) minutos. Para os demais meses, o valor do Tempo Total Mensal será sempre o número de dias do mês vezes 1.440 (mil, quatrocentos e quarenta) minutos.').
clause_of('c113_2021_et_00098','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',98,'4.4.3.6. Para o cálculo do Índice de Disponibilidade Mensal, nos meses de ativação e de desativação da porta de comunicação, o Tempo Total Mensal será calculado a partir do total de dias da prestação do serviço vezes 1.440 (mil, quatrocentos e quarenta) minutos. Para os demais meses, o valor do Tempo Total Mensal será sempre o número de dias do mês vezes 1.440 (mil, quatrocentos e quarenta) minutos.').
et_source_item('et_ocs_113_2021',98,'4.4.3.6').
et_source_location('et_ocs_113_2021',98,pages([32])).
et_specification('et_ocs_113_2021',98,'dedicated_bloomberg_access_network','documented_item','4.4.3.6. Para o cálculo do Índice de Disponibilidade Mensal, nos meses de ativação e de desativação da porta de comunicação, o Tempo Total Mensal será calculado a partir do total de dias da prestação do serviço vezes 1.440 (mil, quatrocentos e quarenta) minutos. Para os demais meses, o valor do Tempo Total Mensal será sempre o número de dias do mês vezes 1.440 (mil, quatrocentos e quarenta) minutos.').
et_provenance('c113_2021_et_00098','et_ocs_113_2021',paragraphs([98])).
et_provenance_page('c113_2021_et_00098','et_ocs_113_2021',pages([32])).
et_clause_scope('c113_2021_et_00098','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00099','ET 4.4.3.7','4.4.3.7. O BNDES utilizará o sistema que vier a ser disponibilizado pela Bloomberg para aferição da disponibilidade do serviço de comunicação.').
clause_of('c113_2021_et_00099','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',99,'4.4.3.7. O BNDES utilizará o sistema que vier a ser disponibilizado pela Bloomberg para aferição da disponibilidade do serviço de comunicação.').
et_source_item('et_ocs_113_2021',99,'4.4.3.7').
et_source_location('et_ocs_113_2021',99,pages([33])).
et_specification('et_ocs_113_2021',99,'dedicated_bloomberg_access_network','documented_item','4.4.3.7. O BNDES utilizará o sistema que vier a ser disponibilizado pela Bloomberg para aferição da disponibilidade do serviço de comunicação.').
et_provenance('c113_2021_et_00099','et_ocs_113_2021',paragraphs([99])).
et_provenance_page('c113_2021_et_00099','et_ocs_113_2021',pages([33])).
et_clause_scope('c113_2021_et_00099','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00100','ET 4.4.3.8','4.4.3.8. Durante toda a vigência de cada CONTRATO, a respectiva CONTRATADA deverá manter registro dos eventos que porventura tenham provocado interrupções nas portas de comunicação, a fim de justificar a não consideração de qualquer Período de Indisponibilidade perante o BNDES.').
clause_of('c113_2021_et_00100','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',100,'4.4.3.8. Durante toda a vigência de cada CONTRATO, a respectiva CONTRATADA deverá manter registro dos eventos que porventura tenham provocado interrupções nas portas de comunicação, a fim de justificar a não consideração de qualquer Período de Indisponibilidade perante o BNDES.').
et_source_item('et_ocs_113_2021',100,'4.4.3.8').
et_source_location('et_ocs_113_2021',100,pages([33])).
et_specification('et_ocs_113_2021',100,'dedicated_bloomberg_access_network','documented_item','4.4.3.8. Durante toda a vigência de cada CONTRATO, a respectiva CONTRATADA deverá manter registro dos eventos que porventura tenham provocado interrupções nas portas de comunicação, a fim de justificar a não consideração de qualquer Período de Indisponibilidade perante o BNDES.').
et_provenance('c113_2021_et_00100','et_ocs_113_2021',paragraphs([100])).
et_provenance_page('c113_2021_et_00100','et_ocs_113_2021',pages([33])).
et_clause_scope('c113_2021_et_00100','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00101','ET 4.4.3.9','4.4.3.9. Alterações no Índice de Disponibilidade Mensal, identificadas e aprovadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados, serão validadas e contempladas na fatura subsequente.').
clause_of('c113_2021_et_00101','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',101,'4.4.3.9. Alterações no Índice de Disponibilidade Mensal, identificadas e aprovadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados, serão validadas e contempladas na fatura subsequente.').
et_source_item('et_ocs_113_2021',101,'4.4.3.9').
et_source_location('et_ocs_113_2021',101,pages([33])).
et_specification('et_ocs_113_2021',101,'dedicated_bloomberg_access_network','documented_item','4.4.3.9. Alterações no Índice de Disponibilidade Mensal, identificadas e aprovadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados, serão validadas e contempladas na fatura subsequente.').
et_provenance('c113_2021_et_00101','et_ocs_113_2021',paragraphs([101])).
et_provenance_page('c113_2021_et_00101','et_ocs_113_2021',pages([33])).
et_clause_scope('c113_2021_et_00101','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00102','ET 4.4.3.10','4.4.3.10. Quando não houver acordo entre as partes prevalecerá o entendimento do BNDES.').
clause_of('c113_2021_et_00102','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',102,'4.4.3.10. Quando não houver acordo entre as partes prevalecerá o entendimento do BNDES.').
et_source_item('et_ocs_113_2021',102,'4.4.3.10').
et_source_location('et_ocs_113_2021',102,pages([33])).
et_specification('et_ocs_113_2021',102,'dedicated_bloomberg_access_network','documented_item','4.4.3.10. Quando não houver acordo entre as partes prevalecerá o entendimento do BNDES.').
et_provenance('c113_2021_et_00102','et_ocs_113_2021',paragraphs([102])).
et_provenance_page('c113_2021_et_00102','et_ocs_113_2021',pages([33])).
et_clause_scope('c113_2021_et_00102','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00103','ET 4.5','4.5. GERÊNCIA PROATIVA DO SERVIÇO').
clause_of('c113_2021_et_00103','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',103,'4.5. GERÊNCIA PROATIVA DO SERVIÇO').
et_source_item('et_ocs_113_2021',103,'4.5').
et_source_location('et_ocs_113_2021',103,pages([33])).
et_specification('et_ocs_113_2021',103,'dedicated_bloomberg_access_network','documented_item','4.5. GERÊNCIA PROATIVA DO SERVIÇO').
et_provenance('c113_2021_et_00103','et_ocs_113_2021',paragraphs([103])).
et_provenance_page('c113_2021_et_00103','et_ocs_113_2021',pages([33])).
et_clause_scope('c113_2021_et_00103','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00104','ET 4.5.1','4.5.1. Caberá a cada CONTRATADA o monitoramento e gerenciamento proativo da REDE BLOOMBERG implantada no BNDES, desde o backbone até a porta WAN dos roteadores instalados, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, garantindo os níveis de serviço estabelecidos no subitem 4.4.').
clause_of('c113_2021_et_00104','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',104,'4.5.1. Caberá a cada CONTRATADA o monitoramento e gerenciamento proativo da REDE BLOOMBERG implantada no BNDES, desde o backbone até a porta WAN dos roteadores instalados, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, garantindo os níveis de serviço estabelecidos no subitem 4.4.').
et_source_item('et_ocs_113_2021',104,'4.5.1').
et_source_location('et_ocs_113_2021',104,pages([33])).
et_specification('et_ocs_113_2021',104,'dedicated_bloomberg_access_network','documented_item','4.5.1. Caberá a cada CONTRATADA o monitoramento e gerenciamento proativo da REDE BLOOMBERG implantada no BNDES, desde o backbone até a porta WAN dos roteadores instalados, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, garantindo os níveis de serviço estabelecidos no subitem 4.4.').
et_provenance('c113_2021_et_00104','et_ocs_113_2021',paragraphs([104])).
et_provenance_page('c113_2021_et_00104','et_ocs_113_2021',pages([33])).
et_clause_scope('c113_2021_et_00104','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00105','ET 4.5.2','4.5.2. O gerenciamento proativo inclui a disponibilização de uma Central de Atendimento, que também deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, fazendo o registro, acompanhamento, resolução de problemas e esclarecimento de dúvidas.').
clause_of('c113_2021_et_00105','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',105,'4.5.2. O gerenciamento proativo inclui a disponibilização de uma Central de Atendimento, que também deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, fazendo o registro, acompanhamento, resolução de problemas e esclarecimento de dúvidas.').
et_source_item('et_ocs_113_2021',105,'4.5.2').
et_source_location('et_ocs_113_2021',105,pages([33])).
et_specification('et_ocs_113_2021',105,'dedicated_bloomberg_access_network','documented_item','4.5.2. O gerenciamento proativo inclui a disponibilização de uma Central de Atendimento, que também deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, fazendo o registro, acompanhamento, resolução de problemas e esclarecimento de dúvidas.').
et_provenance('c113_2021_et_00105','et_ocs_113_2021',paragraphs([105])).
et_provenance_page('c113_2021_et_00105','et_ocs_113_2021',pages([33])).
et_clause_scope('c113_2021_et_00105','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00106','ET 4.5.3','4.5.3. A Central de Atendimento deverá estar disponível para contato através de mensagens de correio eletrônico e ligações telefônicas gratuitas (0800) a serem realizadas pelos técnicos do BNDES, sendo imprescindível que os funcionários de atendimento das CONTRATADAS conheçam as características da Rede de ACESSO BLOOMBERG do BNDES e dos serviços contratados, bem como estejam aptos a fornecer as informações relevantes sobre o serviço.').
clause_of('c113_2021_et_00106','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',106,'4.5.3. A Central de Atendimento deverá estar disponível para contato através de mensagens de correio eletrônico e ligações telefônicas gratuitas (0800) a serem realizadas pelos técnicos do BNDES, sendo imprescindível que os funcionários de atendimento das CONTRATADAS conheçam as características da Rede de ACESSO BLOOMBERG do BNDES e dos serviços contratados, bem como estejam aptos a fornecer as informações relevantes sobre o serviço.').
et_source_item('et_ocs_113_2021',106,'4.5.3').
et_source_location('et_ocs_113_2021',106,pages([33])).
et_specification('et_ocs_113_2021',106,'dedicated_bloomberg_access_network','documented_item','4.5.3. A Central de Atendimento deverá estar disponível para contato através de mensagens de correio eletrônico e ligações telefônicas gratuitas (0800) a serem realizadas pelos técnicos do BNDES, sendo imprescindível que os funcionários de atendimento das CONTRATADAS conheçam as características da Rede de ACESSO BLOOMBERG do BNDES e dos serviços contratados, bem como estejam aptos a fornecer as informações relevantes sobre o serviço.').
et_provenance('c113_2021_et_00106','et_ocs_113_2021',paragraphs([106])).
et_provenance_page('c113_2021_et_00106','et_ocs_113_2021',pages([33])).
et_clause_scope('c113_2021_et_00106','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00107','ET 4.5.4','4.5.4. Na ocorrência de qualquer falha no backbone, na rede de acesso ou em ECDs instalados no BNDES, caberá a cada CONTRATADA iniciar de forma proativa o processo de recuperação de falhas, fazendo o registro dos chamados e mantendo o histórico de todos os eventos até a completa resolução do problema.').
clause_of('c113_2021_et_00107','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',107,'4.5.4. Na ocorrência de qualquer falha no backbone, na rede de acesso ou em ECDs instalados no BNDES, caberá a cada CONTRATADA iniciar de forma proativa o processo de recuperação de falhas, fazendo o registro dos chamados e mantendo o histórico de todos os eventos até a completa resolução do problema.').
et_source_item('et_ocs_113_2021',107,'4.5.4').
et_source_location('et_ocs_113_2021',107,pages([33])).
et_specification('et_ocs_113_2021',107,'dedicated_bloomberg_access_network','documented_item','4.5.4. Na ocorrência de qualquer falha no backbone, na rede de acesso ou em ECDs instalados no BNDES, caberá a cada CONTRATADA iniciar de forma proativa o processo de recuperação de falhas, fazendo o registro dos chamados e mantendo o histórico de todos os eventos até a completa resolução do problema.').
et_provenance('c113_2021_et_00107','et_ocs_113_2021',paragraphs([107])).
et_provenance_page('c113_2021_et_00107','et_ocs_113_2021',pages([33])).
et_clause_scope('c113_2021_et_00107','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00108','ET 4.5.5','4.5.5. Os chamados abertos pelas CONTRATADAS deverão ser imediatamente enquadrados em uma categoria de prioridade, de acordo com a situação informada pelo BNDES e conforme especificado na tabela abaixo. As CONTRATADAS deverão atender aos prazos especificados no item 4.4.1.6.').
clause_of('c113_2021_et_00108','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',108,'4.5.5. Os chamados abertos pelas CONTRATADAS deverão ser imediatamente enquadrados em uma categoria de prioridade, de acordo com a situação informada pelo BNDES e conforme especificado na tabela abaixo. As CONTRATADAS deverão atender aos prazos especificados no item 4.4.1.6.').
et_source_item('et_ocs_113_2021',108,'4.5.5').
et_source_location('et_ocs_113_2021',108,pages([33])).
et_specification('et_ocs_113_2021',108,'dedicated_bloomberg_access_network','documented_item','4.5.5. Os chamados abertos pelas CONTRATADAS deverão ser imediatamente enquadrados em uma categoria de prioridade, de acordo com a situação informada pelo BNDES e conforme especificado na tabela abaixo. As CONTRATADAS deverão atender aos prazos especificados no item 4.4.1.6.').
et_provenance('c113_2021_et_00108','et_ocs_113_2021',paragraphs([108])).
et_provenance_page('c113_2021_et_00108','et_ocs_113_2021',pages([33])).
et_clause_scope('c113_2021_et_00108','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00109','ET 4.5.5','Prioridade Situações cobertas Nível 0 Interrupção da comunicação. Nível 1 Degradação; perda de monitoração e outros. Nível 2 Alteração da atual configuração.').
clause_of('c113_2021_et_00109','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',109,'Prioridade Situações cobertas Nível 0 Interrupção da comunicação. Nível 1 Degradação; perda de monitoração e outros. Nível 2 Alteração da atual configuração.').
et_source_item('et_ocs_113_2021',109,'pagina_34').
et_source_location('et_ocs_113_2021',109,pages([34])).
et_specification('et_ocs_113_2021',109,'dedicated_bloomberg_access_network','documented_item','Prioridade Situações cobertas Nível 0 Interrupção da comunicação. Nível 1 Degradação; perda de monitoração e outros. Nível 2 Alteração da atual configuração.').
et_provenance('c113_2021_et_00109','et_ocs_113_2021',paragraphs([109])).
et_provenance_page('c113_2021_et_00109','et_ocs_113_2021',pages([34])).
et_clause_scope('c113_2021_et_00109','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00110','ET 4.5.6','4.5.6. O BNDES poderá fazer registros referentes à ocorrências e à qualidade dos serviços prestados, não só através de ligações telefônicas como também através do envio de mensagens de correio eletrônico à CONTRATADA.').
clause_of('c113_2021_et_00110','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',110,'4.5.6. O BNDES poderá fazer registros referentes à ocorrências e à qualidade dos serviços prestados, não só através de ligações telefônicas como também através do envio de mensagens de correio eletrônico à CONTRATADA.').
et_source_item('et_ocs_113_2021',110,'4.5.6').
et_source_location('et_ocs_113_2021',110,pages([34])).
et_specification('et_ocs_113_2021',110,'dedicated_bloomberg_access_network','documented_item','4.5.6. O BNDES poderá fazer registros referentes à ocorrências e à qualidade dos serviços prestados, não só através de ligações telefônicas como também através do envio de mensagens de correio eletrônico à CONTRATADA.').
et_provenance('c113_2021_et_00110','et_ocs_113_2021',paragraphs([110])).
et_provenance_page('c113_2021_et_00110','et_ocs_113_2021',pages([34])).
et_clause_scope('c113_2021_et_00110','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00111','ET 4.6','4.6. IMPLANTAÇÃO DO ACESSO BLOOMBERG').
clause_of('c113_2021_et_00111','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',111,'4.6. IMPLANTAÇÃO DO ACESSO BLOOMBERG').
et_source_item('et_ocs_113_2021',111,'4.6').
et_source_location('et_ocs_113_2021',111,pages([34])).
et_specification('et_ocs_113_2021',111,'dedicated_bloomberg_access_network','documented_item','4.6. IMPLANTAÇÃO DO ACESSO BLOOMBERG').
et_provenance('c113_2021_et_00111','et_ocs_113_2021',paragraphs([111])).
et_provenance_page('c113_2021_et_00111','et_ocs_113_2021',pages([34])).
et_clause_scope('c113_2021_et_00111','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00112','ET 4.6.1','4.6.1. O BNDES poderá aguardar o prazo de até 6 (seis) meses para convocar a CONTRATADA para iniciar a implantação dos serviços que se referem ao ITEM 2 desta contratação.').
clause_of('c113_2021_et_00112','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',112,'4.6.1. O BNDES poderá aguardar o prazo de até 6 (seis) meses para convocar a CONTRATADA para iniciar a implantação dos serviços que se referem ao ITEM 2 desta contratação.').
et_source_item('et_ocs_113_2021',112,'4.6.1').
et_source_location('et_ocs_113_2021',112,pages([34])).
et_specification('et_ocs_113_2021',112,'dedicated_bloomberg_access_network','documented_item','4.6.1. O BNDES poderá aguardar o prazo de até 6 (seis) meses para convocar a CONTRATADA para iniciar a implantação dos serviços que se referem ao ITEM 2 desta contratação.').
et_provenance('c113_2021_et_00112','et_ocs_113_2021',paragraphs([112])).
et_provenance_page('c113_2021_et_00112','et_ocs_113_2021',pages([34])).
et_clause_scope('c113_2021_et_00112','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00113','ET 4.6.2','4.6.2. Plano de Implantação do Serviço').
clause_of('c113_2021_et_00113','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',113,'4.6.2. Plano de Implantação do Serviço').
et_source_item('et_ocs_113_2021',113,'4.6.2').
et_source_location('et_ocs_113_2021',113,pages([34])).
et_specification('et_ocs_113_2021',113,'dedicated_bloomberg_access_network','documented_item','4.6.2. Plano de Implantação do Serviço').
et_provenance('c113_2021_et_00113','et_ocs_113_2021',paragraphs([113])).
et_provenance_page('c113_2021_et_00113','et_ocs_113_2021',pages([34])).
et_clause_scope('c113_2021_et_00113','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00114','ET 4.6.2.1','4.6.2.1. Cada CONTRATADA deverá apresentar, em até 10 (dez) dias corridos após a convocação do BNDES, um Plano de Implantação do Serviço, que deverá contemplar os seguintes requisitos: a) O cronograma com as datas e ações necessárias para estabelecimento do canal de comunicações da REDE BLOOMBERG; b) Os dados de contato e escalation list de atendimento da Central de Atendimento; c) O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e d) Indicação dos técnicos responsáveis pela implantação dos serviços, incluindo informações necessárias para realizar os contatos.').
clause_of('c113_2021_et_00114','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',114,'4.6.2.1. Cada CONTRATADA deverá apresentar, em até 10 (dez) dias corridos após a convocação do BNDES, um Plano de Implantação do Serviço, que deverá contemplar os seguintes requisitos: a) O cronograma com as datas e ações necessárias para estabelecimento do canal de comunicações da REDE BLOOMBERG; b) Os dados de contato e escalation list de atendimento da Central de Atendimento; c) O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e d) Indicação dos técnicos responsáveis pela implantação dos serviços, incluindo informações necessárias para realizar os contatos.').
et_source_item('et_ocs_113_2021',114,'4.6.2.1').
et_source_location('et_ocs_113_2021',114,pages([34])).
et_specification('et_ocs_113_2021',114,'dedicated_bloomberg_access_network','documented_item','4.6.2.1. Cada CONTRATADA deverá apresentar, em até 10 (dez) dias corridos após a convocação do BNDES, um Plano de Implantação do Serviço, que deverá contemplar os seguintes requisitos: a) O cronograma com as datas e ações necessárias para estabelecimento do canal de comunicações da REDE BLOOMBERG; b) Os dados de contato e escalation list de atendimento da Central de Atendimento; c) O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e d) Indicação dos técnicos responsáveis pela implantação dos serviços, incluindo informações necessárias para realizar os contatos.').
et_provenance('c113_2021_et_00114','et_ocs_113_2021',paragraphs([114])).
et_provenance_page('c113_2021_et_00114','et_ocs_113_2021',pages([34])).
et_clause_scope('c113_2021_et_00114','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00115','ET 4.6.2.2','4.6.2.2. Incorreções no Plano de Implantação do Serviço detectadas pelo Gestor do Contrato serão formalmente encaminhadas a cada CONTRATADA para que proceda com as correções.').
clause_of('c113_2021_et_00115','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',115,'4.6.2.2. Incorreções no Plano de Implantação do Serviço detectadas pelo Gestor do Contrato serão formalmente encaminhadas a cada CONTRATADA para que proceda com as correções.').
et_source_item('et_ocs_113_2021',115,'4.6.2.2').
et_source_location('et_ocs_113_2021',115,pages([34])).
et_specification('et_ocs_113_2021',115,'dedicated_bloomberg_access_network','documented_item','4.6.2.2. Incorreções no Plano de Implantação do Serviço detectadas pelo Gestor do Contrato serão formalmente encaminhadas a cada CONTRATADA para que proceda com as correções.').
et_provenance('c113_2021_et_00115','et_ocs_113_2021',paragraphs([115])).
et_provenance_page('c113_2021_et_00115','et_ocs_113_2021',pages([34])).
et_clause_scope('c113_2021_et_00115','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00116','ET 4.6.2.2.1','4.6.2.2.1. Tais Incorreções deverão ser corrigidas em até 5 (cinco) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES à respectiva CONTRATADA.').
clause_of('c113_2021_et_00116','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',116,'4.6.2.2.1. Tais Incorreções deverão ser corrigidas em até 5 (cinco) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES à respectiva CONTRATADA.').
et_source_item('et_ocs_113_2021',116,'4.6.2.2.1').
et_source_location('et_ocs_113_2021',116,pages([34])).
et_specification('et_ocs_113_2021',116,'dedicated_bloomberg_access_network','documented_item','4.6.2.2.1. Tais Incorreções deverão ser corrigidas em até 5 (cinco) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES à respectiva CONTRATADA.').
et_provenance('c113_2021_et_00116','et_ocs_113_2021',paragraphs([116])).
et_provenance_page('c113_2021_et_00116','et_ocs_113_2021',pages([34])).
et_clause_scope('c113_2021_et_00116','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00117','ET 4.6.2.3','4.6.2.3. A aprovação do Plano de Implantação do Serviço dar-se-á de acordo com os critérios estabelecidos no subitem 4.6.2.1, devendo o Gestor do Contrato notificar formalmente a cada CONTRATADA a data de aprovação do respectivo Plano de Implantação do Serviço, o que ocorrerá no prazo de até 5 (cinco) dias corridos, a contar da apresentação do referido plano, desde que não haja incorreções.').
clause_of('c113_2021_et_00117','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',117,'4.6.2.3. A aprovação do Plano de Implantação do Serviço dar-se-á de acordo com os critérios estabelecidos no subitem 4.6.2.1, devendo o Gestor do Contrato notificar formalmente a cada CONTRATADA a data de aprovação do respectivo Plano de Implantação do Serviço, o que ocorrerá no prazo de até 5 (cinco) dias corridos, a contar da apresentação do referido plano, desde que não haja incorreções.').
et_source_item('et_ocs_113_2021',117,'4.6.2.3').
et_source_location('et_ocs_113_2021',117,pages([34])).
et_specification('et_ocs_113_2021',117,'dedicated_bloomberg_access_network','documented_item','4.6.2.3. A aprovação do Plano de Implantação do Serviço dar-se-á de acordo com os critérios estabelecidos no subitem 4.6.2.1, devendo o Gestor do Contrato notificar formalmente a cada CONTRATADA a data de aprovação do respectivo Plano de Implantação do Serviço, o que ocorrerá no prazo de até 5 (cinco) dias corridos, a contar da apresentação do referido plano, desde que não haja incorreções.').
et_provenance('c113_2021_et_00117','et_ocs_113_2021',paragraphs([117])).
et_provenance_page('c113_2021_et_00117','et_ocs_113_2021',pages([34])).
et_clause_scope('c113_2021_et_00117','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00118','ET 4.6.3','4.6.3. Implantação do Serviço').
clause_of('c113_2021_et_00118','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',118,'4.6.3. Implantação do Serviço').
et_source_item('et_ocs_113_2021',118,'4.6.3').
et_source_location('et_ocs_113_2021',118,pages([34])).
et_specification('et_ocs_113_2021',118,'dedicated_bloomberg_access_network','documented_item','4.6.3. Implantação do Serviço').
et_provenance('c113_2021_et_00118','et_ocs_113_2021',paragraphs([118])).
et_provenance_page('c113_2021_et_00118','et_ocs_113_2021',pages([34])).
et_clause_scope('c113_2021_et_00118','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00119','ET 4.6.3.1','4.6.3.1. A fase de implantação será iniciada imediatamente após aprovação do Plano de Implantação do Serviço na forma do subitem 4.6.2.3 e cada CONTRATADA terá até 90 (noventa) dias corridos para implantar o Serviço de ACESSO BLOOMBERG previsto nestas especificações técnicas.').
clause_of('c113_2021_et_00119','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',119,'4.6.3.1. A fase de implantação será iniciada imediatamente após aprovação do Plano de Implantação do Serviço na forma do subitem 4.6.2.3 e cada CONTRATADA terá até 90 (noventa) dias corridos para implantar o Serviço de ACESSO BLOOMBERG previsto nestas especificações técnicas.').
et_source_item('et_ocs_113_2021',119,'4.6.3.1').
et_source_location('et_ocs_113_2021',119,pages([35])).
et_specification('et_ocs_113_2021',119,'dedicated_bloomberg_access_network','documented_item','4.6.3.1. A fase de implantação será iniciada imediatamente após aprovação do Plano de Implantação do Serviço na forma do subitem 4.6.2.3 e cada CONTRATADA terá até 90 (noventa) dias corridos para implantar o Serviço de ACESSO BLOOMBERG previsto nestas especificações técnicas.').
et_provenance('c113_2021_et_00119','et_ocs_113_2021',paragraphs([119])).
et_provenance_page('c113_2021_et_00119','et_ocs_113_2021',pages([35])).
et_clause_scope('c113_2021_et_00119','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00120','ET 4.6.3.2','4.6.3.2. A implantação do serviço de ACESSO BLOOMBERG somente será considerada aceita após sua aprovação pelo Gestor do Contrato, que ocorrerá em até 45 (quarenta e cinco) dias corridos após a notificação de cada CONTRATADA da conclusão da implantação do serviço.').
clause_of('c113_2021_et_00120','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',120,'4.6.3.2. A implantação do serviço de ACESSO BLOOMBERG somente será considerada aceita após sua aprovação pelo Gestor do Contrato, que ocorrerá em até 45 (quarenta e cinco) dias corridos após a notificação de cada CONTRATADA da conclusão da implantação do serviço.').
et_source_item('et_ocs_113_2021',120,'4.6.3.2').
et_source_location('et_ocs_113_2021',120,pages([35])).
et_specification('et_ocs_113_2021',120,'dedicated_bloomberg_access_network','documented_item','4.6.3.2. A implantação do serviço de ACESSO BLOOMBERG somente será considerada aceita após sua aprovação pelo Gestor do Contrato, que ocorrerá em até 45 (quarenta e cinco) dias corridos após a notificação de cada CONTRATADA da conclusão da implantação do serviço.').
et_provenance('c113_2021_et_00120','et_ocs_113_2021',paragraphs([120])).
et_provenance_page('c113_2021_et_00120','et_ocs_113_2021',pages([35])).
et_clause_scope('c113_2021_et_00120','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00121','ET 4.6.3.2.1','4.6.3.2.1. Durante o período acima, o BNDES solicitará a Bloomberg a migração dos seus ECDs para o circuito de comunicação instalado pela CONTRATADA para verificação do pleno funcionamento do serviços de acordo com os requisitos previstos nas especificações técnicas.').
clause_of('c113_2021_et_00121','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',121,'4.6.3.2.1. Durante o período acima, o BNDES solicitará a Bloomberg a migração dos seus ECDs para o circuito de comunicação instalado pela CONTRATADA para verificação do pleno funcionamento do serviços de acordo com os requisitos previstos nas especificações técnicas.').
et_source_item('et_ocs_113_2021',121,'4.6.3.2.1').
et_source_location('et_ocs_113_2021',121,pages([35])).
et_specification('et_ocs_113_2021',121,'dedicated_bloomberg_access_network','documented_item','4.6.3.2.1. Durante o período acima, o BNDES solicitará a Bloomberg a migração dos seus ECDs para o circuito de comunicação instalado pela CONTRATADA para verificação do pleno funcionamento do serviços de acordo com os requisitos previstos nas especificações técnicas.').
et_provenance('c113_2021_et_00121','et_ocs_113_2021',paragraphs([121])).
et_provenance_page('c113_2021_et_00121','et_ocs_113_2021',pages([35])).
et_clause_scope('c113_2021_et_00121','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00122','ET 4.6.3.2.2','4.6.3.2.2. Incorreções na implantação do serviço de ACESSO BLOOMBERG detectadas pela Equipe Técnica de Acompanhamento dos Serviços serão formalmente encaminhadas a cada CONTRATADA, para que proceda com as correções em até 10 (dez) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES.').
clause_of('c113_2021_et_00122','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',122,'4.6.3.2.2. Incorreções na implantação do serviço de ACESSO BLOOMBERG detectadas pela Equipe Técnica de Acompanhamento dos Serviços serão formalmente encaminhadas a cada CONTRATADA, para que proceda com as correções em até 10 (dez) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES.').
et_source_item('et_ocs_113_2021',122,'4.6.3.2.2').
et_source_location('et_ocs_113_2021',122,pages([35])).
et_specification('et_ocs_113_2021',122,'dedicated_bloomberg_access_network','documented_item','4.6.3.2.2. Incorreções na implantação do serviço de ACESSO BLOOMBERG detectadas pela Equipe Técnica de Acompanhamento dos Serviços serão formalmente encaminhadas a cada CONTRATADA, para que proceda com as correções em até 10 (dez) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES.').
et_provenance('c113_2021_et_00122','et_ocs_113_2021',paragraphs([122])).
et_provenance_page('c113_2021_et_00122','et_ocs_113_2021',pages([35])).
et_clause_scope('c113_2021_et_00122','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00123','ET 4.6.3.3','4.6.3.3. O BNDES emitirá o Termo de Recebimento de Implantação do Serviço, para cada CONTRATADA, somente quando, sempre dentro dos níveis de serviço estabelecidos em cada CONTRATO, simultaneamente:').
clause_of('c113_2021_et_00123','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',123,'4.6.3.3. O BNDES emitirá o Termo de Recebimento de Implantação do Serviço, para cada CONTRATADA, somente quando, sempre dentro dos níveis de serviço estabelecidos em cada CONTRATO, simultaneamente:').
et_source_item('et_ocs_113_2021',123,'4.6.3.3').
et_source_location('et_ocs_113_2021',123,pages([35])).
et_specification('et_ocs_113_2021',123,'dedicated_bloomberg_access_network','documented_item','4.6.3.3. O BNDES emitirá o Termo de Recebimento de Implantação do Serviço, para cada CONTRATADA, somente quando, sempre dentro dos níveis de serviço estabelecidos em cada CONTRATO, simultaneamente:').
et_provenance('c113_2021_et_00123','et_ocs_113_2021',paragraphs([123])).
et_provenance_page('c113_2021_et_00123','et_ocs_113_2021',pages([35])).
et_clause_scope('c113_2021_et_00123','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00124','ET 4.6.3.3.1','4.6.3.3.1. A Central de Atendimento da respectiva CONTRATADA puder ser contatada pela gerência de rede do BNDES através de ligação telefônica gratuita (0800), mencionado no subitem 4.5.3.').
clause_of('c113_2021_et_00124','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',124,'4.6.3.3.1. A Central de Atendimento da respectiva CONTRATADA puder ser contatada pela gerência de rede do BNDES através de ligação telefônica gratuita (0800), mencionado no subitem 4.5.3.').
et_source_item('et_ocs_113_2021',124,'4.6.3.3.1').
et_source_location('et_ocs_113_2021',124,pages([35])).
et_specification('et_ocs_113_2021',124,'dedicated_bloomberg_access_network','documented_item','4.6.3.3.1. A Central de Atendimento da respectiva CONTRATADA puder ser contatada pela gerência de rede do BNDES através de ligação telefônica gratuita (0800), mencionado no subitem 4.5.3.').
et_provenance('c113_2021_et_00124','et_ocs_113_2021',paragraphs([124])).
et_provenance_page('c113_2021_et_00124','et_ocs_113_2021',pages([35])).
et_clause_scope('c113_2021_et_00124','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00125','ET 4.6.3.4','4.6.3.4. O Termo de Recebimento Definitivo da Implantação do Serviço será emitido no prazo de 5 (cinco) dias corridos, a contar do término dos testes e validações previstos no item 4.6.3.2.').
clause_of('c113_2021_et_00125','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',125,'4.6.3.4. O Termo de Recebimento Definitivo da Implantação do Serviço será emitido no prazo de 5 (cinco) dias corridos, a contar do término dos testes e validações previstos no item 4.6.3.2.').
et_source_item('et_ocs_113_2021',125,'4.6.3.4').
et_source_location('et_ocs_113_2021',125,pages([35])).
et_specification('et_ocs_113_2021',125,'dedicated_bloomberg_access_network','documented_item','4.6.3.4. O Termo de Recebimento Definitivo da Implantação do Serviço será emitido no prazo de 5 (cinco) dias corridos, a contar do término dos testes e validações previstos no item 4.6.3.2.').
et_provenance('c113_2021_et_00125','et_ocs_113_2021',paragraphs([125])).
et_provenance_page('c113_2021_et_00125','et_ocs_113_2021',pages([35])).
et_clause_scope('c113_2021_et_00125','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00126','ET 4.6.3.5','4.6.3.5. O serviço contínuo de ACESSO BLOOMBERG terá vigência de 60 (sessenta) meses contados a partir da emissão do Termo de Recebimento Definitivo da Implantação do Serviço, conforme item 4.6.3.4.').
clause_of('c113_2021_et_00126','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',126,'4.6.3.5. O serviço contínuo de ACESSO BLOOMBERG terá vigência de 60 (sessenta) meses contados a partir da emissão do Termo de Recebimento Definitivo da Implantação do Serviço, conforme item 4.6.3.4.').
et_source_item('et_ocs_113_2021',126,'4.6.3.5').
et_source_location('et_ocs_113_2021',126,pages([35])).
et_specification('et_ocs_113_2021',126,'dedicated_bloomberg_access_network','documented_item','4.6.3.5. O serviço contínuo de ACESSO BLOOMBERG terá vigência de 60 (sessenta) meses contados a partir da emissão do Termo de Recebimento Definitivo da Implantação do Serviço, conforme item 4.6.3.4.').
et_provenance('c113_2021_et_00126','et_ocs_113_2021',paragraphs([126])).
et_provenance_page('c113_2021_et_00126','et_ocs_113_2021',pages([35])).
et_clause_scope('c113_2021_et_00126','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00127','ET 4.6.4','4.6.4. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 15 desde que o prazo total da implantação não seja ultrapassado e a alteração não prejudique as atividades do BNDES e o prazo final estabelecido para a CONTRATADA. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação ou dificuldade em determinadas fases, por exemplo.').
clause_of('c113_2021_et_00127','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',127,'4.6.4. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 15 desde que o prazo total da implantação não seja ultrapassado e a alteração não prejudique as atividades do BNDES e o prazo final estabelecido para a CONTRATADA. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação ou dificuldade em determinadas fases, por exemplo.').
et_source_item('et_ocs_113_2021',127,'4.6.4').
et_source_location('et_ocs_113_2021',127,pages([35])).
et_specification('et_ocs_113_2021',127,'dedicated_bloomberg_access_network','documented_item','4.6.4. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 15 desde que o prazo total da implantação não seja ultrapassado e a alteração não prejudique as atividades do BNDES e o prazo final estabelecido para a CONTRATADA. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação ou dificuldade em determinadas fases, por exemplo.').
et_provenance('c113_2021_et_00127','et_ocs_113_2021',paragraphs([127])).
et_provenance_page('c113_2021_et_00127','et_ocs_113_2021',pages([35])).
et_clause_scope('c113_2021_et_00127','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00128','ET 4.7','4.7. REMANEJAMENTO DOS CANAIS DE COMUNICAÇÃO').
clause_of('c113_2021_et_00128','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',128,'4.7. REMANEJAMENTO DOS CANAIS DE COMUNICAÇÃO').
et_source_item('et_ocs_113_2021',128,'4.7').
et_source_location('et_ocs_113_2021',128,pages([36])).
et_specification('et_ocs_113_2021',128,'dedicated_bloomberg_access_network','documented_item','4.7. REMANEJAMENTO DOS CANAIS DE COMUNICAÇÃO').
et_provenance('c113_2021_et_00128','et_ocs_113_2021',paragraphs([128])).
et_provenance_page('c113_2021_et_00128','et_ocs_113_2021',pages([36])).
et_clause_scope('c113_2021_et_00128','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00129','ET 4.7.1','4.7.1. O BNDES poderá solicitar a cada CONTRATADA, a qualquer tempo, a alteração do local de instalação dos equipamentos e dos canais de comunicação fornecidos. A solicitação será formalizada pelo Gestor do Contrato e a CONTRATADA deverá considerar esta solicitação como um chamado com Prioridade Nível 4, conforme a tabela do subitem 4.4.1.6, para executar o remanejamento sem interrupção do serviço por período superior a 1 (uma) hora e em data acordada com o BNDES.').
clause_of('c113_2021_et_00129','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',129,'4.7.1. O BNDES poderá solicitar a cada CONTRATADA, a qualquer tempo, a alteração do local de instalação dos equipamentos e dos canais de comunicação fornecidos. A solicitação será formalizada pelo Gestor do Contrato e a CONTRATADA deverá considerar esta solicitação como um chamado com Prioridade Nível 4, conforme a tabela do subitem 4.4.1.6, para executar o remanejamento sem interrupção do serviço por período superior a 1 (uma) hora e em data acordada com o BNDES.').
et_source_item('et_ocs_113_2021',129,'4.7.1').
et_source_location('et_ocs_113_2021',129,pages([36])).
et_specification('et_ocs_113_2021',129,'dedicated_bloomberg_access_network','documented_item','4.7.1. O BNDES poderá solicitar a cada CONTRATADA, a qualquer tempo, a alteração do local de instalação dos equipamentos e dos canais de comunicação fornecidos. A solicitação será formalizada pelo Gestor do Contrato e a CONTRATADA deverá considerar esta solicitação como um chamado com Prioridade Nível 4, conforme a tabela do subitem 4.4.1.6, para executar o remanejamento sem interrupção do serviço por período superior a 1 (uma) hora e em data acordada com o BNDES.').
et_provenance('c113_2021_et_00129','et_ocs_113_2021',paragraphs([129])).
et_provenance_page('c113_2021_et_00129','et_ocs_113_2021',pages([36])).
et_clause_scope('c113_2021_et_00129','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00130','ET 4.7.2','4.7.2. A atividade de remanejamento só será solicitada até o limite máximo de 3 (três) remanejamentos em toda a vigência do CONTRATO.').
clause_of('c113_2021_et_00130','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',130,'4.7.2. A atividade de remanejamento só será solicitada até o limite máximo de 3 (três) remanejamentos em toda a vigência do CONTRATO.').
et_source_item('et_ocs_113_2021',130,'4.7.2').
et_source_location('et_ocs_113_2021',130,pages([36])).
et_specification('et_ocs_113_2021',130,'dedicated_bloomberg_access_network','documented_item','4.7.2. A atividade de remanejamento só será solicitada até o limite máximo de 3 (três) remanejamentos em toda a vigência do CONTRATO.').
et_provenance('c113_2021_et_00130','et_ocs_113_2021',paragraphs([130])).
et_provenance_page('c113_2021_et_00130','et_ocs_113_2021',pages([36])).
et_clause_scope('c113_2021_et_00130','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00131','ET 4.7.3','4.7.3. O remanejamento poderá ocorrer dentro das instalações, entre as localidades citadas no item 3 ou ainda, em caso de mudança da localização do(s) Data Center(s) do BNDES, para o novo endereço do(s) Data Center(s), desde que o remanejamento esteja a, no máximo, um raio de 100km do Centro do Rio de Janeiro.').
clause_of('c113_2021_et_00131','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',131,'4.7.3. O remanejamento poderá ocorrer dentro das instalações, entre as localidades citadas no item 3 ou ainda, em caso de mudança da localização do(s) Data Center(s) do BNDES, para o novo endereço do(s) Data Center(s), desde que o remanejamento esteja a, no máximo, um raio de 100km do Centro do Rio de Janeiro.').
et_source_item('et_ocs_113_2021',131,'4.7.3').
et_source_location('et_ocs_113_2021',131,pages([36])).
et_specification('et_ocs_113_2021',131,'dedicated_bloomberg_access_network','documented_item','4.7.3. O remanejamento poderá ocorrer dentro das instalações, entre as localidades citadas no item 3 ou ainda, em caso de mudança da localização do(s) Data Center(s) do BNDES, para o novo endereço do(s) Data Center(s), desde que o remanejamento esteja a, no máximo, um raio de 100km do Centro do Rio de Janeiro.').
et_provenance('c113_2021_et_00131','et_ocs_113_2021',paragraphs([131])).
et_provenance_page('c113_2021_et_00131','et_ocs_113_2021',pages([36])).
et_clause_scope('c113_2021_et_00131','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00132','ET 4.7.4','4.7.4. O remanejamento poderá eventualmente ser solicitado, na vigência do contrato, em qualquer das localidades, e a qualquer tempo. Além disso, pode ser solicitada a alteração do endereço da implantação inicial, sempre nos termos definidos pelo item 4.7;').
clause_of('c113_2021_et_00132','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',132,'4.7.4. O remanejamento poderá eventualmente ser solicitado, na vigência do contrato, em qualquer das localidades, e a qualquer tempo. Além disso, pode ser solicitada a alteração do endereço da implantação inicial, sempre nos termos definidos pelo item 4.7;').
et_source_item('et_ocs_113_2021',132,'4.7.4').
et_source_location('et_ocs_113_2021',132,pages([36])).
et_specification('et_ocs_113_2021',132,'dedicated_bloomberg_access_network','documented_item','4.7.4. O remanejamento poderá eventualmente ser solicitado, na vigência do contrato, em qualquer das localidades, e a qualquer tempo. Além disso, pode ser solicitada a alteração do endereço da implantação inicial, sempre nos termos definidos pelo item 4.7;').
et_provenance('c113_2021_et_00132','et_ocs_113_2021',paragraphs([132])).
et_provenance_page('c113_2021_et_00132','et_ocs_113_2021',pages([36])).
et_clause_scope('c113_2021_et_00132','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00133','ET 4.7.4.1','4.7.4.1. Caso a troca do endereço ocorra antes da implantação inicial, não será considerado como um remanejamento, mas fará parte do serviço de implantação.').
clause_of('c113_2021_et_00133','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',133,'4.7.4.1. Caso a troca do endereço ocorra antes da implantação inicial, não será considerado como um remanejamento, mas fará parte do serviço de implantação.').
et_source_item('et_ocs_113_2021',133,'4.7.4.1').
et_source_location('et_ocs_113_2021',133,pages([36])).
et_specification('et_ocs_113_2021',133,'dedicated_bloomberg_access_network','documented_item','4.7.4.1. Caso a troca do endereço ocorra antes da implantação inicial, não será considerado como um remanejamento, mas fará parte do serviço de implantação.').
et_provenance('c113_2021_et_00133','et_ocs_113_2021',paragraphs([133])).
et_provenance_page('c113_2021_et_00133','et_ocs_113_2021',pages([36])).
et_clause_scope('c113_2021_et_00133','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00134','ET 4.7.5','4.7.5. Após a execução do remanejamento, este serviço deverá ser aprovado pelo BNDES, em até 45 (quarenta e cinco) dias corridos, sendo emitido, então, o Termo de Recebimento do Remanejamento. O Gestor do Contrato notificará formalmente à CONTRATADA a data de emissão deste Termo.').
clause_of('c113_2021_et_00134','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',134,'4.7.5. Após a execução do remanejamento, este serviço deverá ser aprovado pelo BNDES, em até 45 (quarenta e cinco) dias corridos, sendo emitido, então, o Termo de Recebimento do Remanejamento. O Gestor do Contrato notificará formalmente à CONTRATADA a data de emissão deste Termo.').
et_source_item('et_ocs_113_2021',134,'4.7.5').
et_source_location('et_ocs_113_2021',134,pages([36])).
et_specification('et_ocs_113_2021',134,'dedicated_bloomberg_access_network','documented_item','4.7.5. Após a execução do remanejamento, este serviço deverá ser aprovado pelo BNDES, em até 45 (quarenta e cinco) dias corridos, sendo emitido, então, o Termo de Recebimento do Remanejamento. O Gestor do Contrato notificará formalmente à CONTRATADA a data de emissão deste Termo.').
et_provenance('c113_2021_et_00134','et_ocs_113_2021',paragraphs([134])).
et_provenance_page('c113_2021_et_00134','et_ocs_113_2021',pages([36])).
et_clause_scope('c113_2021_et_00134','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00135','ET 4.7.5.1','4.7.5.1. Durante o período acima, o BNDES solicitará a Bloomberg a migração dos seus ECDs para o circuito de comunicação instalado pela CONTRATADA para verificação do pleno funcionamento dos serviços de acordo com os requisitos previstos nas especificações técnicas.').
clause_of('c113_2021_et_00135','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',135,'4.7.5.1. Durante o período acima, o BNDES solicitará a Bloomberg a migração dos seus ECDs para o circuito de comunicação instalado pela CONTRATADA para verificação do pleno funcionamento dos serviços de acordo com os requisitos previstos nas especificações técnicas.').
et_source_item('et_ocs_113_2021',135,'4.7.5.1').
et_source_location('et_ocs_113_2021',135,pages([36])).
et_specification('et_ocs_113_2021',135,'dedicated_bloomberg_access_network','documented_item','4.7.5.1. Durante o período acima, o BNDES solicitará a Bloomberg a migração dos seus ECDs para o circuito de comunicação instalado pela CONTRATADA para verificação do pleno funcionamento dos serviços de acordo com os requisitos previstos nas especificações técnicas.').
et_provenance('c113_2021_et_00135','et_ocs_113_2021',paragraphs([135])).
et_provenance_page('c113_2021_et_00135','et_ocs_113_2021',pages([36])).
et_clause_scope('c113_2021_et_00135','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00136','ET 4.7.6','4.7.6. Apenas após a emissão do Termo de Recebimento do Remanejamento, por parte do BNDES, a CONTRATADA poderá efetuar a cobrança pela realização do respectivo serviço, de acordo com o valor estipulado na Planilhas de Formação de Preços, sem custos adicionais e desativação da conexão na localidade original.').
clause_of('c113_2021_et_00136','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',136,'4.7.6. Apenas após a emissão do Termo de Recebimento do Remanejamento, por parte do BNDES, a CONTRATADA poderá efetuar a cobrança pela realização do respectivo serviço, de acordo com o valor estipulado na Planilhas de Formação de Preços, sem custos adicionais e desativação da conexão na localidade original.').
et_source_item('et_ocs_113_2021',136,'4.7.6').
et_source_location('et_ocs_113_2021',136,pages([36])).
et_specification('et_ocs_113_2021',136,'dedicated_bloomberg_access_network','documented_item','4.7.6. Apenas após a emissão do Termo de Recebimento do Remanejamento, por parte do BNDES, a CONTRATADA poderá efetuar a cobrança pela realização do respectivo serviço, de acordo com o valor estipulado na Planilhas de Formação de Preços, sem custos adicionais e desativação da conexão na localidade original.').
et_provenance('c113_2021_et_00136','et_ocs_113_2021',paragraphs([136])).
et_provenance_page('c113_2021_et_00136','et_ocs_113_2021',pages([36])).
et_clause_scope('c113_2021_et_00136','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00137','ET 4.8','4.8. AJUSTES DE PAGAMENTO').
clause_of('c113_2021_et_00137','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',137,'4.8. AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_113_2021',137,'4.8').
et_source_location('et_ocs_113_2021',137,pages([36])).
et_specification('et_ocs_113_2021',137,'dedicated_bloomberg_access_network','documented_item','4.8. AJUSTES DE PAGAMENTO').
et_provenance('c113_2021_et_00137','et_ocs_113_2021',paragraphs([137])).
et_provenance_page('c113_2021_et_00137','et_ocs_113_2021',pages([36])).
et_clause_scope('c113_2021_et_00137','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00138','ET 4.8.1','4.8.1. Na hipótese do não atendimento dos prazos estabelecidos no item 4.6, fica fixada a seguinte regra de ajuste no pagamento da instalação/implantação:').
clause_of('c113_2021_et_00138','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',138,'4.8.1. Na hipótese do não atendimento dos prazos estabelecidos no item 4.6, fica fixada a seguinte regra de ajuste no pagamento da instalação/implantação:').
et_source_item('et_ocs_113_2021',138,'4.8.1').
et_source_location('et_ocs_113_2021',138,pages([36])).
et_specification('et_ocs_113_2021',138,'dedicated_bloomberg_access_network','documented_item','4.8.1. Na hipótese do não atendimento dos prazos estabelecidos no item 4.6, fica fixada a seguinte regra de ajuste no pagamento da instalação/implantação:').
et_provenance('c113_2021_et_00138','et_ocs_113_2021',paragraphs([138])).
et_provenance_page('c113_2021_et_00138','et_ocs_113_2021',pages([36])).
et_clause_scope('c113_2021_et_00138','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00139','ET 4.8.1','Período de Ajuste no pagamento do serviço de descumprimento implantação De 1(um) até 30 (trinta) Redução de 0,5% (cinco décimos por cento) do dias corridos de atraso pagamento referente ao valor da implantação por dia corrido de atraso. Superior a 30 (trinta) dias Redução de 15% (quinze por cento) do corridos de atraso pagamento referente ao valor da implantação e multa – subitem 8.1.2.').
clause_of('c113_2021_et_00139','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',139,'Período de Ajuste no pagamento do serviço de descumprimento implantação De 1(um) até 30 (trinta) Redução de 0,5% (cinco décimos por cento) do dias corridos de atraso pagamento referente ao valor da implantação por dia corrido de atraso. Superior a 30 (trinta) dias Redução de 15% (quinze por cento) do corridos de atraso pagamento referente ao valor da implantação e multa – subitem 8.1.2.').
et_source_item('et_ocs_113_2021',139,'pagina_37').
et_source_location('et_ocs_113_2021',139,pages([37])).
et_specification('et_ocs_113_2021',139,'dedicated_bloomberg_access_network','documented_item','Período de Ajuste no pagamento do serviço de descumprimento implantação De 1(um) até 30 (trinta) Redução de 0,5% (cinco décimos por cento) do dias corridos de atraso pagamento referente ao valor da implantação por dia corrido de atraso. Superior a 30 (trinta) dias Redução de 15% (quinze por cento) do corridos de atraso pagamento referente ao valor da implantação e multa – subitem 8.1.2.').
et_provenance('c113_2021_et_00139','et_ocs_113_2021',paragraphs([139])).
et_provenance_page('c113_2021_et_00139','et_ocs_113_2021',pages([37])).
et_clause_scope('c113_2021_et_00139','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00140','ET 4.8.2','4.8.2. Na hipótese de as CONTRATADAS deixarem de garantir o Tempo de Resolução previsto para os chamados de manutenção dos Serviços de ACESSO BLOOMBERG citados no subitem 4.4.1.6, por problemas alheios ao BNDES, estas ficarão sujeitas à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, por chamado que tenha violado o NMS, calculados sobre o valor total da fatura, na forma da tabela abaixo: Prioridade Percentual de Desconto Inicial Nível 0 3,0% (três por cento) Nível 1 3,0% (três por cento) Nível 2 5% (cinco por cento) Nível 3 10% (dez por cento) Nível 4 15% (quinze por cento)').
clause_of('c113_2021_et_00140','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',140,'4.8.2. Na hipótese de as CONTRATADAS deixarem de garantir o Tempo de Resolução previsto para os chamados de manutenção dos Serviços de ACESSO BLOOMBERG citados no subitem 4.4.1.6, por problemas alheios ao BNDES, estas ficarão sujeitas à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, por chamado que tenha violado o NMS, calculados sobre o valor total da fatura, na forma da tabela abaixo: Prioridade Percentual de Desconto Inicial Nível 0 3,0% (três por cento) Nível 1 3,0% (três por cento) Nível 2 5% (cinco por cento) Nível 3 10% (dez por cento) Nível 4 15% (quinze por cento)').
et_source_item('et_ocs_113_2021',140,'4.8.2').
et_source_location('et_ocs_113_2021',140,pages([37])).
et_specification('et_ocs_113_2021',140,'dedicated_bloomberg_access_network','documented_item','4.8.2. Na hipótese de as CONTRATADAS deixarem de garantir o Tempo de Resolução previsto para os chamados de manutenção dos Serviços de ACESSO BLOOMBERG citados no subitem 4.4.1.6, por problemas alheios ao BNDES, estas ficarão sujeitas à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, por chamado que tenha violado o NMS, calculados sobre o valor total da fatura, na forma da tabela abaixo: Prioridade Percentual de Desconto Inicial Nível 0 3,0% (três por cento) Nível 1 3,0% (três por cento) Nível 2 5% (cinco por cento) Nível 3 10% (dez por cento) Nível 4 15% (quinze por cento)').
et_provenance('c113_2021_et_00140','et_ocs_113_2021',paragraphs([140])).
et_provenance_page('c113_2021_et_00140','et_ocs_113_2021',pages([37])).
et_clause_scope('c113_2021_et_00140','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00141','ET 4.8.2.1','4.8.2.1. Caso qualquer chamado de manutenção dos Serviços de ACESSO BLOOMBERG ultrapasse seu Tempo de Resolução previsto no subitem 4.4.1.6, deverá ser acrescido 1,00% (um por cento) de desconto do valor mensal da fatura/nota fiscal do mês de ocorrência do descumprimento, por unidade de tempo do respectivo chamado, ou seja, a cada hora para chamados Nível 0 e a cada dia por chamados do Nível 1 ao Nível 4. Tal percentual irá se somar ao Percentual de Desconto Inicial da tabela acima. Sendo assim, por exemplo, caso um chamado de Prioridade Nível 0 ultrapasse seu Tempo de Resolução previsto em 3 horas, o desconto total será de 3% + 3% = 6%.').
clause_of('c113_2021_et_00141','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',141,'4.8.2.1. Caso qualquer chamado de manutenção dos Serviços de ACESSO BLOOMBERG ultrapasse seu Tempo de Resolução previsto no subitem 4.4.1.6, deverá ser acrescido 1,00% (um por cento) de desconto do valor mensal da fatura/nota fiscal do mês de ocorrência do descumprimento, por unidade de tempo do respectivo chamado, ou seja, a cada hora para chamados Nível 0 e a cada dia por chamados do Nível 1 ao Nível 4. Tal percentual irá se somar ao Percentual de Desconto Inicial da tabela acima. Sendo assim, por exemplo, caso um chamado de Prioridade Nível 0 ultrapasse seu Tempo de Resolução previsto em 3 horas, o desconto total será de 3% + 3% = 6%.').
et_source_item('et_ocs_113_2021',141,'4.8.2.1').
et_source_location('et_ocs_113_2021',141,pages([37])).
et_specification('et_ocs_113_2021',141,'dedicated_bloomberg_access_network','documented_item','4.8.2.1. Caso qualquer chamado de manutenção dos Serviços de ACESSO BLOOMBERG ultrapasse seu Tempo de Resolução previsto no subitem 4.4.1.6, deverá ser acrescido 1,00% (um por cento) de desconto do valor mensal da fatura/nota fiscal do mês de ocorrência do descumprimento, por unidade de tempo do respectivo chamado, ou seja, a cada hora para chamados Nível 0 e a cada dia por chamados do Nível 1 ao Nível 4. Tal percentual irá se somar ao Percentual de Desconto Inicial da tabela acima. Sendo assim, por exemplo, caso um chamado de Prioridade Nível 0 ultrapasse seu Tempo de Resolução previsto em 3 horas, o desconto total será de 3% + 3% = 6%.').
et_provenance('c113_2021_et_00141','et_ocs_113_2021',paragraphs([141])).
et_provenance_page('c113_2021_et_00141','et_ocs_113_2021',pages([37])).
et_clause_scope('c113_2021_et_00141','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00142','ET 4.8.2.2','4.8.2.2. Caso o chamado persista aberto por 30 dias ou mais, será efetuado o desconto no mês de referência e às 0h do dia primeiro do mês subsequente será iniciada nova contagem de tempo para o desconto a que se refere o item 0, sem que seja acrescido, no entanto, o Percentual de Desconto da tabela acima.').
clause_of('c113_2021_et_00142','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',142,'4.8.2.2. Caso o chamado persista aberto por 30 dias ou mais, será efetuado o desconto no mês de referência e às 0h do dia primeiro do mês subsequente será iniciada nova contagem de tempo para o desconto a que se refere o item 0, sem que seja acrescido, no entanto, o Percentual de Desconto da tabela acima.').
et_source_item('et_ocs_113_2021',142,'4.8.2.2').
et_source_location('et_ocs_113_2021',142,pages([37])).
et_specification('et_ocs_113_2021',142,'dedicated_bloomberg_access_network','documented_item','4.8.2.2. Caso o chamado persista aberto por 30 dias ou mais, será efetuado o desconto no mês de referência e às 0h do dia primeiro do mês subsequente será iniciada nova contagem de tempo para o desconto a que se refere o item 0, sem que seja acrescido, no entanto, o Percentual de Desconto da tabela acima.').
et_provenance('c113_2021_et_00142','et_ocs_113_2021',paragraphs([142])).
et_provenance_page('c113_2021_et_00142','et_ocs_113_2021',pages([37])).
et_clause_scope('c113_2021_et_00142','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00143','ET 4.8.3','4.8.3. Os prazos máximos estipulados no item 4.8.1 poderão ser estendidos pelo Gestor do Contrato, caso julgue necessário. Na hipótese de as CONTRATADAS deixarem de garantir a meta do Índice de Disponibilidade estabelecida no subitem 4.4.3.1 por problemas alheios ao BNDES, ficarão sujeitas à aplicação dos seguintes descontos na fatura').
clause_of('c113_2021_et_00143','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',143,'4.8.3. Os prazos máximos estipulados no item 4.8.1 poderão ser estendidos pelo Gestor do Contrato, caso julgue necessário. Na hipótese de as CONTRATADAS deixarem de garantir a meta do Índice de Disponibilidade estabelecida no subitem 4.4.3.1 por problemas alheios ao BNDES, ficarão sujeitas à aplicação dos seguintes descontos na fatura').
et_source_item('et_ocs_113_2021',143,'4.8.3').
et_source_location('et_ocs_113_2021',143,pages([37])).
et_specification('et_ocs_113_2021',143,'dedicated_bloomberg_access_network','documented_item','4.8.3. Os prazos máximos estipulados no item 4.8.1 poderão ser estendidos pelo Gestor do Contrato, caso julgue necessário. Na hipótese de as CONTRATADAS deixarem de garantir a meta do Índice de Disponibilidade estabelecida no subitem 4.4.3.1 por problemas alheios ao BNDES, ficarão sujeitas à aplicação dos seguintes descontos na fatura').
et_provenance('c113_2021_et_00143','et_ocs_113_2021',paragraphs([143])).
et_provenance_page('c113_2021_et_00143','et_ocs_113_2021',pages([37])).
et_clause_scope('c113_2021_et_00143','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00144','ET 4.8.3','mensal de cobrança dos serviços contratados, calculados sobre o valor total da fatura, na forma da tabela abaixo:').
clause_of('c113_2021_et_00144','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',144,'mensal de cobrança dos serviços contratados, calculados sobre o valor total da fatura, na forma da tabela abaixo:').
et_source_item('et_ocs_113_2021',144,'pagina_38').
et_source_location('et_ocs_113_2021',144,pages([38])).
et_specification('et_ocs_113_2021',144,'dedicated_bloomberg_access_network','documented_item','mensal de cobrança dos serviços contratados, calculados sobre o valor total da fatura, na forma da tabela abaixo:').
et_provenance('c113_2021_et_00144','et_ocs_113_2021',paragraphs([144])).
et_provenance_page('c113_2021_et_00144','et_ocs_113_2021',pages([38])).
et_clause_scope('c113_2021_et_00144','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00145','ET 4.8.3','Disponibilidade Média Percentual de Desconto Maior ou igual a 80,00% e menor que 90,00% 20% (vinte por cento) Maior ou igual a 70,00% e menor que 80,00% 25% (vinte e cinco por cento) Maior ou igual a 60,00% e menor que 70,00% 30% (trinta por cento) Menor que 60,00% 30% (trinta por cento) e multa – subitem 8.1.2').
clause_of('c113_2021_et_00145','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',145,'Disponibilidade Média Percentual de Desconto Maior ou igual a 80,00% e menor que 90,00% 20% (vinte por cento) Maior ou igual a 70,00% e menor que 80,00% 25% (vinte e cinco por cento) Maior ou igual a 60,00% e menor que 70,00% 30% (trinta por cento) Menor que 60,00% 30% (trinta por cento) e multa – subitem 8.1.2').
et_source_item('et_ocs_113_2021',145,'pagina_38').
et_source_location('et_ocs_113_2021',145,pages([38])).
et_specification('et_ocs_113_2021',145,'dedicated_bloomberg_access_network','documented_item','Disponibilidade Média Percentual de Desconto Maior ou igual a 80,00% e menor que 90,00% 20% (vinte por cento) Maior ou igual a 70,00% e menor que 80,00% 25% (vinte e cinco por cento) Maior ou igual a 60,00% e menor que 70,00% 30% (trinta por cento) Menor que 60,00% 30% (trinta por cento) e multa – subitem 8.1.2').
et_provenance('c113_2021_et_00145','et_ocs_113_2021',paragraphs([145])).
et_provenance_page('c113_2021_et_00145','et_ocs_113_2021',pages([38])).
et_clause_scope('c113_2021_et_00145','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00146','ET 4.8.4','4.8.4. Caso o somatório dos percentuais de desconto relacionados aos serviços mencionados nos subitens 4.8.1 e 4.8.3 ultrapassem 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço, a CONTRATADA terá o desconto de 30% no valor mensal e estará sujeita, além dos ajustes de pagamentos, à multa prevista no item 8.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
clause_of('c113_2021_et_00146','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',146,'4.8.4. Caso o somatório dos percentuais de desconto relacionados aos serviços mencionados nos subitens 4.8.1 e 4.8.3 ultrapassem 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço, a CONTRATADA terá o desconto de 30% no valor mensal e estará sujeita, além dos ajustes de pagamentos, à multa prevista no item 8.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_item('et_ocs_113_2021',146,'4.8.4').
et_source_location('et_ocs_113_2021',146,pages([38])).
et_specification('et_ocs_113_2021',146,'dedicated_bloomberg_access_network','documented_item','4.8.4. Caso o somatório dos percentuais de desconto relacionados aos serviços mencionados nos subitens 4.8.1 e 4.8.3 ultrapassem 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço, a CONTRATADA terá o desconto de 30% no valor mensal e estará sujeita, além dos ajustes de pagamentos, à multa prevista no item 8.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_provenance('c113_2021_et_00146','et_ocs_113_2021',paragraphs([146])).
et_provenance_page('c113_2021_et_00146','et_ocs_113_2021',pages([38])).
et_clause_scope('c113_2021_et_00146','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00147','ET 4.8.4.1','4.8.4.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
clause_of('c113_2021_et_00147','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',147,'4.8.4.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_item('et_ocs_113_2021',147,'4.8.4.1').
et_source_location('et_ocs_113_2021',147,pages([38])).
et_specification('et_ocs_113_2021',147,'dedicated_bloomberg_access_network','documented_item','4.8.4.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_provenance('c113_2021_et_00147','et_ocs_113_2021',paragraphs([147])).
et_provenance_page('c113_2021_et_00147','et_ocs_113_2021',pages([38])).
et_clause_scope('c113_2021_et_00147','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00148','ET 4.8.4.2','4.8.4.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
clause_of('c113_2021_et_00148','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',148,'4.8.4.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_source_item('et_ocs_113_2021',148,'4.8.4.2').
et_source_location('et_ocs_113_2021',148,pages([38])).
et_specification('et_ocs_113_2021',148,'dedicated_bloomberg_access_network','documented_item','4.8.4.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_provenance('c113_2021_et_00148','et_ocs_113_2021',paragraphs([148])).
et_provenance_page('c113_2021_et_00148','et_ocs_113_2021',pages([38])).
et_clause_scope('c113_2021_et_00148','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00149','ET 4.8.5','4.8.5. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
clause_of('c113_2021_et_00149','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',149,'4.8.5. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_item('et_ocs_113_2021',149,'4.8.5').
et_source_location('et_ocs_113_2021',149,pages([38])).
et_specification('et_ocs_113_2021',149,'dedicated_bloomberg_access_network','documented_item','4.8.5. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_provenance('c113_2021_et_00149','et_ocs_113_2021',paragraphs([149])).
et_provenance_page('c113_2021_et_00149','et_ocs_113_2021',pages([38])).
et_clause_scope('c113_2021_et_00149','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00150','ET 4.9','4.9. OBRIGAÇÕES DA CONTRATADA').
clause_of('c113_2021_et_00150','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',150,'4.9. OBRIGAÇÕES DA CONTRATADA').
et_source_item('et_ocs_113_2021',150,'4.9').
et_source_location('et_ocs_113_2021',150,pages([38])).
et_specification('et_ocs_113_2021',150,'dedicated_bloomberg_access_network','documented_item','4.9. OBRIGAÇÕES DA CONTRATADA').
et_provenance('c113_2021_et_00150','et_ocs_113_2021',paragraphs([150])).
et_provenance_page('c113_2021_et_00150','et_ocs_113_2021',pages([38])).
et_clause_scope('c113_2021_et_00150','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00151','ET 4.9.1','4.9.1. As CONTRATADAS estarão obrigadas a cumprir as seguintes exigências, sempre que houver necessidade de instalação de equipamentos de sua propriedade em unidade do BNDES:').
clause_of('c113_2021_et_00151','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',151,'4.9.1. As CONTRATADAS estarão obrigadas a cumprir as seguintes exigências, sempre que houver necessidade de instalação de equipamentos de sua propriedade em unidade do BNDES:').
et_source_item('et_ocs_113_2021',151,'4.9.1').
et_source_location('et_ocs_113_2021',151,pages([38])).
et_specification('et_ocs_113_2021',151,'dedicated_bloomberg_access_network','documented_item','4.9.1. As CONTRATADAS estarão obrigadas a cumprir as seguintes exigências, sempre que houver necessidade de instalação de equipamentos de sua propriedade em unidade do BNDES:').
et_provenance('c113_2021_et_00151','et_ocs_113_2021',paragraphs([151])).
et_provenance_page('c113_2021_et_00151','et_ocs_113_2021',pages([38])).
et_clause_scope('c113_2021_et_00151','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00152','ET 4.9.1.1','4.9.1.1. Manter organizados e devidamente identificados seus equipamentos e canais de comunicação, atendendo sempre às exigências técnicas necessárias à operação normal (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); e').
clause_of('c113_2021_et_00152','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',152,'4.9.1.1. Manter organizados e devidamente identificados seus equipamentos e canais de comunicação, atendendo sempre às exigências técnicas necessárias à operação normal (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); e').
et_source_item('et_ocs_113_2021',152,'4.9.1.1').
et_source_location('et_ocs_113_2021',152,pages([38])).
et_specification('et_ocs_113_2021',152,'dedicated_bloomberg_access_network','documented_item','4.9.1.1. Manter organizados e devidamente identificados seus equipamentos e canais de comunicação, atendendo sempre às exigências técnicas necessárias à operação normal (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6); e').
et_provenance('c113_2021_et_00152','et_ocs_113_2021',paragraphs([152])).
et_provenance_page('c113_2021_et_00152','et_ocs_113_2021',pages([38])).
et_clause_scope('c113_2021_et_00152','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00153','ET 4.9.1.2','4.9.1.2. A desinstalação da infraestrutura e retirada dos equipamentos de cada CONTRATADA, em fase posterior').
clause_of('c113_2021_et_00153','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',153,'4.9.1.2. A desinstalação da infraestrutura e retirada dos equipamentos de cada CONTRATADA, em fase posterior').
et_source_item('et_ocs_113_2021',153,'4.9.1.2').
et_source_location('et_ocs_113_2021',153,pages([38])).
et_specification('et_ocs_113_2021',153,'dedicated_bloomberg_access_network','documented_item','4.9.1.2. A desinstalação da infraestrutura e retirada dos equipamentos de cada CONTRATADA, em fase posterior').
et_provenance('c113_2021_et_00153','et_ocs_113_2021',paragraphs([153])).
et_provenance_page('c113_2021_et_00153','et_ocs_113_2021',pages([38])).
et_clause_scope('c113_2021_et_00153','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00154','ET 4.9.1.2','à de Implantação no endereço de origem é, em caso de Remanejamento, bem como no término da vigência contratual, de responsabilidade da CONTRATADA, e deverá ocorrer em até 30 (trinta) dias corridos após assinatura do respectivo Termo de Recebimento do Remanejamento ou do término da vigência contratual e mediante autorização específica emitida pelo BNDES. Convém ressaltar que, após o término deste prazo, o BNDES não mais se responsabiliza pela guarda destes equipamentos, bem como poderá aplicar a penalidade descrita no subitem 8.1.3.').
clause_of('c113_2021_et_00154','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',154,'à de Implantação no endereço de origem é, em caso de Remanejamento, bem como no término da vigência contratual, de responsabilidade da CONTRATADA, e deverá ocorrer em até 30 (trinta) dias corridos após assinatura do respectivo Termo de Recebimento do Remanejamento ou do término da vigência contratual e mediante autorização específica emitida pelo BNDES. Convém ressaltar que, após o término deste prazo, o BNDES não mais se responsabiliza pela guarda destes equipamentos, bem como poderá aplicar a penalidade descrita no subitem 8.1.3.').
et_source_item('et_ocs_113_2021',154,'pagina_39').
et_source_location('et_ocs_113_2021',154,pages([39])).
et_specification('et_ocs_113_2021',154,'dedicated_bloomberg_access_network','documented_item','à de Implantação no endereço de origem é, em caso de Remanejamento, bem como no término da vigência contratual, de responsabilidade da CONTRATADA, e deverá ocorrer em até 30 (trinta) dias corridos após assinatura do respectivo Termo de Recebimento do Remanejamento ou do término da vigência contratual e mediante autorização específica emitida pelo BNDES. Convém ressaltar que, após o término deste prazo, o BNDES não mais se responsabiliza pela guarda destes equipamentos, bem como poderá aplicar a penalidade descrita no subitem 8.1.3.').
et_provenance('c113_2021_et_00154','et_ocs_113_2021',paragraphs([154])).
et_provenance_page('c113_2021_et_00154','et_ocs_113_2021',pages([39])).
et_clause_scope('c113_2021_et_00154','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00155','ET 4.9.2','4.9.2. Cada CONTRATADA deverá também:').
clause_of('c113_2021_et_00155','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',155,'4.9.2. Cada CONTRATADA deverá também:').
et_source_item('et_ocs_113_2021',155,'4.9.2').
et_source_location('et_ocs_113_2021',155,pages([39])).
et_specification('et_ocs_113_2021',155,'dedicated_bloomberg_access_network','documented_item','4.9.2. Cada CONTRATADA deverá também:').
et_provenance('c113_2021_et_00155','et_ocs_113_2021',paragraphs([155])).
et_provenance_page('c113_2021_et_00155','et_ocs_113_2021',pages([39])).
et_clause_scope('c113_2021_et_00155','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00156','ET 4.9.2.1','4.9.2.1. Proceder a novas instalações de canais de comunicação e outros serviços, que porventura sejam solicitados durante a vigência do CONTRATO, desde que estes sejam pertinentes ao objeto;').
clause_of('c113_2021_et_00156','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',156,'4.9.2.1. Proceder a novas instalações de canais de comunicação e outros serviços, que porventura sejam solicitados durante a vigência do CONTRATO, desde que estes sejam pertinentes ao objeto;').
et_source_item('et_ocs_113_2021',156,'4.9.2.1').
et_source_location('et_ocs_113_2021',156,pages([39])).
et_specification('et_ocs_113_2021',156,'dedicated_bloomberg_access_network','documented_item','4.9.2.1. Proceder a novas instalações de canais de comunicação e outros serviços, que porventura sejam solicitados durante a vigência do CONTRATO, desde que estes sejam pertinentes ao objeto;').
et_provenance('c113_2021_et_00156','et_ocs_113_2021',paragraphs([156])).
et_provenance_page('c113_2021_et_00156','et_ocs_113_2021',pages([39])).
et_clause_scope('c113_2021_et_00156','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00157','ET 4.9.2.2','4.9.2.2. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
clause_of('c113_2021_et_00157','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',157,'4.9.2.2. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
et_source_item('et_ocs_113_2021',157,'4.9.2.2').
et_source_location('et_ocs_113_2021',157,pages([39])).
et_specification('et_ocs_113_2021',157,'dedicated_bloomberg_access_network','documented_item','4.9.2.2. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
et_provenance('c113_2021_et_00157','et_ocs_113_2021',paragraphs([157])).
et_provenance_page('c113_2021_et_00157','et_ocs_113_2021',pages([39])).
et_clause_scope('c113_2021_et_00157','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00158','ET 4.9.2.3','4.9.2.3. Manter, durante toda a vigência do CONTRATO, o “escalation list” atualizada (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
clause_of('c113_2021_et_00158','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',158,'4.9.2.3. Manter, durante toda a vigência do CONTRATO, o “escalation list” atualizada (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
et_source_item('et_ocs_113_2021',158,'4.9.2.3').
et_source_location('et_ocs_113_2021',158,pages([39])).
et_specification('et_ocs_113_2021',158,'dedicated_bloomberg_access_network','documented_item','4.9.2.3. Manter, durante toda a vigência do CONTRATO, o “escalation list” atualizada (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
et_provenance('c113_2021_et_00158','et_ocs_113_2021',paragraphs([158])).
et_provenance_page('c113_2021_et_00158','et_ocs_113_2021',pages([39])).
et_clause_scope('c113_2021_et_00158','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00159','ET 4.9.2.4','4.9.2.4. Informar o CPF, nome completo e informações para contato atualizadas acerca do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
clause_of('c113_2021_et_00159','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',159,'4.9.2.4. Informar o CPF, nome completo e informações para contato atualizadas acerca do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
et_source_item('et_ocs_113_2021',159,'4.9.2.4').
et_source_location('et_ocs_113_2021',159,pages([39])).
et_specification('et_ocs_113_2021',159,'dedicated_bloomberg_access_network','documented_item','4.9.2.4. Informar o CPF, nome completo e informações para contato atualizadas acerca do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
et_provenance('c113_2021_et_00159','et_ocs_113_2021',paragraphs([159])).
et_provenance_page('c113_2021_et_00159','et_ocs_113_2021',pages([39])).
et_clause_scope('c113_2021_et_00159','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00160','ET 4.9.2.5','4.9.2.5. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente e prestar os esclarecimentos necessários;').
clause_of('c113_2021_et_00160','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',160,'4.9.2.5. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente e prestar os esclarecimentos necessários;').
et_source_item('et_ocs_113_2021',160,'4.9.2.5').
et_source_location('et_ocs_113_2021',160,pages([39])).
et_specification('et_ocs_113_2021',160,'dedicated_bloomberg_access_network','documented_item','4.9.2.5. Comunicar imediatamente ao BNDES qualquer anormalidade de caráter urgente e prestar os esclarecimentos necessários;').
et_provenance('c113_2021_et_00160','et_ocs_113_2021',paragraphs([160])).
et_provenance_page('c113_2021_et_00160','et_ocs_113_2021',pages([39])).
et_clause_scope('c113_2021_et_00160','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00161','ET 4.9.2.6','4.9.2.6. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos da subcontratada;').
clause_of('c113_2021_et_00161','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',161,'4.9.2.6. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos da subcontratada;').
et_source_item('et_ocs_113_2021',161,'4.9.2.6').
et_source_location('et_ocs_113_2021',161,pages([39])).
et_specification('et_ocs_113_2021',161,'dedicated_bloomberg_access_network','documented_item','4.9.2.6. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos da subcontratada;').
et_provenance('c113_2021_et_00161','et_ocs_113_2021',paragraphs([161])).
et_provenance_page('c113_2021_et_00161','et_ocs_113_2021',pages([39])).
et_clause_scope('c113_2021_et_00161','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00162','ET 4.9.2.7','4.9.2.7. Durante a fase de encerramento do CONTRATO, atender a todas as solicitações do BNDES, relativas à implantação do novo serviço;').
clause_of('c113_2021_et_00162','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',162,'4.9.2.7. Durante a fase de encerramento do CONTRATO, atender a todas as solicitações do BNDES, relativas à implantação do novo serviço;').
et_source_item('et_ocs_113_2021',162,'4.9.2.7').
et_source_location('et_ocs_113_2021',162,pages([39])).
et_specification('et_ocs_113_2021',162,'dedicated_bloomberg_access_network','documented_item','4.9.2.7. Durante a fase de encerramento do CONTRATO, atender a todas as solicitações do BNDES, relativas à implantação do novo serviço;').
et_provenance('c113_2021_et_00162','et_ocs_113_2021',paragraphs([162])).
et_provenance_page('c113_2021_et_00162','et_ocs_113_2021',pages([39])).
et_clause_scope('c113_2021_et_00162','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00163','ET 4.9.2.8','4.9.2.8. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO;').
clause_of('c113_2021_et_00163','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',163,'4.9.2.8. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO;').
et_source_item('et_ocs_113_2021',163,'4.9.2.8').
et_source_location('et_ocs_113_2021',163,pages([39])).
et_specification('et_ocs_113_2021',163,'dedicated_bloomberg_access_network','documented_item','4.9.2.8. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do CONTRATO;').
et_provenance('c113_2021_et_00163','et_ocs_113_2021',paragraphs([163])).
et_provenance_page('c113_2021_et_00163','et_ocs_113_2021',pages([39])).
et_clause_scope('c113_2021_et_00163','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00164','ET 4.9.2.9','4.9.2.9. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c113_2021_et_00164','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',164,'4.9.2.9. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
et_source_item('et_ocs_113_2021',164,'4.9.2.9').
et_source_location('et_ocs_113_2021',164,pages([39])).
et_specification('et_ocs_113_2021',164,'dedicated_bloomberg_access_network','documented_item','4.9.2.9. Adotar, sempre que cabível, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
et_provenance('c113_2021_et_00164','et_ocs_113_2021',paragraphs([164])).
et_provenance_page('c113_2021_et_00164','et_ocs_113_2021',pages([39])).
et_clause_scope('c113_2021_et_00164','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00165','ET 4.9.2.10','4.9.2.10. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos').
clause_of('c113_2021_et_00165','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',165,'4.9.2.10. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos').
et_source_item('et_ocs_113_2021',165,'4.9.2.10').
et_source_location('et_ocs_113_2021',165,pages([39])).
et_specification('et_ocs_113_2021',165,'dedicated_bloomberg_access_network','documented_item','4.9.2.10. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos').
et_provenance('c113_2021_et_00165','et_ocs_113_2021',paragraphs([165])).
et_provenance_page('c113_2021_et_00165','et_ocs_113_2021',pages([39])).
et_clause_scope('c113_2021_et_00165','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00166','ET 4.9.2.10','seus profissionais e os da subcontratada alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c113_2021_et_00166','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',166,'seus profissionais e os da subcontratada alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
et_source_item('et_ocs_113_2021',166,'pagina_40').
et_source_location('et_ocs_113_2021',166,pages([40])).
et_specification('et_ocs_113_2021',166,'dedicated_bloomberg_access_network','documented_item','seus profissionais e os da subcontratada alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
et_provenance('c113_2021_et_00166','et_ocs_113_2021',paragraphs([166])).
et_provenance_page('c113_2021_et_00166','et_ocs_113_2021',pages([40])).
et_clause_scope('c113_2021_et_00166','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00167','ET 4.9.2.11','4.9.2.11. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO;').
clause_of('c113_2021_et_00167','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',167,'4.9.2.11. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO;').
et_source_item('et_ocs_113_2021',167,'4.9.2.11').
et_source_location('et_ocs_113_2021',167,pages([40])).
et_specification('et_ocs_113_2021',167,'dedicated_bloomberg_access_network','documented_item','4.9.2.11. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO;').
et_provenance('c113_2021_et_00167','et_ocs_113_2021',paragraphs([167])).
et_provenance_page('c113_2021_et_00167','et_ocs_113_2021',pages([40])).
et_clause_scope('c113_2021_et_00167','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00168','ET 4.9.2.12','4.9.2.12. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c113_2021_et_00168','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',168,'4.9.2.12. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_source_item('et_ocs_113_2021',168,'4.9.2.12').
et_source_location('et_ocs_113_2021',168,pages([40])).
et_specification('et_ocs_113_2021',168,'dedicated_bloomberg_access_network','documented_item','4.9.2.12. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_provenance('c113_2021_et_00168','et_ocs_113_2021',paragraphs([168])).
et_provenance_page('c113_2021_et_00168','et_ocs_113_2021',pages([40])).
et_clause_scope('c113_2021_et_00168','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00169','ET 4.9.2.13','4.9.2.13. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
clause_of('c113_2021_et_00169','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',169,'4.9.2.13. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
et_source_item('et_ocs_113_2021',169,'4.9.2.13').
et_source_location('et_ocs_113_2021',169,pages([40])).
et_specification('et_ocs_113_2021',169,'dedicated_bloomberg_access_network','documented_item','4.9.2.13. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
et_provenance('c113_2021_et_00169','et_ocs_113_2021',paragraphs([169])).
et_provenance_page('c113_2021_et_00169','et_ocs_113_2021',pages([40])).
et_clause_scope('c113_2021_et_00169','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00170','ET 4.9.2.14','4.9.2.14. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c113_2021_et_00170','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',170,'4.9.2.14. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_113_2021',170,'4.9.2.14').
et_source_location('et_ocs_113_2021',170,pages([40])).
et_specification('et_ocs_113_2021',170,'dedicated_bloomberg_access_network','documented_item','4.9.2.14. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_provenance('c113_2021_et_00170','et_ocs_113_2021',paragraphs([170])).
et_provenance_page('c113_2021_et_00170','et_ocs_113_2021',pages([40])).
et_clause_scope('c113_2021_et_00170','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00171','ET 4.9.2.15','4.9.2.15. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c113_2021_et_00171','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',171,'4.9.2.15. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_source_item('et_ocs_113_2021',171,'4.9.2.15').
et_source_location('et_ocs_113_2021',171,pages([40])).
et_specification('et_ocs_113_2021',171,'dedicated_bloomberg_access_network','documented_item','4.9.2.15. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_provenance('c113_2021_et_00171','et_ocs_113_2021',paragraphs([171])).
et_provenance_page('c113_2021_et_00171','et_ocs_113_2021',pages([40])).
et_clause_scope('c113_2021_et_00171','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00172','ET 4.9.2.16','4.9.2.16. Indicar seus dados de endereço, telefone e endereço de e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
clause_of('c113_2021_et_00172','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',172,'4.9.2.16. Indicar seus dados de endereço, telefone e endereço de e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
et_source_item('et_ocs_113_2021',172,'4.9.2.16').
et_source_location('et_ocs_113_2021',172,pages([40])).
et_specification('et_ocs_113_2021',172,'dedicated_bloomberg_access_network','documented_item','4.9.2.16. Indicar seus dados de endereço, telefone e endereço de e-mail, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Nível 3, conforme a tabela do subitem 4.4.1.6);').
et_provenance('c113_2021_et_00172','et_ocs_113_2021',paragraphs([172])).
et_provenance_page('c113_2021_et_00172','et_ocs_113_2021',pages([40])).
et_clause_scope('c113_2021_et_00172','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00173','ET 4.9.2.17','4.9.2.17. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
clause_of('c113_2021_et_00173','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',173,'4.9.2.17. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
et_source_item('et_ocs_113_2021',173,'4.9.2.17').
et_source_location('et_ocs_113_2021',173,pages([40])).
et_specification('et_ocs_113_2021',173,'dedicated_bloomberg_access_network','documented_item','4.9.2.17. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
et_provenance('c113_2021_et_00173','et_ocs_113_2021',paragraphs([173])).
et_provenance_page('c113_2021_et_00173','et_ocs_113_2021',pages([40])).
et_clause_scope('c113_2021_et_00173','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00174','ET 4.9.2.18','4.9.2.18. Manter durante a vigência do Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES, e').
clause_of('c113_2021_et_00174','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',174,'4.9.2.18. Manter durante a vigência do Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES, e').
et_source_item('et_ocs_113_2021',174,'4.9.2.18').
et_source_location('et_ocs_113_2021',174,pages([40])).
et_specification('et_ocs_113_2021',174,'dedicated_bloomberg_access_network','documented_item','4.9.2.18. Manter durante a vigência do Contrato todas as condições de habilitação exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES, e').
et_provenance('c113_2021_et_00174','et_ocs_113_2021',paragraphs([174])).
et_provenance_page('c113_2021_et_00174','et_ocs_113_2021',pages([40])).
et_clause_scope('c113_2021_et_00174','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00175','ET 4.9.2.19','4.9.2.19. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da CONTRATADA a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal;').
clause_of('c113_2021_et_00175','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',175,'4.9.2.19. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da CONTRATADA a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal;').
et_source_item('et_ocs_113_2021',175,'4.9.2.19').
et_source_location('et_ocs_113_2021',175,pages([40])).
et_specification('et_ocs_113_2021',175,'dedicated_bloomberg_access_network','documented_item','4.9.2.19. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da CONTRATADA a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal;').
et_provenance('c113_2021_et_00175','et_ocs_113_2021',paragraphs([175])).
et_provenance_page('c113_2021_et_00175','et_ocs_113_2021',pages([40])).
et_clause_scope('c113_2021_et_00175','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00176','ET 5','5. VISTORIA FACULTATIVA').
clause_of('c113_2021_et_00176','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',176,'5. VISTORIA FACULTATIVA').
et_source_item('et_ocs_113_2021',176,'5').
et_source_location('et_ocs_113_2021',176,pages([41])).
et_specification('et_ocs_113_2021',176,'dedicated_bloomberg_access_network','documented_item','5. VISTORIA FACULTATIVA').
et_provenance('c113_2021_et_00176','et_ocs_113_2021',paragraphs([176])).
et_provenance_page('c113_2021_et_00176','et_ocs_113_2021',pages([41])).
et_clause_scope('c113_2021_et_00176','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00177','ET 5.1','5.1. É facultado às LICITANTES vistoriar as instalações de cada Unidade Funcional, citada no item 3, com o objetivo de avaliar as condições da execução dos serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando a uma adequada formulação da proposta.').
clause_of('c113_2021_et_00177','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',177,'5.1. É facultado às LICITANTES vistoriar as instalações de cada Unidade Funcional, citada no item 3, com o objetivo de avaliar as condições da execução dos serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando a uma adequada formulação da proposta.').
et_source_item('et_ocs_113_2021',177,'5.1').
et_source_location('et_ocs_113_2021',177,pages([41])).
et_specification('et_ocs_113_2021',177,'dedicated_bloomberg_access_network','documented_item','5.1. É facultado às LICITANTES vistoriar as instalações de cada Unidade Funcional, citada no item 3, com o objetivo de avaliar as condições da execução dos serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando a uma adequada formulação da proposta.').
et_provenance('c113_2021_et_00177','et_ocs_113_2021',paragraphs([177])).
et_provenance_page('c113_2021_et_00177','et_ocs_113_2021',pages([41])).
et_clause_scope('c113_2021_et_00177','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00178','ET 5.2','5.2. Em nenhuma hipótese a LICITANTE poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas.').
clause_of('c113_2021_et_00178','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',178,'5.2. Em nenhuma hipótese a LICITANTE poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas.').
et_source_item('et_ocs_113_2021',178,'5.2').
et_source_location('et_ocs_113_2021',178,pages([41])).
et_specification('et_ocs_113_2021',178,'dedicated_bloomberg_access_network','documented_item','5.2. Em nenhuma hipótese a LICITANTE poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas.').
et_provenance('c113_2021_et_00178','et_ocs_113_2021',paragraphs([178])).
et_provenance_page('c113_2021_et_00178','et_ocs_113_2021',pages([41])).
et_clause_scope('c113_2021_et_00178','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00179','ET 5.3','5.3. As LICITANTES poderão vistoriar os locais de instalação e prestação dos serviços, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
clause_of('c113_2021_et_00179','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',179,'5.3. As LICITANTES poderão vistoriar os locais de instalação e prestação dos serviços, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
et_source_item('et_ocs_113_2021',179,'5.3').
et_source_location('et_ocs_113_2021',179,pages([41])).
et_specification('et_ocs_113_2021',179,'dedicated_bloomberg_access_network','documented_item','5.3. As LICITANTES poderão vistoriar os locais de instalação e prestação dos serviços, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
et_provenance('c113_2021_et_00179','et_ocs_113_2021',paragraphs([179])).
et_provenance_page('c113_2021_et_00179','et_ocs_113_2021',pages([41])).
et_clause_scope('c113_2021_et_00179','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00180','ET 5.4','5.4. Durante a vistoria, as LICITANTES serão acompanhadas por um empregado do BNDES, devendo marcar previamente, com uma antecedência mínima de 1 (um) dia útil, a visita pelo e-mail licitacoes.infra@bndes.gov.br.').
clause_of('c113_2021_et_00180','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',180,'5.4. Durante a vistoria, as LICITANTES serão acompanhadas por um empregado do BNDES, devendo marcar previamente, com uma antecedência mínima de 1 (um) dia útil, a visita pelo e-mail licitacoes.infra@bndes.gov.br.').
et_source_item('et_ocs_113_2021',180,'5.4').
et_source_location('et_ocs_113_2021',180,pages([41])).
et_specification('et_ocs_113_2021',180,'dedicated_bloomberg_access_network','documented_item','5.4. Durante a vistoria, as LICITANTES serão acompanhadas por um empregado do BNDES, devendo marcar previamente, com uma antecedência mínima de 1 (um) dia útil, a visita pelo e-mail licitacoes.infra@bndes.gov.br.').
et_provenance('c113_2021_et_00180','et_ocs_113_2021',paragraphs([180])).
et_provenance_page('c113_2021_et_00180','et_ocs_113_2021',pages([41])).
et_clause_scope('c113_2021_et_00180','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00181','ET 5.5','5.5. Todas as vistorias das instalações de cada Unidade Funcional, citada no item 3, deverão ocorrer até dois dias úteis anteriores à data da sessão pública.').
clause_of('c113_2021_et_00181','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',181,'5.5. Todas as vistorias das instalações de cada Unidade Funcional, citada no item 3, deverão ocorrer até dois dias úteis anteriores à data da sessão pública.').
et_source_item('et_ocs_113_2021',181,'5.5').
et_source_location('et_ocs_113_2021',181,pages([41])).
et_specification('et_ocs_113_2021',181,'dedicated_bloomberg_access_network','documented_item','5.5. Todas as vistorias das instalações de cada Unidade Funcional, citada no item 3, deverão ocorrer até dois dias úteis anteriores à data da sessão pública.').
et_provenance('c113_2021_et_00181','et_ocs_113_2021',paragraphs([181])).
et_provenance_page('c113_2021_et_00181','et_ocs_113_2021',pages([41])).
et_clause_scope('c113_2021_et_00181','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00182','ET 5.6','5.6. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias.').
clause_of('c113_2021_et_00182','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',182,'5.6. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias.').
et_source_item('et_ocs_113_2021',182,'5.6').
et_source_location('et_ocs_113_2021',182,pages([41])).
et_specification('et_ocs_113_2021',182,'dedicated_bloomberg_access_network','documented_item','5.6. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias.').
et_provenance('c113_2021_et_00182','et_ocs_113_2021',paragraphs([182])).
et_provenance_page('c113_2021_et_00182','et_ocs_113_2021',pages([41])).
et_clause_scope('c113_2021_et_00182','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00183','ET 5.7','5.7. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, dentro do prazo previsto no subitem 5.5, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado.').
clause_of('c113_2021_et_00183','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',183,'5.7. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, dentro do prazo previsto no subitem 5.5, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado.').
et_source_item('et_ocs_113_2021',183,'5.7').
et_source_location('et_ocs_113_2021',183,pages([41])).
et_specification('et_ocs_113_2021',183,'dedicated_bloomberg_access_network','documented_item','5.7. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, dentro do prazo previsto no subitem 5.5, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado.').
et_provenance('c113_2021_et_00183','et_ocs_113_2021',paragraphs([183])).
et_provenance_page('c113_2021_et_00183','et_ocs_113_2021',pages([41])).
et_clause_scope('c113_2021_et_00183','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00184','ET 5.8','5.8. Durante a vistoria de cada Unidade Funcional, citada no item 3, não será permitido o porte de ímãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
clause_of('c113_2021_et_00184','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',184,'5.8. Durante a vistoria de cada Unidade Funcional, citada no item 3, não será permitido o porte de ímãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
et_source_item('et_ocs_113_2021',184,'5.8').
et_source_location('et_ocs_113_2021',184,pages([41])).
et_specification('et_ocs_113_2021',184,'dedicated_bloomberg_access_network','documented_item','5.8. Durante a vistoria de cada Unidade Funcional, citada no item 3, não será permitido o porte de ímãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
et_provenance('c113_2021_et_00184','et_ocs_113_2021',paragraphs([184])).
et_provenance_page('c113_2021_et_00184','et_ocs_113_2021',pages([41])).
et_clause_scope('c113_2021_et_00184','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00185','ET 5.9','5.9. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria deverão ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
clause_of('c113_2021_et_00185','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',185,'5.9. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria deverão ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
et_source_item('et_ocs_113_2021',185,'5.9').
et_source_location('et_ocs_113_2021',185,pages([41])).
et_specification('et_ocs_113_2021',185,'dedicated_bloomberg_access_network','documented_item','5.9. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria deverão ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
et_provenance('c113_2021_et_00185','et_ocs_113_2021',paragraphs([185])).
et_provenance_page('c113_2021_et_00185','et_ocs_113_2021',pages([41])).
et_clause_scope('c113_2021_et_00185','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00186','ET 6','6. PROPOSTA DE PREÇOS').
clause_of('c113_2021_et_00186','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',186,'6. PROPOSTA DE PREÇOS').
et_source_item('et_ocs_113_2021',186,'6').
et_source_location('et_ocs_113_2021',186,pages([41])).
et_specification('et_ocs_113_2021',186,'dedicated_bloomberg_access_network','documented_item','6. PROPOSTA DE PREÇOS').
et_provenance('c113_2021_et_00186','et_ocs_113_2021',paragraphs([186])).
et_provenance_page('c113_2021_et_00186','et_ocs_113_2021',pages([41])).
et_clause_scope('c113_2021_et_00186','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00187','ET 6.1','6.1. Cada LICITANTE deverá cotar, para o(s) ITEM(NS) que optar, em valores unitários e globais, na forma das planilhas de formação de preços do item 16, todos os componentes necessários para atender às exigências do edital e seus anexos.').
clause_of('c113_2021_et_00187','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',187,'6.1. Cada LICITANTE deverá cotar, para o(s) ITEM(NS) que optar, em valores unitários e globais, na forma das planilhas de formação de preços do item 16, todos os componentes necessários para atender às exigências do edital e seus anexos.').
et_source_item('et_ocs_113_2021',187,'6.1').
et_source_location('et_ocs_113_2021',187,pages([41])).
et_specification('et_ocs_113_2021',187,'dedicated_bloomberg_access_network','documented_item','6.1. Cada LICITANTE deverá cotar, para o(s) ITEM(NS) que optar, em valores unitários e globais, na forma das planilhas de formação de preços do item 16, todos os componentes necessários para atender às exigências do edital e seus anexos.').
et_provenance('c113_2021_et_00187','et_ocs_113_2021',paragraphs([187])).
et_provenance_page('c113_2021_et_00187','et_ocs_113_2021',pages([41])).
et_clause_scope('c113_2021_et_00187','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00188','ET 6.2','6.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
clause_of('c113_2021_et_00188','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',188,'6.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_source_item('et_ocs_113_2021',188,'6.2').
et_source_location('et_ocs_113_2021',188,pages([42])).
et_specification('et_ocs_113_2021',188,'dedicated_bloomberg_access_network','documented_item','6.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_provenance('c113_2021_et_00188','et_ocs_113_2021',paragraphs([188])).
et_provenance_page('c113_2021_et_00188','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00188','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00189','ET 6.2.1','6.2.1. Descrição do OBJETO;').
clause_of('c113_2021_et_00189','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',189,'6.2.1. Descrição do OBJETO;').
et_source_item('et_ocs_113_2021',189,'6.2.1').
et_source_location('et_ocs_113_2021',189,pages([42])).
et_specification('et_ocs_113_2021',189,'dedicated_bloomberg_access_network','documented_item','6.2.1. Descrição do OBJETO;').
et_provenance('c113_2021_et_00189','et_ocs_113_2021',paragraphs([189])).
et_provenance_page('c113_2021_et_00189','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00189','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00190','ET 6.2.2','6.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ;').
clause_of('c113_2021_et_00190','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',190,'6.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ;').
et_source_item('et_ocs_113_2021',190,'6.2.2').
et_source_location('et_ocs_113_2021',190,pages([42])).
et_specification('et_ocs_113_2021',190,'dedicated_bloomberg_access_network','documented_item','6.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ;').
et_provenance('c113_2021_et_00190','et_ocs_113_2021',paragraphs([190])).
et_provenance_page('c113_2021_et_00190','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00190','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00191','ET 6.2.3','6.2.3. Identificação do responsável, com seu CPF;').
clause_of('c113_2021_et_00191','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',191,'6.2.3. Identificação do responsável, com seu CPF;').
et_source_item('et_ocs_113_2021',191,'6.2.3').
et_source_location('et_ocs_113_2021',191,pages([42])).
et_specification('et_ocs_113_2021',191,'dedicated_bloomberg_access_network','documented_item','6.2.3. Identificação do responsável, com seu CPF;').
et_provenance('c113_2021_et_00191','et_ocs_113_2021',paragraphs([191])).
et_provenance_page('c113_2021_et_00191','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00191','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00192','ET 6.2.4','6.2.4. Data e assinatura do responsável;').
clause_of('c113_2021_et_00192','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',192,'6.2.4. Data e assinatura do responsável;').
et_source_item('et_ocs_113_2021',192,'6.2.4').
et_source_location('et_ocs_113_2021',192,pages([42])).
et_specification('et_ocs_113_2021',192,'dedicated_bloomberg_access_network','documented_item','6.2.4. Data e assinatura do responsável;').
et_provenance('c113_2021_et_00192','et_ocs_113_2021',paragraphs([192])).
et_provenance_page('c113_2021_et_00192','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00192','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00193','ET 6.2.5','6.2.5. Prazo de validade da proposta;').
clause_of('c113_2021_et_00193','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',193,'6.2.5. Prazo de validade da proposta;').
et_source_item('et_ocs_113_2021',193,'6.2.5').
et_source_location('et_ocs_113_2021',193,pages([42])).
et_specification('et_ocs_113_2021',193,'dedicated_bloomberg_access_network','documented_item','6.2.5. Prazo de validade da proposta;').
et_provenance('c113_2021_et_00193','et_ocs_113_2021',paragraphs([193])).
et_provenance_page('c113_2021_et_00193','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00193','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00194','ET 6.2.6','6.2.6. Descrição das características dos equipamentos e canais de comunicações que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada.').
clause_of('c113_2021_et_00194','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',194,'6.2.6. Descrição das características dos equipamentos e canais de comunicações que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada.').
et_source_item('et_ocs_113_2021',194,'6.2.6').
et_source_location('et_ocs_113_2021',194,pages([42])).
et_specification('et_ocs_113_2021',194,'dedicated_bloomberg_access_network','documented_item','6.2.6. Descrição das características dos equipamentos e canais de comunicações que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada.').
et_provenance('c113_2021_et_00194','et_ocs_113_2021',paragraphs([194])).
et_provenance_page('c113_2021_et_00194','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00194','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00195','ET 6.3','6.3. Deverá ser apresentada uma Proposta de Preços para cada ITEM de interesse da LICITANTE.').
clause_of('c113_2021_et_00195','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',195,'6.3. Deverá ser apresentada uma Proposta de Preços para cada ITEM de interesse da LICITANTE.').
et_source_item('et_ocs_113_2021',195,'6.3').
et_source_location('et_ocs_113_2021',195,pages([42])).
et_specification('et_ocs_113_2021',195,'dedicated_bloomberg_access_network','documented_item','6.3. Deverá ser apresentada uma Proposta de Preços para cada ITEM de interesse da LICITANTE.').
et_provenance('c113_2021_et_00195','et_ocs_113_2021',paragraphs([195])).
et_provenance_page('c113_2021_et_00195','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00195','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00196','ET 6.4','6.4. Para cada ITEM, os preços deverão ser preenchidos conforme o respectivo modelo de planilha constante no item 16, cabendo à equipe do BNDES responsável pela análise técnica das propostas a validação dos resultados dos cálculos apresentados pela LICITANTE. Em caso de incorreções, a Equipe de Apoio ao Pregoeiro apresentará ao Pregoeiro os cálculos corretos, obtidos a partir dos valores unitários cotados.').
clause_of('c113_2021_et_00196','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',196,'6.4. Para cada ITEM, os preços deverão ser preenchidos conforme o respectivo modelo de planilha constante no item 16, cabendo à equipe do BNDES responsável pela análise técnica das propostas a validação dos resultados dos cálculos apresentados pela LICITANTE. Em caso de incorreções, a Equipe de Apoio ao Pregoeiro apresentará ao Pregoeiro os cálculos corretos, obtidos a partir dos valores unitários cotados.').
et_source_item('et_ocs_113_2021',196,'6.4').
et_source_location('et_ocs_113_2021',196,pages([42])).
et_specification('et_ocs_113_2021',196,'dedicated_bloomberg_access_network','documented_item','6.4. Para cada ITEM, os preços deverão ser preenchidos conforme o respectivo modelo de planilha constante no item 16, cabendo à equipe do BNDES responsável pela análise técnica das propostas a validação dos resultados dos cálculos apresentados pela LICITANTE. Em caso de incorreções, a Equipe de Apoio ao Pregoeiro apresentará ao Pregoeiro os cálculos corretos, obtidos a partir dos valores unitários cotados.').
et_provenance('c113_2021_et_00196','et_ocs_113_2021',paragraphs([196])).
et_provenance_page('c113_2021_et_00196','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00196','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00197','ET 6.5','6.5. As descrições constantes no item 16 estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição do material, equipamentos e serviços a serem fornecidos.').
clause_of('c113_2021_et_00197','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',197,'6.5. As descrições constantes no item 16 estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_source_item('et_ocs_113_2021',197,'6.5').
et_source_location('et_ocs_113_2021',197,pages([42])).
et_specification('et_ocs_113_2021',197,'dedicated_bloomberg_access_network','documented_item','6.5. As descrições constantes no item 16 estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_provenance('c113_2021_et_00197','et_ocs_113_2021',paragraphs([197])).
et_provenance_page('c113_2021_et_00197','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00197','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00198','ET 6.6','6.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, custos diretos e indiretos, transporte, seguro, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c113_2021_et_00198','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',198,'6.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, custos diretos e indiretos, transporte, seguro, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_113_2021',198,'6.6').
et_source_location('et_ocs_113_2021',198,pages([42])).
et_specification('et_ocs_113_2021',198,'dedicated_bloomberg_access_network','documented_item','6.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, custos diretos e indiretos, transporte, seguro, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_provenance('c113_2021_et_00198','et_ocs_113_2021',paragraphs([198])).
et_provenance_page('c113_2021_et_00198','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00198','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00199','ET 6.7','6.7. A Proposta de Preços para cada ITEM deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada e assinada pelo representante legal, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c113_2021_et_00199','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',199,'6.7. A Proposta de Preços para cada ITEM deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada e assinada pelo representante legal, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_113_2021',199,'6.7').
et_source_location('et_ocs_113_2021',199,pages([42])).
et_specification('et_ocs_113_2021',199,'dedicated_bloomberg_access_network','documented_item','6.7. A Proposta de Preços para cada ITEM deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada e assinada pelo representante legal, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_provenance('c113_2021_et_00199','et_ocs_113_2021',paragraphs([199])).
et_provenance_page('c113_2021_et_00199','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00199','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00200','ET 6.8','6.8. A Proposta de Preços deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura da licitação.').
clause_of('c113_2021_et_00200','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',200,'6.8. A Proposta de Preços deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura da licitação.').
et_source_item('et_ocs_113_2021',200,'6.8').
et_source_location('et_ocs_113_2021',200,pages([42])).
et_specification('et_ocs_113_2021',200,'dedicated_bloomberg_access_network','documented_item','6.8. A Proposta de Preços deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura da licitação.').
et_provenance('c113_2021_et_00200','et_ocs_113_2021',paragraphs([200])).
et_provenance_page('c113_2021_et_00200','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00200','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00201','ET 6.9','6.9. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
clause_of('c113_2021_et_00201','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',201,'6.9. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
et_source_item('et_ocs_113_2021',201,'6.9').
et_source_location('et_ocs_113_2021',201,pages([42])).
et_specification('et_ocs_113_2021',201,'dedicated_bloomberg_access_network','documented_item','6.9. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
et_provenance('c113_2021_et_00201','et_ocs_113_2021',paragraphs([201])).
et_provenance_page('c113_2021_et_00201','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00201','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00202','ET 7','7. PAGAMENTOS').
clause_of('c113_2021_et_00202','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',202,'7. PAGAMENTOS').
et_source_item('et_ocs_113_2021',202,'7').
et_source_location('et_ocs_113_2021',202,pages([42])).
et_specification('et_ocs_113_2021',202,'dedicated_bloomberg_access_network','documented_item','7. PAGAMENTOS').
et_provenance('c113_2021_et_00202','et_ocs_113_2021',paragraphs([202])).
et_provenance_page('c113_2021_et_00202','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00202','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00203','ET 7.1','7.1. Os pagamentos dos serviços de instalação e implantação estarão condicionados à emissão do Termo de Recebimento de Implantação no âmbito de cada CONTRATO, conforme estabelecido no subitem 4.6.3.3.').
clause_of('c113_2021_et_00203','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',203,'7.1. Os pagamentos dos serviços de instalação e implantação estarão condicionados à emissão do Termo de Recebimento de Implantação no âmbito de cada CONTRATO, conforme estabelecido no subitem 4.6.3.3.').
et_source_item('et_ocs_113_2021',203,'7.1').
et_source_location('et_ocs_113_2021',203,pages([42])).
et_specification('et_ocs_113_2021',203,'dedicated_bloomberg_access_network','documented_item','7.1. Os pagamentos dos serviços de instalação e implantação estarão condicionados à emissão do Termo de Recebimento de Implantação no âmbito de cada CONTRATO, conforme estabelecido no subitem 4.6.3.3.').
et_provenance('c113_2021_et_00203','et_ocs_113_2021',paragraphs([203])).
et_provenance_page('c113_2021_et_00203','et_ocs_113_2021',pages([42])).
et_clause_scope('c113_2021_et_00203','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00204','ET 7.1.1','7.1.1. O início dos pagamentos mensais, segundo os valores e as condições definidas nos CONTRATOS, dar-se-á a partir do mês seguinte da data da emissão do respectivo Termo de Recebimento de Implantação.').
clause_of('c113_2021_et_00204','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',204,'7.1.1. O início dos pagamentos mensais, segundo os valores e as condições definidas nos CONTRATOS, dar-se-á a partir do mês seguinte da data da emissão do respectivo Termo de Recebimento de Implantação.').
et_source_item('et_ocs_113_2021',204,'7.1.1').
et_source_location('et_ocs_113_2021',204,pages([43])).
et_specification('et_ocs_113_2021',204,'dedicated_bloomberg_access_network','documented_item','7.1.1. O início dos pagamentos mensais, segundo os valores e as condições definidas nos CONTRATOS, dar-se-á a partir do mês seguinte da data da emissão do respectivo Termo de Recebimento de Implantação.').
et_provenance('c113_2021_et_00204','et_ocs_113_2021',paragraphs([204])).
et_provenance_page('c113_2021_et_00204','et_ocs_113_2021',pages([43])).
et_clause_scope('c113_2021_et_00204','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00205','ET 7.2','7.2. O pagamento do valor da fatura mensal do primeiro mês, será cobrado proporcionalmente ao tempo utilizado para o serviço (pro rata).').
clause_of('c113_2021_et_00205','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',205,'7.2. O pagamento do valor da fatura mensal do primeiro mês, será cobrado proporcionalmente ao tempo utilizado para o serviço (pro rata).').
et_source_item('et_ocs_113_2021',205,'7.2').
et_source_location('et_ocs_113_2021',205,pages([43])).
et_specification('et_ocs_113_2021',205,'dedicated_bloomberg_access_network','documented_item','7.2. O pagamento do valor da fatura mensal do primeiro mês, será cobrado proporcionalmente ao tempo utilizado para o serviço (pro rata).').
et_provenance('c113_2021_et_00205','et_ocs_113_2021',paragraphs([205])).
et_provenance_page('c113_2021_et_00205','et_ocs_113_2021',pages([43])).
et_clause_scope('c113_2021_et_00205','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00206','ET 7.3','7.3. Os vencimentos dos faturamentos relativos aos serviços de ACESSO BLOOMBERG coincidirão com as datas de emissão dos respectivos Termos de Recebimento da Implantação, e seus pagamentos em parcelas mensais ocorrerão após ateste do Gestor do Contrato, em até 10 (dez) dias úteis após o recebimento pelo BNDES da nota fiscal / fatura dos serviços.').
clause_of('c113_2021_et_00206','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',206,'7.3. Os vencimentos dos faturamentos relativos aos serviços de ACESSO BLOOMBERG coincidirão com as datas de emissão dos respectivos Termos de Recebimento da Implantação, e seus pagamentos em parcelas mensais ocorrerão após ateste do Gestor do Contrato, em até 10 (dez) dias úteis após o recebimento pelo BNDES da nota fiscal / fatura dos serviços.').
et_source_item('et_ocs_113_2021',206,'7.3').
et_source_location('et_ocs_113_2021',206,pages([43])).
et_specification('et_ocs_113_2021',206,'dedicated_bloomberg_access_network','documented_item','7.3. Os vencimentos dos faturamentos relativos aos serviços de ACESSO BLOOMBERG coincidirão com as datas de emissão dos respectivos Termos de Recebimento da Implantação, e seus pagamentos em parcelas mensais ocorrerão após ateste do Gestor do Contrato, em até 10 (dez) dias úteis após o recebimento pelo BNDES da nota fiscal / fatura dos serviços.').
et_provenance('c113_2021_et_00206','et_ocs_113_2021',paragraphs([206])).
et_provenance_page('c113_2021_et_00206','et_ocs_113_2021',pages([43])).
et_clause_scope('c113_2021_et_00206','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00207','ET 7.4','7.4. Os pagamentos relativos ao remanejamento dos canais de comunicação, quando solicitado, serão efetuados somente após a emissão do Termo de Recebimento do Remanejamento, conforme definido no subitem 4.7.5 e a respectiva cobrança deverá ser incluída na fatura do mês subsequente à data da emissão deste termo.').
clause_of('c113_2021_et_00207','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',207,'7.4. Os pagamentos relativos ao remanejamento dos canais de comunicação, quando solicitado, serão efetuados somente após a emissão do Termo de Recebimento do Remanejamento, conforme definido no subitem 4.7.5 e a respectiva cobrança deverá ser incluída na fatura do mês subsequente à data da emissão deste termo.').
et_source_item('et_ocs_113_2021',207,'7.4').
et_source_location('et_ocs_113_2021',207,pages([43])).
et_specification('et_ocs_113_2021',207,'dedicated_bloomberg_access_network','documented_item','7.4. Os pagamentos relativos ao remanejamento dos canais de comunicação, quando solicitado, serão efetuados somente após a emissão do Termo de Recebimento do Remanejamento, conforme definido no subitem 4.7.5 e a respectiva cobrança deverá ser incluída na fatura do mês subsequente à data da emissão deste termo.').
et_provenance('c113_2021_et_00207','et_ocs_113_2021',paragraphs([207])).
et_provenance_page('c113_2021_et_00207','et_ocs_113_2021',pages([43])).
et_clause_scope('c113_2021_et_00207','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00208','ET 8','8. PENALIDADES').
clause_of('c113_2021_et_00208','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',208,'8. PENALIDADES').
et_source_item('et_ocs_113_2021',208,'8').
et_source_location('et_ocs_113_2021',208,pages([43])).
et_specification('et_ocs_113_2021',208,'dedicated_bloomberg_access_network','documented_item','8. PENALIDADES').
et_provenance('c113_2021_et_00208','et_ocs_113_2021',paragraphs([208])).
et_provenance_page('c113_2021_et_00208','et_ocs_113_2021',pages([43])).
et_clause_scope('c113_2021_et_00208','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00209','ET 8.1','8.1. Em caso de descumprimento parcial ou total dos CONTRATOS, as CONTRATADAS ficarão sujeitas às seguintes penalidades, garantida a prévia defesa no prazo de 5 (cinco) dias úteis, contados da notificação do BNDES, sem prejuízo da aplicação do disposto no artigo 7º da Lei 10.520/02:').
clause_of('c113_2021_et_00209','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',209,'8.1. Em caso de descumprimento parcial ou total dos CONTRATOS, as CONTRATADAS ficarão sujeitas às seguintes penalidades, garantida a prévia defesa no prazo de 5 (cinco) dias úteis, contados da notificação do BNDES, sem prejuízo da aplicação do disposto no artigo 7º da Lei 10.520/02:').
et_source_item('et_ocs_113_2021',209,'8.1').
et_source_location('et_ocs_113_2021',209,pages([43])).
et_specification('et_ocs_113_2021',209,'dedicated_bloomberg_access_network','documented_item','8.1. Em caso de descumprimento parcial ou total dos CONTRATOS, as CONTRATADAS ficarão sujeitas às seguintes penalidades, garantida a prévia defesa no prazo de 5 (cinco) dias úteis, contados da notificação do BNDES, sem prejuízo da aplicação do disposto no artigo 7º da Lei 10.520/02:').
et_provenance('c113_2021_et_00209','et_ocs_113_2021',paragraphs([209])).
et_provenance_page('c113_2021_et_00209','et_ocs_113_2021',pages([43])).
et_clause_scope('c113_2021_et_00209','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00210','ET 8.1.1','8.1.1. Advertência;').
clause_of('c113_2021_et_00210','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',210,'8.1.1. Advertência;').
et_source_item('et_ocs_113_2021',210,'8.1.1').
et_source_location('et_ocs_113_2021',210,pages([43])).
et_specification('et_ocs_113_2021',210,'dedicated_bloomberg_access_network','documented_item','8.1.1. Advertência;').
et_provenance('c113_2021_et_00210','et_ocs_113_2021',paragraphs([210])).
et_provenance_page('c113_2021_et_00210','et_ocs_113_2021',pages([43])).
et_clause_scope('c113_2021_et_00210','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00211','ET 8.1.2','8.1.2. Multa de até 0,5% (cinco décimos por cento) sobre o valor mensal do CONTRATO, por dia, em caso de inadimplemento de qualquer obrigação contratual que envolva cumprimento de prazos estabelecidos nestas especificações técnicas, até o adimplemento da obrigação, exceto aquelas já abrangidas pelos Ajustes de Pagamento. O valor desta multa é limitado em 10% (dez por cento) do valor global do CONTRATO;').
clause_of('c113_2021_et_00211','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',211,'8.1.2. Multa de até 0,5% (cinco décimos por cento) sobre o valor mensal do CONTRATO, por dia, em caso de inadimplemento de qualquer obrigação contratual que envolva cumprimento de prazos estabelecidos nestas especificações técnicas, até o adimplemento da obrigação, exceto aquelas já abrangidas pelos Ajustes de Pagamento. O valor desta multa é limitado em 10% (dez por cento) do valor global do CONTRATO;').
et_source_item('et_ocs_113_2021',211,'8.1.2').
et_source_location('et_ocs_113_2021',211,pages([43])).
et_specification('et_ocs_113_2021',211,'dedicated_bloomberg_access_network','documented_item','8.1.2. Multa de até 0,5% (cinco décimos por cento) sobre o valor mensal do CONTRATO, por dia, em caso de inadimplemento de qualquer obrigação contratual que envolva cumprimento de prazos estabelecidos nestas especificações técnicas, até o adimplemento da obrigação, exceto aquelas já abrangidas pelos Ajustes de Pagamento. O valor desta multa é limitado em 10% (dez por cento) do valor global do CONTRATO;').
et_provenance('c113_2021_et_00211','et_ocs_113_2021',paragraphs([211])).
et_provenance_page('c113_2021_et_00211','et_ocs_113_2021',pages([43])).
et_clause_scope('c113_2021_et_00211','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00212','ET 8.1.3','8.1.3. Multa de até 5 % (cinco por cento) sobre o valor global do CONTRATO no caso em que a média do total dos ajustes de pagamentos que forem aplicados por descumprimento dos Níveis de Serviço (itens 4.8.1 e 4.8.3), nas faturas dos três meses imediatamente antecessores ao mês corrente dos serviços, seja superior a 15% (quinze por cento);').
clause_of('c113_2021_et_00212','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',212,'8.1.3. Multa de até 5 % (cinco por cento) sobre o valor global do CONTRATO no caso em que a média do total dos ajustes de pagamentos que forem aplicados por descumprimento dos Níveis de Serviço (itens 4.8.1 e 4.8.3), nas faturas dos três meses imediatamente antecessores ao mês corrente dos serviços, seja superior a 15% (quinze por cento);').
et_source_item('et_ocs_113_2021',212,'8.1.3').
et_source_location('et_ocs_113_2021',212,pages([43])).
et_specification('et_ocs_113_2021',212,'dedicated_bloomberg_access_network','documented_item','8.1.3. Multa de até 5 % (cinco por cento) sobre o valor global do CONTRATO no caso em que a média do total dos ajustes de pagamentos que forem aplicados por descumprimento dos Níveis de Serviço (itens 4.8.1 e 4.8.3), nas faturas dos três meses imediatamente antecessores ao mês corrente dos serviços, seja superior a 15% (quinze por cento);').
et_provenance('c113_2021_et_00212','et_ocs_113_2021',paragraphs([212])).
et_provenance_page('c113_2021_et_00212','et_ocs_113_2021',pages([43])).
et_clause_scope('c113_2021_et_00212','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00213','ET 8.1.4','8.1.4. Multa de até 10% (dez por cento) do valor global do CONTRATO para outros descumprimentos;').
clause_of('c113_2021_et_00213','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',213,'8.1.4. Multa de até 10% (dez por cento) do valor global do CONTRATO para outros descumprimentos;').
et_source_item('et_ocs_113_2021',213,'8.1.4').
et_source_location('et_ocs_113_2021',213,pages([43])).
et_specification('et_ocs_113_2021',213,'dedicated_bloomberg_access_network','documented_item','8.1.4. Multa de até 10% (dez por cento) do valor global do CONTRATO para outros descumprimentos;').
et_provenance('c113_2021_et_00213','et_ocs_113_2021',paragraphs([213])).
et_provenance_page('c113_2021_et_00213','et_ocs_113_2021',pages([43])).
et_clause_scope('c113_2021_et_00213','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00214','ET 8.1.5','8.1.5. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e da gravidade da infração cometida.').
clause_of('c113_2021_et_00214','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',214,'8.1.5. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e da gravidade da infração cometida.').
et_source_item('et_ocs_113_2021',214,'8.1.5').
et_source_location('et_ocs_113_2021',214,pages([43])).
et_specification('et_ocs_113_2021',214,'dedicated_bloomberg_access_network','documented_item','8.1.5. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e da gravidade da infração cometida.').
et_provenance('c113_2021_et_00214','et_ocs_113_2021',paragraphs([214])).
et_provenance_page('c113_2021_et_00214','et_ocs_113_2021',pages([43])).
et_clause_scope('c113_2021_et_00214','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00215','ET 8.2','8.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global de cada CONTRATO.').
clause_of('c113_2021_et_00215','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',215,'8.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global de cada CONTRATO.').
et_source_item('et_ocs_113_2021',215,'8.2').
et_source_location('et_ocs_113_2021',215,pages([43])).
et_specification('et_ocs_113_2021',215,'dedicated_bloomberg_access_network','documented_item','8.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global de cada CONTRATO.').
et_provenance('c113_2021_et_00215','et_ocs_113_2021',paragraphs([215])).
et_provenance_page('c113_2021_et_00215','et_ocs_113_2021',pages([43])).
et_clause_scope('c113_2021_et_00215','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00216','ET 8.3','8.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
clause_of('c113_2021_et_00216','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',216,'8.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
et_source_item('et_ocs_113_2021',216,'8.3').
et_source_location('et_ocs_113_2021',216,pages([43])).
et_specification('et_ocs_113_2021',216,'dedicated_bloomberg_access_network','documented_item','8.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
et_provenance('c113_2021_et_00216','et_ocs_113_2021',paragraphs([216])).
et_provenance_page('c113_2021_et_00216','et_ocs_113_2021',pages([43])).
et_clause_scope('c113_2021_et_00216','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00217','ET 8.4','8.4. A aplicação das sanções previstas não impede a rescisão l do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
clause_of('c113_2021_et_00217','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',217,'8.4. A aplicação das sanções previstas não impede a rescisão l do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_item('et_ocs_113_2021',217,'8.4').
et_source_location('et_ocs_113_2021',217,pages([44])).
et_specification('et_ocs_113_2021',217,'dedicated_bloomberg_access_network','documented_item','8.4. A aplicação das sanções previstas não impede a rescisão l do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_provenance('c113_2021_et_00217','et_ocs_113_2021',paragraphs([217])).
et_provenance_page('c113_2021_et_00217','et_ocs_113_2021',pages([44])).
et_clause_scope('c113_2021_et_00217','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00218','ET 9','9. GARANTIA CONTRATUAL E TERMOS DE CONFIDENCIALIDADE').
clause_of('c113_2021_et_00218','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',218,'9. GARANTIA CONTRATUAL E TERMOS DE CONFIDENCIALIDADE').
et_source_item('et_ocs_113_2021',218,'9').
et_source_location('et_ocs_113_2021',218,pages([44])).
et_specification('et_ocs_113_2021',218,'dedicated_bloomberg_access_network','documented_item','9. GARANTIA CONTRATUAL E TERMOS DE CONFIDENCIALIDADE').
et_provenance('c113_2021_et_00218','et_ocs_113_2021',paragraphs([218])).
et_provenance_page('c113_2021_et_00218','et_ocs_113_2021',pages([44])).
et_clause_scope('c113_2021_et_00218','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00219','ET 9.1','9.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis após a convocação pelo Gestor do CONTRATO, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016, sob pena de aplicação de penalidades nos termos do Contrato.').
clause_of('c113_2021_et_00219','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',219,'9.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis após a convocação pelo Gestor do CONTRATO, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016, sob pena de aplicação de penalidades nos termos do Contrato.').
et_source_item('et_ocs_113_2021',219,'9.1').
et_source_location('et_ocs_113_2021',219,pages([44])).
et_specification('et_ocs_113_2021',219,'dedicated_bloomberg_access_network','documented_item','9.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis após a convocação pelo Gestor do CONTRATO, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016, sob pena de aplicação de penalidades nos termos do Contrato.').
et_provenance('c113_2021_et_00219','et_ocs_113_2021',paragraphs([219])).
et_provenance_page('c113_2021_et_00219','et_ocs_113_2021',pages([44])).
et_clause_scope('c113_2021_et_00219','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00220','ET 9.2','9.2. A CONTRATADA, por ocasião da formalização do Contrato, deverá apresentar o(s) Termo(s) de Confidencialidade, sob pena de aplicação de penalidades nos termos do Contrato, conforme as instruções abaixo:').
clause_of('c113_2021_et_00220','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',220,'9.2. A CONTRATADA, por ocasião da formalização do Contrato, deverá apresentar o(s) Termo(s) de Confidencialidade, sob pena de aplicação de penalidades nos termos do Contrato, conforme as instruções abaixo:').
et_source_item('et_ocs_113_2021',220,'9.2').
et_source_location('et_ocs_113_2021',220,pages([44])).
et_specification('et_ocs_113_2021',220,'dedicated_bloomberg_access_network','documented_item','9.2. A CONTRATADA, por ocasião da formalização do Contrato, deverá apresentar o(s) Termo(s) de Confidencialidade, sob pena de aplicação de penalidades nos termos do Contrato, conforme as instruções abaixo:').
et_provenance('c113_2021_et_00220','et_ocs_113_2021',paragraphs([220])).
et_provenance_page('c113_2021_et_00220','et_ocs_113_2021',pages([44])).
et_clause_scope('c113_2021_et_00220','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00221','ET 9.2.1','9.2.1. Termo de Confidencialidade – Modelo A (Representante Legal), assinado pelo representante(s) legal(is) da Licitante vencedora.').
clause_of('c113_2021_et_00221','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',221,'9.2.1. Termo de Confidencialidade – Modelo A (Representante Legal), assinado pelo representante(s) legal(is) da Licitante vencedora.').
et_source_item('et_ocs_113_2021',221,'9.2.1').
et_source_location('et_ocs_113_2021',221,pages([44])).
et_specification('et_ocs_113_2021',221,'dedicated_bloomberg_access_network','documented_item','9.2.1. Termo de Confidencialidade – Modelo A (Representante Legal), assinado pelo representante(s) legal(is) da Licitante vencedora.').
et_provenance('c113_2021_et_00221','et_ocs_113_2021',paragraphs([221])).
et_provenance_page('c113_2021_et_00221','et_ocs_113_2021',pages([44])).
et_clause_scope('c113_2021_et_00221','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00222','ET 9.2.2','9.2.2. Termo de Confidencialidade – Modelo B (Representante Legal Subcontratada), assinado pelo(s) representante(s) legal(is) de cada subcontratada.').
clause_of('c113_2021_et_00222','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',222,'9.2.2. Termo de Confidencialidade – Modelo B (Representante Legal Subcontratada), assinado pelo(s) representante(s) legal(is) de cada subcontratada.').
et_source_item('et_ocs_113_2021',222,'9.2.2').
et_source_location('et_ocs_113_2021',222,pages([44])).
et_specification('et_ocs_113_2021',222,'dedicated_bloomberg_access_network','documented_item','9.2.2. Termo de Confidencialidade – Modelo B (Representante Legal Subcontratada), assinado pelo(s) representante(s) legal(is) de cada subcontratada.').
et_provenance('c113_2021_et_00222','et_ocs_113_2021',paragraphs([222])).
et_provenance_page('c113_2021_et_00222','et_ocs_113_2021',pages([44])).
et_clause_scope('c113_2021_et_00222','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00223','ET 10','10. VIGÊNCIA CONTRATUAL').
clause_of('c113_2021_et_00223','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',223,'10. VIGÊNCIA CONTRATUAL').
et_source_item('et_ocs_113_2021',223,'10').
et_source_location('et_ocs_113_2021',223,pages([44])).
et_specification('et_ocs_113_2021',223,'dedicated_bloomberg_access_network','documented_item','10. VIGÊNCIA CONTRATUAL').
et_provenance('c113_2021_et_00223','et_ocs_113_2021',paragraphs([223])).
et_provenance_page('c113_2021_et_00223','et_ocs_113_2021',pages([44])).
et_clause_scope('c113_2021_et_00223','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00224','ET 10.1','10.1. A vigência de cada CONTRATO será composta da seguinte forma:').
clause_of('c113_2021_et_00224','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',224,'10.1. A vigência de cada CONTRATO será composta da seguinte forma:').
et_source_item('et_ocs_113_2021',224,'10.1').
et_source_location('et_ocs_113_2021',224,pages([44])).
et_specification('et_ocs_113_2021',224,'dedicated_bloomberg_access_network','documented_item','10.1. A vigência de cada CONTRATO será composta da seguinte forma:').
et_provenance('c113_2021_et_00224','et_ocs_113_2021',paragraphs([224])).
et_provenance_page('c113_2021_et_00224','et_ocs_113_2021',pages([44])).
et_clause_scope('c113_2021_et_00224','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00225','ET 10.1.1','10.1.1. Até 11 (dez) meses, contados da assinatura do contrato, no que concerne ao prazo para demanda pelo BNDES para início da implantação pela Contratada, bem como ao prazo para a implantação propriamente dita, incluindo todas as fases até a emissão do Termo de Recebimento da Implantação').
clause_of('c113_2021_et_00225','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',225,'10.1.1. Até 11 (dez) meses, contados da assinatura do contrato, no que concerne ao prazo para demanda pelo BNDES para início da implantação pela Contratada, bem como ao prazo para a implantação propriamente dita, incluindo todas as fases até a emissão do Termo de Recebimento da Implantação').
et_source_item('et_ocs_113_2021',225,'10.1.1').
et_source_location('et_ocs_113_2021',225,pages([44])).
et_specification('et_ocs_113_2021',225,'dedicated_bloomberg_access_network','documented_item','10.1.1. Até 11 (dez) meses, contados da assinatura do contrato, no que concerne ao prazo para demanda pelo BNDES para início da implantação pela Contratada, bem como ao prazo para a implantação propriamente dita, incluindo todas as fases até a emissão do Termo de Recebimento da Implantação').
et_provenance('c113_2021_et_00225','et_ocs_113_2021',paragraphs([225])).
et_provenance_page('c113_2021_et_00225','et_ocs_113_2021',pages([44])).
et_clause_scope('c113_2021_et_00225','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00226','ET 10.1.2','10.1.2. A implantação deverá ocorrer em até 170 (cento e setenta) dias, a partir da solicitação formal do BNDES, para conclusão da Instalação do ACESSO BLOOMBERG, finalizando com a emissão do Termo de Recebimento da Implantação, compostos da seguinte forma:').
clause_of('c113_2021_et_00226','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',226,'10.1.2. A implantação deverá ocorrer em até 170 (cento e setenta) dias, a partir da solicitação formal do BNDES, para conclusão da Instalação do ACESSO BLOOMBERG, finalizando com a emissão do Termo de Recebimento da Implantação, compostos da seguinte forma:').
et_source_item('et_ocs_113_2021',226,'10.1.2').
et_source_location('et_ocs_113_2021',226,pages([44])).
et_specification('et_ocs_113_2021',226,'dedicated_bloomberg_access_network','documented_item','10.1.2. A implantação deverá ocorrer em até 170 (cento e setenta) dias, a partir da solicitação formal do BNDES, para conclusão da Instalação do ACESSO BLOOMBERG, finalizando com a emissão do Termo de Recebimento da Implantação, compostos da seguinte forma:').
et_provenance('c113_2021_et_00226','et_ocs_113_2021',paragraphs([226])).
et_provenance_page('c113_2021_et_00226','et_ocs_113_2021',pages([44])).
et_clause_scope('c113_2021_et_00226','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00227','ET 10.1.2.1','10.1.2.1. Até 10 (dez) dias corridos para a apresentação do Plano de Implantação do Serviço de ACESSO BLOOMBERG por parte de cada Contratada, a partir da solicitação formal do BNDES;').
clause_of('c113_2021_et_00227','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',227,'10.1.2.1. Até 10 (dez) dias corridos para a apresentação do Plano de Implantação do Serviço de ACESSO BLOOMBERG por parte de cada Contratada, a partir da solicitação formal do BNDES;').
et_source_item('et_ocs_113_2021',227,'10.1.2.1').
et_source_location('et_ocs_113_2021',227,pages([44])).
et_specification('et_ocs_113_2021',227,'dedicated_bloomberg_access_network','documented_item','10.1.2.1. Até 10 (dez) dias corridos para a apresentação do Plano de Implantação do Serviço de ACESSO BLOOMBERG por parte de cada Contratada, a partir da solicitação formal do BNDES;').
et_provenance('c113_2021_et_00227','et_ocs_113_2021',paragraphs([227])).
et_provenance_page('c113_2021_et_00227','et_ocs_113_2021',pages([44])).
et_clause_scope('c113_2021_et_00227','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00228','ET 10.1.2.2','10.1.2.2. Até 5 (cinco) dias corridos para aprovação do Plano de Implantação do Serviço pelo BNDES;').
clause_of('c113_2021_et_00228','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',228,'10.1.2.2. Até 5 (cinco) dias corridos para aprovação do Plano de Implantação do Serviço pelo BNDES;').
et_source_item('et_ocs_113_2021',228,'10.1.2.2').
et_source_location('et_ocs_113_2021',228,pages([44])).
et_specification('et_ocs_113_2021',228,'dedicated_bloomberg_access_network','documented_item','10.1.2.2. Até 5 (cinco) dias corridos para aprovação do Plano de Implantação do Serviço pelo BNDES;').
et_provenance('c113_2021_et_00228','et_ocs_113_2021',paragraphs([228])).
et_provenance_page('c113_2021_et_00228','et_ocs_113_2021',pages([44])).
et_clause_scope('c113_2021_et_00228','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00229','ET 10.1.2.3','10.1.2.3. Até 5 (cinco) dias corridos para eventuais ajustes no Plano de Implantação do Serviço por parte de cada Contratada;').
clause_of('c113_2021_et_00229','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',229,'10.1.2.3. Até 5 (cinco) dias corridos para eventuais ajustes no Plano de Implantação do Serviço por parte de cada Contratada;').
et_source_item('et_ocs_113_2021',229,'10.1.2.3').
et_source_location('et_ocs_113_2021',229,pages([44])).
et_specification('et_ocs_113_2021',229,'dedicated_bloomberg_access_network','documented_item','10.1.2.3. Até 5 (cinco) dias corridos para eventuais ajustes no Plano de Implantação do Serviço por parte de cada Contratada;').
et_provenance('c113_2021_et_00229','et_ocs_113_2021',paragraphs([229])).
et_provenance_page('c113_2021_et_00229','et_ocs_113_2021',pages([44])).
et_clause_scope('c113_2021_et_00229','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00230','ET 10.1.2.4','10.1.2.4. Até 90 (noventa) dias corridos para a implantação do Serviço de ACESSO BLOOMBERG, a contar da aprovação do Plano de Implantação do Serviço;').
clause_of('c113_2021_et_00230','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',230,'10.1.2.4. Até 90 (noventa) dias corridos para a implantação do Serviço de ACESSO BLOOMBERG, a contar da aprovação do Plano de Implantação do Serviço;').
et_source_item('et_ocs_113_2021',230,'10.1.2.4').
et_source_location('et_ocs_113_2021',230,pages([44])).
et_specification('et_ocs_113_2021',230,'dedicated_bloomberg_access_network','documented_item','10.1.2.4. Até 90 (noventa) dias corridos para a implantação do Serviço de ACESSO BLOOMBERG, a contar da aprovação do Plano de Implantação do Serviço;').
et_provenance('c113_2021_et_00230','et_ocs_113_2021',paragraphs([230])).
et_provenance_page('c113_2021_et_00230','et_ocs_113_2021',pages([44])).
et_clause_scope('c113_2021_et_00230','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00231','ET 10.1.2.5','10.1.2.5. Até 45 (quarenta e cinco) dias corridos para a aprovação da Implantação após a notificação por parte de cada CONTRATADA da conclusão da implantação do serviço;').
clause_of('c113_2021_et_00231','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',231,'10.1.2.5. Até 45 (quarenta e cinco) dias corridos para a aprovação da Implantação após a notificação por parte de cada CONTRATADA da conclusão da implantação do serviço;').
et_source_item('et_ocs_113_2021',231,'10.1.2.5').
et_source_location('et_ocs_113_2021',231,pages([45])).
et_specification('et_ocs_113_2021',231,'dedicated_bloomberg_access_network','documented_item','10.1.2.5. Até 45 (quarenta e cinco) dias corridos para a aprovação da Implantação após a notificação por parte de cada CONTRATADA da conclusão da implantação do serviço;').
et_provenance('c113_2021_et_00231','et_ocs_113_2021',paragraphs([231])).
et_provenance_page('c113_2021_et_00231','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00231','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00232','ET 10.1.2.6','10.1.2.6. Até 10 (dez) dias corridos para eventual correção de problemas na Implantação do Serviço;').
clause_of('c113_2021_et_00232','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',232,'10.1.2.6. Até 10 (dez) dias corridos para eventual correção de problemas na Implantação do Serviço;').
et_source_item('et_ocs_113_2021',232,'10.1.2.6').
et_source_location('et_ocs_113_2021',232,pages([45])).
et_specification('et_ocs_113_2021',232,'dedicated_bloomberg_access_network','documented_item','10.1.2.6. Até 10 (dez) dias corridos para eventual correção de problemas na Implantação do Serviço;').
et_provenance('c113_2021_et_00232','et_ocs_113_2021',paragraphs([232])).
et_provenance_page('c113_2021_et_00232','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00232','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00233','ET 10.1.2.7','10.1.2.7. Até 5 (cinco) dias corridos para a emissão do Termo de Recebimento da Implantação, a contar do término dos testes e validações previstos no item 4.6.3.2.').
clause_of('c113_2021_et_00233','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',233,'10.1.2.7. Até 5 (cinco) dias corridos para a emissão do Termo de Recebimento da Implantação, a contar do término dos testes e validações previstos no item 4.6.3.2.').
et_source_item('et_ocs_113_2021',233,'10.1.2.7').
et_source_location('et_ocs_113_2021',233,pages([45])).
et_specification('et_ocs_113_2021',233,'dedicated_bloomberg_access_network','documented_item','10.1.2.7. Até 5 (cinco) dias corridos para a emissão do Termo de Recebimento da Implantação, a contar do término dos testes e validações previstos no item 4.6.3.2.').
et_provenance('c113_2021_et_00233','et_ocs_113_2021',paragraphs([233])).
et_provenance_page('c113_2021_et_00233','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00233','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00234','ET 10.1.3','10.1.3. até 60 (sessenta) meses, contados a partir da emissão do Termo de Recebimento Definitivo da Implantação, no que concerne ao serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo o remanejamento dos canais de comunicação de dados, conforme consta nestas Especificações Técnicas.').
clause_of('c113_2021_et_00234','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',234,'10.1.3. até 60 (sessenta) meses, contados a partir da emissão do Termo de Recebimento Definitivo da Implantação, no que concerne ao serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo o remanejamento dos canais de comunicação de dados, conforme consta nestas Especificações Técnicas.').
et_source_item('et_ocs_113_2021',234,'10.1.3').
et_source_location('et_ocs_113_2021',234,pages([45])).
et_specification('et_ocs_113_2021',234,'dedicated_bloomberg_access_network','documented_item','10.1.3. até 60 (sessenta) meses, contados a partir da emissão do Termo de Recebimento Definitivo da Implantação, no que concerne ao serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo o remanejamento dos canais de comunicação de dados, conforme consta nestas Especificações Técnicas.').
et_provenance('c113_2021_et_00234','et_ocs_113_2021',paragraphs([234])).
et_provenance_page('c113_2021_et_00234','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00234','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00235','ET 11','11. REAJUSTE').
clause_of('c113_2021_et_00235','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',235,'11. REAJUSTE').
et_source_item('et_ocs_113_2021',235,'11').
et_source_location('et_ocs_113_2021',235,pages([45])).
et_specification('et_ocs_113_2021',235,'dedicated_bloomberg_access_network','documented_item','11. REAJUSTE').
et_provenance('c113_2021_et_00235','et_ocs_113_2021',paragraphs([235])).
et_provenance_page('c113_2021_et_00235','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00235','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00236','ET 11.1','11.1. O CONTRATO poderá ser reajustado anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
clause_of('c113_2021_et_00236','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',236,'11.1. O CONTRATO poderá ser reajustado anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
et_source_item('et_ocs_113_2021',236,'11.1').
et_source_location('et_ocs_113_2021',236,pages([45])).
et_specification('et_ocs_113_2021',236,'dedicated_bloomberg_access_network','documented_item','11.1. O CONTRATO poderá ser reajustado anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
et_provenance('c113_2021_et_00236','et_ocs_113_2021',paragraphs([236])).
et_provenance_page('c113_2021_et_00236','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00236','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00237','ET 11.2','11.2. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo.').
clause_of('c113_2021_et_00237','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',237,'11.2. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo.').
et_source_item('et_ocs_113_2021',237,'11.2').
et_source_location('et_ocs_113_2021',237,pages([45])).
et_specification('et_ocs_113_2021',237,'dedicated_bloomberg_access_network','documented_item','11.2. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo.').
et_provenance('c113_2021_et_00237','et_ocs_113_2021',paragraphs([237])).
et_provenance_page('c113_2021_et_00237','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00237','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00238','ET 12','12. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA').
clause_of('c113_2021_et_00238','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',238,'12. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA').
et_source_item('et_ocs_113_2021',238,'12').
et_source_location('et_ocs_113_2021',238,pages([45])).
et_specification('et_ocs_113_2021',238,'dedicated_bloomberg_access_network','documented_item','12. DOCUMENTOS PARA ACEITAÇÃO DA PROPOSTA').
et_provenance('c113_2021_et_00238','et_ocs_113_2021',paragraphs([238])).
et_provenance_page('c113_2021_et_00238','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00238','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00239','ET 12.1','12.1. O licitante detentor do menor preço deverá apresentar:').
clause_of('c113_2021_et_00239','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',239,'12.1. O licitante detentor do menor preço deverá apresentar:').
et_source_item('et_ocs_113_2021',239,'12.1').
et_source_location('et_ocs_113_2021',239,pages([45])).
et_specification('et_ocs_113_2021',239,'dedicated_bloomberg_access_network','documented_item','12.1. O licitante detentor do menor preço deverá apresentar:').
et_provenance('c113_2021_et_00239','et_ocs_113_2021',paragraphs([239])).
et_provenance_page('c113_2021_et_00239','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00239','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00240','ET 12.1.1','12.1.1. Planilha de preços, conforme modelo constante no item 16;').
clause_of('c113_2021_et_00240','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',240,'12.1.1. Planilha de preços, conforme modelo constante no item 16;').
et_source_item('et_ocs_113_2021',240,'12.1.1').
et_source_location('et_ocs_113_2021',240,pages([45])).
et_specification('et_ocs_113_2021',240,'dedicated_bloomberg_access_network','documented_item','12.1.1. Planilha de preços, conforme modelo constante no item 16;').
et_provenance('c113_2021_et_00240','et_ocs_113_2021',paragraphs([240])).
et_provenance_page('c113_2021_et_00240','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00240','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00241','ET 12.1.2','12.1.2. Descrição das características dos equipamentos e canais de comunicação que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada;').
clause_of('c113_2021_et_00241','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',241,'12.1.2. Descrição das características dos equipamentos e canais de comunicação que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada;').
et_source_item('et_ocs_113_2021',241,'12.1.2').
et_source_location('et_ocs_113_2021',241,pages([45])).
et_specification('et_ocs_113_2021',241,'dedicated_bloomberg_access_network','documented_item','12.1.2. Descrição das características dos equipamentos e canais de comunicação que serão utilizados para prestação do serviço nas dependências do BNDES e da rede de acesso a ser implantada;').
et_provenance('c113_2021_et_00241','et_ocs_113_2021',paragraphs([241])).
et_provenance_page('c113_2021_et_00241','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00241','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00242','ET 12.1.3','12.1.3. Declaração da própria Licitante de que está autorizada pela Bloomberg a prestar o serviço de comunicação de dados.').
clause_of('c113_2021_et_00242','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',242,'12.1.3. Declaração da própria Licitante de que está autorizada pela Bloomberg a prestar o serviço de comunicação de dados.').
et_source_item('et_ocs_113_2021',242,'12.1.3').
et_source_location('et_ocs_113_2021',242,pages([45])).
et_specification('et_ocs_113_2021',242,'dedicated_bloomberg_access_network','documented_item','12.1.3. Declaração da própria Licitante de que está autorizada pela Bloomberg a prestar o serviço de comunicação de dados.').
et_provenance('c113_2021_et_00242','et_ocs_113_2021',paragraphs([242])).
et_provenance_page('c113_2021_et_00242','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00242','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00243','ET 12.2','12.2. O BNDES, se entender conveniente, poderá efetuar visita técnica e/ou solicitar validação junto à Bloomberg, com o objetivo de comprovar a autenticidade das informações.').
clause_of('c113_2021_et_00243','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',243,'12.2. O BNDES, se entender conveniente, poderá efetuar visita técnica e/ou solicitar validação junto à Bloomberg, com o objetivo de comprovar a autenticidade das informações.').
et_source_item('et_ocs_113_2021',243,'12.2').
et_source_location('et_ocs_113_2021',243,pages([45])).
et_specification('et_ocs_113_2021',243,'dedicated_bloomberg_access_network','documented_item','12.2. O BNDES, se entender conveniente, poderá efetuar visita técnica e/ou solicitar validação junto à Bloomberg, com o objetivo de comprovar a autenticidade das informações.').
et_provenance('c113_2021_et_00243','et_ocs_113_2021',paragraphs([243])).
et_provenance_page('c113_2021_et_00243','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00243','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00244','ET 13','13. VALOR ESTIMADO DA CONTRATAÇÃO').
clause_of('c113_2021_et_00244','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',244,'13. VALOR ESTIMADO DA CONTRATAÇÃO').
et_source_item('et_ocs_113_2021',244,'13').
et_source_location('et_ocs_113_2021',244,pages([45])).
et_specification('et_ocs_113_2021',244,'dedicated_bloomberg_access_network','documented_item','13. VALOR ESTIMADO DA CONTRATAÇÃO').
et_provenance('c113_2021_et_00244','et_ocs_113_2021',paragraphs([244])).
et_provenance_page('c113_2021_et_00244','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00244','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00245','ET 13.1','13.1. O valor global máximo estimado para esta contratação é de até R$ 478.941,96 (quatrocentos e setenta e oito mil, novecentos e quarenta e um reais e noventa e seis centavos), sendo o valor de até R$ 239.470,98 (duzentos e trinta e nove mil, quatrocentos e setenta reais e noventa e oito centavos) para o ITEM 1 e de até R$ 239.470,98 (duzentos e trinta e nove mil,').
clause_of('c113_2021_et_00245','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',245,'13.1. O valor global máximo estimado para esta contratação é de até R$ 478.941,96 (quatrocentos e setenta e oito mil, novecentos e quarenta e um reais e noventa e seis centavos), sendo o valor de até R$ 239.470,98 (duzentos e trinta e nove mil, quatrocentos e setenta reais e noventa e oito centavos) para o ITEM 1 e de até R$ 239.470,98 (duzentos e trinta e nove mil,').
et_source_item('et_ocs_113_2021',245,'13.1').
et_source_location('et_ocs_113_2021',245,pages([45])).
et_specification('et_ocs_113_2021',245,'dedicated_bloomberg_access_network','documented_item','13.1. O valor global máximo estimado para esta contratação é de até R$ 478.941,96 (quatrocentos e setenta e oito mil, novecentos e quarenta e um reais e noventa e seis centavos), sendo o valor de até R$ 239.470,98 (duzentos e trinta e nove mil, quatrocentos e setenta reais e noventa e oito centavos) para o ITEM 1 e de até R$ 239.470,98 (duzentos e trinta e nove mil,').
et_provenance('c113_2021_et_00245','et_ocs_113_2021',paragraphs([245])).
et_provenance_page('c113_2021_et_00245','et_ocs_113_2021',pages([45])).
et_clause_scope('c113_2021_et_00245','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00246','ET 13.1','quatrocentos e setenta reais e noventa e oito centavos) para o item ITEM 2, conforme o quadro abaixo:').
clause_of('c113_2021_et_00246','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',246,'quatrocentos e setenta reais e noventa e oito centavos) para o item ITEM 2, conforme o quadro abaixo:').
et_source_item('et_ocs_113_2021',246,'pagina_46').
et_source_location('et_ocs_113_2021',246,pages([46])).
et_specification('et_ocs_113_2021',246,'dedicated_bloomberg_access_network','documented_item','quatrocentos e setenta reais e noventa e oito centavos) para o item ITEM 2, conforme o quadro abaixo:').
et_provenance('c113_2021_et_00246','et_ocs_113_2021',paragraphs([246])).
et_provenance_page('c113_2021_et_00246','et_ocs_113_2021',pages([46])).
et_clause_scope('c113_2021_et_00246','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00247','ET 13.2','13.2. ITEM 1 – 20 Mbps Valor Máximo Valor Máximo Total Descrição Qtd Unitário/ Mensal Estimado Estimado Utilização dos Circuitos de Comunicação 60 meses R$ 3.793,53 R$ 227.611,80 20mbps -Serv. Mensal Última milha 20mbps-Serv. Mensal 60 meses Implantação inicial do canal de 1 R$ 6.069,75 R$ 6.069,75 comunicação Remanejamento 3 R$ 1.929,81 R$ 3.793,53 Total R$ 239.470,98 ITEM 2 - 20 Mbps Valor Máximo Valor Máximo Total Descrição Qtd Unitário/ Mensal Estimado Estimado Utilização dos Circuitos de Comunicação 60 meses 3.793,53 R$ 227.611,80 20mbps -Serv. Mensal Última milha 20mbps-Serv. Mensal 60 meses Implantação inicial do canal de 1 R$ 6.069,75 R$ 6.069,75 comunicação Remanejamento 3 R$ 1.929,81 R$ 3.793,53 Valor Global Máximo R$ 239.470,98').
clause_of('c113_2021_et_00247','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',247,'13.2. ITEM 1 – 20 Mbps Valor Máximo Valor Máximo Total Descrição Qtd Unitário/ Mensal Estimado Estimado Utilização dos Circuitos de Comunicação 60 meses R$ 3.793,53 R$ 227.611,80 20mbps -Serv. Mensal Última milha 20mbps-Serv. Mensal 60 meses Implantação inicial do canal de 1 R$ 6.069,75 R$ 6.069,75 comunicação Remanejamento 3 R$ 1.929,81 R$ 3.793,53 Total R$ 239.470,98 ITEM 2 - 20 Mbps Valor Máximo Valor Máximo Total Descrição Qtd Unitário/ Mensal Estimado Estimado Utilização dos Circuitos de Comunicação 60 meses 3.793,53 R$ 227.611,80 20mbps -Serv. Mensal Última milha 20mbps-Serv. Mensal 60 meses Implantação inicial do canal de 1 R$ 6.069,75 R$ 6.069,75 comunicação Remanejamento 3 R$ 1.929,81 R$ 3.793,53 Valor Global Máximo R$ 239.470,98').
et_source_item('et_ocs_113_2021',247,'13.2').
et_source_location('et_ocs_113_2021',247,pages([46])).
et_specification('et_ocs_113_2021',247,'dedicated_bloomberg_access_network','documented_item','13.2. ITEM 1 – 20 Mbps Valor Máximo Valor Máximo Total Descrição Qtd Unitário/ Mensal Estimado Estimado Utilização dos Circuitos de Comunicação 60 meses R$ 3.793,53 R$ 227.611,80 20mbps -Serv. Mensal Última milha 20mbps-Serv. Mensal 60 meses Implantação inicial do canal de 1 R$ 6.069,75 R$ 6.069,75 comunicação Remanejamento 3 R$ 1.929,81 R$ 3.793,53 Total R$ 239.470,98 ITEM 2 - 20 Mbps Valor Máximo Valor Máximo Total Descrição Qtd Unitário/ Mensal Estimado Estimado Utilização dos Circuitos de Comunicação 60 meses 3.793,53 R$ 227.611,80 20mbps -Serv. Mensal Última milha 20mbps-Serv. Mensal 60 meses Implantação inicial do canal de 1 R$ 6.069,75 R$ 6.069,75 comunicação Remanejamento 3 R$ 1.929,81 R$ 3.793,53 Valor Global Máximo R$ 239.470,98').
et_provenance('c113_2021_et_00247','et_ocs_113_2021',paragraphs([247])).
et_provenance_page('c113_2021_et_00247','et_ocs_113_2021',pages([46])).
et_clause_scope('c113_2021_et_00247','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00248','ET 13.3','13.3. Os valores unitários de cada serviço listado na tabela acima são valores estimados e o “Valor Global Máximo” será o valor máximo admitido na licitação.').
clause_of('c113_2021_et_00248','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',248,'13.3. Os valores unitários de cada serviço listado na tabela acima são valores estimados e o “Valor Global Máximo” será o valor máximo admitido na licitação.').
et_source_item('et_ocs_113_2021',248,'13.3').
et_source_location('et_ocs_113_2021',248,pages([46])).
et_specification('et_ocs_113_2021',248,'dedicated_bloomberg_access_network','documented_item','13.3. Os valores unitários de cada serviço listado na tabela acima são valores estimados e o “Valor Global Máximo” será o valor máximo admitido na licitação.').
et_provenance('c113_2021_et_00248','et_ocs_113_2021',paragraphs([248])).
et_provenance_page('c113_2021_et_00248','et_ocs_113_2021',pages([46])).
et_clause_scope('c113_2021_et_00248','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00249','ET 14','14. SUBCONTRATAÇÃO DA ÚLTIMA MILHA').
clause_of('c113_2021_et_00249','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',249,'14. SUBCONTRATAÇÃO DA ÚLTIMA MILHA').
et_source_item('et_ocs_113_2021',249,'14').
et_source_location('et_ocs_113_2021',249,pages([46])).
et_specification('et_ocs_113_2021',249,'dedicated_bloomberg_access_network','documented_item','14. SUBCONTRATAÇÃO DA ÚLTIMA MILHA').
et_provenance('c113_2021_et_00249','et_ocs_113_2021',paragraphs([249])).
et_provenance_page('c113_2021_et_00249','et_ocs_113_2021',pages([46])).
et_clause_scope('c113_2021_et_00249','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00250','ET 14.1','14.1. Devido às características do mercado no qual o serviço objeto destas Especificações Técnicas encontra-se inserido, será permitida a subcontratação de empresas terceiras para o fornecimento do meio de transmissão entre o backbone de cada CONTRATADA e a respectiva Unidade do BNDES (Last Mile) – Última Milha.').
clause_of('c113_2021_et_00250','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',250,'14.1. Devido às características do mercado no qual o serviço objeto destas Especificações Técnicas encontra-se inserido, será permitida a subcontratação de empresas terceiras para o fornecimento do meio de transmissão entre o backbone de cada CONTRATADA e a respectiva Unidade do BNDES (Last Mile) – Última Milha.').
et_source_item('et_ocs_113_2021',250,'14.1').
et_source_location('et_ocs_113_2021',250,pages([46])).
et_specification('et_ocs_113_2021',250,'dedicated_bloomberg_access_network','documented_item','14.1. Devido às características do mercado no qual o serviço objeto destas Especificações Técnicas encontra-se inserido, será permitida a subcontratação de empresas terceiras para o fornecimento do meio de transmissão entre o backbone de cada CONTRATADA e a respectiva Unidade do BNDES (Last Mile) – Última Milha.').
et_provenance('c113_2021_et_00250','et_ocs_113_2021',paragraphs([250])).
et_provenance_page('c113_2021_et_00250','et_ocs_113_2021',pages([46])).
et_clause_scope('c113_2021_et_00250','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00251','ET 14.1.1','14.1.1. A subcontratação de que trata o item em epígrafe não poderá, sob nenhuma hipótese, exceder a 30% (trinta por cento) do custo total do valor contratado.').
clause_of('c113_2021_et_00251','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',251,'14.1.1. A subcontratação de que trata o item em epígrafe não poderá, sob nenhuma hipótese, exceder a 30% (trinta por cento) do custo total do valor contratado.').
et_source_item('et_ocs_113_2021',251,'14.1.1').
et_source_location('et_ocs_113_2021',251,pages([46])).
et_specification('et_ocs_113_2021',251,'dedicated_bloomberg_access_network','documented_item','14.1.1. A subcontratação de que trata o item em epígrafe não poderá, sob nenhuma hipótese, exceder a 30% (trinta por cento) do custo total do valor contratado.').
et_provenance('c113_2021_et_00251','et_ocs_113_2021',paragraphs([251])).
et_provenance_page('c113_2021_et_00251','et_ocs_113_2021',pages([46])).
et_clause_scope('c113_2021_et_00251','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00252','ET 14.1.2','14.1.2. É vedada a subcontratação dos demais serviços.').
clause_of('c113_2021_et_00252','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',252,'14.1.2. É vedada a subcontratação dos demais serviços.').
et_source_item('et_ocs_113_2021',252,'14.1.2').
et_source_location('et_ocs_113_2021',252,pages([46])).
et_specification('et_ocs_113_2021',252,'dedicated_bloomberg_access_network','documented_item','14.1.2. É vedada a subcontratação dos demais serviços.').
et_provenance('c113_2021_et_00252','et_ocs_113_2021',paragraphs([252])).
et_provenance_page('c113_2021_et_00252','et_ocs_113_2021',pages([46])).
et_clause_scope('c113_2021_et_00252','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00253','ET 14.1.3','14.1.3. Cada CONTRATADA deverá subcontratar empresas diferentes, em atenção ao disposto no item 1.3 deste TERMO DE REFERENCIA.').
clause_of('c113_2021_et_00253','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',253,'14.1.3. Cada CONTRATADA deverá subcontratar empresas diferentes, em atenção ao disposto no item 1.3 deste TERMO DE REFERENCIA.').
et_source_item('et_ocs_113_2021',253,'14.1.3').
et_source_location('et_ocs_113_2021',253,pages([46])).
et_specification('et_ocs_113_2021',253,'dedicated_bloomberg_access_network','documented_item','14.1.3. Cada CONTRATADA deverá subcontratar empresas diferentes, em atenção ao disposto no item 1.3 deste TERMO DE REFERENCIA.').
et_provenance('c113_2021_et_00253','et_ocs_113_2021',paragraphs([253])).
et_provenance_page('c113_2021_et_00253','et_ocs_113_2021',pages([46])).
et_clause_scope('c113_2021_et_00253','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00254','ET 14.2','14.2. Registre-se que a subcontratação não transferirá a esta a responsabilidade pela disponibilização dos referidos serviços. A responsabilidade integral pelo serviço objeto desta especificação permanece com cada').
clause_of('c113_2021_et_00254','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',254,'14.2. Registre-se que a subcontratação não transferirá a esta a responsabilidade pela disponibilização dos referidos serviços. A responsabilidade integral pelo serviço objeto desta especificação permanece com cada').
et_source_item('et_ocs_113_2021',254,'14.2').
et_source_location('et_ocs_113_2021',254,pages([46])).
et_specification('et_ocs_113_2021',254,'dedicated_bloomberg_access_network','documented_item','14.2. Registre-se que a subcontratação não transferirá a esta a responsabilidade pela disponibilização dos referidos serviços. A responsabilidade integral pelo serviço objeto desta especificação permanece com cada').
et_provenance('c113_2021_et_00254','et_ocs_113_2021',paragraphs([254])).
et_provenance_page('c113_2021_et_00254','et_ocs_113_2021',pages([46])).
et_clause_scope('c113_2021_et_00254','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00255','ET 14.2','CONTRATADA independentemente da realização de subcontratação de parcela do serviço.').
clause_of('c113_2021_et_00255','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',255,'CONTRATADA independentemente da realização de subcontratação de parcela do serviço.').
et_source_item('et_ocs_113_2021',255,'pagina_47').
et_source_location('et_ocs_113_2021',255,pages([47])).
et_specification('et_ocs_113_2021',255,'dedicated_bloomberg_access_network','documented_item','CONTRATADA independentemente da realização de subcontratação de parcela do serviço.').
et_provenance('c113_2021_et_00255','et_ocs_113_2021',paragraphs([255])).
et_provenance_page('c113_2021_et_00255','et_ocs_113_2021',pages([47])).
et_clause_scope('c113_2021_et_00255','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00256','ET 14.3','14.3. Em caso de subcontratação da última milha, na fase de apresentação da proposta, cada CONTRATADA deverá informar o valor total da subcontratação, de forma que seja limitado a 30% do preço global do CONTRATO, No caso de subcontratação, devem ser observadas, ainda, as seguintes condições:').
clause_of('c113_2021_et_00256','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',256,'14.3. Em caso de subcontratação da última milha, na fase de apresentação da proposta, cada CONTRATADA deverá informar o valor total da subcontratação, de forma que seja limitado a 30% do preço global do CONTRATO, No caso de subcontratação, devem ser observadas, ainda, as seguintes condições:').
et_source_item('et_ocs_113_2021',256,'14.3').
et_source_location('et_ocs_113_2021',256,pages([47])).
et_specification('et_ocs_113_2021',256,'dedicated_bloomberg_access_network','documented_item','14.3. Em caso de subcontratação da última milha, na fase de apresentação da proposta, cada CONTRATADA deverá informar o valor total da subcontratação, de forma que seja limitado a 30% do preço global do CONTRATO, No caso de subcontratação, devem ser observadas, ainda, as seguintes condições:').
et_provenance('c113_2021_et_00256','et_ocs_113_2021',paragraphs([256])).
et_provenance_page('c113_2021_et_00256','et_ocs_113_2021',pages([47])).
et_clause_scope('c113_2021_et_00256','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00257','ET 14.3.1','14.3.1. A CONTRATADA se obriga a exigir da subcontratada a assinatura do Termo de Confidencialidade do Representante Legal da subcontratada que este venha a designar para a disponibilização de recursos;').
clause_of('c113_2021_et_00257','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',257,'14.3.1. A CONTRATADA se obriga a exigir da subcontratada a assinatura do Termo de Confidencialidade do Representante Legal da subcontratada que este venha a designar para a disponibilização de recursos;').
et_source_item('et_ocs_113_2021',257,'14.3.1').
et_source_location('et_ocs_113_2021',257,pages([47])).
et_specification('et_ocs_113_2021',257,'dedicated_bloomberg_access_network','documented_item','14.3.1. A CONTRATADA se obriga a exigir da subcontratada a assinatura do Termo de Confidencialidade do Representante Legal da subcontratada que este venha a designar para a disponibilização de recursos;').
et_provenance('c113_2021_et_00257','et_ocs_113_2021',paragraphs([257])).
et_provenance_page('c113_2021_et_00257','et_ocs_113_2021',pages([47])).
et_clause_scope('c113_2021_et_00257','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00258','ET 14.3.2','14.3.2. A CONTRATADA se obriga a exigir de cada subcontratada que seus profissionais respeitem as mesmas condições que os profissionais da CONTRATADA deverão observar;').
clause_of('c113_2021_et_00258','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',258,'14.3.2. A CONTRATADA se obriga a exigir de cada subcontratada que seus profissionais respeitem as mesmas condições que os profissionais da CONTRATADA deverão observar;').
et_source_item('et_ocs_113_2021',258,'14.3.2').
et_source_location('et_ocs_113_2021',258,pages([47])).
et_specification('et_ocs_113_2021',258,'dedicated_bloomberg_access_network','documented_item','14.3.2. A CONTRATADA se obriga a exigir de cada subcontratada que seus profissionais respeitem as mesmas condições que os profissionais da CONTRATADA deverão observar;').
et_provenance('c113_2021_et_00258','et_ocs_113_2021',paragraphs([258])).
et_provenance_page('c113_2021_et_00258','et_ocs_113_2021',pages([47])).
et_clause_scope('c113_2021_et_00258','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00259','ET 14.3.3','14.3.3. A CONTRATADA deverá propor e justificar previamente ao BNDES a devida autorização para a subcontratação a ser realizada, bem como para qualquer substituição de subcontratada(s), no curso da vigência do contrato.').
clause_of('c113_2021_et_00259','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',259,'14.3.3. A CONTRATADA deverá propor e justificar previamente ao BNDES a devida autorização para a subcontratação a ser realizada, bem como para qualquer substituição de subcontratada(s), no curso da vigência do contrato.').
et_source_item('et_ocs_113_2021',259,'14.3.3').
et_source_location('et_ocs_113_2021',259,pages([47])).
et_specification('et_ocs_113_2021',259,'dedicated_bloomberg_access_network','documented_item','14.3.3. A CONTRATADA deverá propor e justificar previamente ao BNDES a devida autorização para a subcontratação a ser realizada, bem como para qualquer substituição de subcontratada(s), no curso da vigência do contrato.').
et_provenance('c113_2021_et_00259','et_ocs_113_2021',paragraphs([259])).
et_provenance_page('c113_2021_et_00259','et_ocs_113_2021',pages([47])).
et_clause_scope('c113_2021_et_00259','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00260','ET 15','15. SEQUÊNCIA DE ATIVIDADES Descrição da Dias 5 10 15 20 25 30 35 40 45 50 55 60 65 70 75 80 85 90 95 100 105 110 115 120 125 130 135 140 145 150 155 160 165 170 Atividade Corridos Plano de Implantação 10 (4.6.2.1) Avaliação/Aprovação do Plano (4.6.2.3) Ajustes/Aprovação no Plano (4.6.2.2.1) Implantação do Serviço (4.6.3.1) Aprovação da Implantação 45 (4.6.3.2) Ajustes na Implantação 10 (4.6.3.2.2) Termo de Recebimento 5 (4.6.3.4)').
clause_of('c113_2021_et_00260','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',260,'15. SEQUÊNCIA DE ATIVIDADES Descrição da Dias 5 10 15 20 25 30 35 40 45 50 55 60 65 70 75 80 85 90 95 100 105 110 115 120 125 130 135 140 145 150 155 160 165 170 Atividade Corridos Plano de Implantação 10 (4.6.2.1) Avaliação/Aprovação do Plano (4.6.2.3) Ajustes/Aprovação no Plano (4.6.2.2.1) Implantação do Serviço (4.6.3.1) Aprovação da Implantação 45 (4.6.3.2) Ajustes na Implantação 10 (4.6.3.2.2) Termo de Recebimento 5 (4.6.3.4)').
et_source_item('et_ocs_113_2021',260,'15').
et_source_location('et_ocs_113_2021',260,pages([48])).
et_specification('et_ocs_113_2021',260,'dedicated_bloomberg_access_network','documented_item','15. SEQUÊNCIA DE ATIVIDADES Descrição da Dias 5 10 15 20 25 30 35 40 45 50 55 60 65 70 75 80 85 90 95 100 105 110 115 120 125 130 135 140 145 150 155 160 165 170 Atividade Corridos Plano de Implantação 10 (4.6.2.1) Avaliação/Aprovação do Plano (4.6.2.3) Ajustes/Aprovação no Plano (4.6.2.2.1) Implantação do Serviço (4.6.3.1) Aprovação da Implantação 45 (4.6.3.2) Ajustes na Implantação 10 (4.6.3.2.2) Termo de Recebimento 5 (4.6.3.4)').
et_provenance('c113_2021_et_00260','et_ocs_113_2021',paragraphs([260])).
et_provenance_page('c113_2021_et_00260','et_ocs_113_2021',pages([48])).
et_clause_scope('c113_2021_et_00260','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00261','ET 16','16. PLANILHAS DE FORMAÇÃO DE PREÇOS').
clause_of('c113_2021_et_00261','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',261,'16. PLANILHAS DE FORMAÇÃO DE PREÇOS').
et_source_item('et_ocs_113_2021',261,'16').
et_source_location('et_ocs_113_2021',261,pages([49])).
et_specification('et_ocs_113_2021',261,'dedicated_bloomberg_access_network','documented_item','16. PLANILHAS DE FORMAÇÃO DE PREÇOS').
et_provenance('c113_2021_et_00261','et_ocs_113_2021',paragraphs([261])).
et_provenance_page('c113_2021_et_00261','et_ocs_113_2021',pages([49])).
et_clause_scope('c113_2021_et_00261','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00262','ET 16.1','16.1. Planilha de Formação de Preços do ITEM 1 ITEM 1 Valor mensal Valor Total Quantidade unitário Mensal (A1) Serviço de Comunicação de Dados (Megabit) R$ 20 Mbps R$ Valor mensal Valor Total Quantidade unitário Mensal (A2) Última milha (Megabit) R$ 20 Mbps R$ <Valor unitário numérico> (A3) Implantação inicial do canal de comunicação R$ Valor Quantidade Valor Total (A4) Remanejamento unitário R$ 5 R$ <Valor numérico> Valor Global do ITEM 1 A = (A1 + A2)*60 +(A3 + A4) R$').
clause_of('c113_2021_et_00262','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',262,'16.1. Planilha de Formação de Preços do ITEM 1 ITEM 1 Valor mensal Valor Total Quantidade unitário Mensal (A1) Serviço de Comunicação de Dados (Megabit) R$ 20 Mbps R$ Valor mensal Valor Total Quantidade unitário Mensal (A2) Última milha (Megabit) R$ 20 Mbps R$ <Valor unitário numérico> (A3) Implantação inicial do canal de comunicação R$ Valor Quantidade Valor Total (A4) Remanejamento unitário R$ 5 R$ <Valor numérico> Valor Global do ITEM 1 A = (A1 + A2)*60 +(A3 + A4) R$').
et_source_item('et_ocs_113_2021',262,'16.1').
et_source_location('et_ocs_113_2021',262,pages([49])).
et_specification('et_ocs_113_2021',262,'dedicated_bloomberg_access_network','documented_item','16.1. Planilha de Formação de Preços do ITEM 1 ITEM 1 Valor mensal Valor Total Quantidade unitário Mensal (A1) Serviço de Comunicação de Dados (Megabit) R$ 20 Mbps R$ Valor mensal Valor Total Quantidade unitário Mensal (A2) Última milha (Megabit) R$ 20 Mbps R$ <Valor unitário numérico> (A3) Implantação inicial do canal de comunicação R$ Valor Quantidade Valor Total (A4) Remanejamento unitário R$ 5 R$ <Valor numérico> Valor Global do ITEM 1 A = (A1 + A2)*60 +(A3 + A4) R$').
et_provenance('c113_2021_et_00262','et_ocs_113_2021',paragraphs([262])).
et_provenance_page('c113_2021_et_00262','et_ocs_113_2021',pages([49])).
et_clause_scope('c113_2021_et_00262','general').
contract_clause('contrato_ocs_113_2021','c113_2021_et_00263','ET 16.2','16.2. Planilha de Formação de Preços do ITEM 2 ITEM 2 Valor mensal Valor Total Quantidade unitário Mensal (B1) Serviço de Comunicação de Dados (Megabit) R$ 20 Mbps R$ Valor mensal Valor Total Quantidade unitário Mensal (B2) Última milha (Megabit) R$ 20 Mbps R$ <Valor unitário numérico> (B3) Implantação inicial do canal de comunicação R$ Valor Quantidade Valor Total (B4) Remanejamento unitário R$ 5 R$ <Valor numérico> Valor Global do ITEM 2 B = (B1 + B2)*60 +(B3 + B4) R$').
clause_of('c113_2021_et_00263','contrato_ocs_113_2021').
et_source_paragraph('et_ocs_113_2021',263,'16.2. Planilha de Formação de Preços do ITEM 2 ITEM 2 Valor mensal Valor Total Quantidade unitário Mensal (B1) Serviço de Comunicação de Dados (Megabit) R$ 20 Mbps R$ Valor mensal Valor Total Quantidade unitário Mensal (B2) Última milha (Megabit) R$ 20 Mbps R$ <Valor unitário numérico> (B3) Implantação inicial do canal de comunicação R$ Valor Quantidade Valor Total (B4) Remanejamento unitário R$ 5 R$ <Valor numérico> Valor Global do ITEM 2 B = (B1 + B2)*60 +(B3 + B4) R$').
et_source_item('et_ocs_113_2021',263,'16.2').
et_source_location('et_ocs_113_2021',263,pages([50])).
et_specification('et_ocs_113_2021',263,'dedicated_bloomberg_access_network','documented_item','16.2. Planilha de Formação de Preços do ITEM 2 ITEM 2 Valor mensal Valor Total Quantidade unitário Mensal (B1) Serviço de Comunicação de Dados (Megabit) R$ 20 Mbps R$ Valor mensal Valor Total Quantidade unitário Mensal (B2) Última milha (Megabit) R$ 20 Mbps R$ <Valor unitário numérico> (B3) Implantação inicial do canal de comunicação R$ Valor Quantidade Valor Total (B4) Remanejamento unitário R$ 5 R$ <Valor numérico> Valor Global do ITEM 2 B = (B1 + B2)*60 +(B3 + B4) R$').
et_provenance('c113_2021_et_00263','et_ocs_113_2021',paragraphs([263])).
et_provenance_page('c113_2021_et_00263','et_ocs_113_2021',pages([50])).
et_clause_scope('c113_2021_et_00263','general').
et_document('et_ocs_113_2021','Contrato_OCS_113_2021.pdf','01ee5cce3a84a2d750c758534ccc11bb69a27f323a1586466609903e772b9fd4').
et_document_for_contract('et_ocs_113_2021','contrato_ocs_113_2021').
et_document_pdf_pages('et_ocs_113_2021',[23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50]).
et_document_link('et_ocs_113_2021','contrato_ocs_113_2021','c113_2021_main_00004').
annex_document_status('contrato_ocs_113_2021',2,'contract_annex_document').
annex_source_unit('doc_ocs_113_2021',2,'page_51',[51],'PREGÃO ELETRÔNICO Nº 024/2020 TIPO DE LICITAÇÃO: Pregão Eletrônico nº 024/2021 DATA:ALGAR 17/05/2021 SOLUÇÕES EM TIC S/A CNPJ nº 22.166.193/0001-98 HORÁRIO: Rua José15:00h Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_113_2021',2,'page_52',[52],'PREGAO ELETRONICO N2 024/2020 estamos: . Tecnologia de ponta e plataformas sofisticadas de gerenciamento. . A Algar Telecom é Full Service Provider nas areas de Telecomunicac6es e TI. . Pioneiros no uso do Next Generation Network. . Mais de 80 mil quilémetros de rede dptica. ° Mais de 65 anos de mercado atuando de forma sustentavel. . Mais de 94% de clientes corporativos satisfeitos. . Mais de 1,4 milhdes de clientes, com atendimento préximo e agil. AMERICA LATINA ALGAR SOLUGOES EM TIC S/A CNPJ n° 22.166.193/0001-98 Rua José Alves Garcia, n° 415 Bairro: Brasil, CEP: 38.400-668 p> Uberléndia/MG >» Telecom').
annex_source_unit('doc_ocs_113_2021',2,'page_53',[53],'PREGÃO ELETRÔNICO Nº 024/2020 Nossa qualidade é reconhecida ALGAR SOLUÇÕES EM TIC S/A CNPJ nº 22.166.193/0001-98 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_113_2021',2,'page_54',[54],'PREGÃO ELETRÔNICO Nº 024/2020 Sumário 1. Especificação do objeto 2. Proposta comercial e tabela de preço 3. Declarações 4. Condições comerciais 5. Dados completos da empresa e representantes ALGAR SOLUÇÕES EM TIC S/A CNPJ nº 22.166.193/0001-98 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_113_2021',2,'page_55',[55],'PREGAO ELETRONICO N2 024/2020 Ao Ao Banco Nacional de Desenvolvimento Econémico Social BNDES Prezados Senhores, A empresa ALGAR SOLUGOES EM TIC S/A, inscrita no CNPJ sob o numero 22.166.193/0001-98, com sede na Rua José Alves Garcia, n° 415, Bairro Brasil, Uberlandia/MG, representada pela Sr. Raphael Olimpio Ferreira, portador da Carteira de Identidade nO MG 16.500.586 PC/MG e do CPF n° 118.579.136-12, nos termos do presente Preg&o e de acordo com as caracteristicas descritas no Termo de Referéncia, apresenta a seguinte proposta conforme abaixo: 1 - ESPECIFICACAO DO OBJETO: 2 - PROPOSTA COMERCIAL E TABELA DE PRECOS ITEM 2 - 20 Mbps Valor Maximo Valor Maximo d < Qt Unitario/ Mensal Total Estimado Estimado Utilizac&o dos Circuitos de Comunicacao| _ 20mbps -Serv. Mensai Ultima milha 20mbps-Serv. Mensa! 60 meses implantac&o inicial do canal de ar RS - |RS - lcomunicacao Remanejamento 3 RS - |RS 7 Valor Global Maximo RS 29.400,00 VALOR TOTAL: R$ 29.400,00 (Vinte e nove mil e quatrocentos reais). ALGAR SOLUGOES EM TIC S/A CNPJ n° 22.166.193/0001-98 Rua José Alves Garcia, n° 415 Bairro: Brasil, CEP: 38.400-668 p> Uberléndia/MG >> Telecom').
annex_source_unit('doc_ocs_113_2021',2,'page_56',[56],'PREGÃO ELETRÔNICO Nº 024/2020 3 – DECLARAÇÕES - O Licitante Algar Soluções em Tic S/A declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 29.400,00 ( vinte e nove mil e quatrocentos reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s)planilha(s) acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. . 4 - CONDIÇÕES COMERCIAIS 4.1 - Validade da proposta: O prazo de validade da proposta é de 60 (sessenta) dias corridos, contados da data de sua apresentação. 5 – DADOS COMPLETOS DA EMPRESA E REPRESENTANTES 5.1 - Dados completos da empresa: Razão Social: ALGAR SOLUÇOES EM TIC S/A CNPJ: 22.166.193/0001-98 Inscrição Estadual: 002.711.986.0089 Inscrição Municipal: 0463.7400 Endereço: Rua José Alves Garcia, n° 415, Bairro Brasil, CEP: 38.400-668, Uberlândia/MG 5.2 - Os pagamentos deverão ser creditados à Conta-Corrente: Banco: Banco do Brasil Nº do Banco: 001 Agência: 1893-7 Conta corrente: 7344-X ALGAR SOLUÇÕES EM TIC S/A CNPJ nº 22.166.193/0001-98 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_113_2021',2,'page_57',[57],'PREGÃO ELETRÔNICO Nº 024/2020 5.3 - Consultor designado para atendimento ao Cliente (PREPOSTO): Nome: Evandro Santos – Gerente de Contas Telefone: 21 98030-1533 E-mail: evandrods@algartelecom.com.br 5.4 - SAC Atendimento Governo/empresas: 0800 941 2822 (24 x 7). 5.5 – Dados dos representantes legais da empresa para ASSINATURA DO CONTRATO: 1 - Nome: Jeankarlo Rodrigues da Cunha CPF/MF: 047.399.926-98 Cart. Ident. Nº: M 9.043.997 SSP/MG Cargo/Função: Coordenador de Vendas Governo 2 - Nome: Raphael Olimpio Ferreira CPF/MF: 118.579.136-12 Cart. Ident. nº MG 16.500.586 PC/MG Cargo/Função: Consultor de Vendas Governo 5.6 – Enviar o contrato para assinatura por parte desta empresa, para o seguinte destinatário: ALGAR TELECOM S/A A/C: Gestão de Contratos Governo – Gerência de Negócios Governo Rua José Alves Garcia, nº 415, Bairro: Brasil CEP: 38.400-668, Uberlândia/MG ALGAR SOLUÇÕES EM TIC S/A CNPJ nº 22.166.193/0001-98 Rua José Alves Garcia, nº 415 Bairro: Brasil, CEP: 38.400-668 Uberlândia/MG').
annex_source_unit('doc_ocs_113_2021',2,'page_58',[58],'PREGAO ELETRONICO N2 024/2020 Contatos: Nome: Karlla Christina Ferreira Martins / Barbara Costa Araujo Telefone: (34) 99643-0013 / (34) 99174-0612 E-mail: contratosgoverno@algartelecom.com.br Uberlandia, 17 de Maio de 2021 Lopdod Wsmpie Farner Raphael Olimpio Ferreira Analista de Negdécios RG: MG - 16.500.586 CPF: 118.579.136-12 ALGAR SOLUGOES EM TIC S/A CNPJ n° 22.166.193/0001-98 Rua José Alves Garcia, n° 415 Bairro: Brasil, CEP: 38.400-668 p> Uberléndia/MG >> Telecom').
annex_document_status('contrato_ocs_113_2021',3,'contract_annex_document').
annex_source_unit('doc_ocs_113_2021',3,'page_59',[59],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 113/2021 - BNDES ANEXO III – MATRIZ DE RISCOS Categoria do Descrição Consequência Medidas Mitigadoras Alocação Risco do Risco Atraso na Indisponibilidade do Fornecimento de todas Contratada celebração do serviço aos usuários as informações objeto contratual finais do BNDES. necessárias à (serviço de acesso contratação de forma à Internet) por tempestiva. culpa da Contratada. Atraso na Indisponibilidade do Priorização das ações BNDES execução do objeto serviço aos usuários necessárias à contratual (serviço finais do BNDES. contratação. Risco Atinente de acesso à Ao Tempo da Internet) por culpa Execução do BNDES. Atraso na Indisponibilidade do Elaboração do Plano Contratada implantação do serviço aos usuários de Implantação pela objeto contratado finais do BNDES. Contratada com (serviço de acesso entrega em até 10 dias à Internet) por corridos após culpa da assinatura do contrato Contratada. (com tempo hábil para verificar possíveis falhas) Alteração de Aumento ou diminuição Planejamento tributário. Contratada enquadramento do lucro da Contratada. tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de Risco da incidência Atividade tributária. Empresarial Elevação dos Aumento do custo do Por opção da Contratada custos produto e/ou do Contratada, há cláusula operacionais para serviço. de reajuste de preços o desenvolvimento prevista nas da atividade Especificações empresarial em Técnicas de acordo geral e para a com os índices de execução do objeto inflação. em particular, tais como aumento de preço de insumos, prestadores de serviço e mão-de- obra 59').
annex_source_unit('doc_ocs_113_2021',3,'page_60',[60],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Responsabilização Débito ou crédito Ressarcimento, pela Contratada. do BNDES por tributário ou fiscal (não Contratada, ou recolhimento tributário). retenção de pagamento indevido em valor e compensação com Risco menor ou maior valores a esta devidos, Tributário e que o necessário, da quantia despendida Fiscal (não ou ainda de pelo BNDES. tributário). ausência de recolhimento, quando devido, sem que haja culpa do BNDES. 60').
annex_document_status('contrato_ocs_113_2021',4,'named_term_signature_not_confirmed').
annex_source_unit('doc_ocs_113_2021',4,'page_61',[61],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 113/2021 - BNDES ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ALGAR SOLUÇÕES EM TIC S/A, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES (Contrato OCS nº 113/2021 - SRM 4400004653), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e 61').
annex_source_unit('doc_ocs_113_2021',4,'page_62',[62],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 113/2021. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 113/2021, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 113/2021, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 113/2021, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. 62').
annex_source_unit('doc_ocs_113_2021',4,'page_63',[63],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete, no âmbito do CONTRATO objeto do presente Termo, a apresentar às EMPRESAS DO SISTEMA BNDES declaração individual de adesão e aceitação das Cláusulas do TERMO DE CONFIDENCIALIDADE para Profissionais, de cada integrante ou participante da Equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 113/2021. De Acordo, Rio de Janeiro, ___ de julho de 2021. Representante Legal do Contratado: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 63').
annex_document_status('contrato_ocs_113_2021',5,'template_only').
annex_source_unit('doc_ocs_113_2021',5,'page_64',[64],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 113/2021 - BNDES ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS _____, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES (Contrato OCS nº 113/2021 - SRM 4400004653, celebrado em ___/___/___), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por sociedade que preste serviço às EMPRESAS DO SISTEMA BNDES; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos e serviços, desenvolvidas pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e 64').
annex_source_unit('doc_ocs_113_2021',5,'page_65',[65],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 113/2021. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 113/2021, a tratá-la diferentemente. Em hipótese alguma, a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 113/2021, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. 65').
annex_source_unit('doc_ocs_113_2021',5,'page_66',[66],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 113/2021, e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de julho de 2021. Profissionais da Equipe: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 66').
annex_document_status('contrato_ocs_113_2021',6,'template_only').
annex_source_unit('doc_ocs_113_2021',6,'page_67',[67],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 013/2021 - BNDES ANEXO VI – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL DO SUBCONTRATADO _____, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade _____ para a prestação de parcela(s) dos serviços do Contrato OCS nº 113/2021 (SRM 4400004653) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e 67').
annex_source_unit('doc_ocs_113_2021',6,'page_68',[68],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 113/2021. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 113/2021, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 113/2021, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 113/2021, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. 68').
annex_source_unit('doc_ocs_113_2021',6,'page_69',[69],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade _____ e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de julho de 2021. Representante Legal do Subcontratado: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 69').
document_unit_parent('c113_2021_norm_0001','c113_2021_main_00004').
contract_provenance('c113_2021_norm_0001','doc_ocs_113_2021',paragraphs([4])).
contract_provenance_page('c113_2021_norm_0001','doc_ocs_113_2021',pages([1])).
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo a implantação e o remanejamento dos canais de comunicação de dados (Item II), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 24/2021 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c113_2021_norm_0001','contrato_ocs_113_2021').
contract_legal_relation('c113_2021_norm_0001','duty_to_act','c113_2021_provider','perform_contracted_service','none','general').
contract_action_target('c113_2021_norm_0001','perform_contracted_service','dedicated_bloomberg_access_network').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c113_2021_lm_0001','duty_to_act').
instance_of('c113_2021_lm_0001','hsp_burden_or_lack').
legal_moment_source('c113_2021_lm_0001','c113_2021_norm_0001').
legal_moment_bearer('c113_2021_lm_0001','c113_2021_provider').
legal_moment_action('c113_2021_lm_0001','perform_contracted_service').
legal_moment_condition('c113_2021_lm_0001','none').
legal_moment_part_of_agreement('c113_2021_lm_0001','contrato_ocs_113_2021').
legal_relation_instance('c113_2021_norm_0001','duty_to_act','c113_2021_provider','perform_contracted_service').
document_unit_parent('c113_2021_norm_0002','c113_2021_main_00156').
contract_provenance('c113_2021_norm_0002','doc_ocs_113_2021',paragraphs([156])).
contract_provenance_page('c113_2021_norm_0002','doc_ocs_113_2021',pages([16])).
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0002','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, José Wilson Freire, empregado da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c113_2021_norm_0002','contrato_ocs_113_2021').
contract_legal_relation('c113_2021_norm_0002','right_to_action','c113_2021_customer','audit_contract_execution','none','general').
contract_action_target('c113_2021_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c113_2021_lm_0002','right_to_action').
instance_of('c113_2021_lm_0002','sc_entitlement').
legal_moment_source('c113_2021_lm_0002','c113_2021_norm_0002').
legal_moment_bearer('c113_2021_lm_0002','c113_2021_customer').
legal_moment_action('c113_2021_lm_0002','audit_contract_execution').
legal_moment_condition('c113_2021_lm_0002','none').
legal_moment_part_of_agreement('c113_2021_lm_0002','contrato_ocs_113_2021').
legal_relation_instance('c113_2021_norm_0002','right_to_action','c113_2021_customer','audit_contract_execution').
document_unit_parent('c113_2021_norm_0003','c113_2021_main_00109').
contract_provenance('c113_2021_norm_0003','doc_ocs_113_2021',paragraphs([109])).
contract_provenance_page('c113_2021_norm_0003','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0003','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIII. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO;').
clause_of('c113_2021_norm_0003','contrato_ocs_113_2021').
contract_legal_relation('c113_2021_norm_0003','duty_to_act','c113_2021_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c113_2021_norm_0003','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c113_2021_lm_0003','duty_to_act').
instance_of('c113_2021_lm_0003','hsp_burden_or_lack').
legal_moment_source('c113_2021_lm_0003','c113_2021_norm_0003').
legal_moment_bearer('c113_2021_lm_0003','c113_2021_provider').
legal_moment_action('c113_2021_lm_0003','return_customer_resources').
legal_moment_condition('c113_2021_lm_0003','at_contract_end_if_provided').
legal_moment_part_of_agreement('c113_2021_lm_0003','contrato_ocs_113_2021').
document_unit_parent('c113_2021_norm_0004','c113_2021_main_00109').
contract_provenance('c113_2021_norm_0004','doc_ocs_113_2021',paragraphs([109])).
contract_provenance_page('c113_2021_norm_0004','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0004','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIII. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO;').
clause_of('c113_2021_norm_0004','contrato_ocs_113_2021').
contract_legal_relation('c113_2021_norm_0004','duty_to_act','c113_2021_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c113_2021_norm_0004','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c113_2021_lm_0004','duty_to_act').
instance_of('c113_2021_lm_0004','hsp_burden_or_lack').
legal_moment_source('c113_2021_lm_0004','c113_2021_norm_0004').
legal_moment_bearer('c113_2021_lm_0004','c113_2021_provider').
legal_moment_action('c113_2021_lm_0004','revoke_professional_access_profiles').
legal_moment_condition('c113_2021_lm_0004','at_contract_end_if_existing').
legal_moment_part_of_agreement('c113_2021_lm_0004','contrato_ocs_113_2021').
document_unit_parent('c113_2021_norm_0005','c113_2021_main_00109').
contract_provenance('c113_2021_norm_0005','doc_ocs_113_2021',paragraphs([109])).
contract_provenance_page('c113_2021_norm_0005','doc_ocs_113_2021',pages([11])).
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIII. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência do CONTRATO;').
clause_of('c113_2021_norm_0005','contrato_ocs_113_2021').
contract_legal_relation('c113_2021_norm_0005','duty_to_act','c113_2021_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c113_2021_norm_0005','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c113_2021_lm_0005','duty_to_act').
instance_of('c113_2021_lm_0005','hsp_burden_or_lack').
legal_moment_source('c113_2021_lm_0005','c113_2021_norm_0005').
legal_moment_bearer('c113_2021_lm_0005','c113_2021_provider').
legal_moment_action('c113_2021_lm_0005','delete_professional_mailboxes').
legal_moment_condition('c113_2021_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c113_2021_lm_0005','contrato_ocs_113_2021').
document_unit_parent('c113_2021_norm_0006','c113_2021_main_00004').
contract_provenance('c113_2021_norm_0006','doc_ocs_113_2021',paragraphs([4])).
contract_provenance_page('c113_2021_norm_0006','doc_ocs_113_2021',pages([1])).
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0006','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviço de comunicação de dados para acesso permanente, dedicado e exclusivo à rede da Agência de Notícias Bloomberg, incluindo a implantação e o remanejamento dos canais de comunicação de dados (Item II), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 24/2021 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c113_2021_norm_0006','contrato_ocs_113_2021').
contract_legal_relation('c113_2021_norm_0006','duty_to_act','c113_2021_provider','provide_telecommunication_services','none','general').
contract_action_target('c113_2021_norm_0006','provide_telecommunication_services','contracted_telecommunication_services').
action_type('provide_telecommunication_services').
action_label('provide_telecommunication_services','provide telecommunication services').
instance_of('c113_2021_lm_0006','duty_to_act').
instance_of('c113_2021_lm_0006','hsp_burden_or_lack').
legal_moment_source('c113_2021_lm_0006','c113_2021_norm_0006').
legal_moment_bearer('c113_2021_lm_0006','c113_2021_provider').
legal_moment_action('c113_2021_lm_0006','provide_telecommunication_services').
legal_moment_condition('c113_2021_lm_0006','none').
legal_moment_part_of_agreement('c113_2021_lm_0006','contrato_ocs_113_2021').
legal_relation_instance('c113_2021_norm_0006','duty_to_act','c113_2021_provider','provide_telecommunication_services').
document_unit_parent('c113_2021_norm_0007','c113_2021_et_00040').
et_provenance('c113_2021_norm_0007','et_ocs_113_2021',paragraphs([40])).
et_provenance_page('c113_2021_norm_0007','et_ocs_113_2021',pages([26])).
et_clause_scope('c113_2021_norm_0007','general').
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0007','ET 4.2.1','4.2.1. Cada CONTRATADA deverá fornecer toda infraestrutura necessária, incluindo os equipamentos e canais de comunicação necessários à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos mesmos, assegurando os níveis de serviço especificados no item 4.4 até a porta WAN de seus ECDs conectados à rede do BNDES, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES.').
clause_of('c113_2021_norm_0007','contrato_ocs_113_2021').
et_legal_relation('c113_2021_norm_0007','duty_to_act','c113_2021_provider','supply_install_configure_and_maintain_dedicated_communication_equipment','none','general').
et_action_target('c113_2021_norm_0007','supply_install_configure_and_maintain_dedicated_communication_equipment','customer_bloomberg_access_network').
action_type('supply_install_configure_and_maintain_dedicated_communication_equipment').
action_label('supply_install_configure_and_maintain_dedicated_communication_equipment','supply install configure and maintain dedicated communication equipment').
instance_of('c113_2021_lm_0007','duty_to_act').
instance_of('c113_2021_lm_0007','hsp_burden_or_lack').
legal_moment_source('c113_2021_lm_0007','c113_2021_norm_0007').
legal_moment_bearer('c113_2021_lm_0007','c113_2021_provider').
legal_moment_action('c113_2021_lm_0007','supply_install_configure_and_maintain_dedicated_communication_equipment').
legal_moment_condition('c113_2021_lm_0007','none').
legal_moment_part_of_agreement('c113_2021_lm_0007','contrato_ocs_113_2021').
legal_relation_instance('c113_2021_norm_0007','duty_to_act','c113_2021_provider','supply_install_configure_and_maintain_dedicated_communication_equipment').
document_unit_parent('c113_2021_norm_0008','c113_2021_et_00040').
et_provenance('c113_2021_norm_0008','et_ocs_113_2021',paragraphs([40])).
et_provenance_page('c113_2021_norm_0008','et_ocs_113_2021',pages([26])).
et_clause_scope('c113_2021_norm_0008','general').
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0008','ET 4.2.1','4.2.1. Cada CONTRATADA deverá fornecer toda infraestrutura necessária, incluindo os equipamentos e canais de comunicação necessários à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos mesmos, assegurando os níveis de serviço especificados no item 4.4 até a porta WAN de seus ECDs conectados à rede do BNDES, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES.').
clause_of('c113_2021_norm_0008','contrato_ocs_113_2021').
et_legal_relation('c113_2021_norm_0008','duty_to_omit','c113_2021_provider','access_or_modify_customer_local_data_network_equipment','none','general').
et_action_target('c113_2021_norm_0008','access_or_modify_customer_local_data_network_equipment','customer_local_data_network_equipment').
action_type('access_or_modify_customer_local_data_network_equipment').
action_label('access_or_modify_customer_local_data_network_equipment','access or modify customer local data network equipment').
instance_of('c113_2021_lm_0008','duty_to_omit').
instance_of('c113_2021_lm_0008','hsp_burden_or_lack').
legal_moment_source('c113_2021_lm_0008','c113_2021_norm_0008').
legal_moment_bearer('c113_2021_lm_0008','c113_2021_provider').
legal_moment_action('c113_2021_lm_0008','access_or_modify_customer_local_data_network_equipment').
legal_moment_condition('c113_2021_lm_0008','none').
legal_moment_part_of_agreement('c113_2021_lm_0008','contrato_ocs_113_2021').
legal_relation_instance('c113_2021_norm_0008','duty_to_omit','c113_2021_provider','access_or_modify_customer_local_data_network_equipment').
document_unit_parent('c113_2021_norm_0009','c113_2021_et_00104').
et_provenance('c113_2021_norm_0009','et_ocs_113_2021',paragraphs([104])).
et_provenance_page('c113_2021_norm_0009','et_ocs_113_2021',pages([33])).
et_clause_scope('c113_2021_norm_0009','general').
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0009','ET 4.5.1','4.5.1. Caberá a cada CONTRATADA o monitoramento e gerenciamento proativo da REDE BLOOMBERG implantada no BNDES, desde o backbone até a porta WAN dos roteadores instalados, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, garantindo os níveis de serviço estabelecidos no subitem 4.4.').
clause_of('c113_2021_norm_0009','contrato_ocs_113_2021').
et_legal_relation('c113_2021_norm_0009','duty_to_act','c113_2021_provider','operate_customer_networks','none','general').
et_action_target('c113_2021_norm_0009','operate_customer_networks','customer_networks').
action_type('operate_customer_networks').
action_label('operate_customer_networks','operate customer networks').
instance_of('c113_2021_lm_0009','duty_to_act').
instance_of('c113_2021_lm_0009','hsp_burden_or_lack').
legal_moment_source('c113_2021_lm_0009','c113_2021_norm_0009').
legal_moment_bearer('c113_2021_lm_0009','c113_2021_provider').
legal_moment_action('c113_2021_lm_0009','operate_customer_networks').
legal_moment_condition('c113_2021_lm_0009','none').
legal_moment_part_of_agreement('c113_2021_lm_0009','contrato_ocs_113_2021').
legal_relation_instance('c113_2021_norm_0009','duty_to_act','c113_2021_provider','operate_customer_networks').
document_unit_parent('c113_2021_norm_0010','c113_2021_et_00105').
et_provenance('c113_2021_norm_0010','et_ocs_113_2021',paragraphs([105])).
et_provenance_page('c113_2021_norm_0010','et_ocs_113_2021',pages([33])).
et_clause_scope('c113_2021_norm_0010','general').
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0010','ET 4.5.2','4.5.2. O gerenciamento proativo inclui a disponibilização de uma Central de Atendimento, que também deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, fazendo o registro, acompanhamento, resolução de problemas e esclarecimento de dúvidas.').
clause_of('c113_2021_norm_0010','contrato_ocs_113_2021').
et_legal_relation('c113_2021_norm_0010','duty_to_act','c113_2021_provider','provide_technical_support','none','general').
et_action_target('c113_2021_norm_0010','provide_technical_support','contracted_technical_support').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c113_2021_lm_0010','duty_to_act').
instance_of('c113_2021_lm_0010','hsp_burden_or_lack').
legal_moment_source('c113_2021_lm_0010','c113_2021_norm_0010').
legal_moment_bearer('c113_2021_lm_0010','c113_2021_provider').
legal_moment_action('c113_2021_lm_0010','provide_technical_support').
legal_moment_condition('c113_2021_lm_0010','none').
legal_moment_part_of_agreement('c113_2021_lm_0010','contrato_ocs_113_2021').
legal_relation_instance('c113_2021_norm_0010','duty_to_act','c113_2021_provider','provide_technical_support').
document_unit_parent('c113_2021_norm_0011','c113_2021_et_00107').
et_provenance('c113_2021_norm_0011','et_ocs_113_2021',paragraphs([107])).
et_provenance_page('c113_2021_norm_0011','et_ocs_113_2021',pages([33])).
et_clause_scope('c113_2021_norm_0011','general').
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0011','ET 4.5.4','4.5.4. Na ocorrência de qualquer falha no backbone, na rede de acesso ou em ECDs instalados no BNDES, caberá a cada CONTRATADA iniciar de forma proativa o processo de recuperação de falhas, fazendo o registro dos chamados e mantendo o histórico de todos os eventos até a completa resolução do problema.').
clause_of('c113_2021_norm_0011','contrato_ocs_113_2021').
et_legal_relation('c113_2021_norm_0011','duty_to_act','c113_2021_provider','initiate_proactive_failure_recovery','if_failure_detected','general').
et_action_target('c113_2021_norm_0011','initiate_proactive_failure_recovery','customer_bloomberg_access_network').
action_type('initiate_proactive_failure_recovery').
action_label('initiate_proactive_failure_recovery','initiate proactive failure recovery').
instance_of('c113_2021_lm_0011','duty_to_act').
instance_of('c113_2021_lm_0011','hsp_burden_or_lack').
legal_moment_source('c113_2021_lm_0011','c113_2021_norm_0011').
legal_moment_bearer('c113_2021_lm_0011','c113_2021_provider').
legal_moment_action('c113_2021_lm_0011','initiate_proactive_failure_recovery').
legal_moment_condition('c113_2021_lm_0011','if_failure_detected').
legal_moment_part_of_agreement('c113_2021_lm_0011','contrato_ocs_113_2021').
document_unit_parent('c113_2021_norm_0012','c113_2021_et_00161').
et_provenance('c113_2021_norm_0012','et_ocs_113_2021',paragraphs([161])).
et_provenance_page('c113_2021_norm_0012','et_ocs_113_2021',pages([39])).
et_clause_scope('c113_2021_norm_0012','general').
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0012','ET 4.9.2.6','4.9.2.6. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos da subcontratada;').
clause_of('c113_2021_norm_0012','contrato_ocs_113_2021').
et_legal_relation('c113_2021_norm_0012','duty_to_act','c113_2021_provider','identify_and_report_workers_and_service_hours','none','general').
et_action_target('c113_2021_norm_0012','identify_and_report_workers_and_service_hours','customer_facilities').
action_type('identify_and_report_workers_and_service_hours').
action_label('identify_and_report_workers_and_service_hours','identify and report workers and service hours').
instance_of('c113_2021_lm_0012','duty_to_act').
instance_of('c113_2021_lm_0012','hsp_burden_or_lack').
legal_moment_source('c113_2021_lm_0012','c113_2021_norm_0012').
legal_moment_bearer('c113_2021_lm_0012','c113_2021_provider').
legal_moment_action('c113_2021_lm_0012','identify_and_report_workers_and_service_hours').
legal_moment_condition('c113_2021_lm_0012','none').
legal_moment_part_of_agreement('c113_2021_lm_0012','contrato_ocs_113_2021').
legal_relation_instance('c113_2021_norm_0012','duty_to_act','c113_2021_provider','identify_and_report_workers_and_service_hours').
document_unit_parent('c113_2021_norm_0013','c113_2021_et_00040').
document_unit_parent('c113_2021_norm_0013','c113_2021_et_00104').
document_unit_parent('c113_2021_norm_0013','c113_2021_et_00161').
et_provenance('c113_2021_norm_0013','et_ocs_113_2021',paragraphs([40,104,161])).
et_provenance_page('c113_2021_norm_0013','et_ocs_113_2021',pages([26,33,39])).
et_clause_scope('c113_2021_norm_0013','general').
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0013','ET 4.2.1 / ET 4.5.1 / ET 4.9.2.6','4.2.1. Cada CONTRATADA deverá fornecer toda infraestrutura necessária, incluindo os equipamentos e canais de comunicação necessários à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos mesmos, assegurando os níveis de serviço especificados no item 4.4 até a porta WAN de seus ECDs conectados à rede do BNDES, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES. 4.5.1. Caberá a cada CONTRATADA o monitoramento e gerenciamento proativo da REDE BLOOMBERG implantada no BNDES, desde o backbone até a porta WAN dos roteadores instalados, 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, incluindo feriados, garantindo os níveis de serviço estabelecidos no subitem 4.4. 4.9.2.6. Identificar seus funcionários com crachás da empresa e informar os horários em que estes efetuarão serviços no BNDES, inclusive em relação aos da subcontratada;').
clause_of('c113_2021_norm_0013','contrato_ocs_113_2021').
et_legal_relation('c113_2021_norm_0013','duty_to_act','c113_2021_provider','perform_on_site_service','none','general').
et_action_target('c113_2021_norm_0013','perform_on_site_service','customer_facilities').
action_type('perform_on_site_service').
action_label('perform_on_site_service','perform on site service').
instance_of('c113_2021_lm_0013','duty_to_act').
instance_of('c113_2021_lm_0013','hsp_burden_or_lack').
legal_moment_source('c113_2021_lm_0013','c113_2021_norm_0013').
legal_moment_bearer('c113_2021_lm_0013','c113_2021_provider').
legal_moment_action('c113_2021_lm_0013','perform_on_site_service').
legal_moment_condition('c113_2021_lm_0013','none').
legal_moment_part_of_agreement('c113_2021_lm_0013','contrato_ocs_113_2021').
legal_relation_instance('c113_2021_norm_0013','duty_to_act','c113_2021_provider','perform_on_site_service').
document_unit_parent('c113_2021_norm_0014','c113_2021_et_00017').
et_provenance('c113_2021_norm_0014','et_ocs_113_2021',paragraphs([17])).
et_provenance_page('c113_2021_norm_0014','et_ocs_113_2021',pages([24])).
et_clause_scope('c113_2021_norm_0014','general').
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0014','ET 1.6','1.6. Será permitida a subcontratação do fornecimento do meio de transmissão entre o backbone de cada CONTRATADA e a respectiva unidade do BNDES (“last mile”) – Última Milha. No caso de opção pela subcontratação, as CONTRATADAS não poderão indicar a mesma empresa para prestar os serviços subcontratados. Desta forma, os serviços de subcontratação também deverão respeitar o disposto no item 1.3 deste TERMO DE REFERENCIA.').
clause_of('c113_2021_norm_0014','contrato_ocs_113_2021').
et_legal_relation('c113_2021_norm_0014','permission_to_act','c113_2021_provider','subcontract_last_mile_transmission','subject_to_diverse_provider_requirement','general').
et_action_target('c113_2021_norm_0014','subcontract_last_mile_transmission','contracted_last_mile_transmission').
action_type('subcontract_last_mile_transmission').
action_label('subcontract_last_mile_transmission','subcontract last mile transmission').
instance_of('c113_2021_lm_0014','permission_to_act').
instance_of('c113_2021_lm_0014','hsp_entitlement').
legal_moment_source('c113_2021_lm_0014','c113_2021_norm_0014').
legal_moment_bearer('c113_2021_lm_0014','c113_2021_provider').
legal_moment_action('c113_2021_lm_0014','subcontract_last_mile_transmission').
legal_moment_condition('c113_2021_lm_0014','subject_to_diverse_provider_requirement').
legal_moment_part_of_agreement('c113_2021_lm_0014','contrato_ocs_113_2021').
document_unit_parent('c113_2021_norm_0015','c113_2021_et_00252').
et_provenance('c113_2021_norm_0015','et_ocs_113_2021',paragraphs([252])).
et_provenance_page('c113_2021_norm_0015','et_ocs_113_2021',pages([46])).
et_clause_scope('c113_2021_norm_0015','general').
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0015','ET 14.1.2','14.1.2. É vedada a subcontratação dos demais serviços.').
clause_of('c113_2021_norm_0015','contrato_ocs_113_2021').
et_legal_relation('c113_2021_norm_0015','duty_to_omit','c113_2021_provider','subcontract_other_services','none','general').
et_action_target('c113_2021_norm_0015','subcontract_other_services','other_contracted_services').
action_type('subcontract_other_services').
action_label('subcontract_other_services','subcontract other services').
instance_of('c113_2021_lm_0015','duty_to_omit').
instance_of('c113_2021_lm_0015','hsp_burden_or_lack').
legal_moment_source('c113_2021_lm_0015','c113_2021_norm_0015').
legal_moment_bearer('c113_2021_lm_0015','c113_2021_provider').
legal_moment_action('c113_2021_lm_0015','subcontract_other_services').
legal_moment_condition('c113_2021_lm_0015','none').
legal_moment_part_of_agreement('c113_2021_lm_0015','contrato_ocs_113_2021').
legal_relation_instance('c113_2021_norm_0015','duty_to_omit','c113_2021_provider','subcontract_other_services').
document_unit_parent('c113_2021_norm_0016','c113_2021_et_00259').
et_provenance('c113_2021_norm_0016','et_ocs_113_2021',paragraphs([259])).
et_provenance_page('c113_2021_norm_0016','et_ocs_113_2021',pages([47])).
et_clause_scope('c113_2021_norm_0016','general').
contract_clause('contrato_ocs_113_2021','c113_2021_norm_0016','ET 14.3.3','14.3.3. A CONTRATADA deverá propor e justificar previamente ao BNDES a devida autorização para a subcontratação a ser realizada, bem como para qualquer substituição de subcontratada(s), no curso da vigência do contrato.').
clause_of('c113_2021_norm_0016','contrato_ocs_113_2021').
et_legal_relation('c113_2021_norm_0016','duty_to_act','c113_2021_provider','request_prior_customer_authorization_for_subcontracting','if_subcontracting_intended','general').
et_action_target('c113_2021_norm_0016','request_prior_customer_authorization_for_subcontracting','contracted_last_mile_transmission').
action_type('request_prior_customer_authorization_for_subcontracting').
action_label('request_prior_customer_authorization_for_subcontracting','request prior customer authorization for subcontracting').
instance_of('c113_2021_lm_0016','duty_to_act').
instance_of('c113_2021_lm_0016','hsp_burden_or_lack').
legal_moment_source('c113_2021_lm_0016','c113_2021_norm_0016').
legal_moment_bearer('c113_2021_lm_0016','c113_2021_provider').
legal_moment_action('c113_2021_lm_0016','request_prior_customer_authorization_for_subcontracting').
legal_moment_condition('c113_2021_lm_0016','if_subcontracting_intended').
legal_moment_part_of_agreement('c113_2021_lm_0016','contrato_ocs_113_2021').
contract_risk_allocation('contrato_ocs_113_2021','risk_113_2021_001','Risco Atinente ao Tempo da Execução','Atraso na celebração do objeto contratual (serviço de acesso à Internet) por culpa da Contratada.','Indisponibilidade do serviço aos usuários finais do BNDES.','Fornecimento de todas as informações necessárias à contratação de forma tempestiva.','Contratada').
contract_risk_allocation_source('risk_113_2021_001','doc_ocs_113_2021',59,304).
contract_risk_allocation('contrato_ocs_113_2021','risk_113_2021_002','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual (serviço de acesso à Internet) por culpa do BNDES.','Indisponibilidade do serviço aos usuários finais do BNDES.','Priorização das ações necessárias à contratação.','BNDES').
contract_risk_allocation_source('risk_113_2021_002','doc_ocs_113_2021',59,305).
contract_risk_allocation('contrato_ocs_113_2021','risk_113_2021_003','Risco Atinente ao Tempo da Execução','Atraso na implantação do objeto contratado (serviço de acesso à Internet) por culpa da Contratada.','Indisponibilidade do serviço aos usuários finais do BNDES.','Elaboração do Plano de Implantação pela Contratada com entrega em até 10 dias corridos após assinatura do contrato (com tempo hábil para verificar possíveis falhas)','Contratada').
contract_risk_allocation_source('risk_113_2021_003','doc_ocs_113_2021',59,306).
contract_risk_allocation('contrato_ocs_113_2021','risk_113_2021_004','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_113_2021_004','doc_ocs_113_2021',59,307).
contract_risk_allocation('contrato_ocs_113_2021','risk_113_2021_005','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão-de- obra','Aumento do custo do produto e/ou do serviço.','Por opção da Contratada, há cláusula de reajuste de preços prevista nas Especificações Técnicas de acordo com os índices de inflação.','Contratada').
contract_risk_allocation_source('risk_113_2021_005','doc_ocs_113_2021',59,308).
contract_risk_allocation('contrato_ocs_113_2021','risk_113_2021_006','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada.').
contract_risk_allocation_source('risk_113_2021_006','doc_ocs_113_2021',60,301).
