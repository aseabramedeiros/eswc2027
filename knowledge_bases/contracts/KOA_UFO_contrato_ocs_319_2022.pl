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
onboarding_source('doc_ocs_319_2022','Contrato_OCS_319_2022.pdf','923ecd513c7711312ebfe469196b0ae196cd027defec1ce369a7ff106bb7cb1f',53).
fkm_document_for_contract('doc_ocs_319_2022','contrato_ocs_319_2022').
source_page('doc_ocs_319_2022',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 319/2022 CONTRATO SAP Nº 4400005274 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E CELERIT SERVIÇOS DE INFORMÁTICA LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e CELERIT SERVIÇOS DE INFORMÁTICA LTDA, com sede em Niterói, Rio de Janeiro, na Rua Visconde de Sepetiba, 935, salas 1301 e 1302, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 02.298.314/0001-48, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 037/2022 - BNDES, autorizado em 31/10/2022, por intermédio da IP ATI/DESET nº 30/2022, de 24/10/2022, conforme previsão orçamentária sob rubrica n° 3101700010, centro de custo nº BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviços de suporte técnico para solução de armazenamento centralizado de dados em NAS, conforme especificações constantes das Especificações Técnicas (Anexo I) do Edital do Pregão Eletrônico nº 037/2022 - BNDES e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar de 19/01/2023 ou da data de sua assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por mais 12 (doze) meses. 1 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes das Especificações Técnicas (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Especificações Técnicas) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Especificações Técnicas) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Especificações Técnicas) deste Contrato. 2 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 115.999,68 (cento e quinze mil, novecentos e noventa e nove reais e sessenta e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Especificações Técnicas) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. 3 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; 4 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; 5 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 18/11/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI acumulado, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: 6 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- 7 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; 8 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade 9 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. 10 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. 11 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: I.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. 12 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, 13 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, substituto do Gestor do Contrato, para atuar em sua eventual ausência; 14 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de 15 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Especificações Técnicas); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. 16 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Especificações Técnicas). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas nas Especificações Técnicas (Anexo I deste Contrato). 17 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. Após o primeiro ano, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato III. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; IV. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; V. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; VI. quando for decretada a falência do CONTRATADO; VII. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VIII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; 18 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IX. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; X. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; XI. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XII em razão da dissolução do CONTRATADO; e XIII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Especificações Técnicas Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA PRIMEIRA– FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. 19 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina. As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento. E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ CELERIT SERVIÇOS DE INFORMÁTICA LTDA Testemunhas: _______________________________ _______________________________ 20 Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
source_page('doc_ocs_319_2022',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS 21').
source_page('doc_ocs_319_2022',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1. Contratação dos serviços de suporte técnico para os subsistemas de armazenamento em NAS, da marca “Dell/EMC”, pelo período de até 24 (vinte e quatro) meses. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: TIVIT RIO - Estrada dos Bandeirantes, 10.916, Vargem Pequena – Jacarepaguá CEP: 22783-111 – Rio de Janeiro - RJ 2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA. 2.3. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES. 3. COMPONENTES DA SOLUÇÃO DE SUBSISTEMAS DE ARMAZENAMENTO 3.1. Descrição dos componentes que deverão estar contemplados pelo serviço de suporte objeto desta Especificação Técnica: 3.1.1. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162201236 com capacidade líquida de 210 TB localizado no datacenter principal do BNDES; 3.1.2. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162101872 Elaborado por: Revisado por: 22 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 com capacidade líquida de 210 TB localizado no datacenter alternativo do BNDES; 3.1.3. Cada um dos subsistemas de armazenamento em NAS listados anteriormente possui as seguintes características principais: • 1 rack • 2 controladoras NAS (datamover) • 2 controladoras de armazenamento em bloco (SPA e SPB) • 2 unidades de gerenciamento (control station) • 124 discos SAS de 1 TB • 38 discos NL-SAS de 3,6 TB 4. CONDIÇÕES GERAIS 4.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados. 4.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso. 4.2.1. Na eventualidade da inexistência no mercado de peças iguais as dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá efetuar a troca por uma peça similar disponível no mercado, garantindo a capacidade e desempenho verificados com as peças originais. 4.3. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos. 5. VISTORIA: 5.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados. 5.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e Elaborado por: Revisado por: 23 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 integral execução contratual nos termos previstos nas Especificações Técnicas. 5.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme previsto no Edital do Pregão, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES. 5.4. Todas as vistorias deverão ocorrer em até 1 (um) dia útil antes da data da sessão pública. 5.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES. 5.6. A vistoria deverá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como: 5.6.1. As condições gerais dos equipamentos. 5.6.2. Informações dos equipamentos. 5.6.3. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES 5.7. Na vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes; 5.8. Por se tratarem que equipamentos que estão em produção, por questões práticas, só poderão ser aferidas informações constantes em logs e na ferramenta de administração da solução. 5.9. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado. Elaborado por: Revisado por: 24 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 5.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado. 6. REQUISITOS DA PROPOSTA 6.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos. 6.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados: 6.2.1. Descrição do OBJETO. 6.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. 6.2.3. Identificação do responsável, com seu CPF e e-mail. 6.2.4. Data e assinatura do responsável. 6.2.5. Prazo de validade da proposta. 6.2.6. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital. 6.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. 6.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. 6.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 6.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). Elaborado por: Revisado por: 25 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 6.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. 6.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel. 6.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES. 6.10. Serão exigidos, para aceitação da proposta, os seguintes requisitos: 6.10.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; 6.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Anexo V do Edital. 6.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas. 7. REQUISITOS PARA HABILITAÇÃO 7.1. Deverá ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa de maneira satisfatória objeto da mesma natureza ou similar ao da presente licitação. 7.1.1. Consideram-se objetos da mesma natureza ou similares ao da presente licitação a prestação de serviço de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 dispositivo de armazenamento de dados tipo NAS (Network Attached Storage) ou SAN (Storage Area Network) do fabricante DELL/EMC. 7.2. O atestado deverá conter as seguintes informações mínimas: 7.2.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante; 7.2.2. Identificação (Nome, cargo/função) e forma de contato (telefone ou e-mail) do representante da sociedade atestante que vier a assinar o atestado, a fim de que o BNDES possa com ele manter contato; 7.2.3. O período de execução do serviço; 7.2.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; Elaborado por: Revisado por: 26 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 7.2.5. Data da emissão do atestado; e 7.2.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s). 7.3. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação. 8. SERVIÇO DE SUPORTE TÉCNICO E ATUALIZAÇÃO 8.1. O serviço de suporte técnico deverá iniciar-se a partir de 19/01/2023, ou da data de assinatura do Contrato, o que ocorrer por último. 8.2. O serviço de suporte técnico abrangerá todos os hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 9. 8.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto. 8.2.2. Não é obrigatória a contratação do suporte do fabricante do equipamento. 8.3. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados. 8.4. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação. 8.5. A contratada arcará com todas as despesas com seus técnicos. 8.6. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução: 8.6.1. Manutenção preventiva e corretiva dos componentes da solução; 8.6.2. Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos Elaborado por: Revisado por: 27 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 componentes da solução, reconfiguração da solução e otimização de configurações, etc.; 8.6.3. Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, desde que disponibilizados publicamente pelo fabricante para a solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução que foram disponibilizados publicamente pelo fabricante, nas instalações do BNDES. 8.6.4. Resolução de dúvidas e fornecimento de esclarecimentos relativos à Utilização e configuração das funcionalidades dos componentes da solução; 8.6.5. Resolução de problemas relativos ao desempenho dos componentes da solução. 8.7. Mediante solicitação do BNDES, ao final do contrato, deverá ser realizado o apagamento de todos os dados do subsistema de armazenamento em NAS de forma segura com objetivo de impossibilitar posteriormente a recuperação dos dados e permitir a desativação do subsistema de armazenamento. Ao final do processo deve ser gerado um relatório detalhando o método utilizado para o apagamento dos dados e o escopo dos dados removidos. 8.7.1. Sempre que um disco do subsistema de armazenamento for trocado, também deverá ser realizado o apagamento de todos os dados do disco removido da mesma forma, incluindo no final a geração do relatório para o apagamento realizado. 8.8. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos subsistemas de armazenamento em NAS, parcialmente ou em sua totalidade, para outra localidade no Rio de Janeiro, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução. 8.8.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação. 8.8.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade. 8.8.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação. Elaborado por: Revisado por: 28 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 8.9. Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução. 8.10. Caso seja necessária a troca de algum equipamento ou peça defeituosa, deverá ser entregue ao BNDES, em caráter definitivo, equipamento ou peça nova com características iguais ou superiores; 8.11. O equipamento ou peça que vier a substituir um equipamento ou peça do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento ou peça que foi substituído; 8.12. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES. 8.12.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA. 8.13. A Contratada será responsável pelos serviços de transporte e remessa necessários, seja na remoção de equipamentos ou peças defeituosas ou no envio de equipamentos ou peças novas para substituição; 8.14. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo: 8.14.1. Número do chamado; 8.14.2. Data e hora do chamado; 8.14.3. Data e hora do início e do término do atendimento; 8.14.4. Identificação do defeito; 8.14.5. Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou; 8.14.6. Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento. 8.15. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo Elaborado por: Revisado por: 29 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico. 8.16. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES. 8.17. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 9. 8.18. O serviço de suporte técnico também será utilizado de forma automatizada nos equipamentos que possuírem recurso de call home, conforme detalhado nos itens a seguir. 8.19. Deverá ser configurada em conjunto com o BNDES a funcionalidade de acionamento automático do suporte técnico (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos subsistemas de armazenamento. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada. 8.20. Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resposta que garanta os níveis de serviço detalhados no item 9. 9. NÍVEIS DE SERVIÇO (NS) 9.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento. 9.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas para o serviço de suporte técnico. 9.3. Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de resolução do chamado. 9.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Elaborado por: Revisado por: 30 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Severidade Descrição Tempo de resolução Falha crítica (ou risco iminente) que comprometa subsistema de armazenamento de dados em NAS incorrendo em: • Indisponibilidade (total ou parcial) do serviço. Disponibilidade: 24x7 • Desempenho excepcionalmente abaixo Início de atendimento: 2 1. Crítica do usual que impossibilite horas (Presencial). o uso razoável do equipamento. Resolução: 8 horas • Indisponibilidade da corridas a partir do início replicação externa. do atendimento. • Falha que ocasione perda de dados e seja necessária a recuperação via cópia de segurança. Falha grave (ou risco iminente) que comprometa o subsistema de armazenamento de dados em NAS incorrendo em: • Falha de componente Disponibilidade: 24x7 redundante crítico (exceto disco) resultando na Início de atendimento: 6 formação de ponto único 2.Alta horas (Presencial). de falha. • Desempenho abaixo do Resolução: 24 horas esperado. corridas a partir do início • Utilização de disco do atendimento. sobressalente (spare) sem que haja outros sobressalentes disponíveis. Problemas com solução de contorno disponível e que não impactam o uso ou o desempenho do equipamento, como: Disponibilidade: 9x5 • Falha em canal de (horário comercial) comunicação redundante que não impacte o Início de atendimento 3.Média funcionamento. remoto: 1 dia útil. • Falha de unidade de disco redundante. Resolução: 5 dias úteis a • Utilização de disco partir do dia seguinte ao sobressalente (spare) atendimento. sendo que há outros sobressalentes disponíveis. Disponibilidade: 9x5 Outras falhas com impacto mínimo (horário comercial) ao equipamento, incluindo serviços 4. Baixa de configuração. Resolução de Início de atendimento dúvidas e informações adicionais. remoto: 1 dia útil. Elaborado por: Revisado por: 31 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Resolução: 7 dias úteis a partir do dia seguinte ao atendimento 9.5. A tabela acima prevê os prazos limites para o início do atendimento e para a resolução de problemas. Caso o tratamento do incidente só seja possível presencialmente, tais como troca de peças, o tempo total de atendimento será sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web. 9.6. Os tempos de resolução correspondem ao tempo decorrido entre o início do atendimento e o fechamento do chamado para a resolução do problema, entendida como a correção do sintoma, através da implementação de solução de contorno ou definitiva que possibilite o retorno da operação do equipamento. 9.7. Considera-se horário comercial aquele compreendido nos dias úteis entre 8h30 e 17h30, no horário de Brasília. 9.8. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 9.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo para resolução do chamado correspondente à faixa de prioridade determinada. 9.8.1. A contagem do tempo de resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 9.8.2. A extensão do tempo de resolução do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 9.8.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. 9.9. Na hipótese do não atendimento dos prazos estabelecidos no subitem 9.5 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 9.8, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Elaborado por: Revisado por: 32 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 3% (três por cento) do pagamento referente CRÍTICA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 2% (dois por cento) do pagamento referente ALTA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 3% (dez por cento) do pagamento referente MÉDIA ao valor mensal do serviço por dia útil de atraso ou fração proporcional. Redução de 2% (cinco por cento) do pagamento referente BAIXA ao valor mensal do serviço por dia útil de atraso ou fração proporcional. 9.10. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 12.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: 9.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; 9.10.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado. 9.11. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 10. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO 10.1. Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 10 (dez) dias corridos: 10.1.1. Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA;e Elaborado por: Revisado por: 33 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 10.1.2. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES. 10.2. Entregues os itens listados acima, a comissão de recebimento do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários. 10.3. Verificado, pela comissão de recebimento do BNDES, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte. 11. PAGAMENTOS 11.1. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado: 11.1.1. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 9.9 e 9.10, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado; 11.1.1.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço. 11.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 11.1.3. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO. 12. PENALIDADES 12.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações Elaborado por: Revisado por: 34 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades: 12.1.1. Advertência; 12.1.2. Multa de até 20% (vinte por cento) do valor da parcela descumprida do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 9.9 das Especificações Técnicas; 12.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 12.1.2 destas Especificações Técnicas. 12.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração. 12.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 12.3. O somatório de todas as penalidades aplicadas em razão do item 12.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual. 12.4. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa. 12.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. 13. PRAZO DE VIGÊNCIA DO CONTRATO 13.1. A vigência do Contrato será de até 24 (vinte e quatro) meses, contados a partir de 19/01/2023 ou da data de assinatura do contrato, o que ocorrer por último, com possibilidade de prorrogação por mais 12 (doze) meses. 13.2. Após o primeiro ano, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato. Elaborado por: Revisado por: 35 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 14. REAJUSTE 14.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 15.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4). 15.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4). 15.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4). 15.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 15.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 15.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais; 15.7. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais; Elaborado por: Revisado por: 36 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 15.8. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior; 15.9. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; 15.10. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; 15.11. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4); 15.12. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto. 15.13. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. 16. VALOR ESTIMADO DA LICITAÇÃO 16.1. O valor global estimado para o objeto em tela é de R$ 292.598,40 (duzentos e noventa e dois mil, quinhentos e noventa e oito reais e quarenta centavos), conforme detalhado na tabela a seguir: Subsistemas de armazenamento em NAS da marca “Dell/EMC” - modelo VNX5600 números de série CKM00162201236 e CKM00162101872 Quantidade 2 Valor unitário mensal (A2) R$ 6.095,80 Quantidade de meses (A3) 24 Subtotal (Sub1) Sub1=(A1*A2*A3) R$ 292.598,40 Valor Global da Proposta (A) = Sub1 R$ 292.598,40 16.2. O valor unitário estimado detalhado acima será o máximo admitido no certame. Elaborado por: Revisado por: 37 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
source_page('doc_ocs_319_2022',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II – PROPOSTA 38').
source_page('doc_ocs_319_2022',39,'Ao Banco Nacional de Desenvolvimento Econômico e Social - BNDES Av. República do Chile nº 100 – Rio de Janeiro/RJ Pregão Eletrônico nº 037/2022 - BNDES (UASG: 201014) PROPOSTA COMERCIAL CELERIT SERVIÇOS DE INFORMÁTICA LTDA - EPP CNPJ: 02.298.314/0001-48 ENDEREÇO: Rua Visconde de Sepetiba, 935 - Salas 1301 e 1302 Niterói-RJ CEP: 24020-206 TELEFONE: (21) 2613.6484 E-MAIL: ana.lucia@celerit.com.br www.celerit.com.br I.E: 78.749.687 I.M: 146867-7 REPRESENTANTE LEGAL: Carlos Roberto Visser Brasileiro, Casado, Sócio/Diretor Comercial RG: 5966744-4 DETRAN-RJ CPF: 776.575.277-49 Estabelecimento vinculado à execução contratual: CELERIT SERVIÇOS DE INFORMÁTICA LTDA - EPP CNPJ: 02.298.314/0001-48 ENDEREÇO: Rua Visconde de Sepetiba, 935 - Salas 1301 e 1302 Niterói-RJ CEP: 24020-206 ___________________________________________________________________________________________ Descrição do Objeto Ofertado: Contratação de serviços de Suporte Técnico para os subsistemas de armazenamento em NAS, da marca “DELL/EMC”, pelo período de até 24 (vinte e quatro) meses. Celerit Serviços de Informática Ltda Rua Pequetita, 215 7º andar, Vila Olímpia, São Paulo - Visconde de Sepetiba 935, SL1301-1302, Centro Niterói, Rio de Janeiro').
source_page('doc_ocs_319_2022',40,'Planilha de Preços Item Descrição Quantidade Preço Unitário Preço Mensal Mensal Total serviços de Suporte Técnico para solução 1 de armazenamento 2 2.416,66 4.833,32 centralizado de dados em NAS Custo Total Mensal de Suporte (R$) 4.833,32 Custo Total de Suporte por 24 meses (R$) 115.999,68 O Licitante CELERIT SERVIÇOS DE INFORMÁTICA LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como as condições de execução do objeto, propondo sua execução pelo valor global de R$ 115.999.68 (Cento e quinze mil, novecentos e noventa e nove reais e sessenta e oito centavos), observados os valores unitários cobrados na planilha acima. Declaramos que nos preços propostos estão incluídos todos os custos e despesas, inclusive taxas, impostos, contribuições, encargos sociais e trabalhistas, transportes, viagens, seguros, insumos e quaisquer tributos inerentes ao objeto relativo a este procedimento licitatório. Esta proposta tem validade de 60 (sessenta) dias, a contar da data de abertura da sessão pública. Niterói, 18 de novembro de 2022. __________________________ Carlos Roberto Visser Sócio/Dir. Comercial RG: 5966744-4 DETRAN-RJ Celerit Serviços de Informática Ltda. Celerit Serviços de Informática Ltda Rua Pequetita, 215 7º andar, Vila Olímpia, São Paulo - Visconde de Sepetiba 935, SL1301-1302, Centro Niterói, Rio de Janeiro').
source_page('doc_ocs_319_2022',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCO 41').
source_page('doc_ocs_319_2022',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Descrição Consequência Medidas Alocaçãodo Risco Mitigadoras Risco Risco Atinente Atraso na execução do objeto contratual Período sem cobertura Diligência da Contratada Ao Tempo da por culpa da Contratada. dos serviços de suporte Contratada na Execução e aplicação de execução penalidades. contratual. Fatos retardadores ou impeditivos da Período sem cobertura Planejamento Contratada execução do Contrato próprios do risco dos serviços de empresarial. ordinário da atividade empresarial ou da suporte. execução. Atraso na execução do objeto contratual Período sem cobertura Cumprimento BNDES por culpa do BNDES dos serviços de pelo BNDES suporte. das atividades necessárias a regular execução contratual. Fatos retardadores ou impeditivos da Aumento do custo do Revisão de BNDES execução do Contrato que não estejam produto e/ou do preço. na sua álea ordinária, tais como fatos do serviço. príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Risco da Alteração de enquadramento tributário, Aumento ou diminuição Planejamento Contratada Atividade em razão do resultado ou de mudança do lucro da Contratada. tributário. Empresarial da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da taxa de câmbio Aumento do custo do Instrumentos Contratada produto e/ou do financeiros serviço. de proteção cambial (hedge). Elevação dos custos operacionais para Aumento do custo do Reajuste anual BNDES o desenvolvimento da atividade produto e/ou do de preço. empresarial em geral e para a execução serviço. do objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais Planejamento Contratado definidos na linha anterior, quando empresarial. superior ao índice de reajuste previsto Aumento do custo do na Cláusula de Equilíbrio Econômico- produto e/ou do Financeiro do Contrato. serviço. 42 Elaborado por: Revisado por: Antony Seabra de Medeiros Carlos Roberto Marques Junior Coordenador de Serviço ATI/DEGAT/GPLAT Gerente Substituto ATI/DEGAT/GPLAT Matr. 09898-1 Matr. 011812-5').
source_page('doc_ocs_319_2022',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Riscos Responsabilização do BNDES por Geração de custos Ressarcimento, Contratada Trabalhista e verbas trabalhistas e previdenciárias dos trabalhistas e/ou pela Previdenciário profissionais da Contratada alocados na previdenciários para o Contratada, ou execução do objeto contratual. BNDES, além de retenção de eventuais honorários pagamento e advocatícios, multas e compensação verbas sucumbenciais. com valores a esta devidos, da quantia despendida pelo BNDES. Risco Responsabilização do BNDES por Débito ou Ressarcimento, Contratada Tributário recolhimento indevido em valor menor crédito tributário pela e Fiscal (não ou maior que o necessário, ou ainda de ou fiscal (não Contratada, tributário). ausência de recolhimento, quando tributário). ou retenção de devido, sem que haja culpa do BNDES. pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES. 43 Elaborado por: Revisado por: Antony Seabra de Medeiros Carlos Roberto Marques Junior Coordenador de Serviço ATI/DEGAT/GPLAT Gerente Substituto ATI/DEGAT/GPLAT Matr. 09898-1 Matr. 011812-5').
source_page('doc_ocs_319_2022',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL 44').
source_page('doc_ocs_319_2022',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TERMO DE CONFIDENCIALIDADE PARA CONTRATOS ADMINISTRATIVOS CELERIT SERVIÇOS DE INFORMÁTICA LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 319/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 45').
source_page('doc_ocs_319_2022',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 319/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 319/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 319/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu 46').
source_page('doc_ocs_319_2022',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 319/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada 47').
source_page('doc_ocs_319_2022',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 319/2022. DE ACORDO, _______________________________________ RESPONSÁVEL 48').
source_page('doc_ocs_319_2022',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS 49').
source_page('doc_ocs_319_2022',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS TERMO DE CONFIDENCIALIDADE PARA CONTRATOS ADMINISTRATIVOS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 319/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 50').
source_page('doc_ocs_319_2022',51,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 319/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 319/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 319/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou 51').
source_page('doc_ocs_319_2022',52,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação.CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 319/2022, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 52').
source_page('doc_ocs_319_2022',53,'Lista de Assinaturas Sistema SMD / Trâmite: 88486').
instance_of('contrato_ocs_319_2022','legal_service_agreement').
instance_of('c319_2022_provider','agent').
instance_of('c319_2022_customer','agent').
contract('contrato_ocs_319_2022').
plays_role('c319_2022_provider','hired_service_provider_role','contrato_ocs_319_2022').
plays_role('c319_2022_customer','service_customer_role','contrato_ocs_319_2022').
contract_metadata('contrato_ocs_319_2022','numero_ocs','319/2022').
contract_metadata_source('contrato_ocs_319_2022','numero_ocs','doc_ocs_319_2022',1).
contract_metadata('contrato_ocs_319_2022','numero_sap','4400005274').
contract_metadata_source('contrato_ocs_319_2022','numero_sap','doc_ocs_319_2022',1).
contract_metadata('contrato_ocs_319_2022','contratado','CELERIT SERVIÇOS DE INFORMÁTICA LTDA.').
contract_metadata_source('contrato_ocs_319_2022','contratado','doc_ocs_319_2022',1).
contract_metadata('contrato_ocs_319_2022','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_319_2022','contratante','doc_ocs_319_2022',1).
et_document('et_ocs_319_2022','Contrato_OCS_319_2022.pdf','923ecd513c7711312ebfe469196b0ae196cd027defec1ce369a7ff106bb7cb1f').
et_document_for_contract('et_ocs_319_2022','contrato_ocs_319_2022').
et_document_pdf_pages('et_ocs_319_2022',[21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37]).
contract_source_unit('doc_ocs_319_2022',1,'preamble','CONTRATO OCS Nº 319/2022 CONTRATO SAP Nº 4400005274').
contract_source_location('doc_ocs_319_2022',1,[1]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0001','preamble','CONTRATO OCS Nº 319/2022 CONTRATO SAP Nº 4400005274').
clause_of('c319_2022_main_0001','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0001','doc_ocs_319_2022',paragraphs([1])).
contract_provenance_page('c319_2022_main_0001','doc_ocs_319_2022',pages([1])).
contract_source_unit('doc_ocs_319_2022',2,'preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E CELERIT SERVIÇOS DE INFORMÁTICA LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_319_2022',2,[1]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0002','preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E CELERIT SERVIÇOS DE INFORMÁTICA LTDA, NA FORMA ABAIXO:').
clause_of('c319_2022_main_0002','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0002','doc_ocs_319_2022',paragraphs([2])).
contract_provenance_page('c319_2022_main_0002','doc_ocs_319_2022',pages([1])).
contract_source_unit('doc_ocs_319_2022',3,'preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e CELERIT SERVIÇOS DE INFORMÁTICA LTDA, com sede em Niterói, Rio de Janeiro, na Rua Visconde de Sepetiba, 935, salas 1301 e 1302, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 02.298.314/0001-48, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 037/2022 - BNDES, autorizado em 31/10/2022, por intermédio da IP ATI/DESET nº 30/2022, de 24/10/2022, conforme previsão orçamentária sob rubrica n° 3101700010, centro de custo nº BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_319_2022',3,[1]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0003','preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e CELERIT SERVIÇOS DE INFORMÁTICA LTDA, com sede em Niterói, Rio de Janeiro, na Rua Visconde de Sepetiba, 935, salas 1301 e 1302, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 02.298.314/0001-48, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 037/2022 - BNDES, autorizado em 31/10/2022, por intermédio da IP ATI/DESET nº 30/2022, de 24/10/2022, conforme previsão orçamentária sob rubrica n° 3101700010, centro de custo nº BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c319_2022_main_0003','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0003','doc_ocs_319_2022',paragraphs([3])).
contract_provenance_page('c319_2022_main_0003','doc_ocs_319_2022',pages([1])).
contract_source_unit('doc_ocs_319_2022',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de suporte técnico para solução de armazenamento centralizado de dados em NAS, conforme especificações constantes das Especificações Técnicas (Anexo I) do Edital do Pregão Eletrônico nº 037/2022 - BNDES e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_319_2022',4,[1]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de suporte técnico para solução de armazenamento centralizado de dados em NAS, conforme especificações constantes das Especificações Técnicas (Anexo I) do Edital do Pregão Eletrônico nº 037/2022 - BNDES e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c319_2022_main_0004','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0004','doc_ocs_319_2022',paragraphs([4])).
contract_provenance_page('c319_2022_main_0004','doc_ocs_319_2022',pages([1])).
contract_source_unit('doc_ocs_319_2022',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar de 19/01/2023 ou da data de sua assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por mais 12 (doze) meses.').
contract_source_location('doc_ocs_319_2022',5,[1]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar de 19/01/2023 ou da data de sua assinatura, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, por mais 12 (doze) meses.').
clause_of('c319_2022_main_0005','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0005','doc_ocs_319_2022',paragraphs([5])).
contract_provenance_page('c319_2022_main_0005','doc_ocs_319_2022',pages([1])).
contract_source_unit('doc_ocs_319_2022',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',6,[1]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0006','CLÁUSULA SEGUNDA – VIGÊNCIA','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0006','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0006','doc_ocs_319_2022',paragraphs([6])).
contract_provenance_page('c319_2022_main_0006','doc_ocs_319_2022',pages([1])).
contract_source_unit('doc_ocs_319_2022',7,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Primeiro','O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_319_2022',7,[2]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0007','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Primeiro','O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c319_2022_main_0007','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0007','doc_ocs_319_2022',paragraphs([7])).
contract_provenance_page('c319_2022_main_0007','doc_ocs_319_2022',pages([2])).
contract_source_unit('doc_ocs_319_2022',8,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Segundo','Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_319_2022',8,[2]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0008','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Segundo','Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c319_2022_main_0008','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0008','doc_ocs_319_2022',paragraphs([8])).
contract_provenance_page('c319_2022_main_0008','doc_ocs_319_2022',pages([2])).
contract_source_unit('doc_ocs_319_2022',9,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Terceiro','A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_319_2022',9,[2]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0009','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Terceiro','A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
clause_of('c319_2022_main_0009','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0009','doc_ocs_319_2022',paragraphs([9])).
contract_provenance_page('c319_2022_main_0009','doc_ocs_319_2022',pages([2])).
contract_source_unit('doc_ocs_319_2022',10,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Quarto','Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_319_2022',10,[2]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0010','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Quarto','Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c319_2022_main_0010','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0010','doc_ocs_319_2022',paragraphs([10])).
contract_provenance_page('c319_2022_main_0010','doc_ocs_319_2022',pages([2])).
contract_source_unit('doc_ocs_319_2022',11,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes das Especificações Técnicas (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_319_2022',11,[2]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0011','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes das Especificações Técnicas (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c319_2022_main_0011','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0011','doc_ocs_319_2022',paragraphs([11])).
contract_provenance_page('c319_2022_main_0011','doc_ocs_319_2022',pages([2])).
contract_source_unit('doc_ocs_319_2022',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Especificações Técnicas) deste Contrato.').
contract_source_location('doc_ocs_319_2022',12,[2]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Especificações Técnicas) deste Contrato.').
clause_of('c319_2022_main_0012','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0012','doc_ocs_319_2022',paragraphs([12])).
contract_provenance_page('c319_2022_main_0012','doc_ocs_319_2022',pages([2])).
contract_source_unit('doc_ocs_319_2022',13,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Especificações Técnicas) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_319_2022',13,[2]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0013','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Especificações Técnicas) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c319_2022_main_0013','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0013','doc_ocs_319_2022',paragraphs([13])).
contract_provenance_page('c319_2022_main_0013','doc_ocs_319_2022',pages([2])).
contract_source_unit('doc_ocs_319_2022',14,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Especificações Técnicas) deste Contrato.').
contract_source_location('doc_ocs_319_2022',14,[2]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0014','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Especificações Técnicas) deste Contrato.').
clause_of('c319_2022_main_0014','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0014','doc_ocs_319_2022',paragraphs([14])).
contract_provenance_page('c319_2022_main_0014','doc_ocs_319_2022',pages([2])).
contract_source_unit('doc_ocs_319_2022',15,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',15,[2]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0015','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0015','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0015','doc_ocs_319_2022',paragraphs([15])).
contract_provenance_page('c319_2022_main_0015','doc_ocs_319_2022',pages([2])).
contract_source_unit('doc_ocs_319_2022',16,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 115.999,68 (cento e quinze mil, novecentos e noventa e nove reais e sessenta e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_319_2022',16,[3]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0016','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 115.999,68 (cento e quinze mil, novecentos e noventa e nove reais e sessenta e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c319_2022_main_0016','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0016','doc_ocs_319_2022',paragraphs([16])).
contract_provenance_page('c319_2022_main_0016','doc_ocs_319_2022',pages([3])).
contract_source_unit('doc_ocs_319_2022',17,'CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_319_2022',17,[3]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0017','CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c319_2022_main_0017','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0017','doc_ocs_319_2022',paragraphs([17])).
contract_provenance_page('c319_2022_main_0017','doc_ocs_319_2022',pages([3])).
contract_source_unit('doc_ocs_319_2022',18,'CLÁUSULA SEXTA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_319_2022',18,[3]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0018','CLÁUSULA SEXTA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c319_2022_main_0018','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0018','doc_ocs_319_2022',paragraphs([18])).
contract_provenance_page('c319_2022_main_0018','doc_ocs_319_2022',pages([3])).
contract_source_unit('doc_ocs_319_2022',19,'CLÁUSULA SEXTA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_319_2022',19,[3]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0019','CLÁUSULA SEXTA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c319_2022_main_0019','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0019','doc_ocs_319_2022',paragraphs([19])).
contract_provenance_page('c319_2022_main_0019','doc_ocs_319_2022',pages([3])).
contract_source_unit('doc_ocs_319_2022',20,'CLÁUSULA SEXTA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_319_2022',20,[3]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0020','CLÁUSULA SEXTA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c319_2022_main_0020','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0020','doc_ocs_319_2022',paragraphs([20])).
contract_provenance_page('c319_2022_main_0020','doc_ocs_319_2022',pages([3])).
contract_source_unit('doc_ocs_319_2022',21,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Especificações Técnicas) deste Instrumento.').
contract_source_location('doc_ocs_319_2022',21,[3]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0021','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Especificações Técnicas) deste Instrumento.').
clause_of('c319_2022_main_0021','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0021','doc_ocs_319_2022',paragraphs([21])).
contract_provenance_page('c319_2022_main_0021','doc_ocs_319_2022',pages([3])).
contract_source_unit('doc_ocs_319_2022',22,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_319_2022',22,[3]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0022','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c319_2022_main_0022','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0022','doc_ocs_319_2022',paragraphs([22])).
contract_provenance_page('c319_2022_main_0022','doc_ocs_319_2022',pages([3])).
contract_source_unit('doc_ocs_319_2022',23,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',23,[3]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0023','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0023','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0023','doc_ocs_319_2022',paragraphs([23])).
contract_provenance_page('c319_2022_main_0023','doc_ocs_319_2022',pages([3])).
contract_source_unit('doc_ocs_319_2022',24,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Segundo','A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_319_2022',24,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0024','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Segundo','A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c319_2022_main_0024','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0024','doc_ocs_319_2022',paragraphs([24])).
contract_provenance_page('c319_2022_main_0024','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',25,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_319_2022',25,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0025','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c319_2022_main_0025','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0025','doc_ocs_319_2022',paragraphs([25])).
contract_provenance_page('c319_2022_main_0025','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',26,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_319_2022',26,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0026','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c319_2022_main_0026','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0026','doc_ocs_319_2022',paragraphs([26])).
contract_provenance_page('c319_2022_main_0026','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',27,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_319_2022',27,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0027','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c319_2022_main_0027','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0027','doc_ocs_319_2022',paragraphs([27])).
contract_provenance_page('c319_2022_main_0027','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',28,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / I.','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_319_2022',28,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0028','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / I.','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c319_2022_main_0028','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0028','doc_ocs_319_2022',paragraphs([28])).
contract_provenance_page('c319_2022_main_0028','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',29,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / II.','II. número SAP do Contrato;').
contract_source_location('doc_ocs_319_2022',29,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0029','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / II.','II. número SAP do Contrato;').
clause_of('c319_2022_main_0029','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0029','doc_ocs_319_2022',paragraphs([29])).
contract_provenance_page('c319_2022_main_0029','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',30,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_319_2022',30,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0030','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c319_2022_main_0030','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0030','doc_ocs_319_2022',paragraphs([30])).
contract_provenance_page('c319_2022_main_0030','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',31,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_319_2022',31,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0031','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c319_2022_main_0031','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0031','doc_ocs_319_2022',paragraphs([31])).
contract_provenance_page('c319_2022_main_0031','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',32,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_319_2022',32,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0032','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c319_2022_main_0032','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0032','doc_ocs_319_2022',paragraphs([32])).
contract_provenance_page('c319_2022_main_0032','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',33,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VI.','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_319_2022',33,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0033','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VI.','VI. período de referência da execução do objeto;').
clause_of('c319_2022_main_0033','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0033','doc_ocs_319_2022',paragraphs([33])).
contract_provenance_page('c319_2022_main_0033','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',34,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_319_2022',34,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0034','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c319_2022_main_0034','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0034','doc_ocs_319_2022',paragraphs([34])).
contract_provenance_page('c319_2022_main_0034','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',35,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_319_2022',35,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0035','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c319_2022_main_0035','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0035','doc_ocs_319_2022',paragraphs([35])).
contract_provenance_page('c319_2022_main_0035','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',36,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_319_2022',36,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0036','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c319_2022_main_0036','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0036','doc_ocs_319_2022',paragraphs([36])).
contract_provenance_page('c319_2022_main_0036','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',37,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_319_2022',37,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0037','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c319_2022_main_0037','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0037','doc_ocs_319_2022',paragraphs([37])).
contract_provenance_page('c319_2022_main_0037','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',38,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_319_2022',38,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0038','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c319_2022_main_0038','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0038','doc_ocs_319_2022',paragraphs([38])).
contract_provenance_page('c319_2022_main_0038','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',39,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',39,[4]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0039','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0039','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0039','doc_ocs_319_2022',paragraphs([39])).
contract_provenance_page('c319_2022_main_0039','doc_ocs_319_2022',pages([4])).
contract_source_unit('doc_ocs_319_2022',40,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_319_2022',40,[5]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0040','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c319_2022_main_0040','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0040','doc_ocs_319_2022',paragraphs([40])).
contract_provenance_page('c319_2022_main_0040','doc_ocs_319_2022',pages([5])).
contract_source_unit('doc_ocs_319_2022',41,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_319_2022',41,[5]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0041','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c319_2022_main_0041','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0041','doc_ocs_319_2022',paragraphs([41])).
contract_provenance_page('c319_2022_main_0041','doc_ocs_319_2022',pages([5])).
contract_source_unit('doc_ocs_319_2022',42,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_319_2022',42,[5]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0042','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c319_2022_main_0042','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0042','doc_ocs_319_2022',paragraphs([42])).
contract_provenance_page('c319_2022_main_0042','doc_ocs_319_2022',pages([5])).
contract_source_unit('doc_ocs_319_2022',43,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_319_2022',43,[5]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0043','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c319_2022_main_0043','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0043','doc_ocs_319_2022',paragraphs([43])).
contract_provenance_page('c319_2022_main_0043','doc_ocs_319_2022',pages([5])).
contract_source_unit('doc_ocs_319_2022',44,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_319_2022',44,[5]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0044','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c319_2022_main_0044','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0044','doc_ocs_319_2022',paragraphs([44])).
contract_provenance_page('c319_2022_main_0044','doc_ocs_319_2022',pages([5])).
contract_source_unit('doc_ocs_319_2022',45,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Oitavo','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_319_2022',45,[5]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0045','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Oitavo','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c319_2022_main_0045','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0045','doc_ocs_319_2022',paragraphs([45])).
contract_provenance_page('c319_2022_main_0045','doc_ocs_319_2022',pages([5])).
contract_source_unit('doc_ocs_319_2022',46,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_319_2022',46,[5]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0046','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c319_2022_main_0046','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0046','doc_ocs_319_2022',paragraphs([46])).
contract_provenance_page('c319_2022_main_0046','doc_ocs_319_2022',pages([5])).
contract_source_unit('doc_ocs_319_2022',47,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_319_2022',47,[5]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0047','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c319_2022_main_0047','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0047','doc_ocs_319_2022',paragraphs([47])).
contract_provenance_page('c319_2022_main_0047','doc_ocs_319_2022',pages([5])).
contract_source_unit('doc_ocs_319_2022',48,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_319_2022',48,[5]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0048','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c319_2022_main_0048','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0048','doc_ocs_319_2022',paragraphs([48])).
contract_provenance_page('c319_2022_main_0048','doc_ocs_319_2022',pages([5])).
contract_source_unit('doc_ocs_319_2022',49,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_319_2022',49,[5]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0049','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c319_2022_main_0049','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0049','doc_ocs_319_2022',paragraphs([49])).
contract_provenance_page('c319_2022_main_0049','doc_ocs_319_2022',pages([5])).
contract_source_unit('doc_ocs_319_2022',50,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_319_2022',50,[5]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0050','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c319_2022_main_0050','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0050','doc_ocs_319_2022',paragraphs([50])).
contract_provenance_page('c319_2022_main_0050','doc_ocs_319_2022',pages([5])).
contract_source_unit('doc_ocs_319_2022',51,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',51,[5]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0051','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0051','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0051','doc_ocs_319_2022',paragraphs([51])).
contract_provenance_page('c319_2022_main_0051','doc_ocs_319_2022',pages([5])).
contract_source_unit('doc_ocs_319_2022',52,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_319_2022',52,[6]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0052','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c319_2022_main_0052','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0052','doc_ocs_319_2022',paragraphs([52])).
contract_provenance_page('c319_2022_main_0052','doc_ocs_319_2022',pages([6])).
contract_source_unit('doc_ocs_319_2022',53,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_319_2022',53,[6]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0053','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c319_2022_main_0053','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0053','doc_ocs_319_2022',paragraphs([53])).
contract_provenance_page('c319_2022_main_0053','doc_ocs_319_2022',pages([6])).
contract_source_unit('doc_ocs_319_2022',54,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_319_2022',54,[6]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0054','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c319_2022_main_0054','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0054','doc_ocs_319_2022',paragraphs([54])).
contract_provenance_page('c319_2022_main_0054','doc_ocs_319_2022',pages([6])).
contract_source_unit('doc_ocs_319_2022',55,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Terceiro','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_319_2022',55,[6]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0055','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Terceiro','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c319_2022_main_0055','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0055','doc_ocs_319_2022',paragraphs([55])).
contract_provenance_page('c319_2022_main_0055','doc_ocs_319_2022',pages([6])).
contract_source_unit('doc_ocs_319_2022',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_319_2022',56,[6]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c319_2022_main_0056','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0056','doc_ocs_319_2022',paragraphs([56])).
contract_provenance_page('c319_2022_main_0056','doc_ocs_319_2022',pages([6])).
contract_source_unit('doc_ocs_319_2022',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 18/11/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI acumulado, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_319_2022',57,[6]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 18/11/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI acumulado, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c319_2022_main_0057','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0057','doc_ocs_319_2022',paragraphs([57])).
contract_provenance_page('c319_2022_main_0057','doc_ocs_319_2022',pages([6])).
contract_source_unit('doc_ocs_319_2022',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',58,[6]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0058','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0058','doc_ocs_319_2022',paragraphs([58])).
contract_provenance_page('c319_2022_main_0058','doc_ocs_319_2022',pages([6])).
contract_source_unit('doc_ocs_319_2022',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_319_2022',59,[7]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c319_2022_main_0059','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0059','doc_ocs_319_2022',paragraphs([59])).
contract_provenance_page('c319_2022_main_0059','doc_ocs_319_2022',pages([7])).
contract_source_unit('doc_ocs_319_2022',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_319_2022',60,[7]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c319_2022_main_0060','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0060','doc_ocs_319_2022',paragraphs([60])).
contract_provenance_page('c319_2022_main_0060','doc_ocs_319_2022',pages([7])).
contract_source_unit('doc_ocs_319_2022',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_319_2022',61,[7]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c319_2022_main_0061','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0061','doc_ocs_319_2022',paragraphs([61])).
contract_provenance_page('c319_2022_main_0061','doc_ocs_319_2022',pages([7])).
contract_source_unit('doc_ocs_319_2022',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_319_2022',62,[7]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c319_2022_main_0062','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0062','doc_ocs_319_2022',paragraphs([62])).
contract_provenance_page('c319_2022_main_0062','doc_ocs_319_2022',pages([7])).
contract_source_unit('doc_ocs_319_2022',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_319_2022',63,[7]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c319_2022_main_0063','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0063','doc_ocs_319_2022',paragraphs([63])).
contract_provenance_page('c319_2022_main_0063','doc_ocs_319_2022',pages([7])).
contract_source_unit('doc_ocs_319_2022',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_319_2022',64,[7]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c319_2022_main_0064','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0064','doc_ocs_319_2022',paragraphs([64])).
contract_provenance_page('c319_2022_main_0064','doc_ocs_319_2022',pages([7])).
contract_source_unit('doc_ocs_319_2022',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / II.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_319_2022',65,[7]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / II.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c319_2022_main_0065','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0065','doc_ocs_319_2022',paragraphs([65])).
contract_provenance_page('c319_2022_main_0065','doc_ocs_319_2022',pages([7])).
contract_source_unit('doc_ocs_319_2022',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_319_2022',66,[7]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c319_2022_main_0066','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0066','doc_ocs_319_2022',paragraphs([66])).
contract_provenance_page('c319_2022_main_0066','doc_ocs_319_2022',pages([7])).
contract_source_unit('doc_ocs_319_2022',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_319_2022',67,[7]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c319_2022_main_0067','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0067','doc_ocs_319_2022',paragraphs([67])).
contract_provenance_page('c319_2022_main_0067','doc_ocs_319_2022',pages([7])).
contract_source_unit('doc_ocs_319_2022',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-').
contract_source_location('doc_ocs_319_2022',68,[7]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-').
clause_of('c319_2022_main_0068','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0068','doc_ocs_319_2022',paragraphs([68])).
contract_provenance_page('c319_2022_main_0068','doc_ocs_319_2022',pages([7])).
contract_source_unit('doc_ocs_319_2022',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_319_2022',69,[7,8]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c319_2022_main_0069','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0069','doc_ocs_319_2022',paragraphs([69])).
contract_provenance_page('c319_2022_main_0069','doc_ocs_319_2022',pages([7,8])).
contract_source_unit('doc_ocs_319_2022',70,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_319_2022',70,[8]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0070','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c319_2022_main_0070','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0070','doc_ocs_319_2022',paragraphs([70])).
contract_provenance_page('c319_2022_main_0070','doc_ocs_319_2022',pages([8])).
contract_source_unit('doc_ocs_319_2022',71,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_319_2022',71,[8]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0071','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c319_2022_main_0071','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0071','doc_ocs_319_2022',paragraphs([71])).
contract_provenance_page('c319_2022_main_0071','doc_ocs_319_2022',pages([8])).
contract_source_unit('doc_ocs_319_2022',72,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Sexto','Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_319_2022',72,[8]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0072','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Sexto','Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c319_2022_main_0072','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0072','doc_ocs_319_2022',paragraphs([72])).
contract_provenance_page('c319_2022_main_0072','doc_ocs_319_2022',pages([8])).
contract_source_unit('doc_ocs_319_2022',73,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_319_2022',73,[8]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0073','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c319_2022_main_0073','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0073','doc_ocs_319_2022',paragraphs([73])).
contract_provenance_page('c319_2022_main_0073','doc_ocs_319_2022',pages([8])).
contract_source_unit('doc_ocs_319_2022',74,'CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_319_2022',74,[8]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0074','CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c319_2022_main_0074','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0074','doc_ocs_319_2022',paragraphs([74])).
contract_provenance_page('c319_2022_main_0074','doc_ocs_319_2022',pages([8])).
contract_source_unit('doc_ocs_319_2022',75,'CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_319_2022',75,[8]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0075','CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c319_2022_main_0075','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0075','doc_ocs_319_2022',paragraphs([75])).
contract_provenance_page('c319_2022_main_0075','doc_ocs_319_2022',pages([8])).
contract_source_unit('doc_ocs_319_2022',76,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_319_2022',76,[8]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0076','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c319_2022_main_0076','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0076','doc_ocs_319_2022',paragraphs([76])).
contract_provenance_page('c319_2022_main_0076','doc_ocs_319_2022',pages([8])).
contract_source_unit('doc_ocs_319_2022',77,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_319_2022',77,[8]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0077','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c319_2022_main_0077','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0077','doc_ocs_319_2022',paragraphs([77])).
contract_provenance_page('c319_2022_main_0077','doc_ocs_319_2022',pages([8])).
contract_source_unit('doc_ocs_319_2022',78,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_319_2022',78,[8]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0078','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c319_2022_main_0078','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0078','doc_ocs_319_2022',paragraphs([78])).
contract_provenance_page('c319_2022_main_0078','doc_ocs_319_2022',pages([8])).
contract_source_unit('doc_ocs_319_2022',79,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_319_2022',79,[8]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0079','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c319_2022_main_0079','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0079','doc_ocs_319_2022',paragraphs([79])).
contract_provenance_page('c319_2022_main_0079','doc_ocs_319_2022',pages([8])).
contract_source_unit('doc_ocs_319_2022',80,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',80,[8]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0080','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0080','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0080','doc_ocs_319_2022',paragraphs([80])).
contract_provenance_page('c319_2022_main_0080','doc_ocs_319_2022',pages([8])).
contract_source_unit('doc_ocs_319_2022',81,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_319_2022',81,[9]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0081','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c319_2022_main_0081','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0081','doc_ocs_319_2022',paragraphs([81])).
contract_provenance_page('c319_2022_main_0081','doc_ocs_319_2022',pages([9])).
contract_source_unit('doc_ocs_319_2022',82,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_319_2022',82,[9]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0082','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c319_2022_main_0082','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0082','doc_ocs_319_2022',paragraphs([82])).
contract_provenance_page('c319_2022_main_0082','doc_ocs_319_2022',pages([9])).
contract_source_unit('doc_ocs_319_2022',83,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_319_2022',83,[9]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0083','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c319_2022_main_0083','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0083','doc_ocs_319_2022',paragraphs([83])).
contract_provenance_page('c319_2022_main_0083','doc_ocs_319_2022',pages([9])).
contract_source_unit('doc_ocs_319_2022',84,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_319_2022',84,[9]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0084','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c319_2022_main_0084','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0084','doc_ocs_319_2022',paragraphs([84])).
contract_provenance_page('c319_2022_main_0084','doc_ocs_319_2022',pages([9])).
contract_source_unit('doc_ocs_319_2022',85,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location('doc_ocs_319_2022',85,[9]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0085','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of('c319_2022_main_0085','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0085','doc_ocs_319_2022',paragraphs([85])).
contract_provenance_page('c319_2022_main_0085','doc_ocs_319_2022',pages([9])).
contract_source_unit('doc_ocs_319_2022',86,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_319_2022',86,[9]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0086','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c319_2022_main_0086','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0086','doc_ocs_319_2022',paragraphs([86])).
contract_provenance_page('c319_2022_main_0086','doc_ocs_319_2022',pages([9])).
contract_source_unit('doc_ocs_319_2022',87,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_319_2022',87,[9]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0087','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c319_2022_main_0087','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0087','doc_ocs_319_2022',paragraphs([87])).
contract_provenance_page('c319_2022_main_0087','doc_ocs_319_2022',pages([9])).
contract_source_unit('doc_ocs_319_2022',88,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_319_2022',88,[9]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0088','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c319_2022_main_0088','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0088','doc_ocs_319_2022',paragraphs([88])).
contract_provenance_page('c319_2022_main_0088','doc_ocs_319_2022',pages([9])).
contract_source_unit('doc_ocs_319_2022',89,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_319_2022',89,[9]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0089','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c319_2022_main_0089','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0089','doc_ocs_319_2022',paragraphs([89])).
contract_provenance_page('c319_2022_main_0089','doc_ocs_319_2022',pages([9])).
contract_source_unit('doc_ocs_319_2022',90,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_319_2022',90,[9]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0090','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c319_2022_main_0090','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0090','doc_ocs_319_2022',paragraphs([90])).
contract_provenance_page('c319_2022_main_0090','doc_ocs_319_2022',pages([9])).
contract_source_unit('doc_ocs_319_2022',91,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_319_2022',91,[9]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0091','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c319_2022_main_0091','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0091','doc_ocs_319_2022',paragraphs([91])).
contract_provenance_page('c319_2022_main_0091','doc_ocs_319_2022',pages([9])).
contract_source_unit('doc_ocs_319_2022',92,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_319_2022',92,[9]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0092','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c319_2022_main_0092','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0092','doc_ocs_319_2022',paragraphs([92])).
contract_provenance_page('c319_2022_main_0092','doc_ocs_319_2022',pages([9])).
contract_source_unit('doc_ocs_319_2022',93,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_319_2022',93,[9]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0093','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c319_2022_main_0093','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0093','doc_ocs_319_2022',paragraphs([93])).
contract_provenance_page('c319_2022_main_0093','doc_ocs_319_2022',pages([9])).
contract_source_unit('doc_ocs_319_2022',94,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade').
contract_source_location('doc_ocs_319_2022',94,[9]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0094','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade').
clause_of('c319_2022_main_0094','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0094','doc_ocs_319_2022',paragraphs([94])).
contract_provenance_page('c319_2022_main_0094','doc_ocs_319_2022',pages([9])).
contract_source_unit('doc_ocs_319_2022',95,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_319_2022',95,[9,10]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0095','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c319_2022_main_0095','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0095','doc_ocs_319_2022',paragraphs([95])).
contract_provenance_page('c319_2022_main_0095','doc_ocs_319_2022',pages([9,10])).
contract_source_unit('doc_ocs_319_2022',96,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_319_2022',96,[10]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0096','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c319_2022_main_0096','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0096','doc_ocs_319_2022',paragraphs([96])).
contract_provenance_page('c319_2022_main_0096','doc_ocs_319_2022',pages([10])).
contract_source_unit('doc_ocs_319_2022',97,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_319_2022',97,[10]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0097','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c319_2022_main_0097','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0097','doc_ocs_319_2022',paragraphs([97])).
contract_provenance_page('c319_2022_main_0097','doc_ocs_319_2022',pages([10])).
contract_source_unit('doc_ocs_319_2022',98,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_319_2022',98,[10]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0098','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c319_2022_main_0098','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0098','doc_ocs_319_2022',paragraphs([98])).
contract_provenance_page('c319_2022_main_0098','doc_ocs_319_2022',pages([10])).
contract_source_unit('doc_ocs_319_2022',99,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_319_2022',99,[10]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0099','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c319_2022_main_0099','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0099','doc_ocs_319_2022',paragraphs([99])).
contract_provenance_page('c319_2022_main_0099','doc_ocs_319_2022',pages([10])).
contract_source_unit('doc_ocs_319_2022',100,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_319_2022',100,[10]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0100','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c319_2022_main_0100','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0100','doc_ocs_319_2022',paragraphs([100])).
contract_provenance_page('c319_2022_main_0100','doc_ocs_319_2022',pages([10])).
contract_source_unit('doc_ocs_319_2022',101,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_319_2022',101,[10]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0101','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c319_2022_main_0101','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0101','doc_ocs_319_2022',paragraphs([101])).
contract_provenance_page('c319_2022_main_0101','doc_ocs_319_2022',pages([10])).
contract_source_unit('doc_ocs_319_2022',102,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_319_2022',102,[10]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0102','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c319_2022_main_0102','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0102','doc_ocs_319_2022',paragraphs([102])).
contract_provenance_page('c319_2022_main_0102','doc_ocs_319_2022',pages([10])).
contract_source_unit('doc_ocs_319_2022',103,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_319_2022',103,[10]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0103','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c319_2022_main_0103','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0103','doc_ocs_319_2022',paragraphs([103])).
contract_provenance_page('c319_2022_main_0103','doc_ocs_319_2022',pages([10])).
contract_source_unit('doc_ocs_319_2022',104,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',104,[10]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0104','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0104','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0104','doc_ocs_319_2022',paragraphs([104])).
contract_provenance_page('c319_2022_main_0104','doc_ocs_319_2022',pages([10])).
contract_source_unit('doc_ocs_319_2022',105,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_319_2022',105,[11]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0105','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c319_2022_main_0105','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0105','doc_ocs_319_2022',paragraphs([105])).
contract_provenance_page('c319_2022_main_0105','doc_ocs_319_2022',pages([11])).
contract_source_unit('doc_ocs_319_2022',106,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_319_2022',106,[11]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0106','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c319_2022_main_0106','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0106','doc_ocs_319_2022',paragraphs([106])).
contract_provenance_page('c319_2022_main_0106','doc_ocs_319_2022',pages([11])).
contract_source_unit('doc_ocs_319_2022',107,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_319_2022',107,[11]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0107','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c319_2022_main_0107','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0107','doc_ocs_319_2022',paragraphs([107])).
contract_provenance_page('c319_2022_main_0107','doc_ocs_319_2022',pages([11])).
contract_source_unit('doc_ocs_319_2022',108,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_319_2022',108,[11]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0108','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c319_2022_main_0108','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0108','doc_ocs_319_2022',paragraphs([108])).
contract_provenance_page('c319_2022_main_0108','doc_ocs_319_2022',pages([11])).
contract_source_unit('doc_ocs_319_2022',109,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_319_2022',109,[11]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0109','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c319_2022_main_0109','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0109','doc_ocs_319_2022',paragraphs([109])).
contract_provenance_page('c319_2022_main_0109','doc_ocs_319_2022',pages([11])).
contract_source_unit('doc_ocs_319_2022',110,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location('doc_ocs_319_2022',110,[11]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0110','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c319_2022_main_0110','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0110','doc_ocs_319_2022',paragraphs([110])).
contract_provenance_page('c319_2022_main_0110','doc_ocs_319_2022',pages([11])).
contract_source_unit('doc_ocs_319_2022',111,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location('doc_ocs_319_2022',111,[11]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0111','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c319_2022_main_0111','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0111','doc_ocs_319_2022',paragraphs([111])).
contract_provenance_page('c319_2022_main_0111','doc_ocs_319_2022',pages([11])).
contract_source_unit('doc_ocs_319_2022',112,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_319_2022',112,[11]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0112','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c319_2022_main_0112','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0112','doc_ocs_319_2022',paragraphs([112])).
contract_provenance_page('c319_2022_main_0112','doc_ocs_319_2022',pages([11])).
contract_source_unit('doc_ocs_319_2022',113,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_319_2022',113,[11]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0113','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c319_2022_main_0113','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0113','doc_ocs_319_2022',paragraphs([113])).
contract_provenance_page('c319_2022_main_0113','doc_ocs_319_2022',pages([11])).
contract_source_unit('doc_ocs_319_2022',114,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_319_2022',114,[11]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0114','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c319_2022_main_0114','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0114','doc_ocs_319_2022',paragraphs([114])).
contract_provenance_page('c319_2022_main_0114','doc_ocs_319_2022',pages([11])).
contract_source_unit('doc_ocs_319_2022',115,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_319_2022',115,[11]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0115','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c319_2022_main_0115','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0115','doc_ocs_319_2022',paragraphs([115])).
contract_provenance_page('c319_2022_main_0115','doc_ocs_319_2022',pages([11])).
contract_source_unit('doc_ocs_319_2022',116,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',116,[11]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0116','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0116','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0116','doc_ocs_319_2022',paragraphs([116])).
contract_provenance_page('c319_2022_main_0116','doc_ocs_319_2022',pages([11])).
contract_source_unit('doc_ocs_319_2022',117,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_319_2022',117,[12]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0117','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c319_2022_main_0117','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0117','doc_ocs_319_2022',paragraphs([117])).
contract_provenance_page('c319_2022_main_0117','doc_ocs_319_2022',pages([12])).
contract_source_unit('doc_ocs_319_2022',118,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_319_2022',118,[12]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0118','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c319_2022_main_0118','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0118','doc_ocs_319_2022',paragraphs([118])).
contract_provenance_page('c319_2022_main_0118','doc_ocs_319_2022',pages([12])).
contract_source_unit('doc_ocs_319_2022',119,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_319_2022',119,[12]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0119','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c319_2022_main_0119','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0119','doc_ocs_319_2022',paragraphs([119])).
contract_provenance_page('c319_2022_main_0119','doc_ocs_319_2022',pages([12])).
contract_source_unit('doc_ocs_319_2022',120,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_319_2022',120,[12]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0120','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c319_2022_main_0120','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0120','doc_ocs_319_2022',paragraphs([120])).
contract_provenance_page('c319_2022_main_0120','doc_ocs_319_2022',pages([12])).
contract_source_unit('doc_ocs_319_2022',121,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
contract_source_location('doc_ocs_319_2022',121,[12]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0121','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
clause_of('c319_2022_main_0121','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0121','doc_ocs_319_2022',paragraphs([121])).
contract_provenance_page('c319_2022_main_0121','doc_ocs_319_2022',pages([12])).
contract_source_unit('doc_ocs_319_2022',122,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_319_2022',122,[12]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0122','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c319_2022_main_0122','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0122','doc_ocs_319_2022',paragraphs([122])).
contract_provenance_page('c319_2022_main_0122','doc_ocs_319_2022',pages([12])).
contract_source_unit('doc_ocs_319_2022',123,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_319_2022',123,[12]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0123','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c319_2022_main_0123','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0123','doc_ocs_319_2022',paragraphs([123])).
contract_provenance_page('c319_2022_main_0123','doc_ocs_319_2022',pages([12])).
contract_source_unit('doc_ocs_319_2022',124,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_319_2022',124,[12]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0124','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c319_2022_main_0124','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0124','doc_ocs_319_2022',paragraphs([124])).
contract_provenance_page('c319_2022_main_0124','doc_ocs_319_2022',pages([12])).
contract_source_unit('doc_ocs_319_2022',125,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',125,[12]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0125','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0125','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0125','doc_ocs_319_2022',paragraphs([125])).
contract_provenance_page('c319_2022_main_0125','doc_ocs_319_2022',pages([12])).
contract_source_unit('doc_ocs_319_2022',126,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_319_2022',126,[13]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0126','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c319_2022_main_0126','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0126','doc_ocs_319_2022',paragraphs([126])).
contract_provenance_page('c319_2022_main_0126','doc_ocs_319_2022',pages([13])).
contract_source_unit('doc_ocs_319_2022',127,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_319_2022',127,[13]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0127','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c319_2022_main_0127','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0127','doc_ocs_319_2022',paragraphs([127])).
contract_provenance_page('c319_2022_main_0127','doc_ocs_319_2022',pages([13])).
contract_source_unit('doc_ocs_319_2022',128,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_319_2022',128,[13]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0128','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c319_2022_main_0128','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0128','doc_ocs_319_2022',paragraphs([128])).
contract_provenance_page('c319_2022_main_0128','doc_ocs_319_2022',pages([13])).
contract_source_unit('doc_ocs_319_2022',129,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_319_2022',129,[13]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0129','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c319_2022_main_0129','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0129','doc_ocs_319_2022',paragraphs([129])).
contract_provenance_page('c319_2022_main_0129','doc_ocs_319_2022',pages([13])).
contract_source_unit('doc_ocs_319_2022',130,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_319_2022',130,[13]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0130','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c319_2022_main_0130','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0130','doc_ocs_319_2022',paragraphs([130])).
contract_provenance_page('c319_2022_main_0130','doc_ocs_319_2022',pages([13])).
contract_source_unit('doc_ocs_319_2022',131,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_319_2022',131,[13]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0131','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c319_2022_main_0131','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0131','doc_ocs_319_2022',paragraphs([131])).
contract_provenance_page('c319_2022_main_0131','doc_ocs_319_2022',pages([13])).
contract_source_unit('doc_ocs_319_2022',132,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_319_2022',132,[13]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0132','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c319_2022_main_0132','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0132','doc_ocs_319_2022',paragraphs([132])).
contract_provenance_page('c319_2022_main_0132','doc_ocs_319_2022',pages([13])).
contract_source_unit('doc_ocs_319_2022',133,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_319_2022',133,[13,14]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0133','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c319_2022_main_0133','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0133','doc_ocs_319_2022',paragraphs([133])).
contract_provenance_page('c319_2022_main_0133','doc_ocs_319_2022',pages([13,14])).
contract_source_unit('doc_ocs_319_2022',134,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_319_2022',134,[14]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0134','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c319_2022_main_0134','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0134','doc_ocs_319_2022',paragraphs([134])).
contract_provenance_page('c319_2022_main_0134','doc_ocs_319_2022',pages([14])).
contract_source_unit('doc_ocs_319_2022',135,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_319_2022',135,[14]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0135','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c319_2022_main_0135','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0135','doc_ocs_319_2022',paragraphs([135])).
contract_provenance_page('c319_2022_main_0135','doc_ocs_319_2022',pages([14])).
contract_source_unit('doc_ocs_319_2022',136,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_319_2022',136,[14]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0136','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c319_2022_main_0136','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0136','doc_ocs_319_2022',paragraphs([136])).
contract_provenance_page('c319_2022_main_0136','doc_ocs_319_2022',pages([14])).
contract_source_unit('doc_ocs_319_2022',137,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_319_2022',137,[14]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0137','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c319_2022_main_0137','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0137','doc_ocs_319_2022',paragraphs([137])).
contract_provenance_page('c319_2022_main_0137','doc_ocs_319_2022',pages([14])).
contract_source_unit('doc_ocs_319_2022',138,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_319_2022',138,[14]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0138','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c319_2022_main_0138','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0138','doc_ocs_319_2022',paragraphs([138])).
contract_provenance_page('c319_2022_main_0138','doc_ocs_319_2022',pages([14])).
contract_source_unit('doc_ocs_319_2022',139,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_319_2022',139,[14]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0139','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c319_2022_main_0139','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0139','doc_ocs_319_2022',paragraphs([139])).
contract_provenance_page('c319_2022_main_0139','doc_ocs_319_2022',pages([14])).
contract_source_unit('doc_ocs_319_2022',140,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_319_2022',140,[14]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0140','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c319_2022_main_0140','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0140','doc_ocs_319_2022',paragraphs([140])).
contract_provenance_page('c319_2022_main_0140','doc_ocs_319_2022',pages([14])).
contract_source_unit('doc_ocs_319_2022',141,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / III.','III. designar, substituto do Gestor do Contrato, para atuar em sua eventual ausência;').
contract_source_location('doc_ocs_319_2022',141,[14]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0141','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / III.','III. designar, substituto do Gestor do Contrato, para atuar em sua eventual ausência;').
clause_of('c319_2022_main_0141','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0141','doc_ocs_319_2022',paragraphs([141])).
contract_provenance_page('c319_2022_main_0141','doc_ocs_319_2022',pages([14])).
contract_source_unit('doc_ocs_319_2022',142,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',142,[14]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0142','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0142','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0142','doc_ocs_319_2022',paragraphs([142])).
contract_provenance_page('c319_2022_main_0142','doc_ocs_319_2022',pages([14])).
contract_source_unit('doc_ocs_319_2022',143,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_319_2022',143,[15]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0143','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c319_2022_main_0143','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0143','doc_ocs_319_2022',paragraphs([143])).
contract_provenance_page('c319_2022_main_0143','doc_ocs_319_2022',pages([15])).
contract_source_unit('doc_ocs_319_2022',144,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_319_2022',144,[15]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0144','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c319_2022_main_0144','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0144','doc_ocs_319_2022',paragraphs([144])).
contract_provenance_page('c319_2022_main_0144','doc_ocs_319_2022',pages([15])).
contract_source_unit('doc_ocs_319_2022',145,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / VI.','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_319_2022',145,[15]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0145','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / VI.','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c319_2022_main_0145','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0145','doc_ocs_319_2022',paragraphs([145])).
contract_provenance_page('c319_2022_main_0145','doc_ocs_319_2022',pages([15])).
contract_source_unit('doc_ocs_319_2022',146,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / VI.','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_319_2022',146,[15]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0146','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / VI.','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c319_2022_main_0146','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0146','doc_ocs_319_2022',paragraphs([146])).
contract_provenance_page('c319_2022_main_0146','doc_ocs_319_2022',pages([15])).
contract_source_unit('doc_ocs_319_2022',147,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / VII.','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_319_2022',147,[15]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0147','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / VII.','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c319_2022_main_0147','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0147','doc_ocs_319_2022',paragraphs([147])).
contract_provenance_page('c319_2022_main_0147','doc_ocs_319_2022',pages([15])).
contract_source_unit('doc_ocs_319_2022',148,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / VIII.','VIII. comunicar ao CONTRATADO, por escrito:').
contract_source_location('doc_ocs_319_2022',148,[15]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0148','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / VIII.','VIII. comunicar ao CONTRATADO, por escrito:').
clause_of('c319_2022_main_0148','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0148','doc_ocs_319_2022',paragraphs([148])).
contract_provenance_page('c319_2022_main_0148','doc_ocs_319_2022',pages([15])).
contract_source_unit('doc_ocs_319_2022',149,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_319_2022',149,[15]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0149','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c319_2022_main_0149','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0149','doc_ocs_319_2022',paragraphs([149])).
contract_provenance_page('c319_2022_main_0149','doc_ocs_319_2022',pages([15])).
contract_source_unit('doc_ocs_319_2022',150,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_319_2022',150,[15]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0150','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of('c319_2022_main_0150','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0150','doc_ocs_319_2022',paragraphs([150])).
contract_provenance_page('c319_2022_main_0150','doc_ocs_319_2022',pages([15])).
contract_source_unit('doc_ocs_319_2022',151,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_319_2022',151,[15]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0151','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c319_2022_main_0151','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0151','doc_ocs_319_2022',paragraphs([151])).
contract_provenance_page('c319_2022_main_0151','doc_ocs_319_2022',pages([15])).
contract_source_unit('doc_ocs_319_2022',152,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_319_2022',152,[15]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0152','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c319_2022_main_0152','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0152','doc_ocs_319_2022',paragraphs([152])).
contract_provenance_page('c319_2022_main_0152','doc_ocs_319_2022',pages([15])).
contract_source_unit('doc_ocs_319_2022',153,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_319_2022',153,[15]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0153','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c319_2022_main_0153','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0153','doc_ocs_319_2022',paragraphs([153])).
contract_provenance_page('c319_2022_main_0153','doc_ocs_319_2022',pages([15])).
contract_source_unit('doc_ocs_319_2022',154,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de').
contract_source_location('doc_ocs_319_2022',154,[15]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0154','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de').
clause_of('c319_2022_main_0154','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0154','doc_ocs_319_2022',paragraphs([154])).
contract_provenance_page('c319_2022_main_0154','doc_ocs_319_2022',pages([15])).
contract_source_unit('doc_ocs_319_2022',155,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_319_2022',155,[15,16]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0155','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c319_2022_main_0155','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0155','doc_ocs_319_2022',paragraphs([155])).
contract_provenance_page('c319_2022_main_0155','doc_ocs_319_2022',pages([15,16])).
contract_source_unit('doc_ocs_319_2022',156,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_319_2022',156,[16]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0156','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c319_2022_main_0156','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0156','doc_ocs_319_2022',paragraphs([156])).
contract_provenance_page('c319_2022_main_0156','doc_ocs_319_2022',pages([16])).
contract_source_unit('doc_ocs_319_2022',157,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_319_2022',157,[16]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0157','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c319_2022_main_0157','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0157','doc_ocs_319_2022',paragraphs([157])).
contract_provenance_page('c319_2022_main_0157','doc_ocs_319_2022',pages([16])).
contract_source_unit('doc_ocs_319_2022',158,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_319_2022',158,[16]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0158','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c319_2022_main_0158','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0158','doc_ocs_319_2022',paragraphs([158])).
contract_provenance_page('c319_2022_main_0158','doc_ocs_319_2022',pages([16])).
contract_source_unit('doc_ocs_319_2022',159,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_319_2022',159,[16]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0159','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c319_2022_main_0159','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0159','doc_ocs_319_2022',paragraphs([159])).
contract_provenance_page('c319_2022_main_0159','doc_ocs_319_2022',pages([16])).
contract_source_unit('doc_ocs_319_2022',160,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_319_2022',160,[16]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0160','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c319_2022_main_0160','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0160','doc_ocs_319_2022',paragraphs([160])).
contract_provenance_page('c319_2022_main_0160','doc_ocs_319_2022',pages([16])).
contract_source_unit('doc_ocs_319_2022',161,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_319_2022',161,[16]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0161','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c319_2022_main_0161','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0161','doc_ocs_319_2022',paragraphs([161])).
contract_provenance_page('c319_2022_main_0161','doc_ocs_319_2022',pages([16])).
contract_source_unit('doc_ocs_319_2022',162,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_319_2022',162,[16]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0162','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c319_2022_main_0162','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0162','doc_ocs_319_2022',paragraphs([162])).
contract_provenance_page('c319_2022_main_0162','doc_ocs_319_2022',pages([16])).
contract_source_unit('doc_ocs_319_2022',163,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / I.','I. advertência;').
contract_source_location('doc_ocs_319_2022',163,[16]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0163','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / I.','I. advertência;').
clause_of('c319_2022_main_0163','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0163','doc_ocs_319_2022',paragraphs([163])).
contract_provenance_page('c319_2022_main_0163','doc_ocs_319_2022',pages([16])).
contract_source_unit('doc_ocs_319_2022',164,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Especificações Técnicas); e').
contract_source_location('doc_ocs_319_2022',164,[16]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0164','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Especificações Técnicas); e').
clause_of('c319_2022_main_0164','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0164','doc_ocs_319_2022',paragraphs([164])).
contract_provenance_page('c319_2022_main_0164','doc_ocs_319_2022',pages([16])).
contract_source_unit('doc_ocs_319_2022',165,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_319_2022',165,[16]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0165','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c319_2022_main_0165','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0165','doc_ocs_319_2022',paragraphs([165])).
contract_provenance_page('c319_2022_main_0165','doc_ocs_319_2022',pages([16])).
contract_source_unit('doc_ocs_319_2022',166,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_319_2022',166,[16]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0166','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c319_2022_main_0166','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0166','doc_ocs_319_2022',paragraphs([166])).
contract_provenance_page('c319_2022_main_0166','doc_ocs_319_2022',pages([16])).
contract_source_unit('doc_ocs_319_2022',167,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Primeiro','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',167,[16]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0167','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Primeiro','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0167','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0167','doc_ocs_319_2022',paragraphs([167])).
contract_provenance_page('c319_2022_main_0167','doc_ocs_319_2022',pages([16])).
contract_source_unit('doc_ocs_319_2022',168,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_319_2022',168,[17]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0168','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c319_2022_main_0168','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0168','doc_ocs_319_2022',paragraphs([168])).
contract_provenance_page('c319_2022_main_0168','doc_ocs_319_2022',pages([17])).
contract_source_unit('doc_ocs_319_2022',169,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_319_2022',169,[17]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0169','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c319_2022_main_0169','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0169','doc_ocs_319_2022',paragraphs([169])).
contract_provenance_page('c319_2022_main_0169','doc_ocs_319_2022',pages([17])).
contract_source_unit('doc_ocs_319_2022',170,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_319_2022',170,[17]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0170','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c319_2022_main_0170','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0170','doc_ocs_319_2022',paragraphs([170])).
contract_provenance_page('c319_2022_main_0170','doc_ocs_319_2022',pages([17])).
contract_source_unit('doc_ocs_319_2022',171,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_319_2022',171,[17]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0171','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c319_2022_main_0171','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0171','doc_ocs_319_2022',paragraphs([171])).
contract_provenance_page('c319_2022_main_0171','doc_ocs_319_2022',pages([17])).
contract_source_unit('doc_ocs_319_2022',172,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_319_2022',172,[17]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0172','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c319_2022_main_0172','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0172','doc_ocs_319_2022',paragraphs([172])).
contract_provenance_page('c319_2022_main_0172','doc_ocs_319_2022',pages([17])).
contract_source_unit('doc_ocs_319_2022',173,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Especificações Técnicas).').
contract_source_location('doc_ocs_319_2022',173,[17]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0173','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Especificações Técnicas).').
clause_of('c319_2022_main_0173','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0173','doc_ocs_319_2022',paragraphs([173])).
contract_provenance_page('c319_2022_main_0173','doc_ocs_319_2022',pages([17])).
contract_source_unit('doc_ocs_319_2022',174,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_319_2022',174,[17]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0174','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c319_2022_main_0174','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0174','doc_ocs_319_2022',paragraphs([174])).
contract_provenance_page('c319_2022_main_0174','doc_ocs_319_2022',pages([17])).
contract_source_unit('doc_ocs_319_2022',175,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_319_2022',175,[17]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0175','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c319_2022_main_0175','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0175','doc_ocs_319_2022',paragraphs([175])).
contract_provenance_page('c319_2022_main_0175','doc_ocs_319_2022',pages([17])).
contract_source_unit('doc_ocs_319_2022',176,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_319_2022',176,[17]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0176','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c319_2022_main_0176','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0176','doc_ocs_319_2022',paragraphs([176])).
contract_provenance_page('c319_2022_main_0176','doc_ocs_319_2022',pages([17])).
contract_source_unit('doc_ocs_319_2022',177,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_319_2022',177,[17]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0177','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c319_2022_main_0177','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0177','doc_ocs_319_2022',paragraphs([177])).
contract_provenance_page('c319_2022_main_0177','doc_ocs_319_2022',pages([17])).
contract_source_unit('doc_ocs_319_2022',178,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_319_2022',178,[17]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0178','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c319_2022_main_0178','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0178','doc_ocs_319_2022',paragraphs([178])).
contract_provenance_page('c319_2022_main_0178','doc_ocs_319_2022',pages([17])).
contract_source_unit('doc_ocs_319_2022',179,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_319_2022',179,[17]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0179','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c319_2022_main_0179','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0179','doc_ocs_319_2022',paragraphs([179])).
contract_provenance_page('c319_2022_main_0179','doc_ocs_319_2022',pages([17])).
contract_source_unit('doc_ocs_319_2022',180,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas nas Especificações Técnicas (Anexo I deste Contrato).').
contract_source_location('doc_ocs_319_2022',180,[17]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0180','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas nas Especificações Técnicas (Anexo I deste Contrato).').
clause_of('c319_2022_main_0180','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0180','doc_ocs_319_2022',paragraphs([180])).
contract_provenance_page('c319_2022_main_0180','doc_ocs_319_2022',pages([17])).
contract_source_unit('doc_ocs_319_2022',181,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',181,[17]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0181','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0181','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0181','doc_ocs_319_2022',paragraphs([181])).
contract_provenance_page('c319_2022_main_0181','doc_ocs_319_2022',pages([17])).
contract_source_unit('doc_ocs_319_2022',182,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_319_2022',182,[18]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0182','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c319_2022_main_0182','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0182','doc_ocs_319_2022',paragraphs([182])).
contract_provenance_page('c319_2022_main_0182','doc_ocs_319_2022',pages([18])).
contract_source_unit('doc_ocs_319_2022',183,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_319_2022',183,[18]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0183','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c319_2022_main_0183','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0183','doc_ocs_319_2022',paragraphs([183])).
contract_provenance_page('c319_2022_main_0183','doc_ocs_319_2022',pages([18])).
contract_source_unit('doc_ocs_319_2022',184,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_319_2022',184,[18]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0184','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c319_2022_main_0184','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0184','doc_ocs_319_2022',paragraphs([184])).
contract_provenance_page('c319_2022_main_0184','doc_ocs_319_2022',pages([18])).
contract_source_unit('doc_ocs_319_2022',185,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_319_2022',185,[18]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0185','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c319_2022_main_0185','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0185','doc_ocs_319_2022',paragraphs([185])).
contract_provenance_page('c319_2022_main_0185','doc_ocs_319_2022',pages([18])).
contract_source_unit('doc_ocs_319_2022',186,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / I.','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_319_2022',186,[18]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0186','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / I.','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c319_2022_main_0186','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0186','doc_ocs_319_2022',paragraphs([186])).
contract_provenance_page('c319_2022_main_0186','doc_ocs_319_2022',pages([18])).
contract_source_unit('doc_ocs_319_2022',187,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / II.','II. Após o primeiro ano, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato').
contract_source_location('doc_ocs_319_2022',187,[18]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0187','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / II.','II. Após o primeiro ano, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato').
clause_of('c319_2022_main_0187','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0187','doc_ocs_319_2022',paragraphs([187])).
contract_provenance_page('c319_2022_main_0187','doc_ocs_319_2022',pages([18])).
contract_source_unit('doc_ocs_319_2022',188,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / III.','III. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_319_2022',188,[18]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0188','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / III.','III. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c319_2022_main_0188','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0188','doc_ocs_319_2022',paragraphs([188])).
contract_provenance_page('c319_2022_main_0188','doc_ocs_319_2022',pages([18])).
contract_source_unit('doc_ocs_319_2022',189,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / IV.','IV. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_319_2022',189,[18]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0189','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / IV.','IV. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c319_2022_main_0189','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0189','doc_ocs_319_2022',paragraphs([189])).
contract_provenance_page('c319_2022_main_0189','doc_ocs_319_2022',pages([18])).
contract_source_unit('doc_ocs_319_2022',190,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / V.','V. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_319_2022',190,[18]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0190','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / V.','V. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c319_2022_main_0190','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0190','doc_ocs_319_2022',paragraphs([190])).
contract_provenance_page('c319_2022_main_0190','doc_ocs_319_2022',pages([18])).
contract_source_unit('doc_ocs_319_2022',191,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / VI.','VI. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_319_2022',191,[18]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0191','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / VI.','VI. quando for decretada a falência do CONTRATADO;').
clause_of('c319_2022_main_0191','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0191','doc_ocs_319_2022',paragraphs([191])).
contract_provenance_page('c319_2022_main_0191','doc_ocs_319_2022',pages([18])).
contract_source_unit('doc_ocs_319_2022',192,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / VII.','VII. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_319_2022',192,[18]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0192','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / VII.','VII. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c319_2022_main_0192','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0192','doc_ocs_319_2022',paragraphs([192])).
contract_provenance_page('c319_2022_main_0192','doc_ocs_319_2022',pages([18])).
contract_source_unit('doc_ocs_319_2022',193,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / VIII.','VIII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',193,[18]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0193','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / VIII.','VIII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0193','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0193','doc_ocs_319_2022',paragraphs([193])).
contract_provenance_page('c319_2022_main_0193','doc_ocs_319_2022',pages([18])).
contract_source_unit('doc_ocs_319_2022',194,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / IX.','IX. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_319_2022',194,[19]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0194','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / IX.','IX. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c319_2022_main_0194','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0194','doc_ocs_319_2022',paragraphs([194])).
contract_provenance_page('c319_2022_main_0194','doc_ocs_319_2022',pages([19])).
contract_source_unit('doc_ocs_319_2022',195,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / X.','X. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_319_2022',195,[19]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0195','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / X.','X. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c319_2022_main_0195','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0195','doc_ocs_319_2022',paragraphs([195])).
contract_provenance_page('c319_2022_main_0195','doc_ocs_319_2022',pages([19])).
contract_source_unit('doc_ocs_319_2022',196,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / XI.','XI. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XII em razão da dissolução do CONTRATADO; e').
contract_source_location('doc_ocs_319_2022',196,[19]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0196','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / XI.','XI. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XII em razão da dissolução do CONTRATADO; e').
clause_of('c319_2022_main_0196','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0196','doc_ocs_319_2022',paragraphs([196])).
contract_provenance_page('c319_2022_main_0196','doc_ocs_319_2022',pages([19])).
contract_source_unit('doc_ocs_319_2022',197,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / XIII.','XIII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato').
contract_source_location('doc_ocs_319_2022',197,[19]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0197','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / XIII.','XIII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato').
clause_of('c319_2022_main_0197','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0197','doc_ocs_319_2022',paragraphs([197])).
contract_provenance_page('c319_2022_main_0197','doc_ocs_319_2022',pages([19])).
contract_source_unit('doc_ocs_319_2022',198,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_319_2022',198,[19]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0198','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c319_2022_main_0198','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0198','doc_ocs_319_2022',paragraphs([198])).
contract_provenance_page('c319_2022_main_0198','doc_ocs_319_2022',pages([19])).
contract_source_unit('doc_ocs_319_2022',199,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_319_2022',199,[19]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0199','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c319_2022_main_0199','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0199','doc_ocs_319_2022',paragraphs([199])).
contract_provenance_page('c319_2022_main_0199','doc_ocs_319_2022',pages([19])).
contract_source_unit('doc_ocs_319_2022',200,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_319_2022',200,[19]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0200','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c319_2022_main_0200','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0200','doc_ocs_319_2022',paragraphs([200])).
contract_provenance_page('c319_2022_main_0200','doc_ocs_319_2022',pages([19])).
contract_source_unit('doc_ocs_319_2022',201,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato: Anexo I - Especificações Técnicas Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_319_2022',201,[19]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0201','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato: Anexo I - Especificações Técnicas Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c319_2022_main_0201','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0201','doc_ocs_319_2022',paragraphs([201])).
contract_provenance_page('c319_2022_main_0201','doc_ocs_319_2022',pages([19])).
contract_source_unit('doc_ocs_319_2022',202,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_319_2022',202,[19]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0202','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c319_2022_main_0202','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0202','doc_ocs_319_2022',paragraphs([202])).
contract_provenance_page('c319_2022_main_0202','doc_ocs_319_2022',pages([19])).
contract_source_unit('doc_ocs_319_2022',203,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_319_2022',203,[19]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0203','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c319_2022_main_0203','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0203','doc_ocs_319_2022',paragraphs([203])).
contract_provenance_page('c319_2022_main_0203','doc_ocs_319_2022',pages([19])).
contract_source_unit('doc_ocs_319_2022',204,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',204,[19]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0204','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0204','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0204','doc_ocs_319_2022',paragraphs([204])).
contract_provenance_page('c319_2022_main_0204','doc_ocs_319_2022',pages([19])).
contract_source_unit('doc_ocs_319_2022',205,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_319_2022',205,[20]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0205','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','As folhas deste contrato foram conferidas por Necesio Antonio Krapp Tavares, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c319_2022_main_0205','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0205','doc_ocs_319_2022',paragraphs([205])).
contract_provenance_page('c319_2022_main_0205','doc_ocs_319_2022',pages([20])).
contract_source_unit('doc_ocs_319_2022',206,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_319_2022',206,[20]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0206','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento.').
clause_of('c319_2022_main_0206','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0206','doc_ocs_319_2022',paragraphs([206])).
contract_provenance_page('c319_2022_main_0206','doc_ocs_319_2022',pages([20])).
contract_source_unit('doc_ocs_319_2022',207,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',207,[20]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0207','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0207','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0207','doc_ocs_319_2022',paragraphs([207])).
contract_provenance_page('c319_2022_main_0207','doc_ocs_319_2022',pages([20])).
contract_source_unit('doc_ocs_319_2022',208,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','Testemunhas: _______________________________ _______________________________').
contract_source_location('doc_ocs_319_2022',208,[20]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0208','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','Testemunhas: _______________________________ _______________________________').
clause_of('c319_2022_main_0208','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0208','doc_ocs_319_2022',paragraphs([208])).
contract_provenance_page('c319_2022_main_0208','doc_ocs_319_2022',pages([20])).
contract_source_unit('doc_ocs_319_2022',209,'CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
contract_source_location('doc_ocs_319_2022',209,[20]).
contract_clause('contrato_ocs_319_2022','c319_2022_main_0209','CLÁUSULA VIGÉSIMA PRIMEIRA– FORO','Contrato OCS nº 319/2022 Contratante: BNDES Contratado: CELERIT SERVIÇOS DE INFORMÁTICA LTDA').
clause_of('c319_2022_main_0209','contrato_ocs_319_2022').
contract_provenance('c319_2022_main_0209','doc_ocs_319_2022',paragraphs([209])).
contract_provenance_page('c319_2022_main_0209','doc_ocs_319_2022',pages([20])).
et_source_paragraph('et_ocs_319_2022',1,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_319_2022',1,'preamble').
et_source_location('et_ocs_319_2022',1,pages([21])).
et_specification('et_ocs_319_2022',1,'nas_storage_maintenance','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0001','preamble','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c319_2022_et_0001','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0001','et_ocs_319_2022',paragraphs([1])).
et_provenance_page('c319_2022_et_0001','et_ocs_319_2022',pages([21])).
et_source_paragraph('et_ocs_319_2022',2,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_319_2022',2,'preamble').
et_source_location('et_ocs_319_2022',2,pages([22])).
et_specification('et_ocs_319_2022',2,'nas_storage_maintenance','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0002','preamble','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c319_2022_et_0002','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0002','et_ocs_319_2022',paragraphs([2])).
et_provenance_page('c319_2022_et_0002','et_ocs_319_2022',pages([22])).
et_source_paragraph('et_ocs_319_2022',3,'1. OBJETO').
et_source_item('et_ocs_319_2022',3,'1').
et_source_location('et_ocs_319_2022',3,pages([22])).
et_specification('et_ocs_319_2022',3,'nas_storage_maintenance','documented_item','1. OBJETO').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0003','1','1. OBJETO').
clause_of('c319_2022_et_0003','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0003','et_ocs_319_2022',paragraphs([3])).
et_provenance_page('c319_2022_et_0003','et_ocs_319_2022',pages([22])).
et_source_paragraph('et_ocs_319_2022',4,'1.1. Contratação dos serviços de suporte técnico para os subsistemas de armazenamento em NAS, da marca “Dell/EMC”, pelo período de até 24 (vinte e quatro) meses.').
et_source_item('et_ocs_319_2022',4,'1.1').
et_source_location('et_ocs_319_2022',4,pages([22])).
et_specification('et_ocs_319_2022',4,'nas_storage_maintenance','documented_item','1.1. Contratação dos serviços de suporte técnico para os subsistemas de armazenamento em NAS, da marca “Dell/EMC”, pelo período de até 24 (vinte e quatro) meses.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0004','1.1','1.1. Contratação dos serviços de suporte técnico para os subsistemas de armazenamento em NAS, da marca “Dell/EMC”, pelo período de até 24 (vinte e quatro) meses.').
clause_of('c319_2022_et_0004','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0004','et_ocs_319_2022',paragraphs([4])).
et_provenance_page('c319_2022_et_0004','et_ocs_319_2022',pages([22])).
et_source_paragraph('et_ocs_319_2022',5,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_319_2022',5,'2').
et_source_location('et_ocs_319_2022',5,pages([22])).
et_specification('et_ocs_319_2022',5,'nas_storage_maintenance','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0005','2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c319_2022_et_0005','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0005','et_ocs_319_2022',paragraphs([5])).
et_provenance_page('c319_2022_et_0005','et_ocs_319_2022',pages([22])).
et_source_paragraph('et_ocs_319_2022',6,'2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: TIVIT RIO - Estrada dos Bandeirantes, 10.916, Vargem Pequena – Jacarepaguá CEP: 22783-111 – Rio de Janeiro - RJ').
et_source_item('et_ocs_319_2022',6,'2.1').
et_source_location('et_ocs_319_2022',6,pages([22])).
et_specification('et_ocs_319_2022',6,'nas_storage_maintenance','documented_item','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: TIVIT RIO - Estrada dos Bandeirantes, 10.916, Vargem Pequena – Jacarepaguá CEP: 22783-111 – Rio de Janeiro - RJ').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0006','2.1','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: TIVIT RIO - Estrada dos Bandeirantes, 10.916, Vargem Pequena – Jacarepaguá CEP: 22783-111 – Rio de Janeiro - RJ').
clause_of('c319_2022_et_0006','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0006','et_ocs_319_2022',paragraphs([6])).
et_provenance_page('c319_2022_et_0006','et_ocs_319_2022',pages([22])).
et_source_paragraph('et_ocs_319_2022',7,'2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
et_source_item('et_ocs_319_2022',7,'2.2').
et_source_location('et_ocs_319_2022',7,pages([22])).
et_specification('et_ocs_319_2022',7,'nas_storage_maintenance','documented_item','2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0007','2.2','2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
clause_of('c319_2022_et_0007','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0007','et_ocs_319_2022',paragraphs([7])).
et_provenance_page('c319_2022_et_0007','et_ocs_319_2022',pages([22])).
et_source_paragraph('et_ocs_319_2022',8,'2.3. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
et_source_item('et_ocs_319_2022',8,'2.3').
et_source_location('et_ocs_319_2022',8,pages([22])).
et_specification('et_ocs_319_2022',8,'nas_storage_maintenance','documented_item','2.3. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0008','2.3','2.3. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
clause_of('c319_2022_et_0008','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0008','et_ocs_319_2022',paragraphs([8])).
et_provenance_page('c319_2022_et_0008','et_ocs_319_2022',pages([22])).
et_source_paragraph('et_ocs_319_2022',9,'3. COMPONENTES DA SOLUÇÃO DE SUBSISTEMAS DE ARMAZENAMENTO').
et_source_item('et_ocs_319_2022',9,'3').
et_source_location('et_ocs_319_2022',9,pages([22])).
et_specification('et_ocs_319_2022',9,'nas_storage_maintenance','documented_item','3. COMPONENTES DA SOLUÇÃO DE SUBSISTEMAS DE ARMAZENAMENTO').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0009','3','3. COMPONENTES DA SOLUÇÃO DE SUBSISTEMAS DE ARMAZENAMENTO').
clause_of('c319_2022_et_0009','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0009','et_ocs_319_2022',paragraphs([9])).
et_provenance_page('c319_2022_et_0009','et_ocs_319_2022',pages([22])).
et_source_paragraph('et_ocs_319_2022',10,'3.1. Descrição dos componentes que deverão estar contemplados pelo serviço de suporte objeto desta Especificação Técnica:').
et_source_item('et_ocs_319_2022',10,'3.1').
et_source_location('et_ocs_319_2022',10,pages([22])).
et_specification('et_ocs_319_2022',10,'nas_storage_maintenance','documented_item','3.1. Descrição dos componentes que deverão estar contemplados pelo serviço de suporte objeto desta Especificação Técnica:').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0010','3.1','3.1. Descrição dos componentes que deverão estar contemplados pelo serviço de suporte objeto desta Especificação Técnica:').
clause_of('c319_2022_et_0010','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0010','et_ocs_319_2022',paragraphs([10])).
et_provenance_page('c319_2022_et_0010','et_ocs_319_2022',pages([22])).
et_source_paragraph('et_ocs_319_2022',11,'3.1.1. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162201236 com capacidade líquida de 210 TB localizado no datacenter principal do BNDES;').
et_source_item('et_ocs_319_2022',11,'3.1.1').
et_source_location('et_ocs_319_2022',11,pages([22])).
et_specification('et_ocs_319_2022',11,'nas_storage_maintenance','documented_item','3.1.1. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162201236 com capacidade líquida de 210 TB localizado no datacenter principal do BNDES;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0011','3.1.1','3.1.1. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162201236 com capacidade líquida de 210 TB localizado no datacenter principal do BNDES;').
clause_of('c319_2022_et_0011','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0011','et_ocs_319_2022',paragraphs([11])).
et_provenance_page('c319_2022_et_0011','et_ocs_319_2022',pages([22])).
et_source_paragraph('et_ocs_319_2022',12,'3.1.2. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162101872 Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 com capacidade líquida de 210 TB localizado no datacenter alternativo do BNDES;').
et_source_item('et_ocs_319_2022',12,'3.1.2').
et_source_location('et_ocs_319_2022',12,pages([22,23])).
et_specification('et_ocs_319_2022',12,'nas_storage_maintenance','documented_item','3.1.2. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162101872 Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 com capacidade líquida de 210 TB localizado no datacenter alternativo do BNDES;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0012','3.1.2','3.1.2. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162101872 Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 com capacidade líquida de 210 TB localizado no datacenter alternativo do BNDES;').
clause_of('c319_2022_et_0012','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0012','et_ocs_319_2022',paragraphs([12])).
et_provenance_page('c319_2022_et_0012','et_ocs_319_2022',pages([22,23])).
et_source_paragraph('et_ocs_319_2022',13,'3.1.3. Cada um dos subsistemas de armazenamento em NAS listados anteriormente possui as seguintes características principais: • 1 rack • 2 controladoras NAS (datamover) • 2 controladoras de armazenamento em bloco (SPA e SPB) • 2 unidades de gerenciamento (control station) • 124 discos SAS de 1 TB • 38 discos NL-SAS de 3,6 TB').
et_source_item('et_ocs_319_2022',13,'3.1.3').
et_source_location('et_ocs_319_2022',13,pages([23])).
et_specification('et_ocs_319_2022',13,'nas_storage_maintenance','documented_item','3.1.3. Cada um dos subsistemas de armazenamento em NAS listados anteriormente possui as seguintes características principais: • 1 rack • 2 controladoras NAS (datamover) • 2 controladoras de armazenamento em bloco (SPA e SPB) • 2 unidades de gerenciamento (control station) • 124 discos SAS de 1 TB • 38 discos NL-SAS de 3,6 TB').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0013','3.1.3','3.1.3. Cada um dos subsistemas de armazenamento em NAS listados anteriormente possui as seguintes características principais: • 1 rack • 2 controladoras NAS (datamover) • 2 controladoras de armazenamento em bloco (SPA e SPB) • 2 unidades de gerenciamento (control station) • 124 discos SAS de 1 TB • 38 discos NL-SAS de 3,6 TB').
clause_of('c319_2022_et_0013','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0013','et_ocs_319_2022',paragraphs([13])).
et_provenance_page('c319_2022_et_0013','et_ocs_319_2022',pages([23])).
et_source_paragraph('et_ocs_319_2022',14,'4. CONDIÇÕES GERAIS').
et_source_item('et_ocs_319_2022',14,'4').
et_source_location('et_ocs_319_2022',14,pages([23])).
et_specification('et_ocs_319_2022',14,'nas_storage_maintenance','documented_item','4. CONDIÇÕES GERAIS').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0014','4','4. CONDIÇÕES GERAIS').
clause_of('c319_2022_et_0014','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0014','et_ocs_319_2022',paragraphs([14])).
et_provenance_page('c319_2022_et_0014','et_ocs_319_2022',pages([23])).
et_source_paragraph('et_ocs_319_2022',15,'4.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados.').
et_source_item('et_ocs_319_2022',15,'4.1').
et_source_location('et_ocs_319_2022',15,pages([23])).
et_specification('et_ocs_319_2022',15,'nas_storage_maintenance','documented_item','4.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0015','4.1','4.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados.').
clause_of('c319_2022_et_0015','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0015','et_ocs_319_2022',paragraphs([15])).
et_provenance_page('c319_2022_et_0015','et_ocs_319_2022',pages([23])).
et_source_paragraph('et_ocs_319_2022',16,'4.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso.').
et_source_item('et_ocs_319_2022',16,'4.2').
et_source_location('et_ocs_319_2022',16,pages([23])).
et_specification('et_ocs_319_2022',16,'nas_storage_maintenance','documented_item','4.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0016','4.2','4.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso.').
clause_of('c319_2022_et_0016','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0016','et_ocs_319_2022',paragraphs([16])).
et_provenance_page('c319_2022_et_0016','et_ocs_319_2022',pages([23])).
et_source_paragraph('et_ocs_319_2022',17,'4.2.1. Na eventualidade da inexistência no mercado de peças iguais as dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá efetuar a troca por uma peça similar disponível no mercado, garantindo a capacidade e desempenho verificados com as peças originais.').
et_source_item('et_ocs_319_2022',17,'4.2.1').
et_source_location('et_ocs_319_2022',17,pages([23])).
et_specification('et_ocs_319_2022',17,'nas_storage_maintenance','documented_item','4.2.1. Na eventualidade da inexistência no mercado de peças iguais as dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá efetuar a troca por uma peça similar disponível no mercado, garantindo a capacidade e desempenho verificados com as peças originais.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0017','4.2.1','4.2.1. Na eventualidade da inexistência no mercado de peças iguais as dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá efetuar a troca por uma peça similar disponível no mercado, garantindo a capacidade e desempenho verificados com as peças originais.').
clause_of('c319_2022_et_0017','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0017','et_ocs_319_2022',paragraphs([17])).
et_provenance_page('c319_2022_et_0017','et_ocs_319_2022',pages([23])).
et_source_paragraph('et_ocs_319_2022',18,'4.3. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
et_source_item('et_ocs_319_2022',18,'4.3').
et_source_location('et_ocs_319_2022',18,pages([23])).
et_specification('et_ocs_319_2022',18,'nas_storage_maintenance','documented_item','4.3. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0018','4.3','4.3. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
clause_of('c319_2022_et_0018','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0018','et_ocs_319_2022',paragraphs([18])).
et_provenance_page('c319_2022_et_0018','et_ocs_319_2022',pages([23])).
et_source_paragraph('et_ocs_319_2022',19,'5. VISTORIA:').
et_source_item('et_ocs_319_2022',19,'5').
et_source_location('et_ocs_319_2022',19,pages([23])).
et_specification('et_ocs_319_2022',19,'nas_storage_maintenance','documented_item','5. VISTORIA:').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0019','5','5. VISTORIA:').
clause_of('c319_2022_et_0019','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0019','et_ocs_319_2022',paragraphs([19])).
et_provenance_page('c319_2022_et_0019','et_ocs_319_2022',pages([23])).
et_source_paragraph('et_ocs_319_2022',20,'5.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
et_source_item('et_ocs_319_2022',20,'5.1').
et_source_location('et_ocs_319_2022',20,pages([23])).
et_specification('et_ocs_319_2022',20,'nas_storage_maintenance','documented_item','5.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0020','5.1','5.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
clause_of('c319_2022_et_0020','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0020','et_ocs_319_2022',paragraphs([20])).
et_provenance_page('c319_2022_et_0020','et_ocs_319_2022',pages([23])).
et_source_paragraph('et_ocs_319_2022',21,'5.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 integral execução contratual nos termos previstos nas Especificações Técnicas.').
et_source_item('et_ocs_319_2022',21,'5.2').
et_source_location('et_ocs_319_2022',21,pages([23,24])).
et_specification('et_ocs_319_2022',21,'nas_storage_maintenance','documented_item','5.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 integral execução contratual nos termos previstos nas Especificações Técnicas.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0021','5.2','5.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 integral execução contratual nos termos previstos nas Especificações Técnicas.').
clause_of('c319_2022_et_0021','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0021','et_ocs_319_2022',paragraphs([21])).
et_provenance_page('c319_2022_et_0021','et_ocs_319_2022',pages([23,24])).
et_source_paragraph('et_ocs_319_2022',22,'5.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme previsto no Edital do Pregão, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
et_source_item('et_ocs_319_2022',22,'5.3').
et_source_location('et_ocs_319_2022',22,pages([24])).
et_specification('et_ocs_319_2022',22,'nas_storage_maintenance','documented_item','5.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme previsto no Edital do Pregão, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0022','5.3','5.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme previsto no Edital do Pregão, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
clause_of('c319_2022_et_0022','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0022','et_ocs_319_2022',paragraphs([22])).
et_provenance_page('c319_2022_et_0022','et_ocs_319_2022',pages([24])).
et_source_paragraph('et_ocs_319_2022',23,'5.4. Todas as vistorias deverão ocorrer em até 1 (um) dia útil antes da data da sessão pública.').
et_source_item('et_ocs_319_2022',23,'5.4').
et_source_location('et_ocs_319_2022',23,pages([24])).
et_specification('et_ocs_319_2022',23,'nas_storage_maintenance','documented_item','5.4. Todas as vistorias deverão ocorrer em até 1 (um) dia útil antes da data da sessão pública.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0023','5.4','5.4. Todas as vistorias deverão ocorrer em até 1 (um) dia útil antes da data da sessão pública.').
clause_of('c319_2022_et_0023','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0023','et_ocs_319_2022',paragraphs([23])).
et_provenance_page('c319_2022_et_0023','et_ocs_319_2022',pages([24])).
et_source_paragraph('et_ocs_319_2022',24,'5.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES.').
et_source_item('et_ocs_319_2022',24,'5.5').
et_source_location('et_ocs_319_2022',24,pages([24])).
et_specification('et_ocs_319_2022',24,'nas_storage_maintenance','documented_item','5.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0024','5.5','5.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES.').
clause_of('c319_2022_et_0024','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0024','et_ocs_319_2022',paragraphs([24])).
et_provenance_page('c319_2022_et_0024','et_ocs_319_2022',pages([24])).
et_source_paragraph('et_ocs_319_2022',25,'5.6. A vistoria deverá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como:').
et_source_item('et_ocs_319_2022',25,'5.6').
et_source_location('et_ocs_319_2022',25,pages([24])).
et_specification('et_ocs_319_2022',25,'nas_storage_maintenance','documented_item','5.6. A vistoria deverá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como:').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0025','5.6','5.6. A vistoria deverá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como:').
clause_of('c319_2022_et_0025','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0025','et_ocs_319_2022',paragraphs([25])).
et_provenance_page('c319_2022_et_0025','et_ocs_319_2022',pages([24])).
et_source_paragraph('et_ocs_319_2022',26,'5.6.1. As condições gerais dos equipamentos.').
et_source_item('et_ocs_319_2022',26,'5.6.1').
et_source_location('et_ocs_319_2022',26,pages([24])).
et_specification('et_ocs_319_2022',26,'nas_storage_maintenance','documented_item','5.6.1. As condições gerais dos equipamentos.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0026','5.6.1','5.6.1. As condições gerais dos equipamentos.').
clause_of('c319_2022_et_0026','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0026','et_ocs_319_2022',paragraphs([26])).
et_provenance_page('c319_2022_et_0026','et_ocs_319_2022',pages([24])).
et_source_paragraph('et_ocs_319_2022',27,'5.6.2. Informações dos equipamentos.').
et_source_item('et_ocs_319_2022',27,'5.6.2').
et_source_location('et_ocs_319_2022',27,pages([24])).
et_specification('et_ocs_319_2022',27,'nas_storage_maintenance','documented_item','5.6.2. Informações dos equipamentos.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0027','5.6.2','5.6.2. Informações dos equipamentos.').
clause_of('c319_2022_et_0027','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0027','et_ocs_319_2022',paragraphs([27])).
et_provenance_page('c319_2022_et_0027','et_ocs_319_2022',pages([24])).
et_source_paragraph('et_ocs_319_2022',28,'5.6.3. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES').
et_source_item('et_ocs_319_2022',28,'5.6.3').
et_source_location('et_ocs_319_2022',28,pages([24])).
et_specification('et_ocs_319_2022',28,'nas_storage_maintenance','documented_item','5.6.3. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0028','5.6.3','5.6.3. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES').
clause_of('c319_2022_et_0028','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0028','et_ocs_319_2022',paragraphs([28])).
et_provenance_page('c319_2022_et_0028','et_ocs_319_2022',pages([24])).
et_source_paragraph('et_ocs_319_2022',29,'5.7. Na vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes;').
et_source_item('et_ocs_319_2022',29,'5.7').
et_source_location('et_ocs_319_2022',29,pages([24])).
et_specification('et_ocs_319_2022',29,'nas_storage_maintenance','documented_item','5.7. Na vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0029','5.7','5.7. Na vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes;').
clause_of('c319_2022_et_0029','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0029','et_ocs_319_2022',paragraphs([29])).
et_provenance_page('c319_2022_et_0029','et_ocs_319_2022',pages([24])).
et_source_paragraph('et_ocs_319_2022',30,'5.8. Por se tratarem que equipamentos que estão em produção, por questões práticas, só poderão ser aferidas informações constantes em logs e na ferramenta de administração da solução.').
et_source_item('et_ocs_319_2022',30,'5.8').
et_source_location('et_ocs_319_2022',30,pages([24])).
et_specification('et_ocs_319_2022',30,'nas_storage_maintenance','documented_item','5.8. Por se tratarem que equipamentos que estão em produção, por questões práticas, só poderão ser aferidas informações constantes em logs e na ferramenta de administração da solução.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0030','5.8','5.8. Por se tratarem que equipamentos que estão em produção, por questões práticas, só poderão ser aferidas informações constantes em logs e na ferramenta de administração da solução.').
clause_of('c319_2022_et_0030','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0030','et_ocs_319_2022',paragraphs([30])).
et_provenance_page('c319_2022_et_0030','et_ocs_319_2022',pages([24])).
et_source_paragraph('et_ocs_319_2022',31,'5.9. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
et_source_item('et_ocs_319_2022',31,'5.9').
et_source_location('et_ocs_319_2022',31,pages([24])).
et_specification('et_ocs_319_2022',31,'nas_storage_maintenance','documented_item','5.9. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0031','5.9','5.9. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
clause_of('c319_2022_et_0031','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0031','et_ocs_319_2022',paragraphs([31])).
et_provenance_page('c319_2022_et_0031','et_ocs_319_2022',pages([24])).
et_source_paragraph('et_ocs_319_2022',32,'5.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
et_source_item('et_ocs_319_2022',32,'5.10').
et_source_location('et_ocs_319_2022',32,pages([25])).
et_specification('et_ocs_319_2022',32,'nas_storage_maintenance','documented_item','5.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0032','5.10','5.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
clause_of('c319_2022_et_0032','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0032','et_ocs_319_2022',paragraphs([32])).
et_provenance_page('c319_2022_et_0032','et_ocs_319_2022',pages([25])).
et_source_paragraph('et_ocs_319_2022',33,'6. REQUISITOS DA PROPOSTA').
et_source_item('et_ocs_319_2022',33,'6').
et_source_location('et_ocs_319_2022',33,pages([25])).
et_specification('et_ocs_319_2022',33,'nas_storage_maintenance','documented_item','6. REQUISITOS DA PROPOSTA').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0033','6','6. REQUISITOS DA PROPOSTA').
clause_of('c319_2022_et_0033','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0033','et_ocs_319_2022',paragraphs([33])).
et_provenance_page('c319_2022_et_0033','et_ocs_319_2022',pages([25])).
et_source_paragraph('et_ocs_319_2022',34,'6.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_319_2022',34,'6.1').
et_source_location('et_ocs_319_2022',34,pages([25])).
et_specification('et_ocs_319_2022',34,'nas_storage_maintenance','documented_item','6.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0034','6.1','6.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
clause_of('c319_2022_et_0034','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0034','et_ocs_319_2022',paragraphs([34])).
et_provenance_page('c319_2022_et_0034','et_ocs_319_2022',pages([25])).
et_source_paragraph('et_ocs_319_2022',35,'6.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_source_item('et_ocs_319_2022',35,'6.2').
et_source_location('et_ocs_319_2022',35,pages([25])).
et_specification('et_ocs_319_2022',35,'nas_storage_maintenance','documented_item','6.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0035','6.2','6.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
clause_of('c319_2022_et_0035','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0035','et_ocs_319_2022',paragraphs([35])).
et_provenance_page('c319_2022_et_0035','et_ocs_319_2022',pages([25])).
et_source_paragraph('et_ocs_319_2022',36,'6.2.1. Descrição do OBJETO.').
et_source_item('et_ocs_319_2022',36,'6.2.1').
et_source_location('et_ocs_319_2022',36,pages([25])).
et_specification('et_ocs_319_2022',36,'nas_storage_maintenance','documented_item','6.2.1. Descrição do OBJETO.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0036','6.2.1','6.2.1. Descrição do OBJETO.').
clause_of('c319_2022_et_0036','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0036','et_ocs_319_2022',paragraphs([36])).
et_provenance_page('c319_2022_et_0036','et_ocs_319_2022',pages([25])).
et_source_paragraph('et_ocs_319_2022',37,'6.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_source_item('et_ocs_319_2022',37,'6.2.2').
et_source_location('et_ocs_319_2022',37,pages([25])).
et_specification('et_ocs_319_2022',37,'nas_storage_maintenance','documented_item','6.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0037','6.2.2','6.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
clause_of('c319_2022_et_0037','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0037','et_ocs_319_2022',paragraphs([37])).
et_provenance_page('c319_2022_et_0037','et_ocs_319_2022',pages([25])).
et_source_paragraph('et_ocs_319_2022',38,'6.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_source_item('et_ocs_319_2022',38,'6.2.3').
et_source_location('et_ocs_319_2022',38,pages([25])).
et_specification('et_ocs_319_2022',38,'nas_storage_maintenance','documented_item','6.2.3. Identificação do responsável, com seu CPF e e-mail.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0038','6.2.3','6.2.3. Identificação do responsável, com seu CPF e e-mail.').
clause_of('c319_2022_et_0038','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0038','et_ocs_319_2022',paragraphs([38])).
et_provenance_page('c319_2022_et_0038','et_ocs_319_2022',pages([25])).
et_source_paragraph('et_ocs_319_2022',39,'6.2.4. Data e assinatura do responsável.').
et_source_item('et_ocs_319_2022',39,'6.2.4').
et_source_location('et_ocs_319_2022',39,pages([25])).
et_specification('et_ocs_319_2022',39,'nas_storage_maintenance','documented_item','6.2.4. Data e assinatura do responsável.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0039','6.2.4','6.2.4. Data e assinatura do responsável.').
clause_of('c319_2022_et_0039','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0039','et_ocs_319_2022',paragraphs([39])).
et_provenance_page('c319_2022_et_0039','et_ocs_319_2022',pages([25])).
et_source_paragraph('et_ocs_319_2022',40,'6.2.5. Prazo de validade da proposta.').
et_source_item('et_ocs_319_2022',40,'6.2.5').
et_source_location('et_ocs_319_2022',40,pages([25])).
et_specification('et_ocs_319_2022',40,'nas_storage_maintenance','documented_item','6.2.5. Prazo de validade da proposta.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0040','6.2.5','6.2.5. Prazo de validade da proposta.').
clause_of('c319_2022_et_0040','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0040','et_ocs_319_2022',paragraphs([40])).
et_provenance_page('c319_2022_et_0040','et_ocs_319_2022',pages([25])).
et_source_paragraph('et_ocs_319_2022',41,'6.2.6. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital.').
et_source_item('et_ocs_319_2022',41,'6.2.6').
et_source_location('et_ocs_319_2022',41,pages([25])).
et_specification('et_ocs_319_2022',41,'nas_storage_maintenance','documented_item','6.2.6. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0041','6.2.6','6.2.6. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital.').
clause_of('c319_2022_et_0041','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0041','et_ocs_319_2022',paragraphs([41])).
et_provenance_page('c319_2022_et_0041','et_ocs_319_2022',pages([25])).
et_source_paragraph('et_ocs_319_2022',42,'6.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_source_item('et_ocs_319_2022',42,'6.3').
et_source_location('et_ocs_319_2022',42,pages([25])).
et_specification('et_ocs_319_2022',42,'nas_storage_maintenance','documented_item','6.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0042','6.3','6.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
clause_of('c319_2022_et_0042','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0042','et_ocs_319_2022',paragraphs([42])).
et_provenance_page('c319_2022_et_0042','et_ocs_319_2022',pages([25])).
et_source_paragraph('et_ocs_319_2022',43,'6.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_source_item('et_ocs_319_2022',43,'6.4').
et_source_location('et_ocs_319_2022',43,pages([25])).
et_specification('et_ocs_319_2022',43,'nas_storage_maintenance','documented_item','6.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0043','6.4','6.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
clause_of('c319_2022_et_0043','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0043','et_ocs_319_2022',paragraphs([43])).
et_provenance_page('c319_2022_et_0043','et_ocs_319_2022',pages([25])).
et_source_paragraph('et_ocs_319_2022',44,'6.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_319_2022',44,'6.5').
et_source_location('et_ocs_319_2022',44,pages([25])).
et_specification('et_ocs_319_2022',44,'nas_storage_maintenance','documented_item','6.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0044','6.5','6.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c319_2022_et_0044','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0044','et_ocs_319_2022',paragraphs([44])).
et_provenance_page('c319_2022_et_0044','et_ocs_319_2022',pages([25])).
et_source_paragraph('et_ocs_319_2022',45,'6.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
et_source_item('et_ocs_319_2022',45,'6.6').
et_source_location('et_ocs_319_2022',45,pages([25])).
et_specification('et_ocs_319_2022',45,'nas_storage_maintenance','documented_item','6.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0045','6.6','6.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
clause_of('c319_2022_et_0045','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0045','et_ocs_319_2022',paragraphs([45])).
et_provenance_page('c319_2022_et_0045','et_ocs_319_2022',pages([25])).
et_source_paragraph('et_ocs_319_2022',46,'6.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_source_item('et_ocs_319_2022',46,'6.7').
et_source_location('et_ocs_319_2022',46,pages([26])).
et_specification('et_ocs_319_2022',46,'nas_storage_maintenance','documented_item','6.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0046','6.7','6.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
clause_of('c319_2022_et_0046','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0046','et_ocs_319_2022',paragraphs([46])).
et_provenance_page('c319_2022_et_0046','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',47,'6.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_source_item('et_ocs_319_2022',47,'6.8').
et_source_location('et_ocs_319_2022',47,pages([26])).
et_specification('et_ocs_319_2022',47,'nas_storage_maintenance','documented_item','6.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0047','6.8','6.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
clause_of('c319_2022_et_0047','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0047','et_ocs_319_2022',paragraphs([47])).
et_provenance_page('c319_2022_et_0047','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',48,'6.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
et_source_item('et_ocs_319_2022',48,'6.9').
et_source_location('et_ocs_319_2022',48,pages([26])).
et_specification('et_ocs_319_2022',48,'nas_storage_maintenance','documented_item','6.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0048','6.9','6.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
clause_of('c319_2022_et_0048','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0048','et_ocs_319_2022',paragraphs([48])).
et_provenance_page('c319_2022_et_0048','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',49,'6.10. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_source_item('et_ocs_319_2022',49,'6.10').
et_source_location('et_ocs_319_2022',49,pages([26])).
et_specification('et_ocs_319_2022',49,'nas_storage_maintenance','documented_item','6.10. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0049','6.10','6.10. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
clause_of('c319_2022_et_0049','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0049','et_ocs_319_2022',paragraphs([49])).
et_provenance_page('c319_2022_et_0049','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',50,'6.10.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
et_source_item('et_ocs_319_2022',50,'6.10.1').
et_source_location('et_ocs_319_2022',50,pages([26])).
et_specification('et_ocs_319_2022',50,'nas_storage_maintenance','documented_item','6.10.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0050','6.10.1','6.10.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
clause_of('c319_2022_et_0050','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0050','et_ocs_319_2022',paragraphs([50])).
et_provenance_page('c319_2022_et_0050','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',51,'6.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Anexo V do Edital.').
et_source_item('et_ocs_319_2022',51,'6.10.2').
et_source_location('et_ocs_319_2022',51,pages([26])).
et_specification('et_ocs_319_2022',51,'nas_storage_maintenance','documented_item','6.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Anexo V do Edital.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0051','6.10.2','6.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Anexo V do Edital.').
clause_of('c319_2022_et_0051','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0051','et_ocs_319_2022',paragraphs([51])).
et_provenance_page('c319_2022_et_0051','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',52,'6.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_source_item('et_ocs_319_2022',52,'6.11').
et_source_location('et_ocs_319_2022',52,pages([26])).
et_specification('et_ocs_319_2022',52,'nas_storage_maintenance','documented_item','6.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0052','6.11','6.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
clause_of('c319_2022_et_0052','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0052','et_ocs_319_2022',paragraphs([52])).
et_provenance_page('c319_2022_et_0052','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',53,'7. REQUISITOS PARA HABILITAÇÃO').
et_source_item('et_ocs_319_2022',53,'7').
et_source_location('et_ocs_319_2022',53,pages([26])).
et_specification('et_ocs_319_2022',53,'nas_storage_maintenance','documented_item','7. REQUISITOS PARA HABILITAÇÃO').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0053','7','7. REQUISITOS PARA HABILITAÇÃO').
clause_of('c319_2022_et_0053','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0053','et_ocs_319_2022',paragraphs([53])).
et_provenance_page('c319_2022_et_0053','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',54,'7.1. Deverá ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa de maneira satisfatória objeto da mesma natureza ou similar ao da presente licitação.').
et_source_item('et_ocs_319_2022',54,'7.1').
et_source_location('et_ocs_319_2022',54,pages([26])).
et_specification('et_ocs_319_2022',54,'nas_storage_maintenance','documented_item','7.1. Deverá ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa de maneira satisfatória objeto da mesma natureza ou similar ao da presente licitação.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0054','7.1','7.1. Deverá ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa de maneira satisfatória objeto da mesma natureza ou similar ao da presente licitação.').
clause_of('c319_2022_et_0054','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0054','et_ocs_319_2022',paragraphs([54])).
et_provenance_page('c319_2022_et_0054','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',55,'7.1.1. Consideram-se objetos da mesma natureza ou similares ao da presente licitação a prestação de serviço de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 dispositivo de armazenamento de dados tipo NAS (Network Attached Storage) ou SAN (Storage Area Network) do fabricante DELL/EMC.').
et_source_item('et_ocs_319_2022',55,'7.1.1').
et_source_location('et_ocs_319_2022',55,pages([26])).
et_specification('et_ocs_319_2022',55,'nas_storage_maintenance','documented_item','7.1.1. Consideram-se objetos da mesma natureza ou similares ao da presente licitação a prestação de serviço de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 dispositivo de armazenamento de dados tipo NAS (Network Attached Storage) ou SAN (Storage Area Network) do fabricante DELL/EMC.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0055','7.1.1','7.1.1. Consideram-se objetos da mesma natureza ou similares ao da presente licitação a prestação de serviço de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 dispositivo de armazenamento de dados tipo NAS (Network Attached Storage) ou SAN (Storage Area Network) do fabricante DELL/EMC.').
clause_of('c319_2022_et_0055','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0055','et_ocs_319_2022',paragraphs([55])).
et_provenance_page('c319_2022_et_0055','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',56,'7.2. O atestado deverá conter as seguintes informações mínimas:').
et_source_item('et_ocs_319_2022',56,'7.2').
et_source_location('et_ocs_319_2022',56,pages([26])).
et_specification('et_ocs_319_2022',56,'nas_storage_maintenance','documented_item','7.2. O atestado deverá conter as seguintes informações mínimas:').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0056','7.2','7.2. O atestado deverá conter as seguintes informações mínimas:').
clause_of('c319_2022_et_0056','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0056','et_ocs_319_2022',paragraphs([56])).
et_provenance_page('c319_2022_et_0056','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',57,'7.2.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
et_source_item('et_ocs_319_2022',57,'7.2.1').
et_source_location('et_ocs_319_2022',57,pages([26])).
et_specification('et_ocs_319_2022',57,'nas_storage_maintenance','documented_item','7.2.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0057','7.2.1','7.2.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
clause_of('c319_2022_et_0057','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0057','et_ocs_319_2022',paragraphs([57])).
et_provenance_page('c319_2022_et_0057','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',58,'7.2.2. Identificação (Nome, cargo/função) e forma de contato (telefone ou e-mail) do representante da sociedade atestante que vier a assinar o atestado, a fim de que o BNDES possa com ele manter contato;').
et_source_item('et_ocs_319_2022',58,'7.2.2').
et_source_location('et_ocs_319_2022',58,pages([26])).
et_specification('et_ocs_319_2022',58,'nas_storage_maintenance','documented_item','7.2.2. Identificação (Nome, cargo/função) e forma de contato (telefone ou e-mail) do representante da sociedade atestante que vier a assinar o atestado, a fim de que o BNDES possa com ele manter contato;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0058','7.2.2','7.2.2. Identificação (Nome, cargo/função) e forma de contato (telefone ou e-mail) do representante da sociedade atestante que vier a assinar o atestado, a fim de que o BNDES possa com ele manter contato;').
clause_of('c319_2022_et_0058','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0058','et_ocs_319_2022',paragraphs([58])).
et_provenance_page('c319_2022_et_0058','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',59,'7.2.3. O período de execução do serviço;').
et_source_item('et_ocs_319_2022',59,'7.2.3').
et_source_location('et_ocs_319_2022',59,pages([26])).
et_specification('et_ocs_319_2022',59,'nas_storage_maintenance','documented_item','7.2.3. O período de execução do serviço;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0059','7.2.3','7.2.3. O período de execução do serviço;').
clause_of('c319_2022_et_0059','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0059','et_ocs_319_2022',paragraphs([59])).
et_provenance_page('c319_2022_et_0059','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',60,'7.2.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
et_source_item('et_ocs_319_2022',60,'7.2.4').
et_source_location('et_ocs_319_2022',60,pages([26])).
et_specification('et_ocs_319_2022',60,'nas_storage_maintenance','documented_item','7.2.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0060','7.2.4','7.2.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
clause_of('c319_2022_et_0060','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0060','et_ocs_319_2022',paragraphs([60])).
et_provenance_page('c319_2022_et_0060','et_ocs_319_2022',pages([26])).
et_source_paragraph('et_ocs_319_2022',61,'7.2.5. Data da emissão do atestado; e').
et_source_item('et_ocs_319_2022',61,'7.2.5').
et_source_location('et_ocs_319_2022',61,pages([27])).
et_specification('et_ocs_319_2022',61,'nas_storage_maintenance','documented_item','7.2.5. Data da emissão do atestado; e').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0061','7.2.5','7.2.5. Data da emissão do atestado; e').
clause_of('c319_2022_et_0061','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0061','et_ocs_319_2022',paragraphs([61])).
et_provenance_page('c319_2022_et_0061','et_ocs_319_2022',pages([27])).
et_source_paragraph('et_ocs_319_2022',62,'7.2.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s).').
et_source_item('et_ocs_319_2022',62,'7.2.6').
et_source_location('et_ocs_319_2022',62,pages([27])).
et_specification('et_ocs_319_2022',62,'nas_storage_maintenance','documented_item','7.2.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s).').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0062','7.2.6','7.2.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s).').
clause_of('c319_2022_et_0062','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0062','et_ocs_319_2022',paragraphs([62])).
et_provenance_page('c319_2022_et_0062','et_ocs_319_2022',pages([27])).
et_source_paragraph('et_ocs_319_2022',63,'7.3. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
et_source_item('et_ocs_319_2022',63,'7.3').
et_source_location('et_ocs_319_2022',63,pages([27])).
et_specification('et_ocs_319_2022',63,'nas_storage_maintenance','documented_item','7.3. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0063','7.3','7.3. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
clause_of('c319_2022_et_0063','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0063','et_ocs_319_2022',paragraphs([63])).
et_provenance_page('c319_2022_et_0063','et_ocs_319_2022',pages([27])).
et_source_paragraph('et_ocs_319_2022',64,'8. SERVIÇO DE SUPORTE TÉCNICO E ATUALIZAÇÃO').
et_source_item('et_ocs_319_2022',64,'8').
et_source_location('et_ocs_319_2022',64,pages([27])).
et_specification('et_ocs_319_2022',64,'nas_storage_maintenance','documented_item','8. SERVIÇO DE SUPORTE TÉCNICO E ATUALIZAÇÃO').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0064','8','8. SERVIÇO DE SUPORTE TÉCNICO E ATUALIZAÇÃO').
clause_of('c319_2022_et_0064','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0064','et_ocs_319_2022',paragraphs([64])).
et_provenance_page('c319_2022_et_0064','et_ocs_319_2022',pages([27])).
et_source_paragraph('et_ocs_319_2022',65,'8.1. O serviço de suporte técnico deverá iniciar-se a partir de 19/01/2023, ou da data de assinatura do Contrato, o que ocorrer por último.').
et_source_item('et_ocs_319_2022',65,'8.1').
et_source_location('et_ocs_319_2022',65,pages([27])).
et_specification('et_ocs_319_2022',65,'nas_storage_maintenance','documented_item','8.1. O serviço de suporte técnico deverá iniciar-se a partir de 19/01/2023, ou da data de assinatura do Contrato, o que ocorrer por último.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0065','8.1','8.1. O serviço de suporte técnico deverá iniciar-se a partir de 19/01/2023, ou da data de assinatura do Contrato, o que ocorrer por último.').
clause_of('c319_2022_et_0065','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0065','et_ocs_319_2022',paragraphs([65])).
et_provenance_page('c319_2022_et_0065','et_ocs_319_2022',pages([27])).
et_source_paragraph('et_ocs_319_2022',66,'8.2. O serviço de suporte técnico abrangerá todos os hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 9.').
et_source_item('et_ocs_319_2022',66,'8.2').
et_source_location('et_ocs_319_2022',66,pages([27])).
et_specification('et_ocs_319_2022',66,'nas_storage_maintenance','documented_item','8.2. O serviço de suporte técnico abrangerá todos os hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 9.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0066','8.2','8.2. O serviço de suporte técnico abrangerá todos os hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 9.').
clause_of('c319_2022_et_0066','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0066','et_ocs_319_2022',paragraphs([66])).
et_provenance_page('c319_2022_et_0066','et_ocs_319_2022',pages([27])).
et_source_paragraph('et_ocs_319_2022',67,'8.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
et_source_item('et_ocs_319_2022',67,'8.2.1').
et_source_location('et_ocs_319_2022',67,pages([27])).
et_specification('et_ocs_319_2022',67,'nas_storage_maintenance','documented_item','8.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0067','8.2.1','8.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
clause_of('c319_2022_et_0067','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0067','et_ocs_319_2022',paragraphs([67])).
et_provenance_page('c319_2022_et_0067','et_ocs_319_2022',pages([27])).
et_source_paragraph('et_ocs_319_2022',68,'8.2.2. Não é obrigatória a contratação do suporte do fabricante do equipamento.').
et_source_item('et_ocs_319_2022',68,'8.2.2').
et_source_location('et_ocs_319_2022',68,pages([27])).
et_specification('et_ocs_319_2022',68,'nas_storage_maintenance','documented_item','8.2.2. Não é obrigatória a contratação do suporte do fabricante do equipamento.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0068','8.2.2','8.2.2. Não é obrigatória a contratação do suporte do fabricante do equipamento.').
clause_of('c319_2022_et_0068','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0068','et_ocs_319_2022',paragraphs([68])).
et_provenance_page('c319_2022_et_0068','et_ocs_319_2022',pages([27])).
et_source_paragraph('et_ocs_319_2022',69,'8.3. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
et_source_item('et_ocs_319_2022',69,'8.3').
et_source_location('et_ocs_319_2022',69,pages([27])).
et_specification('et_ocs_319_2022',69,'nas_storage_maintenance','documented_item','8.3. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0069','8.3','8.3. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
clause_of('c319_2022_et_0069','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0069','et_ocs_319_2022',paragraphs([69])).
et_provenance_page('c319_2022_et_0069','et_ocs_319_2022',pages([27])).
et_source_paragraph('et_ocs_319_2022',70,'8.4. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação.').
et_source_item('et_ocs_319_2022',70,'8.4').
et_source_location('et_ocs_319_2022',70,pages([27])).
et_specification('et_ocs_319_2022',70,'nas_storage_maintenance','documented_item','8.4. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0070','8.4','8.4. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação.').
clause_of('c319_2022_et_0070','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0070','et_ocs_319_2022',paragraphs([70])).
et_provenance_page('c319_2022_et_0070','et_ocs_319_2022',pages([27])).
et_source_paragraph('et_ocs_319_2022',71,'8.5. A contratada arcará com todas as despesas com seus técnicos.').
et_source_item('et_ocs_319_2022',71,'8.5').
et_source_location('et_ocs_319_2022',71,pages([27])).
et_specification('et_ocs_319_2022',71,'nas_storage_maintenance','documented_item','8.5. A contratada arcará com todas as despesas com seus técnicos.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0071','8.5','8.5. A contratada arcará com todas as despesas com seus técnicos.').
clause_of('c319_2022_et_0071','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0071','et_ocs_319_2022',paragraphs([71])).
et_provenance_page('c319_2022_et_0071','et_ocs_319_2022',pages([27])).
et_source_paragraph('et_ocs_319_2022',72,'8.6. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
et_source_item('et_ocs_319_2022',72,'8.6').
et_source_location('et_ocs_319_2022',72,pages([27])).
et_specification('et_ocs_319_2022',72,'nas_storage_maintenance','documented_item','8.6. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0072','8.6','8.6. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
clause_of('c319_2022_et_0072','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0072','et_ocs_319_2022',paragraphs([72])).
et_provenance_page('c319_2022_et_0072','et_ocs_319_2022',pages([27])).
et_source_paragraph('et_ocs_319_2022',73,'8.6.1. Manutenção preventiva e corretiva dos componentes da solução;').
et_source_item('et_ocs_319_2022',73,'8.6.1').
et_source_location('et_ocs_319_2022',73,pages([27])).
et_specification('et_ocs_319_2022',73,'nas_storage_maintenance','documented_item','8.6.1. Manutenção preventiva e corretiva dos componentes da solução;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0073','8.6.1','8.6.1. Manutenção preventiva e corretiva dos componentes da solução;').
clause_of('c319_2022_et_0073','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0073','et_ocs_319_2022',paragraphs([73])).
et_provenance_page('c319_2022_et_0073','et_ocs_319_2022',pages([27])).
et_source_paragraph('et_ocs_319_2022',74,'8.6.2. Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 componentes da solução, reconfiguração da solução e otimização de configurações, etc.;').
et_source_item('et_ocs_319_2022',74,'8.6.2').
et_source_location('et_ocs_319_2022',74,pages([27,28])).
et_specification('et_ocs_319_2022',74,'nas_storage_maintenance','documented_item','8.6.2. Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 componentes da solução, reconfiguração da solução e otimização de configurações, etc.;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0074','8.6.2','8.6.2. Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 componentes da solução, reconfiguração da solução e otimização de configurações, etc.;').
clause_of('c319_2022_et_0074','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0074','et_ocs_319_2022',paragraphs([74])).
et_provenance_page('c319_2022_et_0074','et_ocs_319_2022',pages([27,28])).
et_source_paragraph('et_ocs_319_2022',75,'8.6.3. Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, desde que disponibilizados publicamente pelo fabricante para a solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução que foram disponibilizados publicamente pelo fabricante, nas instalações do BNDES.').
et_source_item('et_ocs_319_2022',75,'8.6.3').
et_source_location('et_ocs_319_2022',75,pages([28])).
et_specification('et_ocs_319_2022',75,'nas_storage_maintenance','documented_item','8.6.3. Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, desde que disponibilizados publicamente pelo fabricante para a solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução que foram disponibilizados publicamente pelo fabricante, nas instalações do BNDES.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0075','8.6.3','8.6.3. Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, desde que disponibilizados publicamente pelo fabricante para a solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução que foram disponibilizados publicamente pelo fabricante, nas instalações do BNDES.').
clause_of('c319_2022_et_0075','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0075','et_ocs_319_2022',paragraphs([75])).
et_provenance_page('c319_2022_et_0075','et_ocs_319_2022',pages([28])).
et_source_paragraph('et_ocs_319_2022',76,'8.6.4. Resolução de dúvidas e fornecimento de esclarecimentos relativos à Utilização e configuração das funcionalidades dos componentes da solução;').
et_source_item('et_ocs_319_2022',76,'8.6.4').
et_source_location('et_ocs_319_2022',76,pages([28])).
et_specification('et_ocs_319_2022',76,'nas_storage_maintenance','documented_item','8.6.4. Resolução de dúvidas e fornecimento de esclarecimentos relativos à Utilização e configuração das funcionalidades dos componentes da solução;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0076','8.6.4','8.6.4. Resolução de dúvidas e fornecimento de esclarecimentos relativos à Utilização e configuração das funcionalidades dos componentes da solução;').
clause_of('c319_2022_et_0076','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0076','et_ocs_319_2022',paragraphs([76])).
et_provenance_page('c319_2022_et_0076','et_ocs_319_2022',pages([28])).
et_source_paragraph('et_ocs_319_2022',77,'8.6.5. Resolução de problemas relativos ao desempenho dos componentes da solução.').
et_source_item('et_ocs_319_2022',77,'8.6.5').
et_source_location('et_ocs_319_2022',77,pages([28])).
et_specification('et_ocs_319_2022',77,'nas_storage_maintenance','documented_item','8.6.5. Resolução de problemas relativos ao desempenho dos componentes da solução.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0077','8.6.5','8.6.5. Resolução de problemas relativos ao desempenho dos componentes da solução.').
clause_of('c319_2022_et_0077','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0077','et_ocs_319_2022',paragraphs([77])).
et_provenance_page('c319_2022_et_0077','et_ocs_319_2022',pages([28])).
et_source_paragraph('et_ocs_319_2022',78,'8.7. Mediante solicitação do BNDES, ao final do contrato, deverá ser realizado o apagamento de todos os dados do subsistema de armazenamento em NAS de forma segura com objetivo de impossibilitar posteriormente a recuperação dos dados e permitir a desativação do subsistema de armazenamento. Ao final do processo deve ser gerado um relatório detalhando o método utilizado para o apagamento dos dados e o escopo dos dados removidos.').
et_source_item('et_ocs_319_2022',78,'8.7').
et_source_location('et_ocs_319_2022',78,pages([28])).
et_specification('et_ocs_319_2022',78,'nas_storage_maintenance','documented_item','8.7. Mediante solicitação do BNDES, ao final do contrato, deverá ser realizado o apagamento de todos os dados do subsistema de armazenamento em NAS de forma segura com objetivo de impossibilitar posteriormente a recuperação dos dados e permitir a desativação do subsistema de armazenamento. Ao final do processo deve ser gerado um relatório detalhando o método utilizado para o apagamento dos dados e o escopo dos dados removidos.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0078','8.7','8.7. Mediante solicitação do BNDES, ao final do contrato, deverá ser realizado o apagamento de todos os dados do subsistema de armazenamento em NAS de forma segura com objetivo de impossibilitar posteriormente a recuperação dos dados e permitir a desativação do subsistema de armazenamento. Ao final do processo deve ser gerado um relatório detalhando o método utilizado para o apagamento dos dados e o escopo dos dados removidos.').
clause_of('c319_2022_et_0078','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0078','et_ocs_319_2022',paragraphs([78])).
et_provenance_page('c319_2022_et_0078','et_ocs_319_2022',pages([28])).
et_source_paragraph('et_ocs_319_2022',79,'8.7.1. Sempre que um disco do subsistema de armazenamento for trocado, também deverá ser realizado o apagamento de todos os dados do disco removido da mesma forma, incluindo no final a geração do relatório para o apagamento realizado.').
et_source_item('et_ocs_319_2022',79,'8.7.1').
et_source_location('et_ocs_319_2022',79,pages([28])).
et_specification('et_ocs_319_2022',79,'nas_storage_maintenance','documented_item','8.7.1. Sempre que um disco do subsistema de armazenamento for trocado, também deverá ser realizado o apagamento de todos os dados do disco removido da mesma forma, incluindo no final a geração do relatório para o apagamento realizado.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0079','8.7.1','8.7.1. Sempre que um disco do subsistema de armazenamento for trocado, também deverá ser realizado o apagamento de todos os dados do disco removido da mesma forma, incluindo no final a geração do relatório para o apagamento realizado.').
clause_of('c319_2022_et_0079','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0079','et_ocs_319_2022',paragraphs([79])).
et_provenance_page('c319_2022_et_0079','et_ocs_319_2022',pages([28])).
et_source_paragraph('et_ocs_319_2022',80,'8.8. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos subsistemas de armazenamento em NAS, parcialmente ou em sua totalidade, para outra localidade no Rio de Janeiro, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução.').
et_source_item('et_ocs_319_2022',80,'8.8').
et_source_location('et_ocs_319_2022',80,pages([28])).
et_specification('et_ocs_319_2022',80,'nas_storage_maintenance','documented_item','8.8. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos subsistemas de armazenamento em NAS, parcialmente ou em sua totalidade, para outra localidade no Rio de Janeiro, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0080','8.8','8.8. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos subsistemas de armazenamento em NAS, parcialmente ou em sua totalidade, para outra localidade no Rio de Janeiro, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução.').
clause_of('c319_2022_et_0080','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0080','et_ocs_319_2022',paragraphs([80])).
et_provenance_page('c319_2022_et_0080','et_ocs_319_2022',pages([28])).
et_source_paragraph('et_ocs_319_2022',81,'8.8.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação.').
et_source_item('et_ocs_319_2022',81,'8.8.1').
et_source_location('et_ocs_319_2022',81,pages([28])).
et_specification('et_ocs_319_2022',81,'nas_storage_maintenance','documented_item','8.8.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0081','8.8.1','8.8.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação.').
clause_of('c319_2022_et_0081','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0081','et_ocs_319_2022',paragraphs([81])).
et_provenance_page('c319_2022_et_0081','et_ocs_319_2022',pages([28])).
et_source_paragraph('et_ocs_319_2022',82,'8.8.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade.').
et_source_item('et_ocs_319_2022',82,'8.8.2').
et_source_location('et_ocs_319_2022',82,pages([28])).
et_specification('et_ocs_319_2022',82,'nas_storage_maintenance','documented_item','8.8.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0082','8.8.2','8.8.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade.').
clause_of('c319_2022_et_0082','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0082','et_ocs_319_2022',paragraphs([82])).
et_provenance_page('c319_2022_et_0082','et_ocs_319_2022',pages([28])).
et_source_paragraph('et_ocs_319_2022',83,'8.8.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
et_source_item('et_ocs_319_2022',83,'8.8.3').
et_source_location('et_ocs_319_2022',83,pages([28])).
et_specification('et_ocs_319_2022',83,'nas_storage_maintenance','documented_item','8.8.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0083','8.8.3','8.8.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
clause_of('c319_2022_et_0083','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0083','et_ocs_319_2022',paragraphs([83])).
et_provenance_page('c319_2022_et_0083','et_ocs_319_2022',pages([28])).
et_source_paragraph('et_ocs_319_2022',84,'8.9. Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
et_source_item('et_ocs_319_2022',84,'8.9').
et_source_location('et_ocs_319_2022',84,pages([29])).
et_specification('et_ocs_319_2022',84,'nas_storage_maintenance','documented_item','8.9. Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0084','8.9','8.9. Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
clause_of('c319_2022_et_0084','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0084','et_ocs_319_2022',paragraphs([84])).
et_provenance_page('c319_2022_et_0084','et_ocs_319_2022',pages([29])).
et_source_paragraph('et_ocs_319_2022',85,'8.10. Caso seja necessária a troca de algum equipamento ou peça defeituosa, deverá ser entregue ao BNDES, em caráter definitivo, equipamento ou peça nova com características iguais ou superiores;').
et_source_item('et_ocs_319_2022',85,'8.10').
et_source_location('et_ocs_319_2022',85,pages([29])).
et_specification('et_ocs_319_2022',85,'nas_storage_maintenance','documented_item','8.10. Caso seja necessária a troca de algum equipamento ou peça defeituosa, deverá ser entregue ao BNDES, em caráter definitivo, equipamento ou peça nova com características iguais ou superiores;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0085','8.10','8.10. Caso seja necessária a troca de algum equipamento ou peça defeituosa, deverá ser entregue ao BNDES, em caráter definitivo, equipamento ou peça nova com características iguais ou superiores;').
clause_of('c319_2022_et_0085','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0085','et_ocs_319_2022',paragraphs([85])).
et_provenance_page('c319_2022_et_0085','et_ocs_319_2022',pages([29])).
et_source_paragraph('et_ocs_319_2022',86,'8.11. O equipamento ou peça que vier a substituir um equipamento ou peça do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento ou peça que foi substituído;').
et_source_item('et_ocs_319_2022',86,'8.11').
et_source_location('et_ocs_319_2022',86,pages([29])).
et_specification('et_ocs_319_2022',86,'nas_storage_maintenance','documented_item','8.11. O equipamento ou peça que vier a substituir um equipamento ou peça do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento ou peça que foi substituído;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0086','8.11','8.11. O equipamento ou peça que vier a substituir um equipamento ou peça do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento ou peça que foi substituído;').
clause_of('c319_2022_et_0086','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0086','et_ocs_319_2022',paragraphs([86])).
et_provenance_page('c319_2022_et_0086','et_ocs_319_2022',pages([29])).
et_source_paragraph('et_ocs_319_2022',87,'8.12. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES.').
et_source_item('et_ocs_319_2022',87,'8.12').
et_source_location('et_ocs_319_2022',87,pages([29])).
et_specification('et_ocs_319_2022',87,'nas_storage_maintenance','documented_item','8.12. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0087','8.12','8.12. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES.').
clause_of('c319_2022_et_0087','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0087','et_ocs_319_2022',paragraphs([87])).
et_provenance_page('c319_2022_et_0087','et_ocs_319_2022',pages([29])).
et_source_paragraph('et_ocs_319_2022',88,'8.12.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
et_source_item('et_ocs_319_2022',88,'8.12.1').
et_source_location('et_ocs_319_2022',88,pages([29])).
et_specification('et_ocs_319_2022',88,'nas_storage_maintenance','documented_item','8.12.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0088','8.12.1','8.12.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
clause_of('c319_2022_et_0088','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0088','et_ocs_319_2022',paragraphs([88])).
et_provenance_page('c319_2022_et_0088','et_ocs_319_2022',pages([29])).
et_source_paragraph('et_ocs_319_2022',89,'8.13. A Contratada será responsável pelos serviços de transporte e remessa necessários, seja na remoção de equipamentos ou peças defeituosas ou no envio de equipamentos ou peças novas para substituição;').
et_source_item('et_ocs_319_2022',89,'8.13').
et_source_location('et_ocs_319_2022',89,pages([29])).
et_specification('et_ocs_319_2022',89,'nas_storage_maintenance','documented_item','8.13. A Contratada será responsável pelos serviços de transporte e remessa necessários, seja na remoção de equipamentos ou peças defeituosas ou no envio de equipamentos ou peças novas para substituição;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0089','8.13','8.13. A Contratada será responsável pelos serviços de transporte e remessa necessários, seja na remoção de equipamentos ou peças defeituosas ou no envio de equipamentos ou peças novas para substituição;').
clause_of('c319_2022_et_0089','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0089','et_ocs_319_2022',paragraphs([89])).
et_provenance_page('c319_2022_et_0089','et_ocs_319_2022',pages([29])).
et_source_paragraph('et_ocs_319_2022',90,'8.14. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
et_source_item('et_ocs_319_2022',90,'8.14').
et_source_location('et_ocs_319_2022',90,pages([29])).
et_specification('et_ocs_319_2022',90,'nas_storage_maintenance','documented_item','8.14. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0090','8.14','8.14. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
clause_of('c319_2022_et_0090','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0090','et_ocs_319_2022',paragraphs([90])).
et_provenance_page('c319_2022_et_0090','et_ocs_319_2022',pages([29])).
et_source_paragraph('et_ocs_319_2022',91,'8.14.1. Número do chamado;').
et_source_item('et_ocs_319_2022',91,'8.14.1').
et_source_location('et_ocs_319_2022',91,pages([29])).
et_specification('et_ocs_319_2022',91,'nas_storage_maintenance','documented_item','8.14.1. Número do chamado;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0091','8.14.1','8.14.1. Número do chamado;').
clause_of('c319_2022_et_0091','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0091','et_ocs_319_2022',paragraphs([91])).
et_provenance_page('c319_2022_et_0091','et_ocs_319_2022',pages([29])).
et_source_paragraph('et_ocs_319_2022',92,'8.14.2. Data e hora do chamado;').
et_source_item('et_ocs_319_2022',92,'8.14.2').
et_source_location('et_ocs_319_2022',92,pages([29])).
et_specification('et_ocs_319_2022',92,'nas_storage_maintenance','documented_item','8.14.2. Data e hora do chamado;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0092','8.14.2','8.14.2. Data e hora do chamado;').
clause_of('c319_2022_et_0092','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0092','et_ocs_319_2022',paragraphs([92])).
et_provenance_page('c319_2022_et_0092','et_ocs_319_2022',pages([29])).
et_source_paragraph('et_ocs_319_2022',93,'8.14.3. Data e hora do início e do término do atendimento;').
et_source_item('et_ocs_319_2022',93,'8.14.3').
et_source_location('et_ocs_319_2022',93,pages([29])).
et_specification('et_ocs_319_2022',93,'nas_storage_maintenance','documented_item','8.14.3. Data e hora do início e do término do atendimento;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0093','8.14.3','8.14.3. Data e hora do início e do término do atendimento;').
clause_of('c319_2022_et_0093','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0093','et_ocs_319_2022',paragraphs([93])).
et_provenance_page('c319_2022_et_0093','et_ocs_319_2022',pages([29])).
et_source_paragraph('et_ocs_319_2022',94,'8.14.4. Identificação do defeito;').
et_source_item('et_ocs_319_2022',94,'8.14.4').
et_source_location('et_ocs_319_2022',94,pages([29])).
et_specification('et_ocs_319_2022',94,'nas_storage_maintenance','documented_item','8.14.4. Identificação do defeito;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0094','8.14.4','8.14.4. Identificação do defeito;').
clause_of('c319_2022_et_0094','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0094','et_ocs_319_2022',paragraphs([94])).
et_provenance_page('c319_2022_et_0094','et_ocs_319_2022',pages([29])).
et_source_paragraph('et_ocs_319_2022',95,'8.14.5. Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou;').
et_source_item('et_ocs_319_2022',95,'8.14.5').
et_source_location('et_ocs_319_2022',95,pages([29])).
et_specification('et_ocs_319_2022',95,'nas_storage_maintenance','documented_item','8.14.5. Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0095','8.14.5','8.14.5. Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou;').
clause_of('c319_2022_et_0095','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0095','et_ocs_319_2022',paragraphs([95])).
et_provenance_page('c319_2022_et_0095','et_ocs_319_2022',pages([29])).
et_source_paragraph('et_ocs_319_2022',96,'8.14.6. Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
et_source_item('et_ocs_319_2022',96,'8.14.6').
et_source_location('et_ocs_319_2022',96,pages([29])).
et_specification('et_ocs_319_2022',96,'nas_storage_maintenance','documented_item','8.14.6. Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0096','8.14.6','8.14.6. Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
clause_of('c319_2022_et_0096','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0096','et_ocs_319_2022',paragraphs([96])).
et_provenance_page('c319_2022_et_0096','et_ocs_319_2022',pages([29])).
et_source_paragraph('et_ocs_319_2022',97,'8.15. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
et_source_item('et_ocs_319_2022',97,'8.15').
et_source_location('et_ocs_319_2022',97,pages([29,30])).
et_specification('et_ocs_319_2022',97,'nas_storage_maintenance','documented_item','8.15. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0097','8.15','8.15. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
clause_of('c319_2022_et_0097','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0097','et_ocs_319_2022',paragraphs([97])).
et_provenance_page('c319_2022_et_0097','et_ocs_319_2022',pages([29,30])).
et_source_paragraph('et_ocs_319_2022',98,'8.16. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
et_source_item('et_ocs_319_2022',98,'8.16').
et_source_location('et_ocs_319_2022',98,pages([30])).
et_specification('et_ocs_319_2022',98,'nas_storage_maintenance','documented_item','8.16. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0098','8.16','8.16. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
clause_of('c319_2022_et_0098','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0098','et_ocs_319_2022',paragraphs([98])).
et_provenance_page('c319_2022_et_0098','et_ocs_319_2022',pages([30])).
et_source_paragraph('et_ocs_319_2022',99,'8.17. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 9.').
et_source_item('et_ocs_319_2022',99,'8.17').
et_source_location('et_ocs_319_2022',99,pages([30])).
et_specification('et_ocs_319_2022',99,'nas_storage_maintenance','documented_item','8.17. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 9.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0099','8.17','8.17. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 9.').
clause_of('c319_2022_et_0099','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0099','et_ocs_319_2022',paragraphs([99])).
et_provenance_page('c319_2022_et_0099','et_ocs_319_2022',pages([30])).
et_source_paragraph('et_ocs_319_2022',100,'8.18. O serviço de suporte técnico também será utilizado de forma automatizada nos equipamentos que possuírem recurso de call home, conforme detalhado nos itens a seguir.').
et_source_item('et_ocs_319_2022',100,'8.18').
et_source_location('et_ocs_319_2022',100,pages([30])).
et_specification('et_ocs_319_2022',100,'nas_storage_maintenance','documented_item','8.18. O serviço de suporte técnico também será utilizado de forma automatizada nos equipamentos que possuírem recurso de call home, conforme detalhado nos itens a seguir.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0100','8.18','8.18. O serviço de suporte técnico também será utilizado de forma automatizada nos equipamentos que possuírem recurso de call home, conforme detalhado nos itens a seguir.').
clause_of('c319_2022_et_0100','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0100','et_ocs_319_2022',paragraphs([100])).
et_provenance_page('c319_2022_et_0100','et_ocs_319_2022',pages([30])).
et_source_paragraph('et_ocs_319_2022',101,'8.19. Deverá ser configurada em conjunto com o BNDES a funcionalidade de acionamento automático do suporte técnico (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos subsistemas de armazenamento. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada.').
et_source_item('et_ocs_319_2022',101,'8.19').
et_source_location('et_ocs_319_2022',101,pages([30])).
et_specification('et_ocs_319_2022',101,'nas_storage_maintenance','documented_item','8.19. Deverá ser configurada em conjunto com o BNDES a funcionalidade de acionamento automático do suporte técnico (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos subsistemas de armazenamento. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0101','8.19','8.19. Deverá ser configurada em conjunto com o BNDES a funcionalidade de acionamento automático do suporte técnico (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos subsistemas de armazenamento. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada.').
clause_of('c319_2022_et_0101','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0101','et_ocs_319_2022',paragraphs([101])).
et_provenance_page('c319_2022_et_0101','et_ocs_319_2022',pages([30])).
et_source_paragraph('et_ocs_319_2022',102,'8.20. Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resposta que garanta os níveis de serviço detalhados no item 9.').
et_source_item('et_ocs_319_2022',102,'8.20').
et_source_location('et_ocs_319_2022',102,pages([30])).
et_specification('et_ocs_319_2022',102,'nas_storage_maintenance','documented_item','8.20. Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resposta que garanta os níveis de serviço detalhados no item 9.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0102','8.20','8.20. Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resposta que garanta os níveis de serviço detalhados no item 9.').
clause_of('c319_2022_et_0102','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0102','et_ocs_319_2022',paragraphs([102])).
et_provenance_page('c319_2022_et_0102','et_ocs_319_2022',pages([30])).
et_source_paragraph('et_ocs_319_2022',103,'9. NÍVEIS DE SERVIÇO (NS)').
et_source_item('et_ocs_319_2022',103,'9').
et_source_location('et_ocs_319_2022',103,pages([30])).
et_specification('et_ocs_319_2022',103,'nas_storage_maintenance','documented_item','9. NÍVEIS DE SERVIÇO (NS)').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0103','9','9. NÍVEIS DE SERVIÇO (NS)').
clause_of('c319_2022_et_0103','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0103','et_ocs_319_2022',paragraphs([103])).
et_provenance_page('c319_2022_et_0103','et_ocs_319_2022',pages([30])).
et_source_paragraph('et_ocs_319_2022',104,'9.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
et_source_item('et_ocs_319_2022',104,'9.1').
et_source_location('et_ocs_319_2022',104,pages([30])).
et_specification('et_ocs_319_2022',104,'nas_storage_maintenance','documented_item','9.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0104','9.1','9.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
clause_of('c319_2022_et_0104','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0104','et_ocs_319_2022',paragraphs([104])).
et_provenance_page('c319_2022_et_0104','et_ocs_319_2022',pages([30])).
et_source_paragraph('et_ocs_319_2022',105,'9.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas para o serviço de suporte técnico.').
et_source_item('et_ocs_319_2022',105,'9.2').
et_source_location('et_ocs_319_2022',105,pages([30])).
et_specification('et_ocs_319_2022',105,'nas_storage_maintenance','documented_item','9.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas para o serviço de suporte técnico.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0105','9.2','9.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas para o serviço de suporte técnico.').
clause_of('c319_2022_et_0105','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0105','et_ocs_319_2022',paragraphs([105])).
et_provenance_page('c319_2022_et_0105','et_ocs_319_2022',pages([30])).
et_source_paragraph('et_ocs_319_2022',106,'9.3. Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de resolução do chamado.').
et_source_item('et_ocs_319_2022',106,'9.3').
et_source_location('et_ocs_319_2022',106,pages([30])).
et_specification('et_ocs_319_2022',106,'nas_storage_maintenance','documented_item','9.3. Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de resolução do chamado.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0106','9.3','9.3. Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de resolução do chamado.').
clause_of('c319_2022_et_0106','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0106','et_ocs_319_2022',paragraphs([106])).
et_provenance_page('c319_2022_et_0106','et_ocs_319_2022',pages([30])).
et_source_paragraph('et_ocs_319_2022',107,'9.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 Severidade Descrição Tempo de resolução Falha crítica (ou risco iminente) que comprometa subsistema de armazenamento de dados em NAS incorrendo em: • Indisponibilidade (total ou parcial) do serviço. Disponibilidade: 24x7 • Desempenho excepcionalmente abaixo Início de atendimento: 2').
et_source_item('et_ocs_319_2022',107,'9.4').
et_source_location('et_ocs_319_2022',107,pages([30,31])).
et_specification('et_ocs_319_2022',107,'nas_storage_maintenance','documented_item','9.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 Severidade Descrição Tempo de resolução Falha crítica (ou risco iminente) que comprometa subsistema de armazenamento de dados em NAS incorrendo em: • Indisponibilidade (total ou parcial) do serviço. Disponibilidade: 24x7 • Desempenho excepcionalmente abaixo Início de atendimento: 2').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0107','9.4','9.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 Severidade Descrição Tempo de resolução Falha crítica (ou risco iminente) que comprometa subsistema de armazenamento de dados em NAS incorrendo em: • Indisponibilidade (total ou parcial) do serviço. Disponibilidade: 24x7 • Desempenho excepcionalmente abaixo Início de atendimento: 2').
clause_of('c319_2022_et_0107','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0107','et_ocs_319_2022',paragraphs([107])).
et_provenance_page('c319_2022_et_0107','et_ocs_319_2022',pages([30,31])).
et_source_paragraph('et_ocs_319_2022',108,'1. Crítica do usual que impossibilite horas (Presencial). o uso razoável do equipamento. Resolução: 8 horas • Indisponibilidade da corridas a partir do início replicação externa. do atendimento. • Falha que ocasione perda de dados e seja necessária a recuperação via cópia de segurança. Falha grave (ou risco iminente) que comprometa o subsistema de armazenamento de dados em NAS incorrendo em: • Falha de componente Disponibilidade: 24x7 redundante crítico (exceto disco) resultando na Início de atendimento: 6 formação de ponto único 2.Alta horas (Presencial). de falha. • Desempenho abaixo do Resolução: 24 horas esperado. corridas a partir do início • Utilização de disco do atendimento. sobressalente (spare) sem que haja outros sobressalentes disponíveis. Problemas com solução de contorno disponível e que não impactam o uso ou o desempenho do equipamento, como: Disponibilidade: 9x5 • Falha em canal de (horário comercial) comunicação redundante que não impacte o Início de atendimento 3.Média funcionamento. remoto: 1 dia útil. • Falha de unidade de disco redundante. Resolução: 5 dias úteis a • Utilização de disco partir do dia seguinte ao sobressalente (spare) atendimento. sendo que há outros sobressalentes disponíveis. Disponibilidade: 9x5 Outras falhas com impacto mínimo (horário comercial) ao equipamento, incluindo serviços').
et_source_item('et_ocs_319_2022',108,'1').
et_source_location('et_ocs_319_2022',108,pages([31])).
et_specification('et_ocs_319_2022',108,'nas_storage_maintenance','documented_item','1. Crítica do usual que impossibilite horas (Presencial). o uso razoável do equipamento. Resolução: 8 horas • Indisponibilidade da corridas a partir do início replicação externa. do atendimento. • Falha que ocasione perda de dados e seja necessária a recuperação via cópia de segurança. Falha grave (ou risco iminente) que comprometa o subsistema de armazenamento de dados em NAS incorrendo em: • Falha de componente Disponibilidade: 24x7 redundante crítico (exceto disco) resultando na Início de atendimento: 6 formação de ponto único 2.Alta horas (Presencial). de falha. • Desempenho abaixo do Resolução: 24 horas esperado. corridas a partir do início • Utilização de disco do atendimento. sobressalente (spare) sem que haja outros sobressalentes disponíveis. Problemas com solução de contorno disponível e que não impactam o uso ou o desempenho do equipamento, como: Disponibilidade: 9x5 • Falha em canal de (horário comercial) comunicação redundante que não impacte o Início de atendimento 3.Média funcionamento. remoto: 1 dia útil. • Falha de unidade de disco redundante. Resolução: 5 dias úteis a • Utilização de disco partir do dia seguinte ao sobressalente (spare) atendimento. sendo que há outros sobressalentes disponíveis. Disponibilidade: 9x5 Outras falhas com impacto mínimo (horário comercial) ao equipamento, incluindo serviços').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0108','1','1. Crítica do usual que impossibilite horas (Presencial). o uso razoável do equipamento. Resolução: 8 horas • Indisponibilidade da corridas a partir do início replicação externa. do atendimento. • Falha que ocasione perda de dados e seja necessária a recuperação via cópia de segurança. Falha grave (ou risco iminente) que comprometa o subsistema de armazenamento de dados em NAS incorrendo em: • Falha de componente Disponibilidade: 24x7 redundante crítico (exceto disco) resultando na Início de atendimento: 6 formação de ponto único 2.Alta horas (Presencial). de falha. • Desempenho abaixo do Resolução: 24 horas esperado. corridas a partir do início • Utilização de disco do atendimento. sobressalente (spare) sem que haja outros sobressalentes disponíveis. Problemas com solução de contorno disponível e que não impactam o uso ou o desempenho do equipamento, como: Disponibilidade: 9x5 • Falha em canal de (horário comercial) comunicação redundante que não impacte o Início de atendimento 3.Média funcionamento. remoto: 1 dia útil. • Falha de unidade de disco redundante. Resolução: 5 dias úteis a • Utilização de disco partir do dia seguinte ao sobressalente (spare) atendimento. sendo que há outros sobressalentes disponíveis. Disponibilidade: 9x5 Outras falhas com impacto mínimo (horário comercial) ao equipamento, incluindo serviços').
clause_of('c319_2022_et_0108','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0108','et_ocs_319_2022',paragraphs([108])).
et_provenance_page('c319_2022_et_0108','et_ocs_319_2022',pages([31])).
et_source_paragraph('et_ocs_319_2022',109,'4. Baixa de configuração. Resolução de Início de atendimento dúvidas e informações adicionais. remoto: 1 dia útil. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 Resolução: 7 dias úteis a partir do dia seguinte ao atendimento').
et_source_item('et_ocs_319_2022',109,'4').
et_source_location('et_ocs_319_2022',109,pages([31,32])).
et_specification('et_ocs_319_2022',109,'nas_storage_maintenance','documented_item','4. Baixa de configuração. Resolução de Início de atendimento dúvidas e informações adicionais. remoto: 1 dia útil. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 Resolução: 7 dias úteis a partir do dia seguinte ao atendimento').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0109','4','4. Baixa de configuração. Resolução de Início de atendimento dúvidas e informações adicionais. remoto: 1 dia útil. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 Resolução: 7 dias úteis a partir do dia seguinte ao atendimento').
clause_of('c319_2022_et_0109','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0109','et_ocs_319_2022',paragraphs([109])).
et_provenance_page('c319_2022_et_0109','et_ocs_319_2022',pages([31,32])).
et_source_paragraph('et_ocs_319_2022',110,'9.5. A tabela acima prevê os prazos limites para o início do atendimento e para a resolução de problemas. Caso o tratamento do incidente só seja possível presencialmente, tais como troca de peças, o tempo total de atendimento será sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web.').
et_source_item('et_ocs_319_2022',110,'9.5').
et_source_location('et_ocs_319_2022',110,pages([32])).
et_specification('et_ocs_319_2022',110,'nas_storage_maintenance','documented_item','9.5. A tabela acima prevê os prazos limites para o início do atendimento e para a resolução de problemas. Caso o tratamento do incidente só seja possível presencialmente, tais como troca de peças, o tempo total de atendimento será sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0110','9.5','9.5. A tabela acima prevê os prazos limites para o início do atendimento e para a resolução de problemas. Caso o tratamento do incidente só seja possível presencialmente, tais como troca de peças, o tempo total de atendimento será sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web.').
clause_of('c319_2022_et_0110','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0110','et_ocs_319_2022',paragraphs([110])).
et_provenance_page('c319_2022_et_0110','et_ocs_319_2022',pages([32])).
et_source_paragraph('et_ocs_319_2022',111,'9.6. Os tempos de resolução correspondem ao tempo decorrido entre o início do atendimento e o fechamento do chamado para a resolução do problema, entendida como a correção do sintoma, através da implementação de solução de contorno ou definitiva que possibilite o retorno da operação do equipamento.').
et_source_item('et_ocs_319_2022',111,'9.6').
et_source_location('et_ocs_319_2022',111,pages([32])).
et_specification('et_ocs_319_2022',111,'nas_storage_maintenance','documented_item','9.6. Os tempos de resolução correspondem ao tempo decorrido entre o início do atendimento e o fechamento do chamado para a resolução do problema, entendida como a correção do sintoma, através da implementação de solução de contorno ou definitiva que possibilite o retorno da operação do equipamento.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0111','9.6','9.6. Os tempos de resolução correspondem ao tempo decorrido entre o início do atendimento e o fechamento do chamado para a resolução do problema, entendida como a correção do sintoma, através da implementação de solução de contorno ou definitiva que possibilite o retorno da operação do equipamento.').
clause_of('c319_2022_et_0111','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0111','et_ocs_319_2022',paragraphs([111])).
et_provenance_page('c319_2022_et_0111','et_ocs_319_2022',pages([32])).
et_source_paragraph('et_ocs_319_2022',112,'9.7. Considera-se horário comercial aquele compreendido nos dias úteis entre 8h30 e 17h30, no horário de Brasília.').
et_source_item('et_ocs_319_2022',112,'9.7').
et_source_location('et_ocs_319_2022',112,pages([32])).
et_specification('et_ocs_319_2022',112,'nas_storage_maintenance','documented_item','9.7. Considera-se horário comercial aquele compreendido nos dias úteis entre 8h30 e 17h30, no horário de Brasília.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0112','9.7','9.7. Considera-se horário comercial aquele compreendido nos dias úteis entre 8h30 e 17h30, no horário de Brasília.').
clause_of('c319_2022_et_0112','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0112','et_ocs_319_2022',paragraphs([112])).
et_provenance_page('c319_2022_et_0112','et_ocs_319_2022',pages([32])).
et_source_paragraph('et_ocs_319_2022',113,'9.8. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 9.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo para resolução do chamado correspondente à faixa de prioridade determinada.').
et_source_item('et_ocs_319_2022',113,'9.8').
et_source_location('et_ocs_319_2022',113,pages([32])).
et_specification('et_ocs_319_2022',113,'nas_storage_maintenance','documented_item','9.8. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 9.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo para resolução do chamado correspondente à faixa de prioridade determinada.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0113','9.8','9.8. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 9.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo para resolução do chamado correspondente à faixa de prioridade determinada.').
clause_of('c319_2022_et_0113','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0113','et_ocs_319_2022',paragraphs([113])).
et_provenance_page('c319_2022_et_0113','et_ocs_319_2022',pages([32])).
et_source_paragraph('et_ocs_319_2022',114,'9.8.1. A contagem do tempo de resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_319_2022',114,'9.8.1').
et_source_location('et_ocs_319_2022',114,pages([32])).
et_specification('et_ocs_319_2022',114,'nas_storage_maintenance','documented_item','9.8.1. A contagem do tempo de resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0114','9.8.1','9.8.1. A contagem do tempo de resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c319_2022_et_0114','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0114','et_ocs_319_2022',paragraphs([114])).
et_provenance_page('c319_2022_et_0114','et_ocs_319_2022',pages([32])).
et_source_paragraph('et_ocs_319_2022',115,'9.8.2. A extensão do tempo de resolução do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_319_2022',115,'9.8.2').
et_source_location('et_ocs_319_2022',115,pages([32])).
et_specification('et_ocs_319_2022',115,'nas_storage_maintenance','documented_item','9.8.2. A extensão do tempo de resolução do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0115','9.8.2','9.8.2. A extensão do tempo de resolução do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c319_2022_et_0115','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0115','et_ocs_319_2022',paragraphs([115])).
et_provenance_page('c319_2022_et_0115','et_ocs_319_2022',pages([32])).
et_source_paragraph('et_ocs_319_2022',116,'9.8.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_319_2022',116,'9.8.3').
et_source_location('et_ocs_319_2022',116,pages([32])).
et_specification('et_ocs_319_2022',116,'nas_storage_maintenance','documented_item','9.8.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0116','9.8.3','9.8.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c319_2022_et_0116','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0116','et_ocs_319_2022',paragraphs([116])).
et_provenance_page('c319_2022_et_0116','et_ocs_319_2022',pages([32])).
et_source_paragraph('et_ocs_319_2022',117,'9.9. Na hipótese do não atendimento dos prazos estabelecidos no subitem 9.5 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 9.8, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 3% (três por cento) do pagamento referente CRÍTICA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 2% (dois por cento) do pagamento referente ALTA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 3% (dez por cento) do pagamento referente MÉDIA ao valor mensal do serviço por dia útil de atraso ou fração proporcional. Redução de 2% (cinco por cento) do pagamento referente BAIXA ao valor mensal do serviço por dia útil de atraso ou fração proporcional.').
et_source_item('et_ocs_319_2022',117,'9.9').
et_source_location('et_ocs_319_2022',117,pages([32,33])).
et_specification('et_ocs_319_2022',117,'nas_storage_maintenance','documented_item','9.9. Na hipótese do não atendimento dos prazos estabelecidos no subitem 9.5 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 9.8, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 3% (três por cento) do pagamento referente CRÍTICA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 2% (dois por cento) do pagamento referente ALTA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 3% (dez por cento) do pagamento referente MÉDIA ao valor mensal do serviço por dia útil de atraso ou fração proporcional. Redução de 2% (cinco por cento) do pagamento referente BAIXA ao valor mensal do serviço por dia útil de atraso ou fração proporcional.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0117','9.9','9.9. Na hipótese do não atendimento dos prazos estabelecidos no subitem 9.5 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 9.8, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 3% (três por cento) do pagamento referente CRÍTICA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 2% (dois por cento) do pagamento referente ALTA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 3% (dez por cento) do pagamento referente MÉDIA ao valor mensal do serviço por dia útil de atraso ou fração proporcional. Redução de 2% (cinco por cento) do pagamento referente BAIXA ao valor mensal do serviço por dia útil de atraso ou fração proporcional.').
clause_of('c319_2022_et_0117','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0117','et_ocs_319_2022',paragraphs([117])).
et_provenance_page('c319_2022_et_0117','et_ocs_319_2022',pages([32,33])).
et_source_paragraph('et_ocs_319_2022',118,'9.10. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 12.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_item('et_ocs_319_2022',118,'9.10').
et_source_location('et_ocs_319_2022',118,pages([33])).
et_specification('et_ocs_319_2022',118,'nas_storage_maintenance','documented_item','9.10. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 12.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0118','9.10','9.10. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 12.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
clause_of('c319_2022_et_0118','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0118','et_ocs_319_2022',paragraphs([118])).
et_provenance_page('c319_2022_et_0118','et_ocs_319_2022',pages([33])).
et_source_paragraph('et_ocs_319_2022',119,'9.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_item('et_ocs_319_2022',119,'9.10.1').
et_source_location('et_ocs_319_2022',119,pages([33])).
et_specification('et_ocs_319_2022',119,'nas_storage_maintenance','documented_item','9.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0119','9.10.1','9.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
clause_of('c319_2022_et_0119','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0119','et_ocs_319_2022',paragraphs([119])).
et_provenance_page('c319_2022_et_0119','et_ocs_319_2022',pages([33])).
et_source_paragraph('et_ocs_319_2022',120,'9.10.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_source_item('et_ocs_319_2022',120,'9.10.2').
et_source_location('et_ocs_319_2022',120,pages([33])).
et_specification('et_ocs_319_2022',120,'nas_storage_maintenance','documented_item','9.10.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0120','9.10.2','9.10.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
clause_of('c319_2022_et_0120','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0120','et_ocs_319_2022',paragraphs([120])).
et_provenance_page('c319_2022_et_0120','et_ocs_319_2022',pages([33])).
et_source_paragraph('et_ocs_319_2022',121,'9.11. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_item('et_ocs_319_2022',121,'9.11').
et_source_location('et_ocs_319_2022',121,pages([33])).
et_specification('et_ocs_319_2022',121,'nas_storage_maintenance','documented_item','9.11. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0121','9.11','9.11. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
clause_of('c319_2022_et_0121','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0121','et_ocs_319_2022',paragraphs([121])).
et_provenance_page('c319_2022_et_0121','et_ocs_319_2022',pages([33])).
et_source_paragraph('et_ocs_319_2022',122,'10. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO').
et_source_item('et_ocs_319_2022',122,'10').
et_source_location('et_ocs_319_2022',122,pages([33])).
et_specification('et_ocs_319_2022',122,'nas_storage_maintenance','documented_item','10. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0122','10','10. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO').
clause_of('c319_2022_et_0122','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0122','et_ocs_319_2022',paragraphs([122])).
et_provenance_page('c319_2022_et_0122','et_ocs_319_2022',pages([33])).
et_source_paragraph('et_ocs_319_2022',123,'10.1. Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até').
et_source_item('et_ocs_319_2022',123,'10.1').
et_source_location('et_ocs_319_2022',123,pages([33])).
et_specification('et_ocs_319_2022',123,'nas_storage_maintenance','documented_item','10.1. Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0123','10.1','10.1. Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até').
clause_of('c319_2022_et_0123','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0123','et_ocs_319_2022',paragraphs([123])).
et_provenance_page('c319_2022_et_0123','et_ocs_319_2022',pages([33])).
et_source_paragraph('et_ocs_319_2022',124,'10 (dez) dias corridos:').
et_source_item('et_ocs_319_2022',124,'10').
et_source_location('et_ocs_319_2022',124,pages([33])).
et_specification('et_ocs_319_2022',124,'nas_storage_maintenance','documented_item','10 (dez) dias corridos:').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0124','10','10 (dez) dias corridos:').
clause_of('c319_2022_et_0124','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0124','et_ocs_319_2022',paragraphs([124])).
et_provenance_page('c319_2022_et_0124','et_ocs_319_2022',pages([33])).
et_source_paragraph('et_ocs_319_2022',125,'10.1.1. Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA;e Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
et_source_item('et_ocs_319_2022',125,'10.1.1').
et_source_location('et_ocs_319_2022',125,pages([33])).
et_specification('et_ocs_319_2022',125,'nas_storage_maintenance','documented_item','10.1.1. Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA;e Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0125','10.1.1','10.1.1. Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA;e Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
clause_of('c319_2022_et_0125','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0125','et_ocs_319_2022',paragraphs([125])).
et_provenance_page('c319_2022_et_0125','et_ocs_319_2022',pages([33])).
et_source_paragraph('et_ocs_319_2022',126,'10.1.2. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES.').
et_source_item('et_ocs_319_2022',126,'10.1.2').
et_source_location('et_ocs_319_2022',126,pages([34])).
et_specification('et_ocs_319_2022',126,'nas_storage_maintenance','documented_item','10.1.2. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0126','10.1.2','10.1.2. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES.').
clause_of('c319_2022_et_0126','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0126','et_ocs_319_2022',paragraphs([126])).
et_provenance_page('c319_2022_et_0126','et_ocs_319_2022',pages([34])).
et_source_paragraph('et_ocs_319_2022',127,'10.2. Entregues os itens listados acima, a comissão de recebimento do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários.').
et_source_item('et_ocs_319_2022',127,'10.2').
et_source_location('et_ocs_319_2022',127,pages([34])).
et_specification('et_ocs_319_2022',127,'nas_storage_maintenance','documented_item','10.2. Entregues os itens listados acima, a comissão de recebimento do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0127','10.2','10.2. Entregues os itens listados acima, a comissão de recebimento do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários.').
clause_of('c319_2022_et_0127','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0127','et_ocs_319_2022',paragraphs([127])).
et_provenance_page('c319_2022_et_0127','et_ocs_319_2022',pages([34])).
et_source_paragraph('et_ocs_319_2022',128,'10.3. Verificado, pela comissão de recebimento do BNDES, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte.').
et_source_item('et_ocs_319_2022',128,'10.3').
et_source_location('et_ocs_319_2022',128,pages([34])).
et_specification('et_ocs_319_2022',128,'nas_storage_maintenance','documented_item','10.3. Verificado, pela comissão de recebimento do BNDES, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0128','10.3','10.3. Verificado, pela comissão de recebimento do BNDES, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte.').
clause_of('c319_2022_et_0128','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0128','et_ocs_319_2022',paragraphs([128])).
et_provenance_page('c319_2022_et_0128','et_ocs_319_2022',pages([34])).
et_source_paragraph('et_ocs_319_2022',129,'11. PAGAMENTOS').
et_source_item('et_ocs_319_2022',129,'11').
et_source_location('et_ocs_319_2022',129,pages([34])).
et_specification('et_ocs_319_2022',129,'nas_storage_maintenance','documented_item','11. PAGAMENTOS').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0129','11','11. PAGAMENTOS').
clause_of('c319_2022_et_0129','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0129','et_ocs_319_2022',paragraphs([129])).
et_provenance_page('c319_2022_et_0129','et_ocs_319_2022',pages([34])).
et_source_paragraph('et_ocs_319_2022',130,'11.1. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado:').
et_source_item('et_ocs_319_2022',130,'11.1').
et_source_location('et_ocs_319_2022',130,pages([34])).
et_specification('et_ocs_319_2022',130,'nas_storage_maintenance','documented_item','11.1. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado:').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0130','11.1','11.1. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado:').
clause_of('c319_2022_et_0130','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0130','et_ocs_319_2022',paragraphs([130])).
et_provenance_page('c319_2022_et_0130','et_ocs_319_2022',pages([34])).
et_source_paragraph('et_ocs_319_2022',131,'11.1.1. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 9.9 e 9.10, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
et_source_item('et_ocs_319_2022',131,'11.1.1').
et_source_location('et_ocs_319_2022',131,pages([34])).
et_specification('et_ocs_319_2022',131,'nas_storage_maintenance','documented_item','11.1.1. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 9.9 e 9.10, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0131','11.1.1','11.1.1. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 9.9 e 9.10, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
clause_of('c319_2022_et_0131','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0131','et_ocs_319_2022',paragraphs([131])).
et_provenance_page('c319_2022_et_0131','et_ocs_319_2022',pages([34])).
et_source_paragraph('et_ocs_319_2022',132,'11.1.1.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
et_source_item('et_ocs_319_2022',132,'11.1.1.1').
et_source_location('et_ocs_319_2022',132,pages([34])).
et_specification('et_ocs_319_2022',132,'nas_storage_maintenance','documented_item','11.1.1.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0132','11.1.1.1','11.1.1.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
clause_of('c319_2022_et_0132','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0132','et_ocs_319_2022',paragraphs([132])).
et_provenance_page('c319_2022_et_0132','et_ocs_319_2022',pages([34])).
et_source_paragraph('et_ocs_319_2022',133,'11.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_319_2022',133,'11.1.2').
et_source_location('et_ocs_319_2022',133,pages([34])).
et_specification('et_ocs_319_2022',133,'nas_storage_maintenance','documented_item','11.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0133','11.1.2','11.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c319_2022_et_0133','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0133','et_ocs_319_2022',paragraphs([133])).
et_provenance_page('c319_2022_et_0133','et_ocs_319_2022',pages([34])).
et_source_paragraph('et_ocs_319_2022',134,'11.1.3. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO.').
et_source_item('et_ocs_319_2022',134,'11.1.3').
et_source_location('et_ocs_319_2022',134,pages([34])).
et_specification('et_ocs_319_2022',134,'nas_storage_maintenance','documented_item','11.1.3. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0134','11.1.3','11.1.3. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO.').
clause_of('c319_2022_et_0134','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0134','et_ocs_319_2022',paragraphs([134])).
et_provenance_page('c319_2022_et_0134','et_ocs_319_2022',pages([34])).
et_source_paragraph('et_ocs_319_2022',135,'12. PENALIDADES').
et_source_item('et_ocs_319_2022',135,'12').
et_source_location('et_ocs_319_2022',135,pages([34])).
et_specification('et_ocs_319_2022',135,'nas_storage_maintenance','documented_item','12. PENALIDADES').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0135','12','12. PENALIDADES').
clause_of('c319_2022_et_0135','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0135','et_ocs_319_2022',paragraphs([135])).
et_provenance_page('c319_2022_et_0135','et_ocs_319_2022',pages([34])).
et_source_paragraph('et_ocs_319_2022',136,'12.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_source_item('et_ocs_319_2022',136,'12.1').
et_source_location('et_ocs_319_2022',136,pages([34,35])).
et_specification('et_ocs_319_2022',136,'nas_storage_maintenance','documented_item','12.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0136','12.1','12.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
clause_of('c319_2022_et_0136','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0136','et_ocs_319_2022',paragraphs([136])).
et_provenance_page('c319_2022_et_0136','et_ocs_319_2022',pages([34,35])).
et_source_paragraph('et_ocs_319_2022',137,'12.1.1. Advertência;').
et_source_item('et_ocs_319_2022',137,'12.1.1').
et_source_location('et_ocs_319_2022',137,pages([35])).
et_specification('et_ocs_319_2022',137,'nas_storage_maintenance','documented_item','12.1.1. Advertência;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0137','12.1.1','12.1.1. Advertência;').
clause_of('c319_2022_et_0137','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0137','et_ocs_319_2022',paragraphs([137])).
et_provenance_page('c319_2022_et_0137','et_ocs_319_2022',pages([35])).
et_source_paragraph('et_ocs_319_2022',138,'12.1.2. Multa de até 20% (vinte por cento) do valor da parcela descumprida do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 9.9 das Especificações Técnicas;').
et_source_item('et_ocs_319_2022',138,'12.1.2').
et_source_location('et_ocs_319_2022',138,pages([35])).
et_specification('et_ocs_319_2022',138,'nas_storage_maintenance','documented_item','12.1.2. Multa de até 20% (vinte por cento) do valor da parcela descumprida do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 9.9 das Especificações Técnicas;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0138','12.1.2','12.1.2. Multa de até 20% (vinte por cento) do valor da parcela descumprida do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 9.9 das Especificações Técnicas;').
clause_of('c319_2022_et_0138','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0138','et_ocs_319_2022',paragraphs([138])).
et_provenance_page('c319_2022_et_0138','et_ocs_319_2022',pages([35])).
et_source_paragraph('et_ocs_319_2022',139,'12.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 12.1.2 destas Especificações Técnicas.').
et_source_item('et_ocs_319_2022',139,'12.1.3').
et_source_location('et_ocs_319_2022',139,pages([35])).
et_specification('et_ocs_319_2022',139,'nas_storage_maintenance','documented_item','12.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 12.1.2 destas Especificações Técnicas.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0139','12.1.3','12.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 12.1.2 destas Especificações Técnicas.').
clause_of('c319_2022_et_0139','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0139','et_ocs_319_2022',paragraphs([139])).
et_provenance_page('c319_2022_et_0139','et_ocs_319_2022',pages([35])).
et_source_paragraph('et_ocs_319_2022',140,'12.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
et_source_item('et_ocs_319_2022',140,'12.1.4').
et_source_location('et_ocs_319_2022',140,pages([35])).
et_specification('et_ocs_319_2022',140,'nas_storage_maintenance','documented_item','12.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0140','12.1.4','12.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
clause_of('c319_2022_et_0140','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0140','et_ocs_319_2022',paragraphs([140])).
et_provenance_page('c319_2022_et_0140','et_ocs_319_2022',pages([35])).
et_source_paragraph('et_ocs_319_2022',141,'12.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_item('et_ocs_319_2022',141,'12.2').
et_source_location('et_ocs_319_2022',141,pages([35])).
et_specification('et_ocs_319_2022',141,'nas_storage_maintenance','documented_item','12.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0141','12.2','12.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of('c319_2022_et_0141','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0141','et_ocs_319_2022',paragraphs([141])).
et_provenance_page('c319_2022_et_0141','et_ocs_319_2022',pages([35])).
et_source_paragraph('et_ocs_319_2022',142,'12.3. O somatório de todas as penalidades aplicadas em razão do item 12.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_source_item('et_ocs_319_2022',142,'12.3').
et_source_location('et_ocs_319_2022',142,pages([35])).
et_specification('et_ocs_319_2022',142,'nas_storage_maintenance','documented_item','12.3. O somatório de todas as penalidades aplicadas em razão do item 12.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0142','12.3','12.3. O somatório de todas as penalidades aplicadas em razão do item 12.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
clause_of('c319_2022_et_0142','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0142','et_ocs_319_2022',paragraphs([142])).
et_provenance_page('c319_2022_et_0142','et_ocs_319_2022',pages([35])).
et_source_paragraph('et_ocs_319_2022',143,'12.4. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_source_item('et_ocs_319_2022',143,'12.4').
et_source_location('et_ocs_319_2022',143,pages([35])).
et_specification('et_ocs_319_2022',143,'nas_storage_maintenance','documented_item','12.4. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0143','12.4','12.4. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
clause_of('c319_2022_et_0143','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0143','et_ocs_319_2022',paragraphs([143])).
et_provenance_page('c319_2022_et_0143','et_ocs_319_2022',pages([35])).
et_source_paragraph('et_ocs_319_2022',144,'12.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_item('et_ocs_319_2022',144,'12.5').
et_source_location('et_ocs_319_2022',144,pages([35])).
et_specification('et_ocs_319_2022',144,'nas_storage_maintenance','documented_item','12.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0144','12.5','12.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
clause_of('c319_2022_et_0144','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0144','et_ocs_319_2022',paragraphs([144])).
et_provenance_page('c319_2022_et_0144','et_ocs_319_2022',pages([35])).
et_source_paragraph('et_ocs_319_2022',145,'13. PRAZO DE VIGÊNCIA DO CONTRATO').
et_source_item('et_ocs_319_2022',145,'13').
et_source_location('et_ocs_319_2022',145,pages([35])).
et_specification('et_ocs_319_2022',145,'nas_storage_maintenance','documented_item','13. PRAZO DE VIGÊNCIA DO CONTRATO').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0145','13','13. PRAZO DE VIGÊNCIA DO CONTRATO').
clause_of('c319_2022_et_0145','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0145','et_ocs_319_2022',paragraphs([145])).
et_provenance_page('c319_2022_et_0145','et_ocs_319_2022',pages([35])).
et_source_paragraph('et_ocs_319_2022',146,'13.1. A vigência do Contrato será de até 24 (vinte e quatro) meses, contados a partir de 19/01/2023 ou da data de assinatura do contrato, o que ocorrer por último, com possibilidade de prorrogação por mais 12 (doze) meses.').
et_source_item('et_ocs_319_2022',146,'13.1').
et_source_location('et_ocs_319_2022',146,pages([35])).
et_specification('et_ocs_319_2022',146,'nas_storage_maintenance','documented_item','13.1. A vigência do Contrato será de até 24 (vinte e quatro) meses, contados a partir de 19/01/2023 ou da data de assinatura do contrato, o que ocorrer por último, com possibilidade de prorrogação por mais 12 (doze) meses.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0146','13.1','13.1. A vigência do Contrato será de até 24 (vinte e quatro) meses, contados a partir de 19/01/2023 ou da data de assinatura do contrato, o que ocorrer por último, com possibilidade de prorrogação por mais 12 (doze) meses.').
clause_of('c319_2022_et_0146','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0146','et_ocs_319_2022',paragraphs([146])).
et_provenance_page('c319_2022_et_0146','et_ocs_319_2022',pages([35])).
et_source_paragraph('et_ocs_319_2022',147,'13.2. Após o primeiro ano, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
et_source_item('et_ocs_319_2022',147,'13.2').
et_source_location('et_ocs_319_2022',147,pages([35])).
et_specification('et_ocs_319_2022',147,'nas_storage_maintenance','documented_item','13.2. Após o primeiro ano, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0147','13.2','13.2. Após o primeiro ano, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
clause_of('c319_2022_et_0147','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0147','et_ocs_319_2022',paragraphs([147])).
et_provenance_page('c319_2022_et_0147','et_ocs_319_2022',pages([35])).
et_source_paragraph('et_ocs_319_2022',148,'14. REAJUSTE').
et_source_item('et_ocs_319_2022',148,'14').
et_source_location('et_ocs_319_2022',148,pages([36])).
et_specification('et_ocs_319_2022',148,'nas_storage_maintenance','documented_item','14. REAJUSTE').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0148','14','14. REAJUSTE').
clause_of('c319_2022_et_0148','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0148','et_ocs_319_2022',paragraphs([148])).
et_provenance_page('c319_2022_et_0148','et_ocs_319_2022',pages([36])).
et_source_paragraph('et_ocs_319_2022',149,'14.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_source_item('et_ocs_319_2022',149,'14.1').
et_source_location('et_ocs_319_2022',149,pages([36])).
et_specification('et_ocs_319_2022',149,'nas_storage_maintenance','documented_item','14.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0149','14.1','14.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
clause_of('c319_2022_et_0149','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0149','et_ocs_319_2022',paragraphs([149])).
et_provenance_page('c319_2022_et_0149','et_ocs_319_2022',pages([36])).
et_source_paragraph('et_ocs_319_2022',150,'15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_319_2022',150,'15').
et_source_location('et_ocs_319_2022',150,pages([36])).
et_specification('et_ocs_319_2022',150,'nas_storage_maintenance','documented_item','15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0150','15','15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of('c319_2022_et_0150','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0150','et_ocs_319_2022',paragraphs([150])).
et_provenance_page('c319_2022_et_0150','et_ocs_319_2022',pages([36])).
et_source_paragraph('et_ocs_319_2022',151,'15.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4).').
et_source_item('et_ocs_319_2022',151,'15.1').
et_source_location('et_ocs_319_2022',151,pages([36])).
et_specification('et_ocs_319_2022',151,'nas_storage_maintenance','documented_item','15.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4).').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0151','15.1','15.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4).').
clause_of('c319_2022_et_0151','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0151','et_ocs_319_2022',paragraphs([151])).
et_provenance_page('c319_2022_et_0151','et_ocs_319_2022',pages([36])).
et_source_paragraph('et_ocs_319_2022',152,'15.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4).').
et_source_item('et_ocs_319_2022',152,'15.2').
et_source_location('et_ocs_319_2022',152,pages([36])).
et_specification('et_ocs_319_2022',152,'nas_storage_maintenance','documented_item','15.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4).').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0152','15.2','15.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4).').
clause_of('c319_2022_et_0152','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0152','et_ocs_319_2022',paragraphs([152])).
et_provenance_page('c319_2022_et_0152','et_ocs_319_2022',pages([36])).
et_source_paragraph('et_ocs_319_2022',153,'15.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4).').
et_source_item('et_ocs_319_2022',153,'15.3').
et_source_location('et_ocs_319_2022',153,pages([36])).
et_specification('et_ocs_319_2022',153,'nas_storage_maintenance','documented_item','15.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4).').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0153','15.3','15.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4).').
clause_of('c319_2022_et_0153','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0153','et_ocs_319_2022',paragraphs([153])).
et_provenance_page('c319_2022_et_0153','et_ocs_319_2022',pages([36])).
et_source_paragraph('et_ocs_319_2022',154,'15.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_source_item('et_ocs_319_2022',154,'15.4').
et_source_location('et_ocs_319_2022',154,pages([36])).
et_specification('et_ocs_319_2022',154,'nas_storage_maintenance','documented_item','15.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0154','15.4','15.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c319_2022_et_0154','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0154','et_ocs_319_2022',paragraphs([154])).
et_provenance_page('c319_2022_et_0154','et_ocs_319_2022',pages([36])).
et_source_paragraph('et_ocs_319_2022',155,'15.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_319_2022',155,'15.5').
et_source_location('et_ocs_319_2022',155,pages([36])).
et_specification('et_ocs_319_2022',155,'nas_storage_maintenance','documented_item','15.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0155','15.5','15.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c319_2022_et_0155','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0155','et_ocs_319_2022',paragraphs([155])).
et_provenance_page('c319_2022_et_0155','et_ocs_319_2022',pages([36])).
et_source_paragraph('et_ocs_319_2022',156,'15.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
et_source_item('et_ocs_319_2022',156,'15.6').
et_source_location('et_ocs_319_2022',156,pages([36])).
et_specification('et_ocs_319_2022',156,'nas_storage_maintenance','documented_item','15.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0156','15.6','15.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
clause_of('c319_2022_et_0156','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0156','et_ocs_319_2022',paragraphs([156])).
et_provenance_page('c319_2022_et_0156','et_ocs_319_2022',pages([36])).
et_source_paragraph('et_ocs_319_2022',157,'15.7. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais; Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
et_source_item('et_ocs_319_2022',157,'15.7').
et_source_location('et_ocs_319_2022',157,pages([36])).
et_specification('et_ocs_319_2022',157,'nas_storage_maintenance','documented_item','15.7. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais; Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0157','15.7','15.7. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais; Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
clause_of('c319_2022_et_0157','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0157','et_ocs_319_2022',paragraphs([157])).
et_provenance_page('c319_2022_et_0157','et_ocs_319_2022',pages([36])).
et_source_paragraph('et_ocs_319_2022',158,'15.8. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
et_source_item('et_ocs_319_2022',158,'15.8').
et_source_location('et_ocs_319_2022',158,pages([37])).
et_specification('et_ocs_319_2022',158,'nas_storage_maintenance','documented_item','15.8. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0158','15.8','15.8. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
clause_of('c319_2022_et_0158','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0158','et_ocs_319_2022',paragraphs([158])).
et_provenance_page('c319_2022_et_0158','et_ocs_319_2022',pages([37])).
et_source_paragraph('et_ocs_319_2022',159,'15.9. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_source_item('et_ocs_319_2022',159,'15.9').
et_source_location('et_ocs_319_2022',159,pages([37])).
et_specification('et_ocs_319_2022',159,'nas_storage_maintenance','documented_item','15.9. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0159','15.9','15.9. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c319_2022_et_0159','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0159','et_ocs_319_2022',paragraphs([159])).
et_provenance_page('c319_2022_et_0159','et_ocs_319_2022',pages([37])).
et_source_paragraph('et_ocs_319_2022',160,'15.10. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
et_source_item('et_ocs_319_2022',160,'15.10').
et_source_location('et_ocs_319_2022',160,pages([37])).
et_specification('et_ocs_319_2022',160,'nas_storage_maintenance','documented_item','15.10. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0160','15.10','15.10. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
clause_of('c319_2022_et_0160','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0160','et_ocs_319_2022',paragraphs([160])).
et_provenance_page('c319_2022_et_0160','et_ocs_319_2022',pages([37])).
et_source_paragraph('et_ocs_319_2022',161,'15.11. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4);').
et_source_item('et_ocs_319_2022',161,'15.11').
et_source_location('et_ocs_319_2022',161,pages([37])).
et_specification('et_ocs_319_2022',161,'nas_storage_maintenance','documented_item','15.11. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4);').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0161','15.11','15.11. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4);').
clause_of('c319_2022_et_0161','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0161','et_ocs_319_2022',paragraphs([161])).
et_provenance_page('c319_2022_et_0161','et_ocs_319_2022',pages([37])).
et_source_paragraph('et_ocs_319_2022',162,'15.12. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
et_source_item('et_ocs_319_2022',162,'15.12').
et_source_location('et_ocs_319_2022',162,pages([37])).
et_specification('et_ocs_319_2022',162,'nas_storage_maintenance','documented_item','15.12. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0162','15.12','15.12. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
clause_of('c319_2022_et_0162','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0162','et_ocs_319_2022',paragraphs([162])).
et_provenance_page('c319_2022_et_0162','et_ocs_319_2022',pages([37])).
et_source_paragraph('et_ocs_319_2022',163,'15.13. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
et_source_item('et_ocs_319_2022',163,'15.13').
et_source_location('et_ocs_319_2022',163,pages([37])).
et_specification('et_ocs_319_2022',163,'nas_storage_maintenance','documented_item','15.13. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0163','15.13','15.13. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
clause_of('c319_2022_et_0163','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0163','et_ocs_319_2022',paragraphs([163])).
et_provenance_page('c319_2022_et_0163','et_ocs_319_2022',pages([37])).
et_source_paragraph('et_ocs_319_2022',164,'16. VALOR ESTIMADO DA LICITAÇÃO').
et_source_item('et_ocs_319_2022',164,'16').
et_source_location('et_ocs_319_2022',164,pages([37])).
et_specification('et_ocs_319_2022',164,'nas_storage_maintenance','documented_item','16. VALOR ESTIMADO DA LICITAÇÃO').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0164','16','16. VALOR ESTIMADO DA LICITAÇÃO').
clause_of('c319_2022_et_0164','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0164','et_ocs_319_2022',paragraphs([164])).
et_provenance_page('c319_2022_et_0164','et_ocs_319_2022',pages([37])).
et_source_paragraph('et_ocs_319_2022',165,'16.1. O valor global estimado para o objeto em tela é de R$ 292.598,40 (duzentos e noventa e dois mil, quinhentos e noventa e oito reais e quarenta centavos), conforme detalhado na tabela a seguir: Subsistemas de armazenamento em NAS da marca “Dell/EMC” - modelo VNX5600 números de série CKM00162201236 e CKM00162101872 Quantidade 2 Valor unitário mensal (A2) R$ 6.095,80 Quantidade de meses (A3) 24 Subtotal (Sub1) Sub1=(A1*A2*A3) R$ 292.598,40 Valor Global da Proposta (A) = Sub1 R$ 292.598,40').
et_source_item('et_ocs_319_2022',165,'16.1').
et_source_location('et_ocs_319_2022',165,pages([37])).
et_specification('et_ocs_319_2022',165,'nas_storage_maintenance','documented_item','16.1. O valor global estimado para o objeto em tela é de R$ 292.598,40 (duzentos e noventa e dois mil, quinhentos e noventa e oito reais e quarenta centavos), conforme detalhado na tabela a seguir: Subsistemas de armazenamento em NAS da marca “Dell/EMC” - modelo VNX5600 números de série CKM00162201236 e CKM00162101872 Quantidade 2 Valor unitário mensal (A2) R$ 6.095,80 Quantidade de meses (A3) 24 Subtotal (Sub1) Sub1=(A1*A2*A3) R$ 292.598,40 Valor Global da Proposta (A) = Sub1 R$ 292.598,40').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0165','16.1','16.1. O valor global estimado para o objeto em tela é de R$ 292.598,40 (duzentos e noventa e dois mil, quinhentos e noventa e oito reais e quarenta centavos), conforme detalhado na tabela a seguir: Subsistemas de armazenamento em NAS da marca “Dell/EMC” - modelo VNX5600 números de série CKM00162201236 e CKM00162101872 Quantidade 2 Valor unitário mensal (A2) R$ 6.095,80 Quantidade de meses (A3) 24 Subtotal (Sub1) Sub1=(A1*A2*A3) R$ 292.598,40 Valor Global da Proposta (A) = Sub1 R$ 292.598,40').
clause_of('c319_2022_et_0165','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0165','et_ocs_319_2022',paragraphs([165])).
et_provenance_page('c319_2022_et_0165','et_ocs_319_2022',pages([37])).
et_source_paragraph('et_ocs_319_2022',166,'16.2. O valor unitário estimado detalhado acima será o máximo admitido no certame. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
et_source_item('et_ocs_319_2022',166,'16.2').
et_source_location('et_ocs_319_2022',166,pages([37])).
et_specification('et_ocs_319_2022',166,'nas_storage_maintenance','documented_item','16.2. O valor unitário estimado detalhado acima será o máximo admitido no certame. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
contract_clause('contrato_ocs_319_2022','c319_2022_et_0166','16.2','16.2. O valor unitário estimado detalhado acima será o máximo admitido no certame. Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
clause_of('c319_2022_et_0166','contrato_ocs_319_2022').
et_provenance('c319_2022_et_0166','et_ocs_319_2022',paragraphs([166])).
et_provenance_page('c319_2022_et_0166','et_ocs_319_2022',pages([37])).
et_document_link('et_ocs_319_2022','contrato_ocs_319_2022','c319_2022_main_0011').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de suporte técnico para solução de armazenamento centralizado de dados em NAS, conforme especificações constantes das Especificações Técnicas (Anexo I) do Edital do Pregão Eletrônico nº 037/2022 - BNDES e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c319_2022_norm_0001','contrato_ocs_319_2022').
contract_provenance('c319_2022_norm_0001','doc_ocs_319_2022',paragraphs([4])).
contract_provenance_page('c319_2022_norm_0001','doc_ocs_319_2022',pages([1])).
document_unit_parent('c319_2022_norm_0001','c319_2022_main_0004').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
contract_legal_relation('c319_2022_norm_0001','duty_to_act','c319_2022_provider','perform_contracted_service','none','general').
contract_action_target('c319_2022_norm_0001','perform_contracted_service','contracted_scope').
legal_relation_instance('c319_2022_norm_0001','duty_to_act','c319_2022_provider','perform_contracted_service').
instance_of('c319_2022_lm_0001','duty_to_act').
instance_of('c319_2022_lm_0001','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0001','c319_2022_norm_0001').
legal_moment_bearer('c319_2022_lm_0001','c319_2022_provider').
legal_moment_action('c319_2022_lm_0001','perform_contracted_service').
legal_moment_condition('c319_2022_lm_0001','none').
legal_moment_part_of_agreement('c319_2022_lm_0001','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0002','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 115.999,68 (cento e quinze mil, novecentos e noventa e nove reais e sessenta e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c319_2022_norm_0002','contrato_ocs_319_2022').
contract_provenance('c319_2022_norm_0002','doc_ocs_319_2022',paragraphs([16])).
contract_provenance_page('c319_2022_norm_0002','doc_ocs_319_2022',pages([3])).
document_unit_parent('c319_2022_norm_0002','c319_2022_main_0016').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c319_2022_norm_0002','duty_to_act','c319_2022_customer','pay_contract_price','according_to_contract_payment_conditions','general').
contract_action_target('c319_2022_norm_0002','pay_contract_price','contract_price').
instance_of('c319_2022_lm_0002','duty_to_act').
instance_of('c319_2022_lm_0002','sc_burden_or_lack').
legal_moment_source('c319_2022_lm_0002','c319_2022_norm_0002').
legal_moment_bearer('c319_2022_lm_0002','c319_2022_customer').
legal_moment_action('c319_2022_lm_0002','pay_contract_price').
legal_moment_condition('c319_2022_lm_0002','according_to_contract_payment_conditions').
legal_moment_part_of_agreement('c319_2022_lm_0002','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0003','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Especificações Técnicas) deste Contrato.').
clause_of('c319_2022_norm_0003','contrato_ocs_319_2022').
contract_provenance('c319_2022_norm_0003','doc_ocs_319_2022',paragraphs([12])).
contract_provenance_page('c319_2022_norm_0003','doc_ocs_319_2022',pages([2])).
document_unit_parent('c319_2022_norm_0003','c319_2022_main_0012').
action_type('meet_contract_service_levels').
action_label('meet_contract_service_levels','meet contract service levels').
contract_legal_relation('c319_2022_norm_0003','duty_to_act','c319_2022_provider','meet_contract_service_levels','none','general').
contract_action_target('c319_2022_norm_0003','meet_contract_service_levels','contracted_service_levels').
legal_relation_instance('c319_2022_norm_0003','duty_to_act','c319_2022_provider','meet_contract_service_levels').
instance_of('c319_2022_lm_0003','duty_to_act').
instance_of('c319_2022_lm_0003','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0003','c319_2022_norm_0003').
legal_moment_bearer('c319_2022_lm_0003','c319_2022_provider').
legal_moment_action('c319_2022_lm_0003','meet_contract_service_levels').
legal_moment_condition('c319_2022_lm_0003','none').
legal_moment_part_of_agreement('c319_2022_lm_0003','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0004','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c319_2022_norm_0004','contrato_ocs_319_2022').
contract_provenance('c319_2022_norm_0004','doc_ocs_319_2022',paragraphs([115])).
contract_provenance_page('c319_2022_norm_0004','doc_ocs_319_2022',pages([11])).
document_unit_parent('c319_2022_norm_0004','c319_2022_main_0115').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
contract_legal_relation('c319_2022_norm_0004','duty_to_act','c319_2022_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c319_2022_norm_0004','comply_with_signed_confidentiality_term','representative_confidentiality_term').
legal_relation_instance('c319_2022_norm_0004','duty_to_act','c319_2022_provider','comply_with_signed_confidentiality_term').
instance_of('c319_2022_lm_0004','duty_to_act').
instance_of('c319_2022_lm_0004','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0004','c319_2022_norm_0004').
legal_moment_bearer('c319_2022_lm_0004','c319_2022_provider').
legal_moment_action('c319_2022_lm_0004','comply_with_signed_confidentiality_term').
legal_moment_condition('c319_2022_lm_0004','none').
legal_moment_part_of_agreement('c319_2022_lm_0004','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0005','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c319_2022_norm_0005','contrato_ocs_319_2022').
contract_provenance('c319_2022_norm_0005','doc_ocs_319_2022',paragraphs([93])).
contract_provenance_page('c319_2022_norm_0005','doc_ocs_319_2022',pages([9])).
document_unit_parent('c319_2022_norm_0005','c319_2022_main_0093').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
contract_legal_relation('c319_2022_norm_0005','duty_to_act','c319_2022_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c319_2022_norm_0005','return_customer_resources','customer_resources').
instance_of('c319_2022_lm_0005','duty_to_act').
instance_of('c319_2022_lm_0005','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0005','c319_2022_norm_0005').
legal_moment_bearer('c319_2022_lm_0005','c319_2022_provider').
legal_moment_action('c319_2022_lm_0005','return_customer_resources').
legal_moment_condition('c319_2022_lm_0005','at_contract_end_if_provided').
legal_moment_part_of_agreement('c319_2022_lm_0005','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0006','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c319_2022_norm_0006','contrato_ocs_319_2022').
contract_provenance('c319_2022_norm_0006','doc_ocs_319_2022',paragraphs([93])).
contract_provenance_page('c319_2022_norm_0006','doc_ocs_319_2022',pages([9])).
document_unit_parent('c319_2022_norm_0006','c319_2022_main_0093').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
contract_legal_relation('c319_2022_norm_0006','duty_to_act','c319_2022_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c319_2022_norm_0006','revoke_professional_access_profiles','provider_staff_access_profiles').
instance_of('c319_2022_lm_0006','duty_to_act').
instance_of('c319_2022_lm_0006','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0006','c319_2022_norm_0006').
legal_moment_bearer('c319_2022_lm_0006','c319_2022_provider').
legal_moment_action('c319_2022_lm_0006','revoke_professional_access_profiles').
legal_moment_condition('c319_2022_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c319_2022_lm_0006','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0007','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c319_2022_norm_0007','contrato_ocs_319_2022').
contract_provenance('c319_2022_norm_0007','doc_ocs_319_2022',paragraphs([93])).
contract_provenance_page('c319_2022_norm_0007','doc_ocs_319_2022',pages([9])).
document_unit_parent('c319_2022_norm_0007','c319_2022_main_0093').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
contract_legal_relation('c319_2022_norm_0007','duty_to_act','c319_2022_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c319_2022_norm_0007','delete_professional_mailboxes','provider_staff_mailboxes').
instance_of('c319_2022_lm_0007','duty_to_act').
instance_of('c319_2022_lm_0007','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0007','c319_2022_norm_0007').
legal_moment_bearer('c319_2022_lm_0007','c319_2022_provider').
legal_moment_action('c319_2022_lm_0007','delete_professional_mailboxes').
legal_moment_condition('c319_2022_lm_0007','at_contract_end_if_existing').
legal_moment_part_of_agreement('c319_2022_lm_0007','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0008','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c319_2022_norm_0008','contrato_ocs_319_2022').
contract_provenance('c319_2022_norm_0008','doc_ocs_319_2022',paragraphs([140])).
contract_provenance_page('c319_2022_norm_0008','doc_ocs_319_2022',pages([14])).
document_unit_parent('c319_2022_norm_0008','c319_2022_main_0140').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c319_2022_norm_0008','right_to_action','c319_2022_customer','audit_contract_execution','none','general').
contract_action_target('c319_2022_norm_0008','audit_contract_execution','contract_execution').
legal_relation_instance('c319_2022_norm_0008','right_to_action','c319_2022_customer','audit_contract_execution').
instance_of('c319_2022_lm_0008','right_to_action').
instance_of('c319_2022_lm_0008','sc_entitlement').
legal_moment_source('c319_2022_lm_0008','c319_2022_norm_0008').
legal_moment_bearer('c319_2022_lm_0008','c319_2022_customer').
legal_moment_action('c319_2022_lm_0008','audit_contract_execution').
legal_moment_condition('c319_2022_lm_0008','none').
legal_moment_part_of_agreement('c319_2022_lm_0008','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0009','8.2','8.2. O serviço de suporte técnico abrangerá todos os hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 9.').
clause_of('c319_2022_norm_0009','contrato_ocs_319_2022').
et_provenance('c319_2022_norm_0009','et_ocs_319_2022',paragraphs([66])).
et_provenance_page('c319_2022_norm_0009','et_ocs_319_2022',pages([27])).
document_unit_parent('c319_2022_norm_0009','c319_2022_et_0066').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
et_legal_relation('c319_2022_norm_0009','duty_to_act','c319_2022_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c319_2022_norm_0009','make_technician_available_for_on_site_support','customer_facilities').
et_clause_scope('c319_2022_norm_0009','general').
legal_relation_instance('c319_2022_norm_0009','duty_to_act','c319_2022_provider','make_technician_available_for_on_site_support').
instance_of('c319_2022_lm_0009','duty_to_act').
instance_of('c319_2022_lm_0009','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0009','c319_2022_norm_0009').
legal_moment_bearer('c319_2022_lm_0009','c319_2022_provider').
legal_moment_action('c319_2022_lm_0009','make_technician_available_for_on_site_support').
legal_moment_condition('c319_2022_lm_0009','none').
legal_moment_part_of_agreement('c319_2022_lm_0009','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0010','8.2','8.2. O serviço de suporte técnico abrangerá todos os hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 9.').
clause_of('c319_2022_norm_0010','contrato_ocs_319_2022').
et_provenance('c319_2022_norm_0010','et_ocs_319_2022',paragraphs([66])).
et_provenance_page('c319_2022_norm_0010','et_ocs_319_2022',pages([27])).
document_unit_parent('c319_2022_norm_0010','c319_2022_et_0066').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
et_legal_relation('c319_2022_norm_0010','duty_to_act','c319_2022_provider','provide_technical_support','none','general').
et_action_target('c319_2022_norm_0010','provide_technical_support','customer_it_equipment').
et_clause_scope('c319_2022_norm_0010','general').
legal_relation_instance('c319_2022_norm_0010','duty_to_act','c319_2022_provider','provide_technical_support').
instance_of('c319_2022_lm_0010','duty_to_act').
instance_of('c319_2022_lm_0010','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0010','c319_2022_norm_0010').
legal_moment_bearer('c319_2022_lm_0010','c319_2022_provider').
legal_moment_action('c319_2022_lm_0010','provide_technical_support').
legal_moment_condition('c319_2022_lm_0010','none').
legal_moment_part_of_agreement('c319_2022_lm_0010','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0011','8.2.1','8.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
clause_of('c319_2022_norm_0011','contrato_ocs_319_2022').
et_provenance('c319_2022_norm_0011','et_ocs_319_2022',paragraphs([67])).
et_provenance_page('c319_2022_norm_0011','et_ocs_319_2022',pages([27])).
document_unit_parent('c319_2022_norm_0011','c319_2022_et_0067').
action_type('provide_remote_technical_support').
action_label('provide_remote_technical_support','provide remote technical support').
et_legal_relation('c319_2022_norm_0011','permission_to_act','c319_2022_provider','provide_remote_technical_support','subject_to_customer_approval','general').
et_action_target('c319_2022_norm_0011','provide_remote_technical_support','customer_storage_solution').
et_clause_scope('c319_2022_norm_0011','general').
instance_of('c319_2022_lm_0011','permission_to_act').
instance_of('c319_2022_lm_0011','hsp_entitlement').
legal_moment_source('c319_2022_lm_0011','c319_2022_norm_0011').
legal_moment_bearer('c319_2022_lm_0011','c319_2022_provider').
legal_moment_action('c319_2022_lm_0011','provide_remote_technical_support').
legal_moment_condition('c319_2022_lm_0011','subject_to_customer_approval').
legal_moment_part_of_agreement('c319_2022_lm_0011','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0012','8.6.1','8.6.1. Manutenção preventiva e corretiva dos componentes da solução;').
clause_of('c319_2022_norm_0012','contrato_ocs_319_2022').
et_provenance('c319_2022_norm_0012','et_ocs_319_2022',paragraphs([73])).
et_provenance_page('c319_2022_norm_0012','et_ocs_319_2022',pages([27])).
document_unit_parent('c319_2022_norm_0012','c319_2022_et_0073').
action_type('maintain_storage_solution').
action_label('maintain_storage_solution','maintain storage solution').
et_legal_relation('c319_2022_norm_0012','duty_to_act','c319_2022_provider','maintain_storage_solution','none','general').
et_action_target('c319_2022_norm_0012','maintain_storage_solution','customer_storage_solution').
et_clause_scope('c319_2022_norm_0012','general').
legal_relation_instance('c319_2022_norm_0012','duty_to_act','c319_2022_provider','maintain_storage_solution').
instance_of('c319_2022_lm_0012','duty_to_act').
instance_of('c319_2022_lm_0012','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0012','c319_2022_norm_0012').
legal_moment_bearer('c319_2022_lm_0012','c319_2022_provider').
legal_moment_action('c319_2022_lm_0012','maintain_storage_solution').
legal_moment_condition('c319_2022_lm_0012','none').
legal_moment_part_of_agreement('c319_2022_lm_0012','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0013','8.6.2','8.6.2. Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0 componentes da solução, reconfiguração da solução e otimização de configurações, etc.;').
clause_of('c319_2022_norm_0013','contrato_ocs_319_2022').
et_provenance('c319_2022_norm_0013','et_ocs_319_2022',paragraphs([74])).
et_provenance_page('c319_2022_norm_0013','et_ocs_319_2022',pages([27,28])).
document_unit_parent('c319_2022_norm_0013','c319_2022_et_0074').
action_type('resolve_operation_and_configuration_problems').
action_label('resolve_operation_and_configuration_problems','resolve operation and configuration problems').
et_legal_relation('c319_2022_norm_0013','duty_to_act','c319_2022_provider','resolve_operation_and_configuration_problems','none','general').
et_action_target('c319_2022_norm_0013','resolve_operation_and_configuration_problems','customer_storage_solution').
et_clause_scope('c319_2022_norm_0013','general').
legal_relation_instance('c319_2022_norm_0013','duty_to_act','c319_2022_provider','resolve_operation_and_configuration_problems').
instance_of('c319_2022_lm_0013','duty_to_act').
instance_of('c319_2022_lm_0013','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0013','c319_2022_norm_0013').
legal_moment_bearer('c319_2022_lm_0013','c319_2022_provider').
legal_moment_action('c319_2022_lm_0013','resolve_operation_and_configuration_problems').
legal_moment_condition('c319_2022_lm_0013','none').
legal_moment_part_of_agreement('c319_2022_lm_0013','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0014','8.6.3','8.6.3. Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, desde que disponibilizados publicamente pelo fabricante para a solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução que foram disponibilizados publicamente pelo fabricante, nas instalações do BNDES.').
clause_of('c319_2022_norm_0014','contrato_ocs_319_2022').
et_provenance('c319_2022_norm_0014','et_ocs_319_2022',paragraphs([75])).
et_provenance_page('c319_2022_norm_0014','et_ocs_319_2022',pages([28])).
document_unit_parent('c319_2022_norm_0014','c319_2022_et_0075').
action_type('apply_software_and_firmware_patches').
action_label('apply_software_and_firmware_patches','apply software and firmware patches').
et_legal_relation('c319_2022_norm_0014','duty_to_act','c319_2022_provider','apply_software_and_firmware_patches','none','general').
et_action_target('c319_2022_norm_0014','apply_software_and_firmware_patches','customer_storage_solution').
et_clause_scope('c319_2022_norm_0014','general').
legal_relation_instance('c319_2022_norm_0014','duty_to_act','c319_2022_provider','apply_software_and_firmware_patches').
instance_of('c319_2022_lm_0014','duty_to_act').
instance_of('c319_2022_lm_0014','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0014','c319_2022_norm_0014').
legal_moment_bearer('c319_2022_lm_0014','c319_2022_provider').
legal_moment_action('c319_2022_lm_0014','apply_software_and_firmware_patches').
legal_moment_condition('c319_2022_lm_0014','none').
legal_moment_part_of_agreement('c319_2022_lm_0014','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0015','8.7','8.7. Mediante solicitação do BNDES, ao final do contrato, deverá ser realizado o apagamento de todos os dados do subsistema de armazenamento em NAS de forma segura com objetivo de impossibilitar posteriormente a recuperação dos dados e permitir a desativação do subsistema de armazenamento. Ao final do processo deve ser gerado um relatório detalhando o método utilizado para o apagamento dos dados e o escopo dos dados removidos.').
clause_of('c319_2022_norm_0015','contrato_ocs_319_2022').
et_provenance('c319_2022_norm_0015','et_ocs_319_2022',paragraphs([78])).
et_provenance_page('c319_2022_norm_0015','et_ocs_319_2022',pages([28])).
document_unit_parent('c319_2022_norm_0015','c319_2022_et_0078').
action_type('securely_erase_storage_data_and_provide_report').
action_label('securely_erase_storage_data_and_provide_report','securely erase storage data and provide report').
et_legal_relation('c319_2022_norm_0015','duty_to_act','c319_2022_provider','securely_erase_storage_data_and_provide_report','at_contract_end_and_customer_request','general').
et_action_target('c319_2022_norm_0015','securely_erase_storage_data_and_provide_report','customer_storage_data').
et_clause_scope('c319_2022_norm_0015','general').
instance_of('c319_2022_lm_0015','duty_to_act').
instance_of('c319_2022_lm_0015','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0015','c319_2022_norm_0015').
legal_moment_bearer('c319_2022_lm_0015','c319_2022_provider').
legal_moment_action('c319_2022_lm_0015','securely_erase_storage_data_and_provide_report').
legal_moment_condition('c319_2022_lm_0015','at_contract_end_and_customer_request').
legal_moment_part_of_agreement('c319_2022_lm_0015','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0016','8.7.1','8.7.1. Sempre que um disco do subsistema de armazenamento for trocado, também deverá ser realizado o apagamento de todos os dados do disco removido da mesma forma, incluindo no final a geração do relatório para o apagamento realizado.').
clause_of('c319_2022_norm_0016','contrato_ocs_319_2022').
et_provenance('c319_2022_norm_0016','et_ocs_319_2022',paragraphs([79])).
et_provenance_page('c319_2022_norm_0016','et_ocs_319_2022',pages([28])).
document_unit_parent('c319_2022_norm_0016','c319_2022_et_0079').
action_type('securely_erase_removed_disk_and_provide_report').
action_label('securely_erase_removed_disk_and_provide_report','securely erase removed disk and provide report').
et_legal_relation('c319_2022_norm_0016','duty_to_act','c319_2022_provider','securely_erase_removed_disk_and_provide_report','if_disk_replaced','general').
et_action_target('c319_2022_norm_0016','securely_erase_removed_disk_and_provide_report','customer_removed_storage_disks').
et_clause_scope('c319_2022_norm_0016','general').
instance_of('c319_2022_lm_0016','duty_to_act').
instance_of('c319_2022_lm_0016','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0016','c319_2022_norm_0016').
legal_moment_bearer('c319_2022_lm_0016','c319_2022_provider').
legal_moment_action('c319_2022_lm_0016','securely_erase_removed_disk_and_provide_report').
legal_moment_condition('c319_2022_lm_0016','if_disk_replaced').
legal_moment_part_of_agreement('c319_2022_lm_0016','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0017','8.8.2','8.8.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade.').
clause_of('c319_2022_norm_0017','contrato_ocs_319_2022').
et_provenance('c319_2022_norm_0017','et_ocs_319_2022',paragraphs([82])).
et_provenance_page('c319_2022_norm_0017','et_ocs_319_2022',pages([28])).
document_unit_parent('c319_2022_norm_0017','c319_2022_et_0082').
action_type('verify_equipment_before_and_after_movement').
action_label('verify_equipment_before_and_after_movement','verify equipment before and after movement').
et_legal_relation('c319_2022_norm_0017','duty_to_act','c319_2022_provider','verify_equipment_before_and_after_movement','if_equipment_moved','general').
et_action_target('c319_2022_norm_0017','verify_equipment_before_and_after_movement','customer_storage_solution').
et_clause_scope('c319_2022_norm_0017','general').
instance_of('c319_2022_lm_0017','duty_to_act').
instance_of('c319_2022_lm_0017','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0017','c319_2022_norm_0017').
legal_moment_bearer('c319_2022_lm_0017','c319_2022_provider').
legal_moment_action('c319_2022_lm_0017','verify_equipment_before_and_after_movement').
legal_moment_condition('c319_2022_lm_0017','if_equipment_moved').
legal_moment_part_of_agreement('c319_2022_lm_0017','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0018','8.12','8.12. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES.').
clause_of('c319_2022_norm_0018','contrato_ocs_319_2022').
et_provenance('c319_2022_norm_0018','et_ocs_319_2022',paragraphs([87])).
et_provenance_page('c319_2022_norm_0018','et_ocs_319_2022',pages([29])).
document_unit_parent('c319_2022_norm_0018','c319_2022_et_0087').
action_type('permanently_erase_disk_before_external_removal').
action_label('permanently_erase_disk_before_external_removal','permanently erase disk before external removal').
et_legal_relation('c319_2022_norm_0018','duty_to_act','c319_2022_customer','permanently_erase_disk_before_external_removal','before_external_removal','general').
et_action_target('c319_2022_norm_0018','permanently_erase_disk_before_external_removal','customer_removed_storage_disks').
et_clause_scope('c319_2022_norm_0018','general').
instance_of('c319_2022_lm_0018','duty_to_act').
instance_of('c319_2022_lm_0018','sc_burden_or_lack').
legal_moment_source('c319_2022_lm_0018','c319_2022_norm_0018').
legal_moment_bearer('c319_2022_lm_0018','c319_2022_customer').
legal_moment_action('c319_2022_lm_0018','permanently_erase_disk_before_external_removal').
legal_moment_condition('c319_2022_lm_0018','before_external_removal').
legal_moment_part_of_agreement('c319_2022_lm_0018','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0019','8.12.1','8.12.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
clause_of('c319_2022_norm_0019','contrato_ocs_319_2022').
et_provenance('c319_2022_norm_0019','et_ocs_319_2022',paragraphs([88])).
et_provenance_page('c319_2022_norm_0019','et_ocs_319_2022',pages([29])).
document_unit_parent('c319_2022_norm_0019','c319_2022_et_0088').
action_type('destroy_disk_when_data_cannot_be_removed').
action_label('destroy_disk_when_data_cannot_be_removed','destroy disk when data cannot be removed').
et_legal_relation('c319_2022_norm_0019','duty_to_act','c319_2022_customer','destroy_disk_when_data_cannot_be_removed','if_data_cannot_be_removed','general').
et_action_target('c319_2022_norm_0019','destroy_disk_when_data_cannot_be_removed','customer_removed_storage_disks').
et_clause_scope('c319_2022_norm_0019','general').
instance_of('c319_2022_lm_0019','duty_to_act').
instance_of('c319_2022_lm_0019','sc_burden_or_lack').
legal_moment_source('c319_2022_lm_0019','c319_2022_norm_0019').
legal_moment_bearer('c319_2022_lm_0019','c319_2022_customer').
legal_moment_action('c319_2022_lm_0019','destroy_disk_when_data_cannot_be_removed').
legal_moment_condition('c319_2022_lm_0019','if_data_cannot_be_removed').
legal_moment_part_of_agreement('c319_2022_lm_0019','contrato_ocs_319_2022').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0020','8.12.1','8.12.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
clause_of('c319_2022_norm_0020','contrato_ocs_319_2022').
et_provenance('c319_2022_norm_0020','et_ocs_319_2022',paragraphs([88])).
et_provenance_page('c319_2022_norm_0020','et_ocs_319_2022',pages([29])).
document_unit_parent('c319_2022_norm_0020','c319_2022_et_0088').
action_type('take_disk_away_if_data_cannot_be_removed').
action_label('take_disk_away_if_data_cannot_be_removed','take disk away if data cannot be removed').
et_legal_relation('c319_2022_norm_0020','duty_to_omit','c319_2022_provider','take_disk_away_if_data_cannot_be_removed','if_data_cannot_be_removed','general').
et_action_target('c319_2022_norm_0020','take_disk_away_if_data_cannot_be_removed','customer_removed_storage_disks').
et_clause_scope('c319_2022_norm_0020','general').
instance_of('c319_2022_lm_0020','duty_to_omit').
instance_of('c319_2022_lm_0020','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0020','c319_2022_norm_0020').
legal_moment_bearer('c319_2022_lm_0020','c319_2022_provider').
legal_moment_action('c319_2022_lm_0020','take_disk_away_if_data_cannot_be_removed').
legal_moment_condition('c319_2022_lm_0020','if_data_cannot_be_removed').
legal_moment_part_of_agreement('c319_2022_lm_0020','contrato_ocs_319_2022').
annex_document_status('contrato_ocs_319_2022',1,'executed_contract_annex').
annex_source_unit('doc_ocs_319_2022',1,'page_21',[21],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS 21').
annex_source_unit('doc_ocs_319_2022',1,'page_22',[22],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1. Contratação dos serviços de suporte técnico para os subsistemas de armazenamento em NAS, da marca “Dell/EMC”, pelo período de até 24 (vinte e quatro) meses. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: TIVIT RIO - Estrada dos Bandeirantes, 10.916, Vargem Pequena – Jacarepaguá CEP: 22783-111 – Rio de Janeiro - RJ 2.2. Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA. 2.3. Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES. 3. COMPONENTES DA SOLUÇÃO DE SUBSISTEMAS DE ARMAZENAMENTO 3.1. Descrição dos componentes que deverão estar contemplados pelo serviço de suporte objeto desta Especificação Técnica: 3.1.1. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162201236 com capacidade líquida de 210 TB localizado no datacenter principal do BNDES; 3.1.2. 1 (um) subsistema de armazenamento em NAS do fabricante Dell/EMC modelo VNX5600 número de série CKM00162101872 Elaborado por: Revisado por: 22 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_23',[23],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 com capacidade líquida de 210 TB localizado no datacenter alternativo do BNDES; 3.1.3. Cada um dos subsistemas de armazenamento em NAS listados anteriormente possui as seguintes características principais: • 1 rack • 2 controladoras NAS (datamover) • 2 controladoras de armazenamento em bloco (SPA e SPB) • 2 unidades de gerenciamento (control station) • 124 discos SAS de 1 TB • 38 discos NL-SAS de 3,6 TB 4. CONDIÇÕES GERAIS 4.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados. 4.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso. 4.2.1. Na eventualidade da inexistência no mercado de peças iguais as dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá efetuar a troca por uma peça similar disponível no mercado, garantindo a capacidade e desempenho verificados com as peças originais. 4.3. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos. 5. VISTORIA: 5.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados. 5.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e Elaborado por: Revisado por: 23 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_24',[24],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 integral execução contratual nos termos previstos nas Especificações Técnicas. 5.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme previsto no Edital do Pregão, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES. 5.4. Todas as vistorias deverão ocorrer em até 1 (um) dia útil antes da data da sessão pública. 5.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um representante do BNDES. 5.6. A vistoria deverá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como: 5.6.1. As condições gerais dos equipamentos. 5.6.2. Informações dos equipamentos. 5.6.3. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES 5.7. Na vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes; 5.8. Por se tratarem que equipamentos que estão em produção, por questões práticas, só poderão ser aferidas informações constantes em logs e na ferramenta de administração da solução. 5.9. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado. Elaborado por: Revisado por: 24 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_25',[25],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 5.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado. 6. REQUISITOS DA PROPOSTA 6.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos. 6.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados: 6.2.1. Descrição do OBJETO. 6.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. 6.2.3. Identificação do responsável, com seu CPF e e-mail. 6.2.4. Data e assinatura do responsável. 6.2.5. Prazo de validade da proposta. 6.2.6. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital. 6.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. 6.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. 6.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 6.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). Elaborado por: Revisado por: 25 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_26',[26],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 6.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. 6.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel. 6.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES. 6.10. Serão exigidos, para aceitação da proposta, os seguintes requisitos: 6.10.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; 6.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Anexo V do Edital. 6.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas. 7. REQUISITOS PARA HABILITAÇÃO 7.1. Deverá ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa de maneira satisfatória objeto da mesma natureza ou similar ao da presente licitação. 7.1.1. Consideram-se objetos da mesma natureza ou similares ao da presente licitação a prestação de serviço de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 dispositivo de armazenamento de dados tipo NAS (Network Attached Storage) ou SAN (Storage Area Network) do fabricante DELL/EMC. 7.2. O atestado deverá conter as seguintes informações mínimas: 7.2.1. CNPJ, nome comercial, endereço e telefone da sociedade atestante; 7.2.2. Identificação (Nome, cargo/função) e forma de contato (telefone ou e-mail) do representante da sociedade atestante que vier a assinar o atestado, a fim de que o BNDES possa com ele manter contato; 7.2.3. O período de execução do serviço; 7.2.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; Elaborado por: Revisado por: 26 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_27',[27],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 7.2.5. Data da emissão do atestado; e 7.2.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s). 7.3. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação. 8. SERVIÇO DE SUPORTE TÉCNICO E ATUALIZAÇÃO 8.1. O serviço de suporte técnico deverá iniciar-se a partir de 19/01/2023, ou da data de assinatura do Contrato, o que ocorrer por último. 8.2. O serviço de suporte técnico abrangerá todos os hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 9. 8.2.1. Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto. 8.2.2. Não é obrigatória a contratação do suporte do fabricante do equipamento. 8.3. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados. 8.4. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação. 8.5. A contratada arcará com todas as despesas com seus técnicos. 8.6. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução: 8.6.1. Manutenção preventiva e corretiva dos componentes da solução; 8.6.2. Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos Elaborado por: Revisado por: 27 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_28',[28],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 componentes da solução, reconfiguração da solução e otimização de configurações, etc.; 8.6.3. Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, desde que disponibilizados publicamente pelo fabricante para a solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução que foram disponibilizados publicamente pelo fabricante, nas instalações do BNDES. 8.6.4. Resolução de dúvidas e fornecimento de esclarecimentos relativos à Utilização e configuração das funcionalidades dos componentes da solução; 8.6.5. Resolução de problemas relativos ao desempenho dos componentes da solução. 8.7. Mediante solicitação do BNDES, ao final do contrato, deverá ser realizado o apagamento de todos os dados do subsistema de armazenamento em NAS de forma segura com objetivo de impossibilitar posteriormente a recuperação dos dados e permitir a desativação do subsistema de armazenamento. Ao final do processo deve ser gerado um relatório detalhando o método utilizado para o apagamento dos dados e o escopo dos dados removidos. 8.7.1. Sempre que um disco do subsistema de armazenamento for trocado, também deverá ser realizado o apagamento de todos os dados do disco removido da mesma forma, incluindo no final a geração do relatório para o apagamento realizado. 8.8. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos subsistemas de armazenamento em NAS, parcialmente ou em sua totalidade, para outra localidade no Rio de Janeiro, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução. 8.8.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação. 8.8.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade. 8.8.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação. Elaborado por: Revisado por: 28 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_29',[29],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 8.9. Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução. 8.10. Caso seja necessária a troca de algum equipamento ou peça defeituosa, deverá ser entregue ao BNDES, em caráter definitivo, equipamento ou peça nova com características iguais ou superiores; 8.11. O equipamento ou peça que vier a substituir um equipamento ou peça do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento ou peça que foi substituído; 8.12. A coleta de discos removidos das soluções de armazenamento para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES. 8.12.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA. 8.13. A Contratada será responsável pelos serviços de transporte e remessa necessários, seja na remoção de equipamentos ou peças defeituosas ou no envio de equipamentos ou peças novas para substituição; 8.14. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo: 8.14.1. Número do chamado; 8.14.2. Data e hora do chamado; 8.14.3. Data e hora do início e do término do atendimento; 8.14.4. Identificação do defeito; 8.14.5. Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou; 8.14.6. Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento. 8.15. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo Elaborado por: Revisado por: 29 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_30',[30],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico. 8.16. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES. 8.17. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 9. 8.18. O serviço de suporte técnico também será utilizado de forma automatizada nos equipamentos que possuírem recurso de call home, conforme detalhado nos itens a seguir. 8.19. Deverá ser configurada em conjunto com o BNDES a funcionalidade de acionamento automático do suporte técnico (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos subsistemas de armazenamento. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada. 8.20. Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resposta que garanta os níveis de serviço detalhados no item 9. 9. NÍVEIS DE SERVIÇO (NS) 9.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento. 9.2. Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas para o serviço de suporte técnico. 9.3. Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de resolução do chamado. 9.4. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Elaborado por: Revisado por: 30 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_31',[31],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Severidade Descrição Tempo de resolução Falha crítica (ou risco iminente) que comprometa subsistema de armazenamento de dados em NAS incorrendo em: • Indisponibilidade (total ou parcial) do serviço. Disponibilidade: 24x7 • Desempenho excepcionalmente abaixo Início de atendimento: 2 1. Crítica do usual que impossibilite horas (Presencial). o uso razoável do equipamento. Resolução: 8 horas • Indisponibilidade da corridas a partir do início replicação externa. do atendimento. • Falha que ocasione perda de dados e seja necessária a recuperação via cópia de segurança. Falha grave (ou risco iminente) que comprometa o subsistema de armazenamento de dados em NAS incorrendo em: • Falha de componente Disponibilidade: 24x7 redundante crítico (exceto disco) resultando na Início de atendimento: 6 formação de ponto único 2.Alta horas (Presencial). de falha. • Desempenho abaixo do Resolução: 24 horas esperado. corridas a partir do início • Utilização de disco do atendimento. sobressalente (spare) sem que haja outros sobressalentes disponíveis. Problemas com solução de contorno disponível e que não impactam o uso ou o desempenho do equipamento, como: Disponibilidade: 9x5 • Falha em canal de (horário comercial) comunicação redundante que não impacte o Início de atendimento 3.Média funcionamento. remoto: 1 dia útil. • Falha de unidade de disco redundante. Resolução: 5 dias úteis a • Utilização de disco partir do dia seguinte ao sobressalente (spare) atendimento. sendo que há outros sobressalentes disponíveis. Disponibilidade: 9x5 Outras falhas com impacto mínimo (horário comercial) ao equipamento, incluindo serviços 4. Baixa de configuração. Resolução de Início de atendimento dúvidas e informações adicionais. remoto: 1 dia útil. Elaborado por: Revisado por: 31 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_32',[32],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Resolução: 7 dias úteis a partir do dia seguinte ao atendimento 9.5. A tabela acima prevê os prazos limites para o início do atendimento e para a resolução de problemas. Caso o tratamento do incidente só seja possível presencialmente, tais como troca de peças, o tempo total de atendimento será sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web. 9.6. Os tempos de resolução correspondem ao tempo decorrido entre o início do atendimento e o fechamento do chamado para a resolução do problema, entendida como a correção do sintoma, através da implementação de solução de contorno ou definitiva que possibilite o retorno da operação do equipamento. 9.7. Considera-se horário comercial aquele compreendido nos dias úteis entre 8h30 e 17h30, no horário de Brasília. 9.8. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 9.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo para resolução do chamado correspondente à faixa de prioridade determinada. 9.8.1. A contagem do tempo de resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 9.8.2. A extensão do tempo de resolução do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 9.8.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. 9.9. Na hipótese do não atendimento dos prazos estabelecidos no subitem 9.5 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 9.8, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Elaborado por: Revisado por: 32 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_33',[33],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 3% (três por cento) do pagamento referente CRÍTICA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 2% (dois por cento) do pagamento referente ALTA ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 3% (dez por cento) do pagamento referente MÉDIA ao valor mensal do serviço por dia útil de atraso ou fração proporcional. Redução de 2% (cinco por cento) do pagamento referente BAIXA ao valor mensal do serviço por dia útil de atraso ou fração proporcional. 9.10. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 12.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: 9.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; 9.10.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado. 9.11. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 10. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO 10.1. Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 10 (dez) dias corridos: 10.1.1. Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA;e Elaborado por: Revisado por: 33 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_34',[34],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 10.1.2. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES. 10.2. Entregues os itens listados acima, a comissão de recebimento do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários. 10.3. Verificado, pela comissão de recebimento do BNDES, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte. 11. PAGAMENTOS 11.1. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado: 11.1.1. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 9.9 e 9.10, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado; 11.1.1.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço. 11.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 11.1.3. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO. 12. PENALIDADES 12.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações Elaborado por: Revisado por: 34 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_35',[35],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades: 12.1.1. Advertência; 12.1.2. Multa de até 20% (vinte por cento) do valor da parcela descumprida do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 9.9 das Especificações Técnicas; 12.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 12.1.2 destas Especificações Técnicas. 12.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração. 12.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 12.3. O somatório de todas as penalidades aplicadas em razão do item 12.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual. 12.4. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa. 12.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. 13. PRAZO DE VIGÊNCIA DO CONTRATO 13.1. A vigência do Contrato será de até 24 (vinte e quatro) meses, contados a partir de 19/01/2023 ou da data de assinatura do contrato, o que ocorrer por último, com possibilidade de prorrogação por mais 12 (doze) meses. 13.2. Após o primeiro ano, o BNDES poderá rescindir de forma antecipada o contrato, sem a cobrança de multas, respeitando-se o prazo de aviso da CONTRATADA com antecedência de no mínimo 1 (um) mês da data de rescisão do contrato. Elaborado por: Revisado por: 35 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_36',[36],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 14. REAJUSTE 14.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 15. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 15.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4). 15.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4). 15.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4). 15.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 15.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 15.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais; 15.7. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais; Elaborado por: Revisado por: 36 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_source_unit('doc_ocs_319_2022',1,'page_37',[37],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 15.8. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior; 15.9. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; 15.10. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; 15.11. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 9.4); 15.12. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto. 15.13. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. 16. VALOR ESTIMADO DA LICITAÇÃO 16.1. O valor global estimado para o objeto em tela é de R$ 292.598,40 (duzentos e noventa e dois mil, quinhentos e noventa e oito reais e quarenta centavos), conforme detalhado na tabela a seguir: Subsistemas de armazenamento em NAS da marca “Dell/EMC” - modelo VNX5600 números de série CKM00162201236 e CKM00162101872 Quantidade 2 Valor unitário mensal (A2) R$ 6.095,80 Quantidade de meses (A3) 24 Subtotal (Sub1) Sub1=(A1*A2*A3) R$ 292.598,40 Valor Global da Proposta (A) = Sub1 R$ 292.598,40 16.2. O valor unitário estimado detalhado acima será o máximo admitido no certame. Elaborado por: Revisado por: 37 Gedir Fabiano de Morais Gonçalves Eduardo Carneiro da Cunha Analista de Sistemas – ATI/DESET/GINF Coordenador de Serviços – ATI/DESET/GINF Matr.: 11816-8 Matr.: 11210-0').
annex_document_status('contrato_ocs_319_2022',2,'executed_contract_annex').
annex_source_unit('doc_ocs_319_2022',2,'page_38',[38],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO II – PROPOSTA 38').
annex_source_unit('doc_ocs_319_2022',2,'page_39',[39],'Ao Banco Nacional de Desenvolvimento Econômico e Social - BNDES Av. República do Chile nº 100 – Rio de Janeiro/RJ Pregão Eletrônico nº 037/2022 - BNDES (UASG: 201014) PROPOSTA COMERCIAL CELERIT SERVIÇOS DE INFORMÁTICA LTDA - EPP CNPJ: 02.298.314/0001-48 ENDEREÇO: Rua Visconde de Sepetiba, 935 - Salas 1301 e 1302 Niterói-RJ CEP: 24020-206 TELEFONE: (21) 2613.6484 E-MAIL: ana.lucia@celerit.com.br www.celerit.com.br I.E: 78.749.687 I.M: 146867-7 REPRESENTANTE LEGAL: Carlos Roberto Visser Brasileiro, Casado, Sócio/Diretor Comercial RG: 5966744-4 DETRAN-RJ CPF: 776.575.277-49 Estabelecimento vinculado à execução contratual: CELERIT SERVIÇOS DE INFORMÁTICA LTDA - EPP CNPJ: 02.298.314/0001-48 ENDEREÇO: Rua Visconde de Sepetiba, 935 - Salas 1301 e 1302 Niterói-RJ CEP: 24020-206 ___________________________________________________________________________________________ Descrição do Objeto Ofertado: Contratação de serviços de Suporte Técnico para os subsistemas de armazenamento em NAS, da marca “DELL/EMC”, pelo período de até 24 (vinte e quatro) meses. Celerit Serviços de Informática Ltda Rua Pequetita, 215 7º andar, Vila Olímpia, São Paulo - Visconde de Sepetiba 935, SL1301-1302, Centro Niterói, Rio de Janeiro').
annex_source_unit('doc_ocs_319_2022',2,'page_40',[40],'Planilha de Preços Item Descrição Quantidade Preço Unitário Preço Mensal Mensal Total serviços de Suporte Técnico para solução 1 de armazenamento 2 2.416,66 4.833,32 centralizado de dados em NAS Custo Total Mensal de Suporte (R$) 4.833,32 Custo Total de Suporte por 24 meses (R$) 115.999,68 O Licitante CELERIT SERVIÇOS DE INFORMÁTICA LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como as condições de execução do objeto, propondo sua execução pelo valor global de R$ 115.999.68 (Cento e quinze mil, novecentos e noventa e nove reais e sessenta e oito centavos), observados os valores unitários cobrados na planilha acima. Declaramos que nos preços propostos estão incluídos todos os custos e despesas, inclusive taxas, impostos, contribuições, encargos sociais e trabalhistas, transportes, viagens, seguros, insumos e quaisquer tributos inerentes ao objeto relativo a este procedimento licitatório. Esta proposta tem validade de 60 (sessenta) dias, a contar da data de abertura da sessão pública. Niterói, 18 de novembro de 2022. __________________________ Carlos Roberto Visser Sócio/Dir. Comercial RG: 5966744-4 DETRAN-RJ Celerit Serviços de Informática Ltda. Celerit Serviços de Informática Ltda Rua Pequetita, 215 7º andar, Vila Olímpia, São Paulo - Visconde de Sepetiba 935, SL1301-1302, Centro Niterói, Rio de Janeiro').
annex_document_status('contrato_ocs_319_2022',3,'executed_contract_annex').
annex_source_unit('doc_ocs_319_2022',3,'page_42',[42],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Descrição Consequência Medidas Alocaçãodo Risco Mitigadoras Risco Risco Atinente Atraso na execução do objeto contratual Período sem cobertura Diligência da Contratada Ao Tempo da por culpa da Contratada. dos serviços de suporte Contratada na Execução e aplicação de execução penalidades. contratual. Fatos retardadores ou impeditivos da Período sem cobertura Planejamento Contratada execução do Contrato próprios do risco dos serviços de empresarial. ordinário da atividade empresarial ou da suporte. execução. Atraso na execução do objeto contratual Período sem cobertura Cumprimento BNDES por culpa do BNDES dos serviços de pelo BNDES suporte. das atividades necessárias a regular execução contratual. Fatos retardadores ou impeditivos da Aumento do custo do Revisão de BNDES execução do Contrato que não estejam produto e/ou do preço. na sua álea ordinária, tais como fatos do serviço. príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Risco da Alteração de enquadramento tributário, Aumento ou diminuição Planejamento Contratada Atividade em razão do resultado ou de mudança do lucro da Contratada. tributário. Empresarial da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da taxa de câmbio Aumento do custo do Instrumentos Contratada produto e/ou do financeiros serviço. de proteção cambial (hedge). Elevação dos custos operacionais para Aumento do custo do Reajuste anual BNDES o desenvolvimento da atividade produto e/ou do de preço. empresarial em geral e para a execução serviço. do objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais Planejamento Contratado definidos na linha anterior, quando empresarial. superior ao índice de reajuste previsto Aumento do custo do na Cláusula de Equilíbrio Econômico- produto e/ou do Financeiro do Contrato. serviço. 42 Elaborado por: Revisado por: Antony Seabra de Medeiros Carlos Roberto Marques Junior Coordenador de Serviço ATI/DEGAT/GPLAT Gerente Substituto ATI/DEGAT/GPLAT Matr. 09898-1 Matr. 011812-5').
annex_source_unit('doc_ocs_319_2022',3,'page_43',[43],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Riscos Responsabilização do BNDES por Geração de custos Ressarcimento, Contratada Trabalhista e verbas trabalhistas e previdenciárias dos trabalhistas e/ou pela Previdenciário profissionais da Contratada alocados na previdenciários para o Contratada, ou execução do objeto contratual. BNDES, além de retenção de eventuais honorários pagamento e advocatícios, multas e compensação verbas sucumbenciais. com valores a esta devidos, da quantia despendida pelo BNDES. Risco Responsabilização do BNDES por Débito ou Ressarcimento, Contratada Tributário recolhimento indevido em valor menor crédito tributário pela e Fiscal (não ou maior que o necessário, ou ainda de ou fiscal (não Contratada, tributário). ausência de recolhimento, quando tributário). ou retenção de devido, sem que haja culpa do BNDES. pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES. 43 Elaborado por: Revisado por: Antony Seabra de Medeiros Carlos Roberto Marques Junior Coordenador de Serviço ATI/DEGAT/GPLAT Gerente Substituto ATI/DEGAT/GPLAT Matr. 09898-1 Matr. 011812-5').
annex_document_status('contrato_ocs_319_2022',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_319_2022',4,'page_45',[45],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TERMO DE CONFIDENCIALIDADE PARA CONTRATOS ADMINISTRATIVOS CELERIT SERVIÇOS DE INFORMÁTICA LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 319/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 45').
annex_source_unit('doc_ocs_319_2022',4,'page_46',[46],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 319/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 319/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 319/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu 46').
annex_source_unit('doc_ocs_319_2022',4,'page_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 319/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada 47').
annex_source_unit('doc_ocs_319_2022',4,'page_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 319/2022. DE ACORDO, _______________________________________ RESPONSÁVEL 48').
annex_source_unit('doc_ocs_319_2022',4,'clausula_primeira',[45],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 319/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_319_2022',4,'clausula_primeira','c319_2022_provider','acknowledges_contact_with_bndes_system_private_information').
contract_clause('contrato_ocs_319_2022','c319_2022_norm_0021','ANEXO IV / CLÁUSULA PRIMEIRA','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 319/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c319_2022_norm_0021','contrato_ocs_319_2022').
annex_provenance('c319_2022_norm_0021','doc_ocs_319_2022',4,'clausula_primeira',[45]).
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
annex_legal_relation('c319_2022_norm_0021','duty_to_act','c319_2022_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c319_2022_norm_0021','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
legal_relation_instance('c319_2022_norm_0021','duty_to_act','c319_2022_provider','maintain_confidentiality_of_private_bndes_system_information').
instance_of('c319_2022_lm_0021','duty_to_act').
instance_of('c319_2022_lm_0021','hsp_burden_or_lack').
legal_moment_source('c319_2022_lm_0021','c319_2022_norm_0021').
legal_moment_bearer('c319_2022_lm_0021','c319_2022_provider').
legal_moment_action('c319_2022_lm_0021','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c319_2022_lm_0021','none').
legal_moment_part_of_agreement('c319_2022_lm_0021','contrato_ocs_319_2022').
contract_risk_allocation('contrato_ocs_319_2022','c319_2022_risk_42_104','Risco Atinente Ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e aplicação de penalidades.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('c319_2022_risk_42_104','doc_ocs_319_2022',42,104).
contract_risk_allocation('contrato_ocs_319_2022','c319_2022_risk_42_108','Risco Atinente Ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('c319_2022_risk_42_108','doc_ocs_319_2022',42,108).
contract_risk_allocation('contrato_ocs_319_2022','c319_2022_risk_42_109','Risco Atinente Ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('c319_2022_risk_42_109','doc_ocs_319_2022',42,109).
contract_risk_allocation('contrato_ocs_319_2022','c319_2022_risk_42_110','Risco Atinente Ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('c319_2022_risk_42_110','doc_ocs_319_2022',42,110).
contract_risk_allocation('contrato_ocs_319_2022','c319_2022_risk_42_111','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('c319_2022_risk_42_111','doc_ocs_319_2022',42,111).
contract_risk_allocation('contrato_ocs_319_2022','c319_2022_risk_42_115','Risco da Atividade Empresarial','Variação da taxa de câmbio','Aumento do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada').
contract_risk_allocation_source('c319_2022_risk_42_115','doc_ocs_319_2022',42,115).
contract_risk_allocation('contrato_ocs_319_2022','c319_2022_risk_42_116','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra.','Aumento do custo do produto e/ou do serviço.','Reajuste anual de preço.','BNDES').
contract_risk_allocation_source('c319_2022_risk_42_116','doc_ocs_319_2022',42,116).
contract_risk_allocation('contrato_ocs_319_2022','c319_2022_risk_42_117','Risco da Atividade Empresarial','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratado').
contract_risk_allocation_source('c319_2022_risk_42_117','doc_ocs_319_2022',42,117).
contract_risk_allocation('contrato_ocs_319_2022','c319_2022_risk_43_101','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c319_2022_risk_43_101','doc_ocs_319_2022',43,101).
contract_risk_allocation('contrato_ocs_319_2022','c319_2022_risk_43_105','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c319_2022_risk_43_105','doc_ocs_319_2022',43,105).
