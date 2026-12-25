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

% === ABox: OCS 160/2022 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_160_2022','Contrato_OCS_160_2022.pdf','236655698548d574a222f5b48bba1e748cafbc9aab32553ba8b66ef5cd6e31a2',71).
fkm_document_for_contract('doc_ocs_160_2022','contrato_ocs_160_2022').
source_page('doc_ocs_160_2022',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 160/2022 CONTRATO SAP Nº 4400005080 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E UNITECH RIO COMERCIO E SERVICOS LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e UNITECH RIO COMERCIO E SERVICOS LTDA., com sede em Rua Almirante Mariah, nº 288, São Cristóvão, CEP: 20.931-720, Rio de Janeiro, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 32.578.387/0001-54, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 021/2022 - BNDES, autorizado em 06/06/2022, por intermédio da IP ATI/DESET nº 014/2022, de 01/06/2022, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico para equipamentos servidores de TI, Itens I e II, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 021/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. 1 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar de 29/08/2022 ou da data de assinatura do contrato, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. 2 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor do Contrato, com o apoio da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até: ITEM I - R$ 295.350,57 (duzentos e noventa e cinco mil, trezentos e cinquenta reais e cinquenta e sete centavos); ITEM II – R$ 78.137,84 (setenta e oito mil, cento e trinta e sete reais e oitenta e quatro centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que 3 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; 4 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; 5 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 21/06/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. 6 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos 7 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: 8 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; 9 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XII. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao Serviço de Suporte Técnico. XIII. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; XIV. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA; XV. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; XVI. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais; XVII. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais; XVIII. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço. XIX. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XX. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: 10 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através 11 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e 12 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. 13 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica 14 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, José Maciel Franco Junior, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função; 15 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – 16 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. 17 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e 18 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato 19 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 021/2022 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA PRIMEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. 20 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento. E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo FERNANDO PASSERI Assinado de forma digital por DIOGO MORENO Assinado de forma digital por LAVRADO:00486757 FERNANDO PASSERI LAVRADO:00486757765 PEREIRA DIOGO MORENO PEREIRA GOMES:09278449741 GOMES:0927844974 765 Dados: 2022.07.18 13:04:35 -03''00'' 1 _____________________________________________________________________ Dados: 2022.07.15 16:02:00 -03''00'' BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES RAMON HASKY Assinado de forma digital por RAMON HASKY VALDEOLIVAS:11 VALDEOLIVAS:11428140760 Dados: 2022.07.14 15:11:11 428140760 -03''00'' _____________________________________________________________________ UNITECH RIO COMERCIO E SERVICOS LTDA. Testemunhas: Dados: Assinado 2022.07.06 Assinado digitalmente por 2022.07.13 Digitalmente por Denise Souza 11:54:22 -03''00'' Bruno Calvão de Abreu 15:00:39 -03''00'' _________________________________ _________________________________ Nome/CPF: Nome/CPF: 21 Contrato OCS nº 160/2022 Contratante: BNDES Contratado: UNITECH RIO COMERCIO E SERVICOS LTDA').
source_page('doc_ocs_160_2022',22,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1. Serviço de Suporte Técnico para equipamentos servidores de datacenter, prestados conforme estas Especificações Técnicas e observados os seguintes itens detalhados a seguir. 1.2. ITEM I 1.2.1. Serviço de Suporte Técnico para o conjunto de servidores da fabricante HUAWEI e seus componentes, de acordo com as especificações constantes deste documento: 1.2.1.1. 72 (setenta e dois) servidores HUAWEI RH2288H V3. A listagem com número de série dos equipamentos pode ser localizada no item 17. 1.2.1.2. 20 (vinte) servidores HUAWEI RH5885H V3. A listagem com número de série dos equipamentos pode ser localizada no item 18. 1.3. ITEM II 1.3.1. Serviço de Suporte Técnico para o conjunto de servidores da fabricante DELL e seus componentes, de acordo com as especificações constantes deste documento: 1.3.1.1. 10 (dez) servidores DELL POWEREDGE R740. A listagem com número de série dos equipamentos pode ser localizada no item 19. 1.3.1.2. 33 (trinta e três) servidores DELL POWEREDGE R905. A listagem com número de série dos equipamentos pode ser localizada no item 20. 1.4. Cada ITEM poderá ser arrematado por LICITANTES distintas, de acordo com o menor valor ofertado por ITEM. 1.5. O Serviço de Suporte Técnico a ser contratado envolverá suporte para questões de hardware e correções de software que tenham sido disponibilizadas publicamente pelo fabricante. Não é obrigatória a contratação do serviço de suporte oficial do fabricante do equipamento. 1.6. Detalhes de configurações dos equipamentos podem ser obtidos nesse documento, por meio de consulta no site do fabricante com a tag ou modelo do equipamento ou através de agendamento de vistoria prévia aos ambientes do BNDES. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',23,'Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111 C. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo - SP D. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília - DF E. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife - PE 2.2. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas unidades funcionais dentro do mesmo município e/ou mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pelas CONTRATADAS 3. CONDIÇÕES GERAIS 3.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados, e virem acompanhados dos manuais de instalação em português do Brasil ou em inglês preferencialmente em mídia digital. 3.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso. Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',24,'3.3. Na eventualidade da inexistência no mercado de peças iguais à dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá trocar por uma peça similar ou superior disponível no mercado, para que a substituição necessária não degrade o desempenho do equipamento ou suas funcionalidades. Por exemplo, não se limitando a esse, na eventualidade de não existir pente de memória igual ao dispositivo em uso, para o correto funcionamento do equipamento, a CONTRATADA deverá trocar todos os pentes de memória de um servidor para garantir o seu correto funcionamento, garantindo minimamente a quantidade e velocidade da memória original do equipamento. 3.3.1. Não serão permitidas peças diferentes como memória, processador, placa de rede, HBA, disco, fonte no mesmo equipamento. 3.4. A coleta de discos removidos dos equipamentos servidores para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES. 3.4.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA. 4. VISTORIA 4.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados. 4.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas. 4.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme previsto no Edital do Pregão, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES 4.4. Todas as vistorias deverão ocorrer em até 2 (dois) dias úteis antes da data da sessão pública. 4.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um empregado do BNDES 4.6. A vistoria deverá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como: 4.6.1. As condições gerais dos equipamentos. 4.6.2. Informações da iBMC e iDRAC dos equipamentos. 4.6.3. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',25,'estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES 4.7. Na vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes; 4.8. Por se tratarem de equipamentos que estão em produção não poderão ser aferidas informações de BIOS ou do processo de boot, apenas informações constantes na iDRAC, na iBMC ou log dos equipamentos. 4.9. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado. 4.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado. 5. REQUISITOS DA PROPOSTA 5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) item(ns) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos. 5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados: 5.2.1. Descrição clara do ITEM do OBJETO a que se refere. 5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. 5.2.3. Identificação do responsável, com seu CPF e e-mail. 5.2.4. Data e assinatura do responsável. 5.2.5. Prazo de validade da proposta. 5.2.6. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital. 5.3. Deverá ser apresentada uma Proposta de Preços para cada ITEM de interesse da LICITANTE. 5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',26,'5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. 5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 5.7. A Proposta de Preço para cada ITEM deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. 5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos Serviços de Suporte Técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel. 5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES. 5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos: 5.11.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; 5.11.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas. 5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas. 6. REQUISITOS PARA HABILITAÇÃO 6.1. Para cada um dos ITENS deve ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa, sem ressalvas quanto à qualidade, objeto da mesma natureza ou similar ao respectivo item da presente licitação. 6.1.1. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação a prestação de Serviço de Suporte Técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 40% (quarenta por cento) do quantitativo TOTAL de servidores físicos do respectivo item que deseja comprovar. 6.2. Será aceito o somatório de atestados para a comprovação da capacidade técnica desde que para serviços prestados em período concomitante de tempo. Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',27,'6.3. O atestado deverá conter as seguintes informações mínimas: 6.3.1. CNPJ, nome comercial, endereço e telefone da(s) sociedade(s) atestante(s); 6.3.2. Nome, cargo/função, endereço, telefone e e-mail do(s) representante(s) da(s) sociedade(s) atestante(s) que vier(em) a assinar o(s) atestado(s), a fim de que o BNDES possa com ele(s) manter contato; 6.3.3. O período de execução do serviço; 6.3.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; 6.3.5. Data da emissão do(s) atestado(s); e 6.3.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s). 6.4. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação. 7. ESPECIFICAÇÕES TÉCNICAS DO ITEM I – Servidores HUAWEI 7.1. Todos os servidores de um modelo possuem a mesma configuração. MODELO: HUAWEI RH2288H V3 7.2. As informações descritas abaixo foram obtidas a partir da iBMC: 7.2.1. Modelo Huawei RH2288H V3, com 2 processadores Intel(R) Xeon(R) CPU E5-2680 v3 @ 2.50GHz, 48 Logical Processors , 6 interfaces de rede e 768 GB de memória. 7.2.2. Placa mãe do fabricante Huawei e modelo BC11HGSA. 7.2.3. Processadores Intel(R) Xeon(R) CPU E5-2680 v3 @ 2.50GHz, com Clock Speed de 2500 MHz, 12 cores e 24 threads. Os caches L1/L2/L3 são respectivamente de 32/256/30720 KB. 7.2.4. Os servidores possuem 768 GB de memória RAM DDR4 com tecnologia de correção de erros ECC (Error Correction Code). 7.2.5. Os pentes de memória são todos do mesmo tipo e modelo, compatíveis com as taxas máximas possíveis de transferência dos processadores e do barramento ofertados na solução. 7.2.6. As memórias são pentes com capacidade de 32768 MB com Clock Speed de 2400MHz, tipo DDR4 do fabricante Hynix. Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',28,'7.2.7. Controladora do tipo LSI SAS3108 que suporta os RAID Levels RAID(0/1/5/6/10/50/60), Mode RAID, com memória de 1024 MB, interface SAS 12G e Strip Size Range de 64 KB até1 MB. 7.2.8. Os dois discos são do tipo SSD modelo HWE32SS3008L000N com 744.126 GB cada e estão organizados em 3 Logical drives com capacidade de 20.000, 384.000 e 340.126 GB em RAID Level RAID1 com Strip Size de 256 KB. 7.2.9. Os equipamentos possuem 4 Fan Module Front/Rear modelo 02310YKN 8056. 7.2.10. As duas fontes de energia são da DELTA 1200W PLATINUM PS com Rated Power de 1200 e Input mode AC/DC. 7.2.11.Dispositivos de rede: 7.2.11.1. Uma placa Huawei modelo: 2*10GE, modelo Chip: X540, fabricante Chip: Intel. 7.2.11.2. Duas placas Emulex Corporation Modelo: 2*10GE, Modelo Chip: BE3, Fabricante Chip: Emulex. 7.2.11.3. Duas FC Adapter Emulex Corporation Modelo: Single/Dual Port 8G FC HBA, Modelo: Single/Dual Port 8G FC HBA, Modelo Chip: LPE12000-AP/LPE12002-AP, Fabricante Chip: Emulex(Avago). 7.2.12.PCIe CARD 7.2.12.1. 2 Saturn-X LightPulse Fibre Channel Host Adapter, fabricante Emulex Corporation. 7.2.12.2. 2 OneConnect 10Gb NIC (be3), fabricante Emulex Corporation. 7.2.13.Outros dispositivos: 7.2.13.1. Dois Riser Card: Fabricante: Huawei Tipo: Riser(X16*1+X8*1) 7.2.13.2. HDD backplane Fabricante: Huawei, Tipo: 8*2.5 SAS/SATA 7.2.13.3. RAID CARD:1 Fabricante: Huawei Tipo: LSI SAS3108 MODELO: HUAWEI RH5885H V3 7.3. As informações descritas abaixo foram obtidas a partir da iBMC: 7.3.1. Modelo Huawei RH5885H V3, com 4 processadores Intel(R) Xeon(R) CPU E7-4809 v4 @ 2.10GHz, 64 Logical Processors , 6 interfaces de rede e 1 TB de memória. 7.3.2. Placa mãe do fabricante Huawei e modelo BC61BFSC. 7.3.3. Processadores são Intel(R) Xeon(R) CPU E7-4809 v4 @ 2.10GHz, com Clock Speed de 2500 MHz, 8 cores e 16 threads. Os caches L1/L2/L3 são respectivamente de 32/256/20480 KB. Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',29,'7.3.4. Os servidores possuem 1 TB de memória RAM DDR4 com tecnologia de correção de erros ECC (Error Correction Code). 7.3.5. Os pentes de memória são todos do mesmo tipo e modelo, compatíveis com as taxas máximas possíveis de transferência dos processadores e do barramento ofertados na solução. 7.3.6. As memórias são pentes com capacidade de 32768 MB com Clock Speed de 2400MHz, tipo DDR4 do fabricante Hynix. 7.3.7. Controladora do tipo LSI SAS3108 que suporta os RAID Levels RAID (0/1/5/6/10/50/60), Mode RAID, com memória de 1024 MB, interface SAS 12G e Strip Size Range de 64 KB até1 MB. 7.3.8. Os dois discos são do tipo SSD modelo HWE32SS3008L000N com 744.126 GB cada estão organizados em 3 Logical drives com capacidade de 20.000, 384.000 e 340.126 GB em RAID Level RAID1 com Strip Size de 256 KB. 7.3.9. Os equipamentos possuem 5 Fan Module Front/Rear modelo 02310STL FAN. 7.3.10.As duas fontes de energia são da HUAWEI 1 EPW2000-12A com Rated Power de 2000 e Input mode AC/DC. 7.3.11.Dispositivos de rede: 7.3.11.1. Uma placa Huawei modelo: 2*10GE, modelo Chip: X540, fabricante Chip: Intel. Modelo: 2*10GE. 7.3.11.2. Duas placas Emulex Corporation Modelo: 2*10GE, Modelo Chip: BE3, Fabricante Chip: Emulex Modelo: 2*10GE 7.3.11.3. Duas FC Adapter Emulex Corporation Modelo: Single/Dual Port 8G FC HBA, Modelo: Single/Dual Port 8G FC HBA, Modelo Chip: LPE12000-AP/LPE12002-AP, Fabricante Chip: Emulex(Avago). 7.3.12.PCIe CARD 7.3.12.1. 2 ISP2532-based 8Gb Fibre Channel to PCI Express HBA fabricante: QLogic Corp. 7.3.12.2. 2 OneConnect 10Gb NIC (be3), fabricante Emulex Corporation. 7.3.13.Outros dispositivos: 7.3.13.1. Dois Riser Card: Fabricante: Huawei Tipo: Riser(Riser(X8*4+X4*2) e Riser(X16*2+X4*2) 7.3.13.2. HDD backplane Fabricante: Huawei, Tipo: 8*2.5 SAS/SATA 7.3.13.3. RAID CARD:1 Fabricante: Huawei Tipo: LSI SAS3108 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',30,'7.4. As listagens contendo o número de série dos equipamentos podem ser localizadas nos itens 17 e 18 e podem ser utilizadas para consultar o site do fabricante para obtenção de detalhes sobre características, drivers, modelos, manuais de configuração, operação e instalação dos equipamentos. 8. ESPECIFICAÇÕES TÉCNICAS DO ITEM II – Servidores DELL 8.1. Todos os servidores de um modelo possuem a mesma configuração, excetuando-se a quantidade de discos de alguns servidores DELL POWEREDGE R905. MODELO: DELL POWEREDGE R740 8.2. As informações descritas abaixo foram obtidas a partir da iDRAC: 8.2.1. Modelo Dell POWEREDGE R740, com 2 processadores Intel(R) Xeon(R) Gold 5118 CPU @ 2.30GHz, 48 Logical Processors , 8 interfaces de rede e 768 GB de memória. 8.2.1.1. Processadores são Intel(R) Xeon(R) Gold 5118 CPU @ 2.30GHz, 12 cores e 24 threads. Os caches L1/L2/L3 são respectivamente de 768 / 12288 / 16896 KB. 8.2.1.2. Chassis with up to 8 x 2.5" SAS/SATA Hard Drives for 2CPU Configuration 8.2.1.3. No Internal Optical Drive 8.2.1.4. UEFI BIOS Boot Mode with GPT Partition 8.2.1.5. Standard 1U Heatsink 8.2.1.6. SFP+, SR, Optical Transceiver, Intel, 10Gb-1Gb 8.2.1.7. PERC H740P RAID Controller, LP Adapter 8.2.1.8. No Trusted Platform Module 8.2.2. Os servidores possuem 768 GB de memória RAM DDR4 com tecnologia de correção de erros ECC (Error Correction Code). 8.2.3. Placa mãe do fabricante Dell modelo POWEREDGE R740/R740XD Motherboard. 8.2.4. As memórias são pentes com capacidade de 32768 MB com Clock Speed de 2666MHz, tipo DDR4 do fabricante Dell. 8.2.4.1. 32GB RDIMM 2666MT/s Dual Rank 8.2.5. 6 Fan type Standard Performance 6000 RPM. Standard Fans for R740/740XD 8.2.6. Duas fontes de energia são modelo PWR SPLY,1100W, RDNT, DELTA. Dual, Hot- plug, Redundant Power Supply (1+1), 1100W 8.2.7. Dispositivos de rede: Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',31,'8.2.7.1. Intel Ethernet i350 QP 1Gb Network Daughter Card 8.2.7.1.1. Integrated NIC 1 Ports 1 to 4 Partition 1 - PCI 8.2.7.1.2. Descrição: Gigabit 4P I350-t rNDC 8.2.7.1.3. Tipo do dispositivo: PCIDevice 8.2.7.1.4. Fabricante: Intel Corporation 8.2.7.2. Intel X710 Dual Port 10GbE Direct Attach SFP+ Adapter, PCIe Full Height 8.2.7.2.1. NIC in Slot 1 Port 1 Partition 1 - PCI Device 8.2.7.2.2. NIC in Slot 1 Port 2 Partition 1 - PCI Device 8.2.7.2.3. NIC in Slot 7 Port 1 Partition 1 - PCI Device 8.2.7.2.4. NIC in Slot 7 Port 2 Partition 1 - PCI Device 8.2.7.2.5. Descrição: Ethernet 10G 2P X710 Adapter / Ethernet Converged Network Adapter X710 8.2.7.2.6. Tipo do dispositivo: PCIDevice 8.2.7.2.7. Fabricante: Intel Corporation 8.2.7.2.8. Tipo de slot: PCI Express Gen 3 x16 8.2.7.3. Quatro (4) dispositivos FIBRE CHANNEL 8.2.7.3.1. Fibre Channel in Slot 2 Port 1 - PCI Device 8.2.7.3.2. Fibre Channel in Slot 2 Port 2 - PCI Device 8.2.7.3.3. Fibre Channel in Slot 3 Port 1 - PCI Device 8.2.7.3.4. Fibre Channel in Slot 3 Port 2 - PCI Device 8.2.8. Descrição:QLE2562 PCI Express to 8Gb FC Dual Channel - QLogic 2562 Dual Port 8Gb Fibre Channel HBA, PCIe Full Height 8.2.8.1.1. Tipo do dispositivo: PCIDevice 8.2.8.1.2. Fabricante: QLogic Corp. 8.2.8.1.3. Tipo de slot: PCI Express Gen 3 x16 8.2.9. Dois discos do tipo SSD do fabricante TOSHIBA modelo PX05SMB040Y com 372 GB cada estão organizados em 3 Logical drives com capacidade de 256, 20 e 96 GB em RAID Level RAID1. 8.2.9.1. RAID Controller in Slot 6 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',32,'8.2.9.1.1. Cachecade Capability:Cachecade Virtual Disk not supported 8.2.9.1.2. CacheSizeInMB:8192 MB 8.2.9.1.3. ConnectorCount:2 8.2.9.1.4. DeviceCardDataBusWidth:8x or x8 8.2.9.1.5. DeviceCardManufacturer:DELL 8.2.9.1.6. DeviceCardSlotLength:LongLength 8.2.9.1.7. DeviceCardSlotType:PCI Express Gen3 x16 8.2.9.1.8. DeviceType:Controller 8.2.9.2. RAID Controller in Slot 6 - PCI Device 8.2.9.2.1. Description:PERC H740P Adapter 8.2.9.2.2. DeviceType:PCIDevice 8.2.9.2.3. Manufacturer:Broadcom / LSI 8.2.9.2.4. SlotLength:Long Length 8.2.9.2.5. SlotType:PCI Express Gen 3 x16 8.2.9.3. Virtual Disks 0, 1 and 2 on RAID Controller 8.2.9.3.1. DeviceType:VirtualDisk 8.2.9.3.2. MediaType:Solid State Drive 8.2.9.3.3. RAIDTypes:RAID1 8.3. Informações adicionais podem ser obtidas com o service tag no site do fabricante (https://www.dell.com/support/kbdoc/pt-br/000125283/como-verificar-a- configura%C3%A7%C3%A3o-de-sistema-no-seu-sistema-dell). MODELO: DELL POWEREDGE R905 8.4. 30 servidores DELL POWEREDGE R905 possuem 4 discos físicos que totalizam 1,09 TB. 8.5. 3 servidores DELL POWEREDGE R905 possuem 6 discos físicos que totalizam 1,63 TB. Os números seriais dos respectivos servidores são D1R0FN1, CSFGFN1 e 33R0FN1 e podem ser vistos no item 20. 8.6. As informações descritas abaixo foram obtidas a partir da iDRAC: Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',33,'8.6.1. Modelo Dell POWEREDGE R905, com Six-Core AMD Opteron(tm) Processor 8435 CPU @ 2.593GHz, 24 Logical Processors , 12 interfaces de rede e 256 GB de memória. 8.6.1.1. Processor Type: Six-Core AMD Opteron(tm) Processor 8435 - 6x512K Cache, HT3,PPB. 8.6.1.2. CPU Cores: 24 CPUs x 2.59 GHz. 4 Sockets, 6 Cores per Socket and 24 logical Processors. 8.6.1.3. 256GB Memory, 32X8GB, 667MHz 8.6.1.4. DVD-ROM Drive, Internal, SATA 8.6.1.5. 1X8 SAS Backplane, for 2.5 Inch SAS Hard Drives only POWEREDGE R905 8.6.1.6. PERC6i SAS RAID Controller Internal with Battery Qlogic 2462 Dual Channel 4GB Optical Fiber Channel HBA PCI-E Card 8.6.1.7. 4x Broadcom NetXtreme II 5708 1GbE Onboard NICs with TOE 8.6.2. 4x 300GB 10K RPM Serial-Attach SCSI 3Gbps 2.5-in HotPlug Hard Drive (NÚMERO DE PEÇA: C975M HD, 300G, SAS, 10K, 2.5, SGT, FRFLY) 8.6.3. Interface de rede QLogic Corporation QLogic NetXtreme II BCM5708 1000Base-T, adapter (VNICs 0, 1, 2 e 3) 8.6.4. 2 placas de rede com 4 portas cada modelo Intel Corporation PRO/1000 PF Quad Port Server adapter (VNICs 4, 5, 6, 7, 8, 9, 10 e 11) 8.7. Informações adicionais podem ser obtidas com o service tag no site do fabricante (https://www.dell.com/support/kbdoc/pt-br/000125283/como-verificar-a- configura%C3%A7%C3%A3o-de-sistema-no-seu-sistema-dell). 8.8. As listagens contendo o número de série dos equipamentos podem ser localizadas nos itens 19 e 20 e podem ser utilizadas para consultar o site do fabricante para obtenção de detalhes sobre características, drivers, modelos, manuais de configuração, operação e instalação dos equipamentos. 8.9. O Serviço de Suporte Técnico dos servidores DELL POWEREDGE, item II do objeto, será realizada somente nas unidades funcionais Rio-DC1 e Rio-DC2. 9. SERVIÇO DE SUPORTE TÉCNICO 9.1. Não há obrigatoriedade de contratação do suporte oficial do fabricante pela CONTRATADA. 9.2. São obrigações do serviço de suporte Técnico: 9.2.1. instalar atualizações, correções (patches) disponibilizadas publicamente pelo fabricante (incluindo firmwares) que integrem o equipamento; Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',34,'9.2.2. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades, tanto dos hardwares quanto dos softwares envolvidos na administração dos equipamentos; 9.2.3. comunicar ao BNDES a descoberta de problemas, bugs, ou limitações em qualquer componente do item ofertado; 9.2.4. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades; 9.2.5. resolver quaisquer problemas de hardware; 9.2.6. instalar, atualizar e substituir peças, componentes quando da constatação de falhas ou defeitos nestes itens; 9.2.7. solucionar os chamados automáticos efetuados pelo equipamento, propondo a substituição de peças, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha; 9.2.8. orientar e acompanhar a execução de procedimentos de atualização de software e firmware do item ofertado; 9.2.9. instalação ou atualização de versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, já disponibilizados publicamente pelo fabricante da solução, nas instalações do BNDES. 9.2.10. caso seja necessária a substituição do equipamento ou de algum de seus componentes, a CONTRATADA poderá utilizar componentes novos ou recondicionados, com características iguais ou superiores, sem ônus adicionais para o BNDES, dentro do tempo de resposta estabelecido. 9.3. O Serviço de Suporte Técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana. 9.4. O Serviço de Suporte Técnico englobará as seguintes atividades, sem ônus adicionais para o BNDES: 9.4.1. Manutenção corretiva dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 24 (vinte e quatro) horas corridas após a comunicação formal do BNDES, por meio de telefone ou e-mail; 9.4.2. Atendimento, para a resolução de problemas de operação e configuração dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 48 (quarenta e oito) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail; 9.4.3. Manutenção preventiva dos equipamentos, com tempo de início de atendimento de até 5 (cinco) dias úteis e tempo de resolução de até 20 (vinte) Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',35,'dias úteis após a comunicação formal do BNDES, por meio de telefone ou e- mail; 9.4.4. A tabela abaixo resume os tempos de atendimento (SLA service level agreement): Início de atendimento Tempo de resolução Manutenção Corretiva Até 4 (quatro) horas corridas Até 24 (vinte e quatro) horas corridas Problemas de operação e Até 4 (quatro) horas corridas Até 48 (quarenta e oito) configuração dos horas corridas equipamentos Manutenção preventiva Até 5 (cinco) dias úteis Até 20 (vinte) dias úteis 9.5. O Serviço de Suporte Técnico deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do prazo máximo estipulado no nível mínimo de serviço na seção 10, a qualquer hora do dia. 9.6. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos equipamentos, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte. 9.6.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação. 9.6.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de acordo com as recomendações do fabricante, de forma a certificar sua integridade. 9.6.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação. 9.7. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de Suporte Técnico. 9.8. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo: 9.8.1. data e hora em que ocorreu o problema; 9.8.2. data e hora da abertura do chamado; 9.8.3. classificação da gravidade do problema; Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',36,'9.8.4. descrição do problema; 9.8.5. componentes afetados (quantidade e descrição); 9.8.6. custo estimado da substituição (peças e mão de obra); 9.8.7. componentes trocados, se houver (quantidade e descrição); 9.8.8. data e hora da resolução do problema (fechamento do chamado). 9.9. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha. 9.10. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço. 9.11. Serviço automático de Serviço de Suporte Técnico – CALL HOME 9.11.1. O serviço de acionamento automático de Serviço de Suporte Técnico (call home) se aplica aos servidores HUAWEI e aos servidores DELL POWEREDGE R740. Os servidores DELL POWEREDGE R905 não serão configurados para abrir chamados por Call-Home. 9.11.2. O BNDES possui licenças permanentes / vitalícias dos softwares de Administração dos Servidores, Huawei Esight (eSight V300R006C00SPC200) e Dell Open Manager (Version 3.7.0). 9.11.3. O software de Administração dos Servidores deve ser configurado para que o Serviço de Acionamento Automático de Serviço de Suporte Técnico (call home) seja direcionado para a CONTRATADA. 9.11.4. O Serviço de Acionamento Automático de Serviço de Suporte Técnico (call home) deve ser capaz de abrir chamados de Serviço de Suporte Técnico de forma automática quando forem detectadas falhas ou condição de pré-falha em componentes dos Servidores, através de conexão com a Internet disponibilizada através da rede do BNDES. 9.11.5. Os chamados técnicos oriundos de acionamento automático do Serviço de Suporte Técnico estão sujeitos aos mesmos prazos e demais obrigações relativas aos chamados técnicos abertos pela equipe do BNDES, especificados no item 9.4.4 e seus subitens. 9.11.6. O serviço de Acionamento Automático de Serviço de Suporte Técnico (call home) deve ser prestado durante toda a vigência do CONTRATO. Este serviço deve ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana. 9.11.7. A funcionalidade de acionamento automático via call home deverá ser prestada exclusivamente na modalidade via Internet. 9.12. Qualquer dano causado ao CPD ou aos equipamentos nele existentes, durante o transporte ou instalação de quaisquer componentes, deve ser reparado pela CONTRATADA conforme recomendação do fabricante ou representante autorizado. Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',37,'10. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO 10.1. O descumprimento dos prazos estabelecidos no item 9.4.4 sujeitará a CONTRATADA à redução de 5% do valor da fatura mensal do serviço de Suporte Técnico por cada unidade de tempo que exceda os prazos especificados naqueles itens, conforme tabela a seguir. Tipo de chamado Início de atendimento Ajuste de pagamento Manutenção Corretiva Até 4 (quatro) horas corridas Redução de 5% do valor da Problemas de operação e Até 4 (quatro) horas corridas fatura mensal do serviço de configuração dos Suporte Técnico por hora equipamentos corrida de atraso Manutenção preventiva Até 5 (cinco) dias úteis Redução de 5% do valor da fatura mensal do serviço de Suporte Técnico por dia útil de atraso Tipo de chamado Tempo de resolução Ajuste de pagamento Manutenção Corretiva Até 24 (vinte e quatro) horas Redução de 5% do valor da corridas a partir do início do fatura mensal do serviço de atendimento Suporte Técnico por hora Problemas de operação e Até 48 (quarenta e oito) corrida de atraso. configuração dos horas corridas a partir do equipamentos início do atendimento Manutenção preventiva Até 20 (vinte) dias úteis a Redução de 5% do valor da partir do início do fatura mensal do serviço de atendimento Suporte Técnico por dia útil de atraso. 10.2. Os ajustes estabelecidos no item 10.1 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura. 10.3. Os prazos máximos estipulados no item 9.4.4 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato. 10.4. A contagem do tempo de atendimento/Resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 10.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 10.6. O Gestor do Contrato também poderá alterar o tipo de chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',38,'10.7. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: 10.7.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; 10.7.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado. 10.8. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 11. PENALIDADES 11.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades: 11.1.1. Advertência; 11.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos; 11.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e 11.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. 11.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',39,'11.3. Em qualquer hipdtese de aplicagao de penalidades, serao assegurados a CONTRATADA em questao 0 contraditério e a ampla defesa. 11.4. O somatério de todas as penalidades aplicadas em razao do item 11.1 acima estara limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigéncia contratual. 11.5. A aplicagdo das sangdes previstas nado impede a rescisao unilateral do CONTRATO pelo BNDES, nas hipdoteses legalmente previstas e conforme estabelecido no mesmo. 12. PRAZO DE VIGENCIA DO CONTRATO 12.1. A vigéncia dos Contratos sera de 24 (vinte e quatro) meses, contados a partir de 29/08/2022 ou da data de assinatura do contrato, o que ocorrer por ultimo, com possibilidade de prorrogacao até o limite legal de 5 anos. 12.2. Importante observar que, dentro de cada contrato, a efetiva prestagao do servigo de Suporte Técnico tera periodos diferentes, de acordo com os grupos de ativos suportados, conforme indicado na tabela abaixo. Tabela 1 - Periodos de prestacao do servigo contratado Modelo Qtd Inicio da prestagao Fim da Renovavel do servico prestacao do até: servico Huawei 29/08/2022 oua 5 anos RH2288H partir da assinatura do contrato, o que ocorrer por ultimo Huawei 29/08/2022 oua 5 anos RH5885H partir da assinatura 28/08/2024 do contrato, o que ocorrer por ultimo Huawei 07/03/2023 oua 5 anos RH5885H partir da assinatura 28/08/2024 do contrato, o que ocorrer por Ultimo DELL 07/03/2023 oua 5 anos Se 10 partir da assinatura 28/08/2024 do contrato, o que ocorrer por Ultimo DELL 29/08/2022 oua 5 anos Roos 33 partir da assinatura 28/08/2024 do contrato, o que ocorrer por Ultimo 72 28/08/2024 12.3. Ao fim da vigéncia inicial de 24 (vinte e quatro) meses, os contratos poderao ser prorrogados, por 6 (seis) ou 12 (doze) meses adicionais, até o limite legal de 5 (cinco) Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves Eduardo Cameiro da Cunha Analista de sistemas ATUDESET/GINF Coordenador de Servico ATIDESET/GINE Matr. 11816-8 Matr. 11210-0 39').
source_page('doc_ocs_160_2022',40,'anos, podendo a cada renovagao ser reduzida a quantidade de equipamentos suportados, mediante anuéncia da Contratada. 13. Condigdes de Pagamento: 13.1. 13.2. O pagamento do servico de suporte e manutengao sera efetuado em parcelas mensais no més subsequente a prestagao do servico. O inicio da efetiva prestagao do servigo e, portanto, do seu pagamento, ocorrera conforme as datas estabelecidas na Tabela 1 — Periodos de prestagado do servico contratado. 13.1.1. A data base para o pagamento das faturas mensais sera definida pelo BNDES, sendo os valores do primeiro e do ultimo més de prestacao do servigo cobrados proporcionalmente ao tempo de prestacao do servico. As faturas serao analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisao. 14, REAJUSTE 14.1. O equilibrio econédmico-financeiro do contrato sera mantido, conforme o caso, pela revisao ou pelo reajuste, observados os limites e condigdes constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estara limitado ao Indice de Custo de Tecnologia da Informagao - ICTI, divulgado pelo Instituto de Pesquisa Econémica Aplicada — IPEA, ou outro indice que vier a substitui-lo. Ressalte-se que este indice vem sendo utilizado nos contratos cujo objeto compreenda bens e servigos de TI 15. MATRIZ DE RISCO Categoria do Descricdo (Consecneneial Medidas Alocacgao Risco iS 4 Mitigadoras do Risco Periodo sem cobertura dos Diligéncia da Atraso na execugdo do objeto servicos de Contratada na Contratada Risen contratual por culpa da Contratada. suporte e execu¢ao “ Atinente Ao aplicacao de contratual. Tempo da penalidades. Execugao Fatos retardadores ou impeditivos da Periodo sem execucdo do Contrato préprios do cobertura dos Planejamento Contratada risco ordinario da atividade servicos de empresarial. . empresarial ou da execugdo. suporte. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves Eduardo Cameiro da Cunha ‘Analista de sistemas AT/DESET/GINF Coordenador de Servico ATVDESET/GINF Matr. 11816-8 Matr. 11210-0 40').
source_page('doc_ocs_160_2022',41,'Atraso na execugdo do objeto Periodo sem cobertura dos Cumprimento pelo BNDES das atividades : necessarias a BNDES contratual por culpa do BNDES servicos de regular suporte. gular execu¢ao contratual. Fatos retardadores ou impeditivos da execucdo do Contrato que nao estejam na sua dlea ordinaria, tais ae A Aumento do como fatos do principe, caso fortuito a 4 custo do Revisdo de ou de forga maior, bem como 0 roduto e/ou reco. BNDES retardamento determinado pelo Pp " Prego. do servico. BNDES, que comprovadamente repercuta no preco contratado, observada a disciplina contratual. Alteragdo de enquadramento tributario, em razdo do resultado ou Aumento ou de mudanga da atividade empresarial, diminuicdo do Planejamento Contratada bem como por erro da Contratada na lucro da tributario. . avaliacdo da hipotese de incidéncia Contratada. tributaria. Aumento do Instrumentos custo do financeiros Variacdo da taxa de cambio roduto e/ou de protegao Contratada me servico cambial So. (hedge). Risco da Elevacao dos custos operacionais para Atividade o desenvolvimento da atividade Aumento do Empresarial empresarial em geral e para a custo do Reajuste anual BNDES execucao do objeto em particular, tais produto e/ou de preco. como aumento de preco de insumos, do servico. prestadores de servico e mao de obra. Elevacao dos custos operacionais definidos na linha anterior, quando Aumento do Planejamento superior ao indice de reajuste previsto custo do em het al Contratado na Clausula de Equilibrio Econdmico- roduto e/ou P “ Financeiro do Contrato. i lo servico. Geracao de 5 ¢ Ressarcimento, custos ela trabalhistas Pr e/ou Contratada, ou Responsabilizagéo do BNDES por revidencidrios retencado de Riscos verbas trabalhistas e previdencidrias te ° BNDES pagamento e Trabalhista e dos profissionais da Contratada ven de ’ compensagao Contratada Previdencidrio | alocados na execugao do objeto eventuais com valores a contratual. 7 esta devidos, honorarios - an da quantia advocaticios, . multas e verbas despendida pelo BNDES. sucumbenciais. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves Analista de sistemas ATUDESET/GINF Matr. 11816-8 Eduardo Cameiro da Cunha Coordenador de Servigo AT/DESET/GINF Matr. 11210-0 41').
source_page('doc_ocs_160_2022',42,'Ressarcimento, pela Contratada, ou retencdo de Responsabilizagéo do BNDES por Débito ou pagamento e Risco - A . Ade ~ recolhimento indevido em valor menor crédito compensagao Tributario e Fiscal (nado nerd de auséncia de recolhimento, quando ou fiscal (nado esta devidos, tributario). devido, sem que haja culpa do BNDES. tributario). da quantia despendida pelo BNDES. ou maior que o necessario, ou ainda tributario com valores a Contratada 16. OBRIGACOES ESPECIAIS DA(S) CONTRATADA(S) 16.1. Além das demais obrigagdes estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigagdes da Contratada: 16.1.1.Informar, em até 10 (dez) dias Uteis apds a convocagao do BNDES, o numero de telefone com tarifagao reversa (tipo 0800) para abertura de chamados referentes ao Servigo de Suporte Técnico. 16.1.2.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, nao podendo, em qualquer hipdtese, transferir a outras empresas a responsabilidade por problemas ocorridos na execugao do servico. 16.1.3.Indicar um profissional para a fungao de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigacdes contratuais, e para participar de reunibes de acompanhamento, sempre que solicitado pelo BNDES. 16.1.4.Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais e demais informagées, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, sendo vedada a divulgagao das informagées obtidas a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados; 16.1.5.Apresentar, antes do inicio da prestagao dos servigos, Termo de Confidencialidade — Modelo A (Representante), cuja minuta 6 apresentada no Edital, assinado por seus representantes legais; 16.1.6.Apresentar, antes do inicio da prestagao dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade — Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais; 16.1.7.Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no subitem anterior desta Clausula; Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves Eduardo Cameiro da Cunha Analista de sistemas ATUDESET/GINF Coordenador de Servico ATIDESET/GINE Matr. 11816-8 Matr. 11210-0 42').
source_page('doc_ocs_160_2022',43,'16.1.8.Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 16.1.9.Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado; 16.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA; 17. Listagem de servidores - Item I - Huawei RH2288H V3 Modelo Início do Suporte Huawei RH2288H V3 29/08/2022 Localização Número de Série Rio - DC1 2102311GHE10GC000472 Rio - DC1 2102311GHE10GC000539 Rio - DC1 2102311GHE10GC000482 Rio - DC1 2102311GHE10GC000500 Rio - DC1 2102311GHE10GC000484 Rio - DC1 2102311GHE10GC000526 Rio - DC1 2102311GHE10GC000540 Rio - DC1 2102311GHE10GC000498 Rio - DC1 2102311GHE10GC000481 Rio - DC1 2102311GHE10GC000492 Rio - DC1 2102311GHE10GC000490 Rio - DC1 2102311GHE10GC000499 Rio - DC1 2102311GHE10GC000480 Rio - DC1 2102311GHE10GC000491 Rio - DC1 2102311GHE10GC000470 Rio - DC1 2102311GHE10GC000483 Rio - DC1 2102311GHE10GC000493 Rio - DC1 2102311GHE10GC000473 Rio - DC1 2102311GHE10GC000471 Rio - DC1 2102311GHE10GC000524 Rio - DC1 2102311GHE10GC000505 Rio - DC1 2102311GHE10GC000527 Rio - DC1 2102311GHE10GC000523 Rio - DC1 2102311GHE10GC000520 Rio - DC1 2102311GHE10GC000497 Rio - DC1 2102311GHE10GC000496 Rio - DC1 2102311GHE10GC000474 Rio - DC1 2102311GHE10GC000495 Rio - DC1 2102311GHE10GC000536 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',44,'Rio - DC1 2102311GHE10GC000525 Rio - DC1 2102311GHE10GC000509 Rio - DC1 2102311GHE10GC000521 Rio - DC1 2102311GHE10GC000508 Rio - DC1 2102311GHE10GC000479 Rio - DC1 2102311GHE10GC000528 Rio - DC1 2102311GHE10GC000522 Rio - DC1 2102311GHE10GC000477 Rio - DC1 2102311GHE10GC000519 Rio - DC1 2102311GHE10GC000506 Brasília 2102311GHE10GC000517 Brasília 2102311GHE10GC000518 São Paulo 2102311GHE10GC000469 São Paulo 2102311GHE10GC000538 Recife 2102311GHE10GC000516 Recife 2102311GHE10GC000515 Rio - DC2 2102311GHE10GC000486 Rio - DC2 2102311GHE10GC000534 Rio - DC2 2102311GHE10GC000485 Rio - DC2 2102311GHE10GC000476 Rio - DC2 2102311GHE10GC000510 Rio - DC2 2102311GHE10GC000494 Rio - DC2 2102311GHE10GC000512 Rio - DC2 2102311GHE10GC000531 Rio - DC2 2102311GHE10GC000511 Rio - DC2 2102311GHE10GC000533 Rio - DC2 2102311GHE10GC000537 Rio - DC2 2102311GHE10GC000489 Rio - DC2 2102311GHE10GC000513 Rio - DC2 2102311GHE10GC000488 Rio - DC2 2102311GHE10GC000478 Rio - DC2 2102311GHE10GC000507 Rio - DC2 2102311GHE10GC000487 Rio - DC2 2102311GHE10GC000529 Rio - DC2 2102311GHE10GC000514 Rio - DC2 2102311GHE10GC000532 Rio - DC2 2102311GHE10GC000530 Rio - DC2 2102311GHE10GC000501 Rio - DC2 2102311GHE10GC000475 Rio - DC2 2102311GHE10GC000502 Rio - DC2 2102311GHE10GC000503 Rio - DC2 2102311GHE10GC000504 Rio - DC2 2102311GHE10GC000535 18. Listagem de servidores - Item I - Huawei RH5885H V3 Modelo Início do Suporte Huawei RH5885H V3 29/08/2022 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',45,'Localização Número de Série Rio - DC1 2102311PQH10GC000059 Rio - DC1 2102311PQH10GC000064 Rio - DC1 2102311PQH10GC000053 Rio - DC1 2102311PQH10GC000060 Rio - DC1 2102311PQH10GC000056 Rio - DC1 2102311PQH10GC000049 Rio - DC1 2102311PQH10GC000062 Rio - DC1 2102311PQH10GC000057 Rio - DC1 2102311PQH10GC000050 Rio - DC1 2102311PQH10GC000054 Rio - DC1 2102311PQH10GC000063 Rio - DC2 2102311PQH10GC000051 Rio - DC2 2102311PQH10GC000065 Rio - DC2 2102311PQH10GC000061 Rio - DC2 2102311PQH10GC000052 Rio - DC2 2102311PQH10GC000058 Rio - DC2 2102311PQH10GC000055 Modelo Início do Suporte Huawei RH5885H V3 07/03/2023 Localização Número de Série Rio - DC2 2102311PQH10HC000023 Rio - DC2 2102311PQH10HC000021 Rio - DC2 2102311PQH10HC000022 19. Listagem de servidores - Item II - Dell PowerEdge R740 Modelo Início do Suporte Dell PowerEdge R740 07/03/2023 Localização Número de Série Rio - DC1 78QHQM2 Rio - DC1 78QDQM2 Rio - DC1 78QGQM2 Rio - DC1 78QFQM2 Rio - DC1 78P8QM2 Rio - DC2 78R7QM2 Rio - DC2 78P9QM2 Rio - DC2 78P7QM2 Rio - DC2 78NGQM2 Rio - DC2 78PDQM2 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',46,'20. Listagem de servidores - Item II - Dell PowerEdge R905 Modelo Dell PowerEdge R905 Localização Máscara interna Número de Série | Service Tag Rio - DC1 1. XXXXXXX30 FD50FN1 Rio - DC1 2. XXXXXXX31 HD50FN1 Rio - DC1 3. XXXXXXX32 1N50FN1 Rio - DC1 4. XXXXXXX33 9NZYDN1 Rio - DC1 5. XXXXXXX36 1KNYDN1 Rio - DC1 6. XXXXXXX37 BBZZDN1 Rio - DC1 7. XXXXXXX38 DSFGFN1 Rio - DC1 8. XXXXXXX39 7SFGFN1 Rio - DC1 9. XXXXXXX40 FSFGFN1 Rio - DC1 10. XXXXXXX41 BNZYDN1 Rio - DC1 11. XXXXXXX46 G1L0FN1 Rio - DC1 12. XXXXXXX48 D860FN1 Rio - DC1 13. XXXXXXX49 8860FN1 Rio - DC1 14. XXXXXXX51 D1R0FN1 Rio - DC1 15. XXXXXXX52 CSFGFN1 Rio - DC1 16. XXXXXXX54 HSFGFN1 Rio - DC1 17. XXXXXXX59 33R0FN1 Rio - DC1 18. XXXXXXX60 B1R0FN1 Rio - DC1 19. XXXXXXX66 9860FN1 Rio - DC1 20. XXXXXXX71 JM50FN1 Rio - DC1 21. XXXXXXX75 JJNYDN1 Rio – DC1 22. XXXXXXX80 J860FN1 Rio - DC1 23. XXXXXXX83 GGH3GN1 Rio - DC1 24. XXXXXXX84 DHH76L1 Rio - DC1 25. XXXXXXX86 61D3GN1 Rio - DC1 26. XXXXXXX63 &5)1 Rio - DC1 27. XXXXXXX96 -6)*)1 Rio - DC1 28. XXXXXXX93 *)1 Rio – DC2 29. XXXXXXX01 ''*1 Rio – DC2 30. XXXXXXX04 1=<''1 Rio – DC2 31. XXXXXXX04 6)*)1 Rio - DC1 32. XXXXXXX53 %6)*)1 Rio - DC1 33. XXXXXXX61 5)1 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',47,'21. VALOR ESTIMADO DA LICITAÇÃO 21.1. O valor global máximo estimado para a contratação é R$ 1.119.134,54 (um milhão, cento e dezenove mil, cento e trinta e quatro reais e cinquenta e quatro centavos), distribuídos conforme a seguir: Ź Item I: Até R$ 736.590,24 (setecentos e trinta e seis mil, quinhentos e noventa reais e vinte e quatro centavos), referentes à prestação do serviço de Suporte Técnico aos servidores da fabricante HUAWEI; e Ź Item II: Até R$ 382.544,30 (trezentos e oitenta e dois mil, quinhentos e quarenta e quatro reais e trinta centavos), referentes à prestação do serviço de Suporte Técnico aos servidores da fabricante DELL. 21.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos admitidos no certame: ,WHP, Servidores HUAWEI V3 - ITEM I Quantidade de servidores HUAWEI RH2288H V3 (A1) 72 Valor unitário mensal (A2) R$ 325,33 Quantidade de meses (A3) 24 Subtotal (Sub1) Sub1=(A1*A2*A3) R$ 562.170,24 Quantidade de servidores HUAWEI RH5885H V3 (A4) 20 Valor unitário mensal (A5) R$ 380,00 Quantidade servidores início suporte agosto/2022 (A6) 17 Quantidade de meses (A7) 24 Quantidade servidores inicio suporte março/2023(A8) 3 Quantidade de meses (A9) 17 Subtotal (Sub2) Sub2=A5*(A6*A7) + A5*(A8*A9) R$ 174.420,00 Valor Global da Proposta (A) = (Sub1 + Sub2) R$ 736.590,24 ,WHP,, Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',48,'Servidores DELL POWEREDGE - ITEM II Quantidade de servidores DELL POWEREDGE R740 (A1) 10 Valor unitário mensal suporte por servidor (A2) R$ 340,99 Quantidade de meses (A3) 17 Subtotal do item (Sub1) Sub1=(A1*A2*A3) R$ 57.968,30 Quantidade de servidores DELL POWEREDGE R905 33 (SEM DISCO - HD) (A4) Quantidade de discos - HD (A5) 138 Valor unitário mensal suporte por servidor (SEM DISCO) (A6) R$ 253,00 Valor unitário mensal suporte por disco HD (A7) R$ 37,50 Quantidade de meses (A8) 24 Subtotal do item (Sub2) Sub2=(A4*A6*A8)+(A5*A7*A8) R$ 324.576,00 Valor Global da Proposta (A) = (Sub1 + Sub2) R$ 382.544,30 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves Eduardo Carneiro da Cunha Analista de sistemas ATI/DESET/GINF Coordenador de Serviço ATI/DESET/GINF Matr. 11816-8 Matr. 11210-0').
source_page('doc_ocs_160_2022',49,'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 UNITECH Proposta Comercial | BNDES PREGAO ELETRONICO N° 021/2022 - BNDES Contratacao de servico de suporte técnico para equipamentos servidores de Tl,na modalidade Pregao Eletrénico, por menor preco global e modo de disputa aberto e fechado, conforme as especificacdes deste Edital e de seus Anexos, observados os seguintes ITENS: ITEM| -Suporte Técnico aos servidores da fabricante HUAWEI e ITEM Il -Suporte Técnico aos servidores da fabricante DELL. 21 de Junho de 2022. UNITECH Proposta elaborada por: Rebecca Reis = BNDES - Pagina 3 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
source_page('doc_ocs_160_2022',50,'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 indice 1 Sobre a UNITECH ..........ssccsesseccsececeeececesceecensesecesceeeceecescenesseseees D 2 Estrutura Unitech 2.1 Central de Atendimento Unitech (CAU) 3 Objetivo.. 4 CondigGes Comerciais ............sscsecscsccscsscscsccscsscsvscescscsscsscscssesesees 11 4.1 Proposta Comercial 4.2 Demais Termos e Condi¢ées Comerciais BNDES - Pagina 4 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
source_page('doc_ocs_160_2022',51,'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 1 Sobre a UNITECH Ha 30 anos, a UNITECH-RIO COMERCIO E SERVICOS LTDA. figura entre as principais integradoras de TI no mercado brasileiro. Com matriz no Rio de Janeiro e filiais em Sao Paulo, Brasilia, Belo Horizonte e Salvador, a empresa prové solucées de infraestrutura de Tl e servicos de manuten¢ao multivendor, com equipe técnica especializada e certificada pelos fabricantes, cobrindo todo o pais. Aliada a lideres mundiais em solucées de TI, como Dell EMC, VMWARE, Quantum e Commvault, e com uma estrutura tecnicamente capacitada, a UNITECH busca consolidar-se como a melhor integradora de solugdes de TI para ambientes multiplataforma, priorizando a qualidade, agilidade e sustentabilidade na oferta de produtos e servicos prestados, e tem como MISSAO fornecer solugdes tecnolégicas com qualidade, ética, transparéncia e valor, cultivando relacionamentos duradouros com os colaboradores, parceiros e fornecedores. D@LLEMC COMMVAULT@ Quantum. vmware 9) TREND. BROCADE \\vecam Destacamos a alianca com a DellEMC, onde somos por 2 anos consecutivos, a maior revenda da América Latina, além de sermos parceiros “TechDirect” (“Service Authorized”). Certificagées Realizadas D@LLEMC unmecn 584 138 Wey TechDirect Para atender as demandas de TI, racionalizando e otimizando os recursos existentes, a UNITECH oferece a sua empresa: v SN NNN Solug6es de Infraestrutura de TI Servicgos de Mantutencao Multivendor Servicos de Conversao de midias, locagao de equipamentos Alavancagem do Legado de Servidores, Armazenamento e Rede Solugdes em Formato “as a Service” Viabilizacao ao acesso de Novas Tecnologias BNDES - Pagina 5 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
source_page('doc_ocs_160_2022',52,'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 —— EEE Servicos de Manutencao, Aluguel de Equipamentos e Conversao de Midias A UNITECH proporciona aos seus clientes a experiéncia de ter um fornecedor Unico capaz de prover servigos de manuten¢ao para atender demandas fisicas e logicas associadas a produtos de lideres mundiais de tecnologia. Para otimizar os recursos existentes, a UNITECH faz 0 diagndéstico do ambiente, equaliza a logistica e proporciona a reducao dos custos de qualquer contrato ou servi¢o técnico. Atuando com cobertura técnica a nivel nacional, apenas em 2018 a UNITECH atendeu 8250 chamados corretivos em mais de 115 diferentes cidades. Outro bom indicador que demonstra a satisfagao de nossos clientes esta na longevidade dos contratos, muitos deles vigentes ha mais de 10 anos, incluindo segmento de Telecom, como por exemplo o Grupo Ol. Hoje a UNITECH possui mais de 300 contratos ativos, garantindo a manutencéo de mais de 22.000 maquinas. Para otimizar os recursos existentes, a UNITECH faz 0 diagndéstico do ambiente, equaliza a logistica e proporciona a reducao dos custos de qualquer contrato ou servi¢o técnico. A equipe técnica de campo da UNITECH é composta de profissionais experientes, com notoria capacita¢gaéo e multiplas certificagées nos principais fabricantes de tecnologia do mercado, e se destaca pelo baixissimo turnover (rotatividade de pessoal - média 6,5 anos) em todo o territorio nacional. A UNITECH prové atendimento “on site” e remoto de primeiro, segundo e terceiro niveis aos seus clientes utilizando-se de uma Central de Atendimento (CAU) e Suporte Telefénico, em regime 24x7 que tem como meta a prestacao de um servi¢o transparente e diferenciado. O acesso a CAU pode ser feito pelo telefone 0800-702-7373, email ou via web. Com 5 (cinco) Centros de Distribuigao de Pecas estrategicamente localizados nos estados do Rio de Janeiro, Sao Paulo, Curitiba, Brasilia, Belo Horizonte, sendo o Centro de Distribuig¢éo Matriz localizado no Rio de Janeiro. A Unitech é considerada uma referéncia neste segmento por termos o maior estoque multivendor do pais, capacitando-a a prestar atendimento em TODOS os estados. A disponibilidade logistica de pecas (tracking e reposicaéo) e equipamentos, call back imediato, suporte técnico remoto e capacitagéo comprovada em plataformas heterogéneas configuram-se como alguns dos diferenciais da UNITECH, além da AGILIDADE, FLEXIBILIDADE, E COMPETITIVIDADE, consolidando sua abordagem no mercado. Alguns dos clientes UNITECH: MINISTERIO DA JUSTICA & CVM GVT tv ARQUIVO NACIONAL a] Ss Bo ocaxan mT oy Estaco de Sa BNDES anane FURNAS = BNDES - Pagina 6 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
source_page('doc_ocs_160_2022',53,'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 oN &. #° SSIBGE ese ete Brasillelecom ie ~~. G SESC bE N A P ® Light ‘j NCA ot, Bradesco & CARA DA MODACO BARE immapuice © BAHIAGAS HOSPITAL yl SANTO AMARO at = BNDES - Pagina 7 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
source_page('doc_ocs_160_2022',54,'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 —L wets UNIRIO AMVISA Eletrobras '' PI Llij PETROBRAS ELEITORAL DA PARAIBA ®serasa_ * experian. | | UNIVERSIDADE F To} MserPRoyssireg iy CP UE RY esti UNISYS Bradesco SOGEFI oo» Sevac © mandic CLOUD SOLUTIONS Visao: Consolidar-se como a melhor integradora de solu¢ées de TI para ambientes multiplataforma, priorizando a qualidade, agilidade e sustentabilidade na oferta de produtos e servicos prestados. Missao: Fornecer solugdes tecnologicas com qualidade, ética, transparéncia e valor, cultivando relacionamentos duradouros com os colaboradores, parceiros e fornecedores. Valores: A Unitech tem em cada um dos seus colaboradores seu maior patriménio. Proporciona a todos um ambiente saudavel e dinamico, valorizando os talentos e as boas praticas na empresa. = BNDES - Pagina 8 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
source_page('doc_ocs_160_2022',55,'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 2 Estrutura Unitech A Unitech ao longo de 30 anos de atua¢ao no segmento de manutencao e suporte técnico construiu uma estrutura diferenciada com 5 Centros de Distribuicao de Pecas estrategicamente localizados nos estados do Rio de Janeiro, Sao Paulo, Curitiba, Brasilia, Belo Horizonte, sendo o Centro de Distribui¢ao Matriz localizado no Rio de Janeiro. A UNITECH possui 0 maior estoque multivendor de pecas do pais, e somos considerados uma referéncia neste segmento. Temos estrutura logistica e de Atendimento (Central de Atendimento e Suporte Técnico Telefénico em regime 24x7x365), expertise técnica com corpo técnico capacitado de 10, 20 e 30 nivel, atuando remotamente e in loco, utilizando ferramentas e processos para gerir, monitorar e executar todas as atividades que envolvem o servico de manutencao e suporte Multivendor. ~ vege Servico de Gestdo de Suporte Interno +) Logistica Campo ental a Centro Técnico de centro de Logistica Servico de . Suporte Suporte On Site Unitech (CAU) » Abertura de chamado > Determinagao Problema || » Monitoramento de > Gestao e Planejamento > Atendimento local (telefone ou web) > Suporte aos técnicos de todo 0 ciclo do de Pecas (Level 1) de HW com > Registro de chamado campo chamado > Delivery com SLA SLA acordado > Ponto tinico para > Level 2 e 3 support. > Gestiio dos > Logistica Reversa > Manutencdo Preventiva acompanhamentodo | |> Equipe de suporte Terceirizados > Laboratérios > Moving, Upgrade, chamado Multivendor > Gestio e Controle de > Salas de Testes Instalacéo, > Encerramento do > Gestéo de Base de Pedido pecas. > Descarte Implementago Chamado com Avaliagio| | _conhecimento. > Monitoramento HW e » 5 Centros de > Equipes residentes Gestéio do SLA Distrubuicao: > Emisséo de Relatérios 2.1 Central de Atendimento Unitech (CAU) A Unitech possui Central de Atendimento (CAU) que opera em regime 24x7, com atendimento em portugues, que pode ser contactada por email, web ou telefone. A Central de Atendimento é responsavel desde a abertura do chamado, até seu fechamento com a correcao definitiva do problema. A Central de Atendimento também é responsavel pelo registro, acompanhamento e monitoramento e gestao de todo o fluxo do chamado, assim como pelo armazenamento de todas as informacées relativas ao mesmo. Em caso de problema ou consulta, um numero de chamado sera gerado e esse sera o registro para acompanhamento de todo o ciclo do chamado. E ele sera referenciado em todos as comunica¢ées trocadas a respeito do chamado em questao. Formas de acesso a Central de Atendimento Unitech CAU): Central de Atendimento (CAU): 0800 702 7373 (contingéncia: 21 9 9648-1953) Registro pela Web: www.unitech-rio.com.br (Opcao Contato, Atendimento Unitech) E-mail: cau@unitech-rio.com.br = BNDES - Pagina 9 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
source_page('doc_ocs_160_2022',56,'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 3 Objetivo Contratacao de servico de suporte técnico para equipamentos servidores de Tl,na modalidade Pregao Eletrénico, por menor preco global e modo de disputa aberto e fechado, conforme as especificacdes deste Edital e de seus Anexos, observados os seguintes ITENS: ITEM -Suporte Técnico aos servidores da fabricante HUAWEI e ITEM II -Suporte Técnico aos servidores da fabricante DELL. = BNDES - Pagina 10 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
source_page('doc_ocs_160_2022',57,'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 —— EEE 4 Condicdes Comerciais 4.1 Proposta Comercial LICITANTE: UNITECH RIO COMERCIO E SERVICOS LTDA | CNPJ: 32.578.387/0001-54 ENDERECO: RUA ALMIRANTE MARIATH, 288 - CEP: 20.931-720 - SAO CRISTOVAO - RIO DE JANEIRO/RJ TELEFONE: (21) 97234-1615 | E-MAIL: rebecca.reis@unitech-rio.com.br REPRESENTANTE LEGAL: REBECCA CRISTINA MACHADO REIS NACIONALIDADE: BRASILEIRA | ESTADO CIVIL: CASADA PROFISSAO: GERENTE DE CONTAS FUNCAO NA SOCIEDADE: REPRESENTANTE COMERCIAL RG: 204682934 /DETRANRJ | CPF: 121.859.177-30 ESTABELECIMENTOS VINCULADOS A EXECUCAO CONTRATUAL (MATRIZ/FILIAL): RAZAO SOCIAL: UNITECH RIO COMERCIO E SERVICOS LTDA CNPJ: 32.578.387/0001-54 ENDERECO: RUA ALMIRANTE MARIATH, 288 - CEP: 20.931-720 - SAO CRISTOVAO - RIO DE JANEIRO /RJ DESCRICAO DO OBJETO OFERTADO: Contratacao de servicos de Suporte Técnico para equipamentos servidores de TI em itens. ITEM | - Suporte Técnico aos servidores da fabricante HUAWEI Servidores HUAWEI V3 - ITEM Quantidade de servidores HUAWEI RH2288H V3 (A1) 72 Valor unitario mensal (A2) R$ 101,51 Quantidade de meses (A3) 24 Subtotal (Sub1) Sub1=(A1 3) R$ Quantidade de servidores HUAWEI RH5885H V3 (A4) Valor unitario mensal (A5) R$ 261,31 Quantidade servidores inicio suporte agosto/2022 (A6) 17 Quantidade de meses (A7) 24 Quantidade servidores inicio suporte margo/2023(A8) iS Quantidade de meses (A9) 17 Subtotal (Sub2) Sub2=A5*(A6*A7) + A5*(A8*A9) 119.941 ,29 Valor Global da Proposta (A) = (Sub1 + Sub2) R$ 295.350,57 Duzentos e noventa e cinco mil, trezentos e cinquenta reais e cinquenta e sete centavos. Valor Global da Proposta por extenso de (A) = BNDES - Pagina 11 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
source_page('doc_ocs_160_2022',58,'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 ITEM Il - Suporte Técnico aos servidores da fabricante DELL Servidores DELL POWEREDGE - ITEM II Quantidade de servidores DELL POWEREDGE R740 (A1) 10 Valor unitario mensal suporte por servidor (A2) R$ 120,04 Quantidade de meses (A3) Subtotal do item (Sub1) Sub1=(A1*A2*A3) 20.406,80 Quantidade de servidores DELL POWEREDGE R905 (SEM DISCO - HD) (A4) Quantidade de discos - HD (A5) 138 Valor unitario mensal suporte por servidor (SEM DISCO) (A6) R$ 45,00 Valor unitario mensal suporte por disco HD (A7) R$ 6,67 Quantidade de meses (A8) Subtotal do item (Sub2) Sub2=(A4*A6*A8)+(A5*A7*A8) R$ 57.731,04 Valor Global da Proposta (A) = (Sub1 + Sub2) R$ 78.137,84 Setenta e oito mil, cento e trinta e sete reais e oitenta e quatro centavos Valor Global da Proposta por extenso de (A) A Licitante UNITECH RIO COMERCIO E SERVICOS LTDA declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregao em referéncia, bem como todas as condicdes de execucao do objeto, propondo sua execucao pelo valor global do ITEM 1 no valor de R$ 295.350,57 edo ITEM 2 no valor de R$ 78.137,84, observado(s) o(s) valor(es) unitario(s) cotado(s) na(s) planilha(s) acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribui¢des, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, a Licitante UNITECH RIO COMERCIO E SERVICOS LTDA informa que a validade da presente proposta é de 60 (sessenta) dias. = BNDES - Pagina 12 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
source_page('doc_ocs_160_2022',59,'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 De 4.1 Detalhamento Técnico OBJETO Servigo de Suporte Técnico para equipamentos servidores de datacenter, prestados conforme estas Especificagées Técnicas e observados os seguintes itens detalhados a seguir. Item | - Servico de Suporte Técnico para o conjunto de servidores da fabricante HUAWEI e seus componentes, de acordo com as especificacées constantes deste documento: - 72 (setenta e dois) servidores HUAWEI RH2288H V3. A listagem com numero de série dos equipamentos pode ser localizada no item 17. - 20 (vinte) servidores HUAWEI RH5885H V3. A listagem com numero de série dos equipamentos pode ser localizada no item 18. Item _2 - Servico de Suporte Técnico para o conjunto de servidores da fabricante DELL e seus componentes, de acordo com as especificacées constantes deste documento: - 10 (dez) servidores DELL POWEREDGE R740. A listagem com numero de série dos equipamentos pode ser localizada no item 19. - 33 (trinta e trés) servidores DELL POWEREDGE R905. A listagem com numero de série dos equipamentos pode ser localizada no item 20. e Servigo de Suporte Técnico a ser contratado envolvera suporte para questdes de hardware e correcées de software que tenham sido disponibilizadas publicamente pelo fabricante. Nao é obrigatoria a contratacao do servico de suporte oficial do fabricante do equipamento. = BNDES - Pagina 13 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
source_page('doc_ocs_160_2022',60,'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 —— EEE SERVICO DE SUPORTE TECNICO 9.1. Nao ha obrigatoriedade de contratacao do suporte oficial do fabricante pela UNITECH-RJ. 9.2. Sao obrigacdes do servicgo de suporte Técnico: 9.2.1. instalar atualizacdes, corregées (patches) disponibilizadas publicamente pelo fabricante (incluindo firmwares) que integrem o equipamento; 9.2.2. responder a duvidas e esclarecimentos relativos a utilizagao e configuragao das funcionalidades, tanto dos hardwares quanto dos softwares envolvidos na administracao dos equipamentos; 9.2.3. comunicar ao BNDES a descoberta de problemas, bugs, ou limitacdes em qualquer componente do item ofertado; 9.2.4. responder a duvidas e esclarecimentos relativos a utilizagao e configuragao das funcionalidades; 9.2.5. resolver quaisquer problemas de hardware; 9.2.6. instalar, atualizar e substituir pecas, componentes quando da constatacao de falhas ou defeitos nestes itens; 9.2.7. solucionar os chamados automaticos efetuados pelo equipamento, propondo a substituigao de pecas, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha; 9.2.8. orientar e acompanhar a execucao de procedimentos de atualizagao de software e firmware do item ofertado; 9.2.9. instalacdo ou atualizacado de versdes ou releases dos componentes da solu¢ao, incluindo seus softwares e firmwares, ja disponibilizados publicamente pelo fabricante da solucao, nas instalacdes do BNDES. 9.2.10. caso seja necessaria a substituigao do equipamento ou de algum de seus componentes, a UNITECH-RJ podera utilizar componentes novos ou recondicionados, com caracteristicas iguais ou superiores, sem 6nus adicionais para o BNDES, dentro do tempo de resposta estabelecido. 9.3. O Servico de Suporte Técnico devera funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutengao, inclusive em feriados e fins de semana. 9.4. O Servico de Suporte Técnico englobara as seguintes atividades, sem Gnus adicionais para o BNDES: 9.4.1. Manutengao corretiva dos equipamentos, com tempo de inicio de atendimento de até 4 (quatro) horas corridas e tempo de resolucao de até 24 (vinte e quatro) horas corridas apOs a comunicacao formal do BNDES, por meio de telefone ou e-mail; = BNDES - Pagina 14 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
source_page('doc_ocs_160_2022',61,'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 —— EEE 9.4.2. Atendimento, para a resolugao de problemas de operacao e configuragao dos equipamentos, com tempo de inicio de atendimento de até 4 (quatro) horas corridas e tempo de resolucao de até 48 (quarenta e oito) horas corridas apds a requisi¢ao formal do BNDES, por meio de telefone ou e-mail; 9.4.3. Manutencao preventiva dos equipamentos, com tempo de inicio de atendimento de até 5 (cinco) dias Uteis e tempo de resolugao de até 20 (vinte) dias Uteis apos a comunicacao formal do BNDES, por meio de telefone ou email; 9.5. O Servico de Suporte Técnico devera ser ou seja, deve ser possivel que um on site, técnico da CONTRATADA seja deslocado as dependéncias do BNDES descritas no item 2 a fim de resolver 0 problema dentro do prazo maximo estipulado no nivel minimo de servico na secao 10, a qualquer hora do dia. 9.6. O BNDES podera, durante a vigéncia do contrato, realizar a movimentagao dos equipamentos, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2 e seus subitens, sem que com isso haja qualquer descontinuidade dos servicos de suporte. 9.6.1. O procedimento de movimentacao nao esta abrangido pelo objeto desta licitagao. 9.6.2. O BNDES ira comunicar a movimentacéo em questao a CONTRATADA com antecedéncia minima de 48 (quarenta e oito) horas, a qual devera executar uma lista de verificagao das condigées do equipamento antes e apds a movimentacao, de acordo com as recomendacées do fabricante, de forma a certificar sua integridade. 9.6.3. Eventuais falhas apuradas na lista de verificacao, decorrentes da movimentacao do equipamento, serao tratadas pela empresa responsavel pelo processo de movimentacao. 9.7. A CONTRATADA devera fornecer lista de todos os dados necessarios para abertura de chamados técnicos, assim como um numero telefénico tipo “0800” (tarifacao reversa), ou outro que permita ligacao local a partir do Rio de Janeiro, para a abertura dos chamados de Suporte Técnico. 9.8. Todos os chamados abertos como parte desse servi¢o deverao ser registrados pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no minimo: . data e hora em que ocorreu o problema; . data e hora da abertura do chamado; . Classificagao da gravidade do problema; . descricao do problema; . componentes afetados (quantidade e descricao); . custo estimado da substituicao (pecas e mao de obra); . componentes trocados, se houver (quantidade e descri¢ao); . data e hora da resolu¢ao do problema (fechamento do chamado). 30 30 30 39 0 9 30 0 @0 00 ©0 00 0 00 00 Oo ONAUAWNHo 9.9. Essa planilha sera validada pelo BNDES. Caso haja divergéncias, o BNDES ira notificar a CONTRATADA para retificar a planilha. 9.10. Essa planilha sera utilizada para o acompanhamento dos niveis minimos de servico. 9.11. Servico automatico de Servico de Suporte Técnico - CALL HOME = BNDES - Pagina 15 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
source_page('doc_ocs_160_2022',62,'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 9.11.1. O servico de acionamento automatico de Servico de Suporte Técnico (call home) se aplica aos servidores HUAWEI e aos servidores DELL POWEREDGE R740. Os servidores DELL POWEREDGE R905 nao serao configurados para abrir chamados por Call-Home. 9.11.2. O BNDES possui licengas permanentes / vitalicias dos softwares de Administracao dos Servidores, Huawei Esight (eSight V300RO06COOSPC200) e Dell Open Manager (Version 3.7.0). A UNITECH nao é responsavel pela manuten¢ao de nenhum Software envolvido. 9.11.3. O software de Administragao dos Servidores deve ser configurado para que o Servico de Acionamento Automatico de Servico de Suporte Técnico (call home) seja direcionado para a CONTRATADA. 9.11.4. O Servico de Acionamento Automatico de Servico de Suporte Técnico (call home) deve ser capaz de abrir chamados de Servico de Suporte Técnico de forma automatica quando forem detectadas falhas ou condi¢ao de pré-falha em componentes dos Servidores, através de conexao com a Internet disponibilizada através da rede do BNDES. 9.11.5. Os chamados técnicos oriundos de acionamento automatico do Servico de Suporte Técnico estao sujeitos aos mesmos prazos e demais obrigacées relativas aos chamados técnicos abertos pela equipe do BNDES, especificados no item 9.4.4 e seus subitens. 9.11.6. O servico de Acionamento Automatico de Servico de Suporte Técnico (call home) deve ser prestado durante toda a vigéncia do CONTRATO. Este servico deve ser prestado em egime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana. 9.11.7. A funcionalidade de acionamento automatico via call home devera ser prestada exclusivamente na modalidade via Internet. 9.12. Qualquer dano causado ao CPD ou aos equipamentos nele existentes, durante o transporte ou instalagao de quaisquer componentes, deve ser reparado pela CONTRATADA conforme recomendacao do fabricante ou representante autorizado. 4.2 Demais Termos e Condicées Comerciais A proposta da UNITECH aqui apresentada esta sujeita aos Termos e Condic6es descritos do PE N°021/2022. Rio de Janeiro, 21 de Junho de 2022. fr} /)—{\\a> — sory Kt ta Cristina M. Reis rente de Contas CPF 121859177-30 REBECCA CRISTINA MACHADO REIS Cargo: Gerente de Contas Telefone: (21) 97234-1615 E-mail: rebecca.reis@unitech-rio.com.br ID: 204682934 / DETRAN RJ | CPF: 121.859.177-30 = BNDES - Pagina 16 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
source_page('doc_ocs_160_2022',63,'ANEXO Ill — MATRIZ DE RISCOS Categoria do Descricao (Consecneneial Medidas Alocagao Risco Gs q Mitigadoras do Risco Periodo sem ~ cobertura dos Diligéncia da Atraso na execugao do , . servicos de Contratada na objeto contratual por = Contratada suporte e execu¢ao culpa da Contratada. a aplicagdo de contratual. penalidades. Risco Atinente Ao Tempo da Execucao Fatos retardadores ou impeditivos da execucdo do Contrato prdprios do risco ordinario da atividade empresarial ou da execucao. Periodo sem cobertura dos servicos de suporte. Planejamento empresarial. Contratada Atraso na execugdo do objeto contratual por culpa do BNDES Periodo sem cobertura dos servicos de suporte. Cumprimento pelo BNDES das atividades necessarias a regular execugao contratual. BNDES Fatos retardadores ou impeditivos da execucdo do Contrato que nao estejam na sua dlea ordinaria, tais como fatos do principe, caso fortuito ou de forga maior, bem como 0 retardamento determinado pelo BNDES, que comprovadamente repercuta no prego contratado, observada a disciplina contratual. Aumento do custo do produto e/ou do servico. Revisdo de preco. BNDES Risco da Atividade Empresarial Alteragdo de enquadramento tributario, em razao do resultado ou de mudanga da atividade empresarial, bem como por erro da Contratada na avaliagdo da hipdtese de incidéncia tributaria. Aumento ou diminuicdo do lucro da Contratada. Planejamento tributdrio. Contratada Aumento do Instrumentos Variagdo da taxa de custo do financeiros pants de protecao Contratada cambio produto e/ou " do servico. cambial : (hedge). 63').
source_page('doc_ocs_160_2022',64,'Elevacao dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a Aumento do execucao do objeto custo do Reajuste anual BNDES em particular, tais produto e/ou de preco. como aumento de do servico. preco de insumos, prestadores de servico e mao de obra. Elevacao dos custos operacionais definidos na linha anterior, quando superior ao Aumento do Planejamento indice de reajuste . Contratado previsto na Clausula de ae do empresarial. Equilibrio Economico- proce sfou Financeiro do co. Contrato. Geracdo de custos Ressarcimento, Responsabilizagao do trabalhistas pela BNDES por verbas e/ou ee Contratada, ou trabalhistas e previdencidrios retencado de Riscos . wa para o BNDES, pagamento e Trabalhista e previdencidrias dos além de compensagao Contratada Previdencidrio pe otada . | 7 d eventuais com valores a na execucio do objeto honorarios esta devidos, contratual. advocaticios, da quantia multas e despendida verbas pelo BNDES. sucumbenciais. Ressarcimento, pela Responsabilizagao do Contratada, BNDES por ou retengao. recolhimento indevido Débito ou de Risco em valor menor ou crédito pagamento e Tributario maior que 0 tributario compensagao Contratada e Fiscal (nado necessario, ou ainda de ou fiscal (nao com valores a . tributario). auséncia de tributario) esta devidos, recolhimento, quando . da devido, sem que haja quantia culpa do BNDES. despendida pelo BNDES. 64').
source_page('doc_ocs_160_2022',65,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL UNITECH RIO COMERCIO E SERVICOS LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 160/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 65').
source_page('doc_ocs_160_2022',66,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 160/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 160/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 160/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o 66').
source_page('doc_ocs_160_2022',67,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 160/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. 67').
source_page('doc_ocs_160_2022',68,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 160/2022. DE ACORDO, Rio de Janeiro, 06 de julho de 2022. RAMON HASKY Assinado de forma digital por RAMON HASKY VALDEOLIVAS:1 VALDEOLIVAS:11428140760 Dados: 2022.07.14 15:15:21 1428140760 -03''00'' _______________________________________ RESPONSÁVEL 68').
source_page('doc_ocs_160_2022',69,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 160/2022, , estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES;').
source_page('doc_ocs_160_2022',70,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 160/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 160/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 160/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou').
source_page('doc_ocs_160_2022',71,'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 160/2022, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RAMON HASKY Assinado de forma digital por RAMON HASKY VALDEOLIVAS:114 VALDEOLIVAS:11428140760 Dados: 2022.07.14 15:15:44 28140760 -03''00'' RESPONSÁVEL').
source_page_extraction_method('doc_ocs_160_2022',39,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',40,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',41,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',42,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',49,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',50,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',51,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',52,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',53,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',54,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',55,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',56,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',57,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',58,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',59,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',60,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',61,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',62,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',63,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_160_2022',64,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_160_2022','legal_service_agreement').
instance_of('c160_2022_provider','agent').
instance_of('c160_2022_customer','agent').
contract('contrato_ocs_160_2022').
plays_role('c160_2022_provider','hired_service_provider_role','contrato_ocs_160_2022').
plays_role('c160_2022_customer','service_customer_role','contrato_ocs_160_2022').
contract_metadata('contrato_ocs_160_2022','numero_ocs','160/2022').
contract_metadata_source('contrato_ocs_160_2022','numero_ocs','doc_ocs_160_2022',1).
contract_metadata('contrato_ocs_160_2022','numero_sap','4400005080').
contract_metadata_source('contrato_ocs_160_2022','numero_sap','doc_ocs_160_2022',1).
contract_metadata('contrato_ocs_160_2022','contratado','UNITECH RIO COMERCIO E SERVICOS LTDA.').
contract_metadata_source('contrato_ocs_160_2022','contratado','doc_ocs_160_2022',1).
contract_metadata('contrato_ocs_160_2022','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_160_2022','contratante','doc_ocs_160_2022',1).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00001','Preambulo','CONTRATO SAP Nº 4400005080').
clause_of('c160_2022_main_00001','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',1,'Preambulo','CONTRATO SAP Nº 4400005080').
contract_source_location('doc_ocs_160_2022',1,pages([1])).
contract_provenance('c160_2022_main_00001','doc_ocs_160_2022',paragraphs([1])).
contract_provenance_page('c160_2022_main_00001','doc_ocs_160_2022',pages([1])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E UNITECH RIO COMERCIO E SERVICOS LTDA., NA FORMA ABAIXO:').
clause_of('c160_2022_main_00002','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E UNITECH RIO COMERCIO E SERVICOS LTDA., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_160_2022',2,pages([1])).
contract_provenance('c160_2022_main_00002','doc_ocs_160_2022',paragraphs([2])).
contract_provenance_page('c160_2022_main_00002','doc_ocs_160_2022',pages([1])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e UNITECH RIO COMERCIO E SERVICOS LTDA., com sede em Rua Almirante Mariah, nº 288, São Cristóvão, CEP: 20.931-720, Rio de Janeiro, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 32.578.387/0001-54, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 021/2022 - BNDES, autorizado em 06/06/2022, por intermédio da IP ATI/DESET nº 014/2022, de 01/06/2022, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c160_2022_main_00003','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e UNITECH RIO COMERCIO E SERVICOS LTDA., com sede em Rua Almirante Mariah, nº 288, São Cristóvão, CEP: 20.931-720, Rio de Janeiro, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 32.578.387/0001-54, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 021/2022 - BNDES, autorizado em 06/06/2022, por intermédio da IP ATI/DESET nº 014/2022, de 01/06/2022, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_160_2022',3,pages([1])).
contract_provenance('c160_2022_main_00003','doc_ocs_160_2022',paragraphs([3])).
contract_provenance_page('c160_2022_main_00003','doc_ocs_160_2022',pages([1])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico para equipamentos servidores de TI, Itens I e II, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 021/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c160_2022_main_00004','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico para equipamentos servidores de TI, Itens I e II, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 021/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_160_2022',4,pages([1])).
contract_provenance('c160_2022_main_00004','doc_ocs_160_2022',paragraphs([4])).
contract_provenance_page('c160_2022_main_00004','doc_ocs_160_2022',pages([1])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar de 29/08/2022 ou da data de assinatura do contrato, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses.').
clause_of('c160_2022_main_00005','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar de 29/08/2022 ou da data de assinatura do contrato, o que ocorrer por último, podendo ser prorrogado, mediante aditivo, até o limite total de 60 (sessenta) meses.').
contract_source_location('doc_ocs_160_2022',5,pages([2])).
contract_provenance('c160_2022_main_00005','doc_ocs_160_2022',paragraphs([5])).
contract_provenance_page('c160_2022_main_00005','doc_ocs_160_2022',pages([2])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c160_2022_main_00006','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_160_2022',6,pages([2])).
contract_provenance('c160_2022_main_00006','doc_ocs_160_2022',paragraphs([6])).
contract_provenance_page('c160_2022_main_00006','doc_ocs_160_2022',pages([2])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c160_2022_main_00007','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_160_2022',7,pages([2])).
contract_provenance('c160_2022_main_00007','doc_ocs_160_2022',paragraphs([7])).
contract_provenance_page('c160_2022_main_00007','doc_ocs_160_2022',pages([2])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO').
clause_of('c160_2022_main_00008','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando-se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_160_2022',8,pages([2])).
contract_provenance('c160_2022_main_00008','doc_ocs_160_2022',paragraphs([8])).
contract_provenance_page('c160_2022_main_00008','doc_ocs_160_2022',pages([2])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c160_2022_main_00009','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_160_2022',9,pages([2])).
contract_provenance('c160_2022_main_00009','doc_ocs_160_2022',paragraphs([9])).
contract_provenance_page('c160_2022_main_00009','doc_ocs_160_2022',pages([2])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c160_2022_main_00010','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_160_2022',10,pages([2])).
contract_provenance('c160_2022_main_00010','doc_ocs_160_2022',paragraphs([10])).
contract_provenance_page('c160_2022_main_00010','doc_ocs_160_2022',pages([2])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c160_2022_main_00011','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_160_2022',11,pages([2])).
contract_provenance('c160_2022_main_00011','doc_ocs_160_2022',paragraphs([11])).
contract_provenance_page('c160_2022_main_00011','doc_ocs_160_2022',pages([2])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c160_2022_main_00012','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_160_2022',12,pages([2])).
contract_provenance('c160_2022_main_00012','doc_ocs_160_2022',paragraphs([12])).
contract_provenance_page('c160_2022_main_00012','doc_ocs_160_2022',pages([2])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00013','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor do Contrato, com o apoio da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c160_2022_main_00013','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',13,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor do Contrato, com o apoio da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_160_2022',13,pages([3])).
contract_provenance('c160_2022_main_00013','doc_ocs_160_2022',paragraphs([13])).
contract_provenance_page('c160_2022_main_00013','doc_ocs_160_2022',pages([3])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00014','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até: ITEM I - R$ 295.350,57 (duzentos e noventa e cinco mil, trezentos e cinquenta reais e cinquenta e sete centavos); ITEM II – R$ 78.137,84 (setenta e oito mil, cento e trinta e sete reais e oitenta e quatro centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c160_2022_main_00014','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',14,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até: ITEM I - R$ 295.350,57 (duzentos e noventa e cinco mil, trezentos e cinquenta reais e cinquenta e sete centavos); ITEM II – R$ 78.137,84 (setenta e oito mil, cento e trinta e sete reais e oitenta e quatro centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_160_2022',14,pages([3])).
contract_provenance('c160_2022_main_00014','doc_ocs_160_2022',paragraphs([14])).
contract_provenance_page('c160_2022_main_00014','doc_ocs_160_2022',pages([3])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00015','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c160_2022_main_00015','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',15,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_160_2022',15,pages([3])).
contract_provenance('c160_2022_main_00015','doc_ocs_160_2022',paragraphs([15])).
contract_provenance_page('c160_2022_main_00015','doc_ocs_160_2022',pages([3])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c160_2022_main_00016','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_160_2022',16,pages([3])).
contract_provenance('c160_2022_main_00016','doc_ocs_160_2022',paragraphs([16])).
contract_provenance_page('c160_2022_main_00016','doc_ocs_160_2022',pages([3])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c160_2022_main_00017','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_160_2022',17,pages([3])).
contract_provenance('c160_2022_main_00017','doc_ocs_160_2022',paragraphs([17])).
contract_provenance_page('c160_2022_main_00017','doc_ocs_160_2022',pages([3])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c160_2022_main_00018','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_160_2022',18,pages([3])).
contract_provenance('c160_2022_main_00018','doc_ocs_160_2022',paragraphs([18])).
contract_provenance_page('c160_2022_main_00018','doc_ocs_160_2022',pages([3])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c160_2022_main_00019','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',19,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_160_2022',19,pages([3])).
contract_provenance('c160_2022_main_00019','doc_ocs_160_2022',paragraphs([19])).
contract_provenance_page('c160_2022_main_00019','doc_ocs_160_2022',pages([3])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que').
clause_of('c160_2022_main_00020','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',20,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que').
contract_source_location('doc_ocs_160_2022',20,pages([3])).
contract_provenance('c160_2022_main_00020','doc_ocs_160_2022',paragraphs([20])).
contract_provenance_page('c160_2022_main_00020','doc_ocs_160_2022',pages([3])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c160_2022_main_00021','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',21,'CLÁUSULA SÉTIMA – PAGAMENTO','viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_160_2022',21,pages([4])).
contract_provenance('c160_2022_main_00021','doc_ocs_160_2022',paragraphs([21])).
contract_provenance_page('c160_2022_main_00021','doc_ocs_160_2022',pages([4])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c160_2022_main_00022','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_160_2022',22,pages([4])).
contract_provenance('c160_2022_main_00022','doc_ocs_160_2022',paragraphs([22])).
contract_provenance_page('c160_2022_main_00022','doc_ocs_160_2022',pages([4])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c160_2022_main_00023','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_160_2022',23,pages([4])).
contract_provenance('c160_2022_main_00023','doc_ocs_160_2022',paragraphs([23])).
contract_provenance_page('c160_2022_main_00023','doc_ocs_160_2022',pages([4])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c160_2022_main_00024','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_160_2022',24,pages([4])).
contract_provenance('c160_2022_main_00024','doc_ocs_160_2022',paragraphs([24])).
contract_provenance_page('c160_2022_main_00024','doc_ocs_160_2022',pages([4])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c160_2022_main_00025','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_160_2022',25,pages([4])).
contract_provenance('c160_2022_main_00025','doc_ocs_160_2022',paragraphs([25])).
contract_provenance_page('c160_2022_main_00025','doc_ocs_160_2022',pages([4])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c160_2022_main_00026','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',26,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_160_2022',26,pages([4])).
contract_provenance('c160_2022_main_00026','doc_ocs_160_2022',paragraphs([26])).
contract_provenance_page('c160_2022_main_00026','doc_ocs_160_2022',pages([4])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c160_2022_main_00027','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',27,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_160_2022',27,pages([4])).
contract_provenance('c160_2022_main_00027','doc_ocs_160_2022',paragraphs([27])).
contract_provenance_page('c160_2022_main_00027','doc_ocs_160_2022',pages([4])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c160_2022_main_00028','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',28,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_160_2022',28,pages([4])).
contract_provenance('c160_2022_main_00028','doc_ocs_160_2022',paragraphs([28])).
contract_provenance_page('c160_2022_main_00028','doc_ocs_160_2022',pages([4])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c160_2022_main_00029','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',29,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_160_2022',29,pages([4])).
contract_provenance('c160_2022_main_00029','doc_ocs_160_2022',paragraphs([29])).
contract_provenance_page('c160_2022_main_00029','doc_ocs_160_2022',pages([4])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c160_2022_main_00030','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',30,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_160_2022',30,pages([4])).
contract_provenance('c160_2022_main_00030','doc_ocs_160_2022',paragraphs([30])).
contract_provenance_page('c160_2022_main_00030','doc_ocs_160_2022',pages([4])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c160_2022_main_00031','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',31,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_160_2022',31,pages([4])).
contract_provenance('c160_2022_main_00031','doc_ocs_160_2022',paragraphs([31])).
contract_provenance_page('c160_2022_main_00031','doc_ocs_160_2022',pages([4])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c160_2022_main_00032','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',32,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_160_2022',32,pages([4])).
contract_provenance('c160_2022_main_00032','doc_ocs_160_2022',paragraphs([32])).
contract_provenance_page('c160_2022_main_00032','doc_ocs_160_2022',pages([4])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c160_2022_main_00033','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_160_2022',33,pages([4])).
contract_provenance('c160_2022_main_00033','doc_ocs_160_2022',paragraphs([33])).
contract_provenance_page('c160_2022_main_00033','doc_ocs_160_2022',pages([4])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c160_2022_main_00034','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',34,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_160_2022',34,pages([5])).
contract_provenance('c160_2022_main_00034','doc_ocs_160_2022',paragraphs([34])).
contract_provenance_page('c160_2022_main_00034','doc_ocs_160_2022',pages([5])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c160_2022_main_00035','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',35,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_160_2022',35,pages([5])).
contract_provenance('c160_2022_main_00035','doc_ocs_160_2022',paragraphs([35])).
contract_provenance_page('c160_2022_main_00035','doc_ocs_160_2022',pages([5])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c160_2022_main_00036','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',36,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_160_2022',36,pages([5])).
contract_provenance('c160_2022_main_00036','doc_ocs_160_2022',paragraphs([36])).
contract_provenance_page('c160_2022_main_00036','doc_ocs_160_2022',pages([5])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c160_2022_main_00037','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_160_2022',37,pages([5])).
contract_provenance('c160_2022_main_00037','doc_ocs_160_2022',paragraphs([37])).
contract_provenance_page('c160_2022_main_00037','doc_ocs_160_2022',pages([5])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c160_2022_main_00038','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_160_2022',38,pages([5])).
contract_provenance('c160_2022_main_00038','doc_ocs_160_2022',paragraphs([38])).
contract_provenance_page('c160_2022_main_00038','doc_ocs_160_2022',pages([5])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c160_2022_main_00039','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_160_2022',39,pages([5])).
contract_provenance('c160_2022_main_00039','doc_ocs_160_2022',paragraphs([39])).
contract_provenance_page('c160_2022_main_00039','doc_ocs_160_2022',pages([5])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c160_2022_main_00040','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',40,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_160_2022',40,pages([5])).
contract_provenance('c160_2022_main_00040','doc_ocs_160_2022',paragraphs([40])).
contract_provenance_page('c160_2022_main_00040','doc_ocs_160_2022',pages([5])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c160_2022_main_00041','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',41,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_160_2022',41,pages([5])).
contract_provenance('c160_2022_main_00041','doc_ocs_160_2022',paragraphs([41])).
contract_provenance_page('c160_2022_main_00041','doc_ocs_160_2022',pages([5])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c160_2022_main_00042','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_160_2022',42,pages([5])).
contract_provenance('c160_2022_main_00042','doc_ocs_160_2022',paragraphs([42])).
contract_provenance_page('c160_2022_main_00042','doc_ocs_160_2022',pages([5])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c160_2022_main_00043','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',43,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_160_2022',43,pages([5])).
contract_provenance('c160_2022_main_00043','doc_ocs_160_2022',paragraphs([43])).
contract_provenance_page('c160_2022_main_00043','doc_ocs_160_2022',pages([5])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c160_2022_main_00044','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',44,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_160_2022',44,pages([5])).
contract_provenance('c160_2022_main_00044','doc_ocs_160_2022',paragraphs([44])).
contract_provenance_page('c160_2022_main_00044','doc_ocs_160_2022',pages([5])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c160_2022_main_00045','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',45,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_160_2022',45,pages([5])).
contract_provenance('c160_2022_main_00045','doc_ocs_160_2022',paragraphs([45])).
contract_provenance_page('c160_2022_main_00045','doc_ocs_160_2022',pages([5])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c160_2022_main_00046','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',46,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_160_2022',46,pages([6])).
contract_provenance('c160_2022_main_00046','doc_ocs_160_2022',paragraphs([46])).
contract_provenance_page('c160_2022_main_00046','doc_ocs_160_2022',pages([6])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c160_2022_main_00047','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',47,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_160_2022',47,pages([6])).
contract_provenance('c160_2022_main_00047','doc_ocs_160_2022',paragraphs([47])).
contract_provenance_page('c160_2022_main_00047','doc_ocs_160_2022',pages([6])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c160_2022_main_00048','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',48,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_160_2022',48,pages([6])).
contract_provenance('c160_2022_main_00048','doc_ocs_160_2022',paragraphs([48])).
contract_provenance_page('c160_2022_main_00048','doc_ocs_160_2022',pages([6])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c160_2022_main_00049','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',49,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_160_2022',49,pages([6])).
contract_provenance('c160_2022_main_00049','doc_ocs_160_2022',paragraphs([49])).
contract_provenance_page('c160_2022_main_00049','doc_ocs_160_2022',pages([6])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c160_2022_main_00050','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_160_2022',50,pages([6])).
contract_provenance('c160_2022_main_00050','doc_ocs_160_2022',paragraphs([50])).
contract_provenance_page('c160_2022_main_00050','doc_ocs_160_2022',pages([6])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c160_2022_main_00051','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',51,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_160_2022',51,pages([6])).
contract_provenance('c160_2022_main_00051','doc_ocs_160_2022',paragraphs([51])).
contract_provenance_page('c160_2022_main_00051','doc_ocs_160_2022',pages([6])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00052','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c160_2022_main_00052','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',52,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_160_2022',52,pages([6])).
contract_provenance('c160_2022_main_00052','doc_ocs_160_2022',paragraphs([52])).
contract_provenance_page('c160_2022_main_00052','doc_ocs_160_2022',pages([6])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c160_2022_main_00053','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_160_2022',53,pages([6])).
contract_provenance('c160_2022_main_00053','doc_ocs_160_2022',paragraphs([53])).
contract_provenance_page('c160_2022_main_00053','doc_ocs_160_2022',pages([6])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 21/06/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c160_2022_main_00054','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 21/06/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_160_2022',54,pages([6])).
contract_provenance('c160_2022_main_00054','doc_ocs_160_2022',paragraphs([54])).
contract_provenance_page('c160_2022_main_00054','doc_ocs_160_2022',pages([6])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c160_2022_main_00055','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_160_2022',55,pages([7])).
contract_provenance('c160_2022_main_00055','doc_ocs_160_2022',paragraphs([55])).
contract_provenance_page('c160_2022_main_00055','doc_ocs_160_2022',pages([7])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c160_2022_main_00056','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_160_2022',56,pages([7])).
contract_provenance('c160_2022_main_00056','doc_ocs_160_2022',paragraphs([56])).
contract_provenance_page('c160_2022_main_00056','doc_ocs_160_2022',pages([7])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c160_2022_main_00057','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_160_2022',57,pages([7])).
contract_provenance('c160_2022_main_00057','doc_ocs_160_2022',paragraphs([57])).
contract_provenance_page('c160_2022_main_00057','doc_ocs_160_2022',pages([7])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c160_2022_main_00058','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_160_2022',58,pages([7])).
contract_provenance('c160_2022_main_00058','doc_ocs_160_2022',paragraphs([58])).
contract_provenance_page('c160_2022_main_00058','doc_ocs_160_2022',pages([7])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c160_2022_main_00059','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_160_2022',59,pages([7])).
contract_provenance('c160_2022_main_00059','doc_ocs_160_2022',paragraphs([59])).
contract_provenance_page('c160_2022_main_00059','doc_ocs_160_2022',pages([7])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c160_2022_main_00060','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_160_2022',60,pages([7])).
contract_provenance('c160_2022_main_00060','doc_ocs_160_2022',paragraphs([60])).
contract_provenance_page('c160_2022_main_00060','doc_ocs_160_2022',pages([7])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c160_2022_main_00061','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_160_2022',61,pages([7])).
contract_provenance('c160_2022_main_00061','doc_ocs_160_2022',paragraphs([61])).
contract_provenance_page('c160_2022_main_00061','doc_ocs_160_2022',pages([7])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c160_2022_main_00062','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_160_2022',62,pages([7])).
contract_provenance('c160_2022_main_00062','doc_ocs_160_2022',paragraphs([62])).
contract_provenance_page('c160_2022_main_00062','doc_ocs_160_2022',pages([7])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos').
clause_of('c160_2022_main_00063','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos').
contract_source_location('doc_ocs_160_2022',63,pages([7])).
contract_provenance('c160_2022_main_00063','doc_ocs_160_2022',paragraphs([63])).
contract_provenance_page('c160_2022_main_00063','doc_ocs_160_2022',pages([7])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c160_2022_main_00064','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_160_2022',64,pages([8])).
contract_provenance('c160_2022_main_00064','doc_ocs_160_2022',paragraphs([64])).
contract_provenance_page('c160_2022_main_00064','doc_ocs_160_2022',pages([8])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c160_2022_main_00065','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_160_2022',65,pages([8])).
contract_provenance('c160_2022_main_00065','doc_ocs_160_2022',paragraphs([65])).
contract_provenance_page('c160_2022_main_00065','doc_ocs_160_2022',pages([8])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c160_2022_main_00066','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_160_2022',66,pages([8])).
contract_provenance('c160_2022_main_00066','doc_ocs_160_2022',paragraphs([66])).
contract_provenance_page('c160_2022_main_00066','doc_ocs_160_2022',pages([8])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c160_2022_main_00067','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_160_2022',67,pages([8])).
contract_provenance('c160_2022_main_00067','doc_ocs_160_2022',paragraphs([67])).
contract_provenance_page('c160_2022_main_00067','doc_ocs_160_2022',pages([8])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c160_2022_main_00068','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_160_2022',68,pages([8])).
contract_provenance('c160_2022_main_00068','doc_ocs_160_2022',paragraphs([68])).
contract_provenance_page('c160_2022_main_00068','doc_ocs_160_2022',pages([8])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c160_2022_main_00069','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_160_2022',69,pages([8])).
contract_provenance('c160_2022_main_00069','doc_ocs_160_2022',paragraphs([69])).
contract_provenance_page('c160_2022_main_00069','doc_ocs_160_2022',pages([8])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00070','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c160_2022_main_00070','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',70,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_160_2022',70,pages([8])).
contract_provenance('c160_2022_main_00070','doc_ocs_160_2022',paragraphs([70])).
contract_provenance_page('c160_2022_main_00070','doc_ocs_160_2022',pages([8])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00071','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c160_2022_main_00071','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',71,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_160_2022',71,pages([8])).
contract_provenance('c160_2022_main_00071','doc_ocs_160_2022',paragraphs([71])).
contract_provenance_page('c160_2022_main_00071','doc_ocs_160_2022',pages([8])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00072','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c160_2022_main_00072','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',72,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_160_2022',72,pages([8])).
contract_provenance('c160_2022_main_00072','doc_ocs_160_2022',paragraphs([72])).
contract_provenance_page('c160_2022_main_00072','doc_ocs_160_2022',pages([8])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00073','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c160_2022_main_00073','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',73,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_160_2022',73,pages([8])).
contract_provenance('c160_2022_main_00073','doc_ocs_160_2022',paragraphs([73])).
contract_provenance_page('c160_2022_main_00073','doc_ocs_160_2022',pages([8])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00074','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c160_2022_main_00074','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',74,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_160_2022',74,pages([9])).
contract_provenance('c160_2022_main_00074','doc_ocs_160_2022',paragraphs([74])).
contract_provenance_page('c160_2022_main_00074','doc_ocs_160_2022',pages([9])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00075','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c160_2022_main_00075','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',75,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_160_2022',75,pages([9])).
contract_provenance('c160_2022_main_00075','doc_ocs_160_2022',paragraphs([75])).
contract_provenance_page('c160_2022_main_00075','doc_ocs_160_2022',pages([9])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00076','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c160_2022_main_00076','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',76,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_160_2022',76,pages([9])).
contract_provenance('c160_2022_main_00076','doc_ocs_160_2022',paragraphs([76])).
contract_provenance_page('c160_2022_main_00076','doc_ocs_160_2022',pages([9])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00077','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c160_2022_main_00077','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',77,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_160_2022',77,pages([9])).
contract_provenance('c160_2022_main_00077','doc_ocs_160_2022',paragraphs([77])).
contract_provenance_page('c160_2022_main_00077','doc_ocs_160_2022',pages([9])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00078','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c160_2022_main_00078','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',78,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_160_2022',78,pages([9])).
contract_provenance('c160_2022_main_00078','doc_ocs_160_2022',paragraphs([78])).
contract_provenance_page('c160_2022_main_00078','doc_ocs_160_2022',pages([9])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00079','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c160_2022_main_00079','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',79,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_160_2022',79,pages([9])).
contract_provenance('c160_2022_main_00079','doc_ocs_160_2022',paragraphs([79])).
contract_provenance_page('c160_2022_main_00079','doc_ocs_160_2022',pages([9])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00080','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c160_2022_main_00080','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',80,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_160_2022',80,pages([9])).
contract_provenance('c160_2022_main_00080','doc_ocs_160_2022',paragraphs([80])).
contract_provenance_page('c160_2022_main_00080','doc_ocs_160_2022',pages([9])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00081','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c160_2022_main_00081','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',81,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_160_2022',81,pages([9])).
contract_provenance('c160_2022_main_00081','doc_ocs_160_2022',paragraphs([81])).
contract_provenance_page('c160_2022_main_00081','doc_ocs_160_2022',pages([9])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00082','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c160_2022_main_00082','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',82,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_160_2022',82,pages([9])).
contract_provenance('c160_2022_main_00082','doc_ocs_160_2022',paragraphs([82])).
contract_provenance_page('c160_2022_main_00082','doc_ocs_160_2022',pages([9])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00083','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c160_2022_main_00083','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',83,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_160_2022',83,pages([9])).
contract_provenance('c160_2022_main_00083','doc_ocs_160_2022',paragraphs([83])).
contract_provenance_page('c160_2022_main_00083','doc_ocs_160_2022',pages([9])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00084','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c160_2022_main_00084','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',84,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_160_2022',84,pages([9])).
contract_provenance('c160_2022_main_00084','doc_ocs_160_2022',paragraphs([84])).
contract_provenance_page('c160_2022_main_00084','doc_ocs_160_2022',pages([9])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00085','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao Serviço de Suporte Técnico.').
clause_of('c160_2022_main_00085','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',85,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. Informar, em até 10 (dez) dias úteis após a convocação do BNDES, o número de telefone com tarifação reversa (tipo 0800) para abertura de chamados referentes ao Serviço de Suporte Técnico.').
contract_source_location('doc_ocs_160_2022',85,pages([10])).
contract_provenance('c160_2022_main_00085','doc_ocs_160_2022',paragraphs([85])).
contract_provenance_page('c160_2022_main_00085','doc_ocs_160_2022',pages([10])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00086','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c160_2022_main_00086','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',86,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
contract_source_location('doc_ocs_160_2022',86,pages([10])).
contract_provenance('c160_2022_main_00086','doc_ocs_160_2022',paragraphs([86])).
contract_provenance_page('c160_2022_main_00086','doc_ocs_160_2022',pages([10])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00087','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
clause_of('c160_2022_main_00087','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',87,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
contract_source_location('doc_ocs_160_2022',87,pages([10])).
contract_provenance('c160_2022_main_00087','doc_ocs_160_2022',paragraphs([87])).
contract_provenance_page('c160_2022_main_00087','doc_ocs_160_2022',pages([10])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00088','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XV. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c160_2022_main_00088','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',88,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XV. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
contract_source_location('doc_ocs_160_2022',88,pages([10])).
contract_provenance('c160_2022_main_00088','doc_ocs_160_2022',paragraphs([88])).
contract_provenance_page('c160_2022_main_00088','doc_ocs_160_2022',pages([10])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00089','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVI. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
clause_of('c160_2022_main_00089','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',89,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVI. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
contract_source_location('doc_ocs_160_2022',89,pages([10])).
contract_provenance('c160_2022_main_00089','doc_ocs_160_2022',paragraphs([89])).
contract_provenance_page('c160_2022_main_00089','doc_ocs_160_2022',pages([10])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00090','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVII. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
clause_of('c160_2022_main_00090','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',90,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVII. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
contract_source_location('doc_ocs_160_2022',90,pages([10])).
contract_provenance('c160_2022_main_00090','doc_ocs_160_2022',paragraphs([90])).
contract_provenance_page('c160_2022_main_00090','doc_ocs_160_2022',pages([10])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00091','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVIII. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
clause_of('c160_2022_main_00091','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',91,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XVIII. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
contract_source_location('doc_ocs_160_2022',91,pages([10])).
contract_provenance('c160_2022_main_00091','doc_ocs_160_2022',paragraphs([91])).
contract_provenance_page('c160_2022_main_00091','doc_ocs_160_2022',pages([10])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00092','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIX. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c160_2022_main_00092','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',92,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIX. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_160_2022',92,pages([10])).
contract_provenance('c160_2022_main_00092','doc_ocs_160_2022',paragraphs([92])).
contract_provenance_page('c160_2022_main_00092','doc_ocs_160_2022',pages([10])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00093','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XX. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c160_2022_main_00093','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',93,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XX. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_160_2022',93,pages([10])).
contract_provenance('c160_2022_main_00093','doc_ocs_160_2022',paragraphs([93])).
contract_provenance_page('c160_2022_main_00093','doc_ocs_160_2022',pages([10])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c160_2022_main_00094','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',94,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_160_2022',94,pages([10])).
contract_provenance('c160_2022_main_00094','doc_ocs_160_2022',paragraphs([94])).
contract_provenance_page('c160_2022_main_00094','doc_ocs_160_2022',pages([10])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c160_2022_main_00095','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',95,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_160_2022',95,pages([10])).
contract_provenance('c160_2022_main_00095','doc_ocs_160_2022',paragraphs([95])).
contract_provenance_page('c160_2022_main_00095','doc_ocs_160_2022',pages([10])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c160_2022_main_00096','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',96,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_160_2022',96,pages([11])).
contract_provenance('c160_2022_main_00096','doc_ocs_160_2022',paragraphs([96])).
contract_provenance_page('c160_2022_main_00096','doc_ocs_160_2022',pages([11])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c160_2022_main_00097','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',97,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_160_2022',97,pages([11])).
contract_provenance('c160_2022_main_00097','doc_ocs_160_2022',paragraphs([97])).
contract_provenance_page('c160_2022_main_00097','doc_ocs_160_2022',pages([11])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c160_2022_main_00098','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',98,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_160_2022',98,pages([11])).
contract_provenance('c160_2022_main_00098','doc_ocs_160_2022',paragraphs([98])).
contract_provenance_page('c160_2022_main_00098','doc_ocs_160_2022',pages([11])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c160_2022_main_00099','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',99,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_160_2022',99,pages([11])).
contract_provenance('c160_2022_main_00099','doc_ocs_160_2022',paragraphs([99])).
contract_provenance_page('c160_2022_main_00099','doc_ocs_160_2022',pages([11])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c160_2022_main_00100','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',100,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_160_2022',100,pages([11])).
contract_provenance('c160_2022_main_00100','doc_ocs_160_2022',paragraphs([100])).
contract_provenance_page('c160_2022_main_00100','doc_ocs_160_2022',pages([11])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00101','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c160_2022_main_00101','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',101,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_160_2022',101,pages([11])).
contract_provenance('c160_2022_main_00101','doc_ocs_160_2022',paragraphs([101])).
contract_provenance_page('c160_2022_main_00101','doc_ocs_160_2022',pages([11])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00102','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c160_2022_main_00102','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',102,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_160_2022',102,pages([11])).
contract_provenance('c160_2022_main_00102','doc_ocs_160_2022',paragraphs([102])).
contract_provenance_page('c160_2022_main_00102','doc_ocs_160_2022',pages([11])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00103','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c160_2022_main_00103','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',103,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_160_2022',103,pages([11])).
contract_provenance('c160_2022_main_00103','doc_ocs_160_2022',paragraphs([103])).
contract_provenance_page('c160_2022_main_00103','doc_ocs_160_2022',pages([11])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00104','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através').
clause_of('c160_2022_main_00104','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',104,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através').
contract_source_location('doc_ocs_160_2022',104,pages([11])).
contract_provenance('c160_2022_main_00104','doc_ocs_160_2022',paragraphs([104])).
contract_provenance_page('c160_2022_main_00104','doc_ocs_160_2022',pages([11])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00105','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c160_2022_main_00105','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',105,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_160_2022',105,pages([12])).
contract_provenance('c160_2022_main_00105','doc_ocs_160_2022',paragraphs([105])).
contract_provenance_page('c160_2022_main_00105','doc_ocs_160_2022',pages([12])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00106','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c160_2022_main_00106','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',106,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_160_2022',106,pages([12])).
contract_provenance('c160_2022_main_00106','doc_ocs_160_2022',paragraphs([106])).
contract_provenance_page('c160_2022_main_00106','doc_ocs_160_2022',pages([12])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00107','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c160_2022_main_00107','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',107,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_160_2022',107,pages([12])).
contract_provenance('c160_2022_main_00107','doc_ocs_160_2022',paragraphs([107])).
contract_provenance_page('c160_2022_main_00107','doc_ocs_160_2022',pages([12])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00108','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c160_2022_main_00108','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',108,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_160_2022',108,pages([12])).
contract_provenance('c160_2022_main_00108','doc_ocs_160_2022',paragraphs([108])).
contract_provenance_page('c160_2022_main_00108','doc_ocs_160_2022',pages([12])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00109','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c160_2022_main_00109','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',109,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_160_2022',109,pages([12])).
contract_provenance('c160_2022_main_00109','doc_ocs_160_2022',paragraphs([109])).
contract_provenance_page('c160_2022_main_00109','doc_ocs_160_2022',pages([12])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00110','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c160_2022_main_00110','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',110,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_160_2022',110,pages([12])).
contract_provenance('c160_2022_main_00110','doc_ocs_160_2022',paragraphs([110])).
contract_provenance_page('c160_2022_main_00110','doc_ocs_160_2022',pages([12])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00111','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c160_2022_main_00111','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',111,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_160_2022',111,pages([12])).
contract_provenance('c160_2022_main_00111','doc_ocs_160_2022',paragraphs([111])).
contract_provenance_page('c160_2022_main_00111','doc_ocs_160_2022',pages([12])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00112','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c160_2022_main_00112','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',112,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_160_2022',112,pages([12])).
contract_provenance('c160_2022_main_00112','doc_ocs_160_2022',paragraphs([112])).
contract_provenance_page('c160_2022_main_00112','doc_ocs_160_2022',pages([12])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00113','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e').
clause_of('c160_2022_main_00113','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',113,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e').
contract_source_location('doc_ocs_160_2022',113,pages([12])).
contract_provenance('c160_2022_main_00113','doc_ocs_160_2022',paragraphs([113])).
contract_provenance_page('c160_2022_main_00113','doc_ocs_160_2022',pages([12])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00114','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c160_2022_main_00114','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',114,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_160_2022',114,pages([13])).
contract_provenance('c160_2022_main_00114','doc_ocs_160_2022',paragraphs([114])).
contract_provenance_page('c160_2022_main_00114','doc_ocs_160_2022',pages([13])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00115','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c160_2022_main_00115','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',115,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_160_2022',115,pages([13])).
contract_provenance('c160_2022_main_00115','doc_ocs_160_2022',paragraphs([115])).
contract_provenance_page('c160_2022_main_00115','doc_ocs_160_2022',pages([13])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00116','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c160_2022_main_00116','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',116,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_160_2022',116,pages([13])).
contract_provenance('c160_2022_main_00116','doc_ocs_160_2022',paragraphs([116])).
contract_provenance_page('c160_2022_main_00116','doc_ocs_160_2022',pages([13])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00117','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c160_2022_main_00117','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',117,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_160_2022',117,pages([13])).
contract_provenance('c160_2022_main_00117','doc_ocs_160_2022',paragraphs([117])).
contract_provenance_page('c160_2022_main_00117','doc_ocs_160_2022',pages([13])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00118','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
clause_of('c160_2022_main_00118','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',118,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
contract_source_location('doc_ocs_160_2022',118,pages([13])).
contract_provenance('c160_2022_main_00118','doc_ocs_160_2022',paragraphs([118])).
contract_provenance_page('c160_2022_main_00118','doc_ocs_160_2022',pages([13])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00119','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c160_2022_main_00119','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',119,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_160_2022',119,pages([13])).
contract_provenance('c160_2022_main_00119','doc_ocs_160_2022',paragraphs([119])).
contract_provenance_page('c160_2022_main_00119','doc_ocs_160_2022',pages([13])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00120','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c160_2022_main_00120','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',120,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_160_2022',120,pages([13])).
contract_provenance('c160_2022_main_00120','doc_ocs_160_2022',paragraphs([120])).
contract_provenance_page('c160_2022_main_00120','doc_ocs_160_2022',pages([13])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00121','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c160_2022_main_00121','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',121,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_160_2022',121,pages([13])).
contract_provenance('c160_2022_main_00121','doc_ocs_160_2022',paragraphs([121])).
contract_provenance_page('c160_2022_main_00121','doc_ocs_160_2022',pages([13])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00122','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na').
clause_of('c160_2022_main_00122','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',122,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na').
contract_source_location('doc_ocs_160_2022',122,pages([13])).
contract_provenance('c160_2022_main_00122','doc_ocs_160_2022',paragraphs([122])).
contract_provenance_page('c160_2022_main_00122','doc_ocs_160_2022',pages([13])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00123','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c160_2022_main_00123','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',123,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_160_2022',123,pages([13])).
contract_provenance('c160_2022_main_00123','doc_ocs_160_2022',paragraphs([123])).
contract_provenance_page('c160_2022_main_00123','doc_ocs_160_2022',pages([13])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00124','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c160_2022_main_00124','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',124,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_160_2022',124,pages([14])).
contract_provenance('c160_2022_main_00124','doc_ocs_160_2022',paragraphs([124])).
contract_provenance_page('c160_2022_main_00124','doc_ocs_160_2022',pages([14])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00125','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c160_2022_main_00125','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',125,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_160_2022',125,pages([14])).
contract_provenance('c160_2022_main_00125','doc_ocs_160_2022',paragraphs([125])).
contract_provenance_page('c160_2022_main_00125','doc_ocs_160_2022',pages([14])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00126','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c160_2022_main_00126','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',126,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_160_2022',126,pages([14])).
contract_provenance('c160_2022_main_00126','doc_ocs_160_2022',paragraphs([126])).
contract_provenance_page('c160_2022_main_00126','doc_ocs_160_2022',pages([14])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00127','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c160_2022_main_00127','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',127,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_160_2022',127,pages([14])).
contract_provenance('c160_2022_main_00127','doc_ocs_160_2022',paragraphs([127])).
contract_provenance_page('c160_2022_main_00127','doc_ocs_160_2022',pages([14])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00128','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c160_2022_main_00128','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',128,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_160_2022',128,pages([14])).
contract_provenance('c160_2022_main_00128','doc_ocs_160_2022',paragraphs([128])).
contract_provenance_page('c160_2022_main_00128','doc_ocs_160_2022',pages([14])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00129','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c160_2022_main_00129','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',129,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_160_2022',129,pages([14])).
contract_provenance('c160_2022_main_00129','doc_ocs_160_2022',paragraphs([129])).
contract_provenance_page('c160_2022_main_00129','doc_ocs_160_2022',pages([14])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00130','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c160_2022_main_00130','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',130,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_160_2022',130,pages([14])).
contract_provenance('c160_2022_main_00130','doc_ocs_160_2022',paragraphs([130])).
contract_provenance_page('c160_2022_main_00130','doc_ocs_160_2022',pages([14])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00131','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica').
clause_of('c160_2022_main_00131','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',131,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica').
contract_source_location('doc_ocs_160_2022',131,pages([14])).
contract_provenance('c160_2022_main_00131','doc_ocs_160_2022',paragraphs([131])).
contract_provenance_page('c160_2022_main_00131','doc_ocs_160_2022',pages([14])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00132','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c160_2022_main_00132','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',132,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_160_2022',132,pages([15])).
contract_provenance('c160_2022_main_00132','doc_ocs_160_2022',paragraphs([132])).
contract_provenance_page('c160_2022_main_00132','doc_ocs_160_2022',pages([15])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00133','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c160_2022_main_00133','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',133,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_160_2022',133,pages([15])).
contract_provenance('c160_2022_main_00133','doc_ocs_160_2022',paragraphs([133])).
contract_provenance_page('c160_2022_main_00133','doc_ocs_160_2022',pages([15])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00134','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c160_2022_main_00134','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',134,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_160_2022',134,pages([15])).
contract_provenance('c160_2022_main_00134','doc_ocs_160_2022',paragraphs([134])).
contract_provenance_page('c160_2022_main_00134','doc_ocs_160_2022',pages([15])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00135','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c160_2022_main_00135','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',135,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_160_2022',135,pages([15])).
contract_provenance('c160_2022_main_00135','doc_ocs_160_2022',paragraphs([135])).
contract_provenance_page('c160_2022_main_00135','doc_ocs_160_2022',pages([15])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00136','Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c160_2022_main_00136','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',136,'Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados - LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_160_2022',136,pages([15])).
contract_provenance('c160_2022_main_00136','doc_ocs_160_2022',paragraphs([136])).
contract_provenance_page('c160_2022_main_00136','doc_ocs_160_2022',pages([15])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00137','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c160_2022_main_00137','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',137,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_160_2022',137,pages([15])).
contract_provenance('c160_2022_main_00137','doc_ocs_160_2022',paragraphs([137])).
contract_provenance_page('c160_2022_main_00137','doc_ocs_160_2022',pages([15])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00138','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c160_2022_main_00138','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',138,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_160_2022',138,pages([15])).
contract_provenance('c160_2022_main_00138','doc_ocs_160_2022',paragraphs([138])).
contract_provenance_page('c160_2022_main_00138','doc_ocs_160_2022',pages([15])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00139','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, José Maciel Franco Junior, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c160_2022_main_00139','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',139,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, José Maciel Franco Junior, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_160_2022',139,pages([15])).
contract_provenance('c160_2022_main_00139','doc_ocs_160_2022',paragraphs([139])).
contract_provenance_page('c160_2022_main_00139','doc_ocs_160_2022',pages([15])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00140','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função;').
clause_of('c160_2022_main_00140','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',140,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função;').
contract_source_location('doc_ocs_160_2022',140,pages([15])).
contract_provenance('c160_2022_main_00140','doc_ocs_160_2022',paragraphs([140])).
contract_provenance_page('c160_2022_main_00140','doc_ocs_160_2022',pages([15])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00141','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c160_2022_main_00141','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',141,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_160_2022',141,pages([16])).
contract_provenance('c160_2022_main_00141','doc_ocs_160_2022',paragraphs([141])).
contract_provenance_page('c160_2022_main_00141','doc_ocs_160_2022',pages([16])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00142','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c160_2022_main_00142','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',142,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_160_2022',142,pages([16])).
contract_provenance('c160_2022_main_00142','doc_ocs_160_2022',paragraphs([142])).
contract_provenance_page('c160_2022_main_00142','doc_ocs_160_2022',pages([16])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00143','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c160_2022_main_00143','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',143,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_160_2022',143,pages([16])).
contract_provenance('c160_2022_main_00143','doc_ocs_160_2022',paragraphs([143])).
contract_provenance_page('c160_2022_main_00143','doc_ocs_160_2022',pages([16])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00144','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c160_2022_main_00144','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',144,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_160_2022',144,pages([16])).
contract_provenance('c160_2022_main_00144','doc_ocs_160_2022',paragraphs([144])).
contract_provenance_page('c160_2022_main_00144','doc_ocs_160_2022',pages([16])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00145','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c160_2022_main_00145','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',145,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_160_2022',145,pages([16])).
contract_provenance('c160_2022_main_00145','doc_ocs_160_2022',paragraphs([145])).
contract_provenance_page('c160_2022_main_00145','doc_ocs_160_2022',pages([16])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00146','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c160_2022_main_00146','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',146,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_160_2022',146,pages([16])).
contract_provenance('c160_2022_main_00146','doc_ocs_160_2022',paragraphs([146])).
contract_provenance_page('c160_2022_main_00146','doc_ocs_160_2022',pages([16])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00147','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c160_2022_main_00147','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',147,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_160_2022',147,pages([16])).
contract_provenance('c160_2022_main_00147','doc_ocs_160_2022',paragraphs([147])).
contract_provenance_page('c160_2022_main_00147','doc_ocs_160_2022',pages([16])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00148','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c160_2022_main_00148','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',148,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_160_2022',148,pages([16])).
contract_provenance('c160_2022_main_00148','doc_ocs_160_2022',paragraphs([148])).
contract_provenance_page('c160_2022_main_00148','doc_ocs_160_2022',pages([16])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00149','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES –').
clause_of('c160_2022_main_00149','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',149,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES –').
contract_source_location('doc_ocs_160_2022',149,pages([16])).
contract_provenance('c160_2022_main_00149','doc_ocs_160_2022',paragraphs([149])).
contract_provenance_page('c160_2022_main_00149','doc_ocs_160_2022',pages([16])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00150','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c160_2022_main_00150','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',150,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_160_2022',150,pages([17])).
contract_provenance('c160_2022_main_00150','doc_ocs_160_2022',paragraphs([150])).
contract_provenance_page('c160_2022_main_00150','doc_ocs_160_2022',pages([17])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00151','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c160_2022_main_00151','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',151,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_160_2022',151,pages([17])).
contract_provenance('c160_2022_main_00151','doc_ocs_160_2022',paragraphs([151])).
contract_provenance_page('c160_2022_main_00151','doc_ocs_160_2022',pages([17])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00152','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c160_2022_main_00152','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',152,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_160_2022',152,pages([17])).
contract_provenance('c160_2022_main_00152','doc_ocs_160_2022',paragraphs([152])).
contract_provenance_page('c160_2022_main_00152','doc_ocs_160_2022',pages([17])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00153','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c160_2022_main_00153','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',153,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_160_2022',153,pages([17])).
contract_provenance('c160_2022_main_00153','doc_ocs_160_2022',paragraphs([153])).
contract_provenance_page('c160_2022_main_00153','doc_ocs_160_2022',pages([17])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00154','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c160_2022_main_00154','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',154,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_160_2022',154,pages([17])).
contract_provenance('c160_2022_main_00154','doc_ocs_160_2022',paragraphs([154])).
contract_provenance_page('c160_2022_main_00154','doc_ocs_160_2022',pages([17])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00155','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c160_2022_main_00155','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',155,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_160_2022',155,pages([17])).
contract_provenance('c160_2022_main_00155','doc_ocs_160_2022',paragraphs([155])).
contract_provenance_page('c160_2022_main_00155','doc_ocs_160_2022',pages([17])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00156','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c160_2022_main_00156','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',156,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_160_2022',156,pages([17])).
contract_provenance('c160_2022_main_00156','doc_ocs_160_2022',paragraphs([156])).
contract_provenance_page('c160_2022_main_00156','doc_ocs_160_2022',pages([17])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00157','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c160_2022_main_00157','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',157,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_160_2022',157,pages([17])).
contract_provenance('c160_2022_main_00157','doc_ocs_160_2022',paragraphs([157])).
contract_provenance_page('c160_2022_main_00157','doc_ocs_160_2022',pages([17])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00158','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
clause_of('c160_2022_main_00158','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',158,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_160_2022',158,pages([17])).
contract_provenance('c160_2022_main_00158','doc_ocs_160_2022',paragraphs([158])).
contract_provenance_page('c160_2022_main_00158','doc_ocs_160_2022',pages([17])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00159','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c160_2022_main_00159','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',159,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_160_2022',159,pages([17])).
contract_provenance('c160_2022_main_00159','doc_ocs_160_2022',paragraphs([159])).
contract_provenance_page('c160_2022_main_00159','doc_ocs_160_2022',pages([17])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00160','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c160_2022_main_00160','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',160,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_160_2022',160,pages([17])).
contract_provenance('c160_2022_main_00160','doc_ocs_160_2022',paragraphs([160])).
contract_provenance_page('c160_2022_main_00160','doc_ocs_160_2022',pages([17])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00161','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c160_2022_main_00161','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',161,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_160_2022',161,pages([17])).
contract_provenance('c160_2022_main_00161','doc_ocs_160_2022',paragraphs([161])).
contract_provenance_page('c160_2022_main_00161','doc_ocs_160_2022',pages([17])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00162','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c160_2022_main_00162','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',162,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_160_2022',162,pages([18])).
contract_provenance('c160_2022_main_00162','doc_ocs_160_2022',paragraphs([162])).
contract_provenance_page('c160_2022_main_00162','doc_ocs_160_2022',pages([18])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00163','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c160_2022_main_00163','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',163,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_160_2022',163,pages([18])).
contract_provenance('c160_2022_main_00163','doc_ocs_160_2022',paragraphs([163])).
contract_provenance_page('c160_2022_main_00163','doc_ocs_160_2022',pages([18])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00164','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c160_2022_main_00164','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',164,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_160_2022',164,pages([18])).
contract_provenance('c160_2022_main_00164','doc_ocs_160_2022',paragraphs([164])).
contract_provenance_page('c160_2022_main_00164','doc_ocs_160_2022',pages([18])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00165','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c160_2022_main_00165','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',165,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_160_2022',165,pages([18])).
contract_provenance('c160_2022_main_00165','doc_ocs_160_2022',paragraphs([165])).
contract_provenance_page('c160_2022_main_00165','doc_ocs_160_2022',pages([18])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00166','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
clause_of('c160_2022_main_00166','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',166,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar- se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_160_2022',166,pages([18])).
contract_provenance('c160_2022_main_00166','doc_ocs_160_2022',paragraphs([166])).
contract_provenance_page('c160_2022_main_00166','doc_ocs_160_2022',pages([18])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00167','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c160_2022_main_00167','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',167,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_160_2022',167,pages([18])).
contract_provenance('c160_2022_main_00167','doc_ocs_160_2022',paragraphs([167])).
contract_provenance_page('c160_2022_main_00167','doc_ocs_160_2022',pages([18])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00168','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c160_2022_main_00168','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',168,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_160_2022',168,pages([18])).
contract_provenance('c160_2022_main_00168','doc_ocs_160_2022',paragraphs([168])).
contract_provenance_page('c160_2022_main_00168','doc_ocs_160_2022',pages([18])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00169','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c160_2022_main_00169','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',169,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_160_2022',169,pages([18])).
contract_provenance('c160_2022_main_00169','doc_ocs_160_2022',paragraphs([169])).
contract_provenance_page('c160_2022_main_00169','doc_ocs_160_2022',pages([18])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00170','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c160_2022_main_00170','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',170,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_160_2022',170,pages([18])).
contract_provenance('c160_2022_main_00170','doc_ocs_160_2022',paragraphs([170])).
contract_provenance_page('c160_2022_main_00170','doc_ocs_160_2022',pages([18])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00171','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c160_2022_main_00171','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',171,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_160_2022',171,pages([18])).
contract_provenance('c160_2022_main_00171','doc_ocs_160_2022',paragraphs([171])).
contract_provenance_page('c160_2022_main_00171','doc_ocs_160_2022',pages([18])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00172','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c160_2022_main_00172','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',172,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_160_2022',172,pages([18])).
contract_provenance('c160_2022_main_00172','doc_ocs_160_2022',paragraphs([172])).
contract_provenance_page('c160_2022_main_00172','doc_ocs_160_2022',pages([18])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00173','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c160_2022_main_00173','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',173,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_160_2022',173,pages([18])).
contract_provenance('c160_2022_main_00173','doc_ocs_160_2022',paragraphs([173])).
contract_provenance_page('c160_2022_main_00173','doc_ocs_160_2022',pages([18])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00174','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c160_2022_main_00174','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',174,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_160_2022',174,pages([19])).
contract_provenance('c160_2022_main_00174','doc_ocs_160_2022',paragraphs([174])).
contract_provenance_page('c160_2022_main_00174','doc_ocs_160_2022',pages([19])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00175','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c160_2022_main_00175','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',175,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_160_2022',175,pages([19])).
contract_provenance('c160_2022_main_00175','doc_ocs_160_2022',paragraphs([175])).
contract_provenance_page('c160_2022_main_00175','doc_ocs_160_2022',pages([19])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00176','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c160_2022_main_00176','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',176,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_160_2022',176,pages([19])).
contract_provenance('c160_2022_main_00176','doc_ocs_160_2022',paragraphs([176])).
contract_provenance_page('c160_2022_main_00176','doc_ocs_160_2022',pages([19])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00177','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c160_2022_main_00177','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',177,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_160_2022',177,pages([19])).
contract_provenance('c160_2022_main_00177','doc_ocs_160_2022',paragraphs([177])).
contract_provenance_page('c160_2022_main_00177','doc_ocs_160_2022',pages([19])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00178','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c160_2022_main_00178','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',178,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_160_2022',178,pages([19])).
contract_provenance('c160_2022_main_00178','doc_ocs_160_2022',paragraphs([178])).
contract_provenance_page('c160_2022_main_00178','doc_ocs_160_2022',pages([19])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00179','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c160_2022_main_00179','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',179,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_160_2022',179,pages([19])).
contract_provenance('c160_2022_main_00179','doc_ocs_160_2022',paragraphs([179])).
contract_provenance_page('c160_2022_main_00179','doc_ocs_160_2022',pages([19])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00180','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c160_2022_main_00180','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',180,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_160_2022',180,pages([19])).
contract_provenance('c160_2022_main_00180','doc_ocs_160_2022',paragraphs([180])).
contract_provenance_page('c160_2022_main_00180','doc_ocs_160_2022',pages([19])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00181','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c160_2022_main_00181','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',181,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_160_2022',181,pages([19])).
contract_provenance('c160_2022_main_00181','doc_ocs_160_2022',paragraphs([181])).
contract_provenance_page('c160_2022_main_00181','doc_ocs_160_2022',pages([19])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00182','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c160_2022_main_00182','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',182,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_160_2022',182,pages([19])).
contract_provenance('c160_2022_main_00182','doc_ocs_160_2022',paragraphs([182])).
contract_provenance_page('c160_2022_main_00182','doc_ocs_160_2022',pages([19])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00183','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c160_2022_main_00183','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',183,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_160_2022',183,pages([19])).
contract_provenance('c160_2022_main_00183','doc_ocs_160_2022',paragraphs([183])).
contract_provenance_page('c160_2022_main_00183','doc_ocs_160_2022',pages([19])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00184','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c160_2022_main_00184','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',184,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_160_2022',184,pages([19])).
contract_provenance('c160_2022_main_00184','doc_ocs_160_2022',paragraphs([184])).
contract_provenance_page('c160_2022_main_00184','doc_ocs_160_2022',pages([19])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00185','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato').
clause_of('c160_2022_main_00185','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',185,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato').
contract_source_location('doc_ocs_160_2022',185,pages([19])).
contract_provenance('c160_2022_main_00185','doc_ocs_160_2022',paragraphs([185])).
contract_provenance_page('c160_2022_main_00185','doc_ocs_160_2022',pages([19])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00186','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c160_2022_main_00186','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',186,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_160_2022',186,pages([20])).
contract_provenance('c160_2022_main_00186','doc_ocs_160_2022',paragraphs([186])).
contract_provenance_page('c160_2022_main_00186','doc_ocs_160_2022',pages([20])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00187','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c160_2022_main_00187','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',187,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_160_2022',187,pages([20])).
contract_provenance('c160_2022_main_00187','doc_ocs_160_2022',paragraphs([187])).
contract_provenance_page('c160_2022_main_00187','doc_ocs_160_2022',pages([20])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00188','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c160_2022_main_00188','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',188,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_160_2022',188,pages([20])).
contract_provenance('c160_2022_main_00188','doc_ocs_160_2022',paragraphs([188])).
contract_provenance_page('c160_2022_main_00188','doc_ocs_160_2022',pages([20])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00189','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c160_2022_main_00189','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',189,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_160_2022',189,pages([20])).
contract_provenance('c160_2022_main_00189','doc_ocs_160_2022',paragraphs([189])).
contract_provenance_page('c160_2022_main_00189','doc_ocs_160_2022',pages([20])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00190','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
clause_of('c160_2022_main_00190','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',190,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_160_2022',190,pages([20])).
contract_provenance('c160_2022_main_00190','doc_ocs_160_2022',paragraphs([190])).
contract_provenance_page('c160_2022_main_00190','doc_ocs_160_2022',pages([20])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00191','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c160_2022_main_00191','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',191,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_160_2022',191,pages([20])).
contract_provenance('c160_2022_main_00191','doc_ocs_160_2022',paragraphs([191])).
contract_provenance_page('c160_2022_main_00191','doc_ocs_160_2022',pages([20])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00192','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c160_2022_main_00192','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',192,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_160_2022',192,pages([20])).
contract_provenance('c160_2022_main_00192','doc_ocs_160_2022',paragraphs([192])).
contract_provenance_page('c160_2022_main_00192','doc_ocs_160_2022',pages([20])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00193','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c160_2022_main_00193','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',193,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_160_2022',193,pages([20])).
contract_provenance('c160_2022_main_00193','doc_ocs_160_2022',paragraphs([193])).
contract_provenance_page('c160_2022_main_00193','doc_ocs_160_2022',pages([20])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00194','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c160_2022_main_00194','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',194,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_160_2022',194,pages([20])).
contract_provenance('c160_2022_main_00194','doc_ocs_160_2022',paragraphs([194])).
contract_provenance_page('c160_2022_main_00194','doc_ocs_160_2022',pages([20])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00195','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 021/2022 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c160_2022_main_00195','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',195,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 021/2022 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_160_2022',195,pages([20])).
contract_provenance('c160_2022_main_00195','doc_ocs_160_2022',paragraphs([195])).
contract_provenance_page('c160_2022_main_00195','doc_ocs_160_2022',pages([20])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00196','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c160_2022_main_00196','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',196,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_160_2022',196,pages([20])).
contract_provenance('c160_2022_main_00196','doc_ocs_160_2022',paragraphs([196])).
contract_provenance_page('c160_2022_main_00196','doc_ocs_160_2022',pages([20])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00197','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c160_2022_main_00197','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',197,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_160_2022',197,pages([20])).
contract_provenance('c160_2022_main_00197','doc_ocs_160_2022',paragraphs([197])).
contract_provenance_page('c160_2022_main_00197','doc_ocs_160_2022',pages([20])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00198','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c160_2022_main_00198','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',198,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_160_2022',198,pages([21])).
contract_provenance('c160_2022_main_00198','doc_ocs_160_2022',paragraphs([198])).
contract_provenance_page('c160_2022_main_00198','doc_ocs_160_2022',pages([21])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00199','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento.').
clause_of('c160_2022_main_00199','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',199,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a da formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_160_2022',199,pages([21])).
contract_provenance('c160_2022_main_00199','doc_ocs_160_2022',paragraphs([199])).
contract_provenance_page('c160_2022_main_00199','doc_ocs_160_2022',pages([21])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00200','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo FERNANDO PASSERI Assinado de forma digital por DIOGO MORENO Assinado de forma digital por LAVRADO:00486757 FERNANDO PASSERI LAVRADO:00486757765 PEREIRA DIOGO MORENO PEREIRA GOMES:09278449741 GOMES:0927844974 765 Dados: 2022.07.18 13:04:35 -03''00'' _____________________________________________________________________ Dados: 2022.07.15 16:02:00 -03''00''').
clause_of('c160_2022_main_00200','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',200,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','E, por estarem assim justos e contratados, firmam o presente Instrumento, juntamente com as testemunhas abaixo FERNANDO PASSERI Assinado de forma digital por DIOGO MORENO Assinado de forma digital por LAVRADO:00486757 FERNANDO PASSERI LAVRADO:00486757765 PEREIRA DIOGO MORENO PEREIRA GOMES:09278449741 GOMES:0927844974 765 Dados: 2022.07.18 13:04:35 -03''00'' _____________________________________________________________________ Dados: 2022.07.15 16:02:00 -03''00''').
contract_source_location('doc_ocs_160_2022',200,pages([21])).
contract_provenance('c160_2022_main_00200','doc_ocs_160_2022',paragraphs([200])).
contract_provenance_page('c160_2022_main_00200','doc_ocs_160_2022',pages([21])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00201','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c160_2022_main_00201','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',201,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_160_2022',201,pages([21])).
contract_provenance('c160_2022_main_00201','doc_ocs_160_2022',paragraphs([201])).
contract_provenance_page('c160_2022_main_00201','doc_ocs_160_2022',pages([21])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00202','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','RAMON HASKY Assinado de forma digital por RAMON HASKY VALDEOLIVAS:11 VALDEOLIVAS:11428140760 Dados: 2022.07.14 15:11:11 428140760 -03''00'' _____________________________________________________________________ UNITECH RIO COMERCIO E SERVICOS LTDA.').
clause_of('c160_2022_main_00202','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',202,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','RAMON HASKY Assinado de forma digital por RAMON HASKY VALDEOLIVAS:11 VALDEOLIVAS:11428140760 Dados: 2022.07.14 15:11:11 428140760 -03''00'' _____________________________________________________________________ UNITECH RIO COMERCIO E SERVICOS LTDA.').
contract_source_location('doc_ocs_160_2022',202,pages([21])).
contract_provenance('c160_2022_main_00202','doc_ocs_160_2022',paragraphs([202])).
contract_provenance_page('c160_2022_main_00202','doc_ocs_160_2022',pages([21])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00203','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas:').
clause_of('c160_2022_main_00203','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',203,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas:').
contract_source_location('doc_ocs_160_2022',203,pages([21])).
contract_provenance('c160_2022_main_00203','doc_ocs_160_2022',paragraphs([203])).
contract_provenance_page('c160_2022_main_00203','doc_ocs_160_2022',pages([21])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00204','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Dados: Assinado 2022.07.06 Assinado digitalmente por 2022.07.13 Digitalmente por Denise Souza').
clause_of('c160_2022_main_00204','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',204,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Dados: Assinado 2022.07.06 Assinado digitalmente por 2022.07.13 Digitalmente por Denise Souza').
contract_source_location('doc_ocs_160_2022',204,pages([21])).
contract_provenance('c160_2022_main_00204','doc_ocs_160_2022',paragraphs([204])).
contract_provenance_page('c160_2022_main_00204','doc_ocs_160_2022',pages([21])).
contract_clause('contrato_ocs_160_2022','c160_2022_main_00205','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','11:54:22 -03''00'' Bruno Calvão de Abreu 15:00:39 -03''00'' _________________________________ _________________________________ Nome/CPF: Nome/CPF:').
clause_of('c160_2022_main_00205','contrato_ocs_160_2022').
contract_source_unit('doc_ocs_160_2022',205,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','11:54:22 -03''00'' Bruno Calvão de Abreu 15:00:39 -03''00'' _________________________________ _________________________________ Nome/CPF: Nome/CPF:').
contract_source_location('doc_ocs_160_2022',205,pages([21])).
contract_provenance('c160_2022_main_00205','doc_ocs_160_2022',paragraphs([205])).
contract_provenance_page('c160_2022_main_00205','doc_ocs_160_2022',pages([21])).
contract_clause('contrato_ocs_160_2022','c160_2022_et_00001','Preambulo','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c160_2022_et_00001','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',1,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_160_2022',1,'pagina_22').
et_source_location('et_ocs_160_2022',1,pages([22])).
et_specification('et_ocs_160_2022',1,'datacenter_server_technical_support','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c160_2022_et_00001','et_ocs_160_2022',paragraphs([1])).
et_provenance_page('c160_2022_et_00001','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00001','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00002','ET 1','1. OBJETO').
clause_of('c160_2022_et_00002','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',2,'1. OBJETO').
et_source_item('et_ocs_160_2022',2,'1').
et_source_location('et_ocs_160_2022',2,pages([22])).
et_specification('et_ocs_160_2022',2,'datacenter_server_technical_support','documented_item','1. OBJETO').
et_provenance('c160_2022_et_00002','et_ocs_160_2022',paragraphs([2])).
et_provenance_page('c160_2022_et_00002','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00002','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00003','ET 1.1','1.1. Serviço de Suporte Técnico para equipamentos servidores de datacenter, prestados conforme estas Especificações Técnicas e observados os seguintes itens detalhados a seguir.').
clause_of('c160_2022_et_00003','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',3,'1.1. Serviço de Suporte Técnico para equipamentos servidores de datacenter, prestados conforme estas Especificações Técnicas e observados os seguintes itens detalhados a seguir.').
et_source_item('et_ocs_160_2022',3,'1.1').
et_source_location('et_ocs_160_2022',3,pages([22])).
et_specification('et_ocs_160_2022',3,'datacenter_server_technical_support','documented_item','1.1. Serviço de Suporte Técnico para equipamentos servidores de datacenter, prestados conforme estas Especificações Técnicas e observados os seguintes itens detalhados a seguir.').
et_provenance('c160_2022_et_00003','et_ocs_160_2022',paragraphs([3])).
et_provenance_page('c160_2022_et_00003','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00003','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00004','ET 1.2','1.2. ITEM I').
clause_of('c160_2022_et_00004','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',4,'1.2. ITEM I').
et_source_item('et_ocs_160_2022',4,'1.2').
et_source_location('et_ocs_160_2022',4,pages([22])).
et_specification('et_ocs_160_2022',4,'datacenter_server_technical_support','documented_item','1.2. ITEM I').
et_provenance('c160_2022_et_00004','et_ocs_160_2022',paragraphs([4])).
et_provenance_page('c160_2022_et_00004','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00004','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00005','ET 1.2.1','1.2.1. Serviço de Suporte Técnico para o conjunto de servidores da fabricante HUAWEI e seus componentes, de acordo com as especificações constantes deste documento:').
clause_of('c160_2022_et_00005','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',5,'1.2.1. Serviço de Suporte Técnico para o conjunto de servidores da fabricante HUAWEI e seus componentes, de acordo com as especificações constantes deste documento:').
et_source_item('et_ocs_160_2022',5,'1.2.1').
et_source_location('et_ocs_160_2022',5,pages([22])).
et_specification('et_ocs_160_2022',5,'datacenter_server_technical_support','documented_item','1.2.1. Serviço de Suporte Técnico para o conjunto de servidores da fabricante HUAWEI e seus componentes, de acordo com as especificações constantes deste documento:').
et_provenance('c160_2022_et_00005','et_ocs_160_2022',paragraphs([5])).
et_provenance_page('c160_2022_et_00005','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00005','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00006','ET 1.2.1.1','1.2.1.1. 72 (setenta e dois) servidores HUAWEI RH2288H V3. A listagem com número de série dos equipamentos pode ser localizada no item 17.').
clause_of('c160_2022_et_00006','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',6,'1.2.1.1. 72 (setenta e dois) servidores HUAWEI RH2288H V3. A listagem com número de série dos equipamentos pode ser localizada no item 17.').
et_source_item('et_ocs_160_2022',6,'1.2.1.1').
et_source_location('et_ocs_160_2022',6,pages([22])).
et_specification('et_ocs_160_2022',6,'datacenter_server_technical_support','documented_item','1.2.1.1. 72 (setenta e dois) servidores HUAWEI RH2288H V3. A listagem com número de série dos equipamentos pode ser localizada no item 17.').
et_provenance('c160_2022_et_00006','et_ocs_160_2022',paragraphs([6])).
et_provenance_page('c160_2022_et_00006','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00006','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00007','ET 1.2.1.2','1.2.1.2. 20 (vinte) servidores HUAWEI RH5885H V3. A listagem com número de série dos equipamentos pode ser localizada no item 18.').
clause_of('c160_2022_et_00007','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',7,'1.2.1.2. 20 (vinte) servidores HUAWEI RH5885H V3. A listagem com número de série dos equipamentos pode ser localizada no item 18.').
et_source_item('et_ocs_160_2022',7,'1.2.1.2').
et_source_location('et_ocs_160_2022',7,pages([22])).
et_specification('et_ocs_160_2022',7,'datacenter_server_technical_support','documented_item','1.2.1.2. 20 (vinte) servidores HUAWEI RH5885H V3. A listagem com número de série dos equipamentos pode ser localizada no item 18.').
et_provenance('c160_2022_et_00007','et_ocs_160_2022',paragraphs([7])).
et_provenance_page('c160_2022_et_00007','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00007','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00008','ET 1.3','1.3. ITEM II').
clause_of('c160_2022_et_00008','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',8,'1.3. ITEM II').
et_source_item('et_ocs_160_2022',8,'1.3').
et_source_location('et_ocs_160_2022',8,pages([22])).
et_specification('et_ocs_160_2022',8,'datacenter_server_technical_support','documented_item','1.3. ITEM II').
et_provenance('c160_2022_et_00008','et_ocs_160_2022',paragraphs([8])).
et_provenance_page('c160_2022_et_00008','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00008','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00009','ET 1.3.1','1.3.1. Serviço de Suporte Técnico para o conjunto de servidores da fabricante DELL e seus componentes, de acordo com as especificações constantes deste documento:').
clause_of('c160_2022_et_00009','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',9,'1.3.1. Serviço de Suporte Técnico para o conjunto de servidores da fabricante DELL e seus componentes, de acordo com as especificações constantes deste documento:').
et_source_item('et_ocs_160_2022',9,'1.3.1').
et_source_location('et_ocs_160_2022',9,pages([22])).
et_specification('et_ocs_160_2022',9,'datacenter_server_technical_support','documented_item','1.3.1. Serviço de Suporte Técnico para o conjunto de servidores da fabricante DELL e seus componentes, de acordo com as especificações constantes deste documento:').
et_provenance('c160_2022_et_00009','et_ocs_160_2022',paragraphs([9])).
et_provenance_page('c160_2022_et_00009','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00009','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00010','ET 1.3.1.1','1.3.1.1. 10 (dez) servidores DELL POWEREDGE R740. A listagem com número de série dos equipamentos pode ser localizada no item 19.').
clause_of('c160_2022_et_00010','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',10,'1.3.1.1. 10 (dez) servidores DELL POWEREDGE R740. A listagem com número de série dos equipamentos pode ser localizada no item 19.').
et_source_item('et_ocs_160_2022',10,'1.3.1.1').
et_source_location('et_ocs_160_2022',10,pages([22])).
et_specification('et_ocs_160_2022',10,'datacenter_server_technical_support','documented_item','1.3.1.1. 10 (dez) servidores DELL POWEREDGE R740. A listagem com número de série dos equipamentos pode ser localizada no item 19.').
et_provenance('c160_2022_et_00010','et_ocs_160_2022',paragraphs([10])).
et_provenance_page('c160_2022_et_00010','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00010','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00011','ET 1.3.1.2','1.3.1.2. 33 (trinta e três) servidores DELL POWEREDGE R905. A listagem com número de série dos equipamentos pode ser localizada no item 20.').
clause_of('c160_2022_et_00011','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',11,'1.3.1.2. 33 (trinta e três) servidores DELL POWEREDGE R905. A listagem com número de série dos equipamentos pode ser localizada no item 20.').
et_source_item('et_ocs_160_2022',11,'1.3.1.2').
et_source_location('et_ocs_160_2022',11,pages([22])).
et_specification('et_ocs_160_2022',11,'datacenter_server_technical_support','documented_item','1.3.1.2. 33 (trinta e três) servidores DELL POWEREDGE R905. A listagem com número de série dos equipamentos pode ser localizada no item 20.').
et_provenance('c160_2022_et_00011','et_ocs_160_2022',paragraphs([11])).
et_provenance_page('c160_2022_et_00011','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00011','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00012','ET 1.4','1.4. Cada ITEM poderá ser arrematado por LICITANTES distintas, de acordo com o menor valor ofertado por ITEM.').
clause_of('c160_2022_et_00012','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',12,'1.4. Cada ITEM poderá ser arrematado por LICITANTES distintas, de acordo com o menor valor ofertado por ITEM.').
et_source_item('et_ocs_160_2022',12,'1.4').
et_source_location('et_ocs_160_2022',12,pages([22])).
et_specification('et_ocs_160_2022',12,'datacenter_server_technical_support','documented_item','1.4. Cada ITEM poderá ser arrematado por LICITANTES distintas, de acordo com o menor valor ofertado por ITEM.').
et_provenance('c160_2022_et_00012','et_ocs_160_2022',paragraphs([12])).
et_provenance_page('c160_2022_et_00012','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00012','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00013','ET 1.5','1.5. O Serviço de Suporte Técnico a ser contratado envolverá suporte para questões de hardware e correções de software que tenham sido disponibilizadas publicamente pelo fabricante. Não é obrigatória a contratação do serviço de suporte oficial do fabricante do equipamento.').
clause_of('c160_2022_et_00013','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',13,'1.5. O Serviço de Suporte Técnico a ser contratado envolverá suporte para questões de hardware e correções de software que tenham sido disponibilizadas publicamente pelo fabricante. Não é obrigatória a contratação do serviço de suporte oficial do fabricante do equipamento.').
et_source_item('et_ocs_160_2022',13,'1.5').
et_source_location('et_ocs_160_2022',13,pages([22])).
et_specification('et_ocs_160_2022',13,'datacenter_server_technical_support','documented_item','1.5. O Serviço de Suporte Técnico a ser contratado envolverá suporte para questões de hardware e correções de software que tenham sido disponibilizadas publicamente pelo fabricante. Não é obrigatória a contratação do serviço de suporte oficial do fabricante do equipamento.').
et_provenance('c160_2022_et_00013','et_ocs_160_2022',paragraphs([13])).
et_provenance_page('c160_2022_et_00013','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00013','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00014','ET 1.6','1.6. Detalhes de configurações dos equipamentos podem ser obtidos nesse documento, por meio de consulta no site do fabricante com a tag ou modelo do equipamento ou através de agendamento de vistoria prévia aos ambientes do BNDES.').
clause_of('c160_2022_et_00014','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',14,'1.6. Detalhes de configurações dos equipamentos podem ser obtidos nesse documento, por meio de consulta no site do fabricante com a tag ou modelo do equipamento ou através de agendamento de vistoria prévia aos ambientes do BNDES.').
et_source_item('et_ocs_160_2022',14,'1.6').
et_source_location('et_ocs_160_2022',14,pages([22])).
et_specification('et_ocs_160_2022',14,'datacenter_server_technical_support','documented_item','1.6. Detalhes de configurações dos equipamentos podem ser obtidos nesse documento, por meio de consulta no site do fabricante com a tag ou modelo do equipamento ou através de agendamento de vistoria prévia aos ambientes do BNDES.').
et_provenance('c160_2022_et_00014','et_ocs_160_2022',paragraphs([14])).
et_provenance_page('c160_2022_et_00014','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00014','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00015','ET 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c160_2022_et_00015','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',15,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_160_2022',15,'2').
et_source_location('et_ocs_160_2022',15,pages([22])).
et_specification('et_ocs_160_2022',15,'datacenter_server_technical_support','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_provenance('c160_2022_et_00015','et_ocs_160_2022',paragraphs([15])).
et_provenance_page('c160_2022_et_00015','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00015','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00016','ET 2.1','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
clause_of('c160_2022_et_00016','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',16,'2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
et_source_item('et_ocs_160_2022',16,'2.1').
et_source_location('et_ocs_160_2022',16,pages([22])).
et_specification('et_ocs_160_2022',16,'datacenter_server_technical_support','documented_item','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
et_provenance('c160_2022_et_00016','et_ocs_160_2022',paragraphs([16])).
et_provenance_page('c160_2022_et_00016','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_et_00016','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00017','ET 2.1','Unidades Funcionais').
clause_of('c160_2022_et_00017','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',17,'Unidades Funcionais').
et_source_item('et_ocs_160_2022',17,'pagina_23').
et_source_location('et_ocs_160_2022',17,pages([23])).
et_specification('et_ocs_160_2022',17,'datacenter_server_technical_support','documented_item','Unidades Funcionais').
et_provenance('c160_2022_et_00017','et_ocs_160_2022',paragraphs([17])).
et_provenance_page('c160_2022_et_00017','et_ocs_160_2022',pages([23])).
et_clause_scope('c160_2022_et_00017','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00018','ET 2.1','A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ').
clause_of('c160_2022_et_00018','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',18,'A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ').
et_source_item('et_ocs_160_2022',18,'pagina_23').
et_source_location('et_ocs_160_2022',18,pages([23])).
et_specification('et_ocs_160_2022',18,'datacenter_server_technical_support','documented_item','A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ').
et_provenance('c160_2022_et_00018','et_ocs_160_2022',paragraphs([18])).
et_provenance_page('c160_2022_et_00018','et_ocs_160_2022',pages([23])).
et_clause_scope('c160_2022_et_00018','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00019','ET 2.1','B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111').
clause_of('c160_2022_et_00019','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',19,'B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111').
et_source_item('et_ocs_160_2022',19,'pagina_23').
et_source_location('et_ocs_160_2022',19,pages([23])).
et_specification('et_ocs_160_2022',19,'datacenter_server_technical_support','documented_item','B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111').
et_provenance('c160_2022_et_00019','et_ocs_160_2022',paragraphs([19])).
et_provenance_page('c160_2022_et_00019','et_ocs_160_2022',pages([23])).
et_clause_scope('c160_2022_et_00019','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00020','ET 2.1','C. São Paulo DESUL – Departamento Regional Sul').
clause_of('c160_2022_et_00020','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',20,'C. São Paulo DESUL – Departamento Regional Sul').
et_source_item('et_ocs_160_2022',20,'pagina_23').
et_source_location('et_ocs_160_2022',20,pages([23])).
et_specification('et_ocs_160_2022',20,'datacenter_server_technical_support','documented_item','C. São Paulo DESUL – Departamento Regional Sul').
et_provenance('c160_2022_et_00020','et_ocs_160_2022',paragraphs([20])).
et_provenance_page('c160_2022_et_00020','et_ocs_160_2022',pages([23])).
et_clause_scope('c160_2022_et_00020','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00021','ET 2.1','Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo - SP').
clause_of('c160_2022_et_00021','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',21,'Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo - SP').
et_source_item('et_ocs_160_2022',21,'pagina_23').
et_source_location('et_ocs_160_2022',21,pages([23])).
et_specification('et_ocs_160_2022',21,'datacenter_server_technical_support','documented_item','Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo - SP').
et_provenance('c160_2022_et_00021','et_ocs_160_2022',paragraphs([21])).
et_provenance_page('c160_2022_et_00021','et_ocs_160_2022',pages([23])).
et_clause_scope('c160_2022_et_00021','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00022','ET 2.1','D. Brasília DEREG – Departamento de Relações com o Governo').
clause_of('c160_2022_et_00022','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',22,'D. Brasília DEREG – Departamento de Relações com o Governo').
et_source_item('et_ocs_160_2022',22,'pagina_23').
et_source_location('et_ocs_160_2022',22,pages([23])).
et_specification('et_ocs_160_2022',22,'datacenter_server_technical_support','documented_item','D. Brasília DEREG – Departamento de Relações com o Governo').
et_provenance('c160_2022_et_00022','et_ocs_160_2022',paragraphs([22])).
et_provenance_page('c160_2022_et_00022','et_ocs_160_2022',pages([23])).
et_clause_scope('c160_2022_et_00022','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00023','ET 2.1','Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília - DF').
clause_of('c160_2022_et_00023','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',23,'Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília - DF').
et_source_item('et_ocs_160_2022',23,'pagina_23').
et_source_location('et_ocs_160_2022',23,pages([23])).
et_specification('et_ocs_160_2022',23,'datacenter_server_technical_support','documented_item','Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília - DF').
et_provenance('c160_2022_et_00023','et_ocs_160_2022',paragraphs([23])).
et_provenance_page('c160_2022_et_00023','et_ocs_160_2022',pages([23])).
et_clause_scope('c160_2022_et_00023','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00024','ET 2.1','E. Recife DENOR – Departamento Regional Nordeste').
clause_of('c160_2022_et_00024','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',24,'E. Recife DENOR – Departamento Regional Nordeste').
et_source_item('et_ocs_160_2022',24,'pagina_23').
et_source_location('et_ocs_160_2022',24,pages([23])).
et_specification('et_ocs_160_2022',24,'datacenter_server_technical_support','documented_item','E. Recife DENOR – Departamento Regional Nordeste').
et_provenance('c160_2022_et_00024','et_ocs_160_2022',paragraphs([24])).
et_provenance_page('c160_2022_et_00024','et_ocs_160_2022',pages([23])).
et_clause_scope('c160_2022_et_00024','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00025','ET 2.1','Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife - PE').
clause_of('c160_2022_et_00025','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',25,'Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife - PE').
et_source_item('et_ocs_160_2022',25,'pagina_23').
et_source_location('et_ocs_160_2022',25,pages([23])).
et_specification('et_ocs_160_2022',25,'datacenter_server_technical_support','documented_item','Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife - PE').
et_provenance('c160_2022_et_00025','et_ocs_160_2022',paragraphs([25])).
et_provenance_page('c160_2022_et_00025','et_ocs_160_2022',pages([23])).
et_clause_scope('c160_2022_et_00025','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00026','ET 2.2','2.2. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas unidades funcionais dentro do mesmo município e/ou mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pelas CONTRATADAS').
clause_of('c160_2022_et_00026','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',26,'2.2. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas unidades funcionais dentro do mesmo município e/ou mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pelas CONTRATADAS').
et_source_item('et_ocs_160_2022',26,'2.2').
et_source_location('et_ocs_160_2022',26,pages([23])).
et_specification('et_ocs_160_2022',26,'datacenter_server_technical_support','documented_item','2.2. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas unidades funcionais dentro do mesmo município e/ou mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pelas CONTRATADAS').
et_provenance('c160_2022_et_00026','et_ocs_160_2022',paragraphs([26])).
et_provenance_page('c160_2022_et_00026','et_ocs_160_2022',pages([23])).
et_clause_scope('c160_2022_et_00026','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00027','ET 3','3. CONDIÇÕES GERAIS').
clause_of('c160_2022_et_00027','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',27,'3. CONDIÇÕES GERAIS').
et_source_item('et_ocs_160_2022',27,'3').
et_source_location('et_ocs_160_2022',27,pages([23])).
et_specification('et_ocs_160_2022',27,'datacenter_server_technical_support','documented_item','3. CONDIÇÕES GERAIS').
et_provenance('c160_2022_et_00027','et_ocs_160_2022',paragraphs([27])).
et_provenance_page('c160_2022_et_00027','et_ocs_160_2022',pages([23])).
et_clause_scope('c160_2022_et_00027','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00028','ET 3.1','3.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados, e virem acompanhados dos manuais de instalação em português do Brasil ou em inglês preferencialmente em mídia digital.').
clause_of('c160_2022_et_00028','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',28,'3.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados, e virem acompanhados dos manuais de instalação em português do Brasil ou em inglês preferencialmente em mídia digital.').
et_source_item('et_ocs_160_2022',28,'3.1').
et_source_location('et_ocs_160_2022',28,pages([23])).
et_specification('et_ocs_160_2022',28,'datacenter_server_technical_support','documented_item','3.1. Todos os equipamentos e/ou componentes substituídos poderão ser novos ou recondicionados, e virem acompanhados dos manuais de instalação em português do Brasil ou em inglês preferencialmente em mídia digital.').
et_provenance('c160_2022_et_00028','et_ocs_160_2022',paragraphs([28])).
et_provenance_page('c160_2022_et_00028','et_ocs_160_2022',pages([23])).
et_clause_scope('c160_2022_et_00028','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00029','ET 3.2','3.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso.').
clause_of('c160_2022_et_00029','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',29,'3.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso.').
et_source_item('et_ocs_160_2022',29,'3.2').
et_source_location('et_ocs_160_2022',29,pages([23])).
et_specification('et_ocs_160_2022',29,'datacenter_server_technical_support','documented_item','3.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e serviços solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos equipamentos ora em uso.').
et_provenance('c160_2022_et_00029','et_ocs_160_2022',paragraphs([29])).
et_provenance_page('c160_2022_et_00029','et_ocs_160_2022',pages([23])).
et_clause_scope('c160_2022_et_00029','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00030','ET 3.3','3.3. Na eventualidade da inexistência no mercado de peças iguais à dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá trocar por uma peça similar ou superior disponível no mercado, para que a substituição necessária não degrade o desempenho do equipamento ou suas funcionalidades. Por exemplo, não se limitando a esse, na eventualidade de não existir pente de memória igual ao dispositivo em uso, para o correto funcionamento do equipamento, a CONTRATADA deverá trocar todos os pentes de memória de um servidor para garantir o seu correto funcionamento, garantindo minimamente a quantidade e velocidade da memória original do equipamento.').
clause_of('c160_2022_et_00030','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',30,'3.3. Na eventualidade da inexistência no mercado de peças iguais à dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá trocar por uma peça similar ou superior disponível no mercado, para que a substituição necessária não degrade o desempenho do equipamento ou suas funcionalidades. Por exemplo, não se limitando a esse, na eventualidade de não existir pente de memória igual ao dispositivo em uso, para o correto funcionamento do equipamento, a CONTRATADA deverá trocar todos os pentes de memória de um servidor para garantir o seu correto funcionamento, garantindo minimamente a quantidade e velocidade da memória original do equipamento.').
et_source_item('et_ocs_160_2022',30,'3.3').
et_source_location('et_ocs_160_2022',30,pages([24])).
et_specification('et_ocs_160_2022',30,'datacenter_server_technical_support','documented_item','3.3. Na eventualidade da inexistência no mercado de peças iguais à dos equipamentos, a CONTRATADA, com a anuência do BNDES, deverá trocar por uma peça similar ou superior disponível no mercado, para que a substituição necessária não degrade o desempenho do equipamento ou suas funcionalidades. Por exemplo, não se limitando a esse, na eventualidade de não existir pente de memória igual ao dispositivo em uso, para o correto funcionamento do equipamento, a CONTRATADA deverá trocar todos os pentes de memória de um servidor para garantir o seu correto funcionamento, garantindo minimamente a quantidade e velocidade da memória original do equipamento.').
et_provenance('c160_2022_et_00030','et_ocs_160_2022',paragraphs([30])).
et_provenance_page('c160_2022_et_00030','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_et_00030','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00031','ET 3.3.1','3.3.1. Não serão permitidas peças diferentes como memória, processador, placa de rede, HBA, disco, fonte no mesmo equipamento.').
clause_of('c160_2022_et_00031','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',31,'3.3.1. Não serão permitidas peças diferentes como memória, processador, placa de rede, HBA, disco, fonte no mesmo equipamento.').
et_source_item('et_ocs_160_2022',31,'3.3.1').
et_source_location('et_ocs_160_2022',31,pages([24])).
et_specification('et_ocs_160_2022',31,'datacenter_server_technical_support','documented_item','3.3.1. Não serão permitidas peças diferentes como memória, processador, placa de rede, HBA, disco, fonte no mesmo equipamento.').
et_provenance('c160_2022_et_00031','et_ocs_160_2022',paragraphs([31])).
et_provenance_page('c160_2022_et_00031','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_et_00031','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00032','ET 3.4','3.4. A coleta de discos removidos dos equipamentos servidores para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES.').
clause_of('c160_2022_et_00032','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',32,'3.4. A coleta de discos removidos dos equipamentos servidores para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES.').
et_source_item('et_ocs_160_2022',32,'3.4').
et_source_location('et_ocs_160_2022',32,pages([24])).
et_specification('et_ocs_160_2022',32,'datacenter_server_technical_support','documented_item','3.4. A coleta de discos removidos dos equipamentos servidores para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES.').
et_provenance('c160_2022_et_00032','et_ocs_160_2022',paragraphs([32])).
et_provenance_page('c160_2022_et_00032','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_et_00032','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00033','ET 3.4.1','3.4.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
clause_of('c160_2022_et_00033','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',33,'3.4.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
et_source_item('et_ocs_160_2022',33,'3.4.1').
et_source_location('et_ocs_160_2022',33,pages([24])).
et_specification('et_ocs_160_2022',33,'datacenter_server_technical_support','documented_item','3.4.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
et_provenance('c160_2022_et_00033','et_ocs_160_2022',paragraphs([33])).
et_provenance_page('c160_2022_et_00033','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_et_00033','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00034','ET 4','4. VISTORIA').
clause_of('c160_2022_et_00034','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',34,'4. VISTORIA').
et_source_item('et_ocs_160_2022',34,'4').
et_source_location('et_ocs_160_2022',34,pages([24])).
et_specification('et_ocs_160_2022',34,'datacenter_server_technical_support','documented_item','4. VISTORIA').
et_provenance('c160_2022_et_00034','et_ocs_160_2022',paragraphs([34])).
et_provenance_page('c160_2022_et_00034','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_et_00034','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00035','ET 4.1','4.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
clause_of('c160_2022_et_00035','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',35,'4.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
et_source_item('et_ocs_160_2022',35,'4.1').
et_source_location('et_ocs_160_2022',35,pages([24])).
et_specification('et_ocs_160_2022',35,'datacenter_server_technical_support','documented_item','4.1. As empresas LICITANTES terão direito, a seu critério, de visitar as dependências do BNDES para fins de vistoria, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
et_provenance('c160_2022_et_00035','et_ocs_160_2022',paragraphs([35])).
et_provenance_page('c160_2022_et_00035','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_et_00035','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00036','ET 4.2','4.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
clause_of('c160_2022_et_00036','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',36,'4.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
et_source_item('et_ocs_160_2022',36,'4.2').
et_source_location('et_ocs_160_2022',36,pages([24])).
et_specification('et_ocs_160_2022',36,'datacenter_server_technical_support','documented_item','4.2. A LICITANTE que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
et_provenance('c160_2022_et_00036','et_ocs_160_2022',paragraphs([36])).
et_provenance_page('c160_2022_et_00036','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_et_00036','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00037','ET 4.3','4.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme previsto no Edital do Pregão, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES').
clause_of('c160_2022_et_00037','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',37,'4.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme previsto no Edital do Pregão, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES').
et_source_item('et_ocs_160_2022',37,'4.3').
et_source_location('et_ocs_160_2022',37,pages([24])).
et_specification('et_ocs_160_2022',37,'datacenter_server_technical_support','documented_item','4.3. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme previsto no Edital do Pregão, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES').
et_provenance('c160_2022_et_00037','et_ocs_160_2022',paragraphs([37])).
et_provenance_page('c160_2022_et_00037','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_et_00037','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00038','ET 4.4','4.4. Todas as vistorias deverão ocorrer em até 2 (dois) dias úteis antes da data da sessão pública.').
clause_of('c160_2022_et_00038','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',38,'4.4. Todas as vistorias deverão ocorrer em até 2 (dois) dias úteis antes da data da sessão pública.').
et_source_item('et_ocs_160_2022',38,'4.4').
et_source_location('et_ocs_160_2022',38,pages([24])).
et_specification('et_ocs_160_2022',38,'datacenter_server_technical_support','documented_item','4.4. Todas as vistorias deverão ocorrer em até 2 (dois) dias úteis antes da data da sessão pública.').
et_provenance('c160_2022_et_00038','et_ocs_160_2022',paragraphs([38])).
et_provenance_page('c160_2022_et_00038','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_et_00038','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00039','ET 4.5','4.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um empregado do BNDES').
clause_of('c160_2022_et_00039','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',39,'4.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um empregado do BNDES').
et_source_item('et_ocs_160_2022',39,'4.5').
et_source_location('et_ocs_160_2022',39,pages([24])).
et_specification('et_ocs_160_2022',39,'datacenter_server_technical_support','documented_item','4.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um empregado do BNDES').
et_provenance('c160_2022_et_00039','et_ocs_160_2022',paragraphs([39])).
et_provenance_page('c160_2022_et_00039','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_et_00039','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00040','ET 4.6','4.6. A vistoria deverá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como:').
clause_of('c160_2022_et_00040','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',40,'4.6. A vistoria deverá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como:').
et_source_item('et_ocs_160_2022',40,'4.6').
et_source_location('et_ocs_160_2022',40,pages([24])).
et_specification('et_ocs_160_2022',40,'datacenter_server_technical_support','documented_item','4.6. A vistoria deverá ser utilizada pelas LICITANTES para aferir as condições gerais dos serviços a serem executados, tais como:').
et_provenance('c160_2022_et_00040','et_ocs_160_2022',paragraphs([40])).
et_provenance_page('c160_2022_et_00040','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_et_00040','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00041','ET 4.6.1','4.6.1. As condições gerais dos equipamentos.').
clause_of('c160_2022_et_00041','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',41,'4.6.1. As condições gerais dos equipamentos.').
et_source_item('et_ocs_160_2022',41,'4.6.1').
et_source_location('et_ocs_160_2022',41,pages([24])).
et_specification('et_ocs_160_2022',41,'datacenter_server_technical_support','documented_item','4.6.1. As condições gerais dos equipamentos.').
et_provenance('c160_2022_et_00041','et_ocs_160_2022',paragraphs([41])).
et_provenance_page('c160_2022_et_00041','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_et_00041','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00042','ET 4.6.2','4.6.2. Informações da iBMC e iDRAC dos equipamentos.').
clause_of('c160_2022_et_00042','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',42,'4.6.2. Informações da iBMC e iDRAC dos equipamentos.').
et_source_item('et_ocs_160_2022',42,'4.6.2').
et_source_location('et_ocs_160_2022',42,pages([24])).
et_specification('et_ocs_160_2022',42,'datacenter_server_technical_support','documented_item','4.6.2. Informações da iBMC e iDRAC dos equipamentos.').
et_provenance('c160_2022_et_00042','et_ocs_160_2022',paragraphs([42])).
et_provenance_page('c160_2022_et_00042','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_et_00042','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00043','ET 4.6.3','4.6.3. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos').
clause_of('c160_2022_et_00043','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',43,'4.6.3. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos').
et_source_item('et_ocs_160_2022',43,'4.6.3').
et_source_location('et_ocs_160_2022',43,pages([24])).
et_specification('et_ocs_160_2022',43,'datacenter_server_technical_support','documented_item','4.6.3. Durante a vistoria, nas dependências do CPD, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de líquidos ou de quaisquer outros elementos').
et_provenance('c160_2022_et_00043','et_ocs_160_2022',paragraphs([43])).
et_provenance_page('c160_2022_et_00043','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_et_00043','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00044','ET 4.6.3','estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES').
clause_of('c160_2022_et_00044','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',44,'estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES').
et_source_item('et_ocs_160_2022',44,'pagina_25').
et_source_location('et_ocs_160_2022',44,pages([25])).
et_specification('et_ocs_160_2022',44,'datacenter_server_technical_support','documented_item','estranhos às atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES').
et_provenance('c160_2022_et_00044','et_ocs_160_2022',paragraphs([44])).
et_provenance_page('c160_2022_et_00044','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00044','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00045','ET 4.7','4.7. Na vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes;').
clause_of('c160_2022_et_00045','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',45,'4.7. Na vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes;').
et_source_item('et_ocs_160_2022',45,'4.7').
et_source_location('et_ocs_160_2022',45,pages([25])).
et_specification('et_ocs_160_2022',45,'datacenter_server_technical_support','documented_item','4.7. Na vistoria as empresas interessadas podem verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias, não se admitindo, posteriormente, qualquer alegação de desconhecimento destes;').
et_provenance('c160_2022_et_00045','et_ocs_160_2022',paragraphs([45])).
et_provenance_page('c160_2022_et_00045','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00045','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00046','ET 4.8','4.8. Por se tratarem de equipamentos que estão em produção não poderão ser aferidas informações de BIOS ou do processo de boot, apenas informações constantes na iDRAC, na iBMC ou log dos equipamentos.').
clause_of('c160_2022_et_00046','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',46,'4.8. Por se tratarem de equipamentos que estão em produção não poderão ser aferidas informações de BIOS ou do processo de boot, apenas informações constantes na iDRAC, na iBMC ou log dos equipamentos.').
et_source_item('et_ocs_160_2022',46,'4.8').
et_source_location('et_ocs_160_2022',46,pages([25])).
et_specification('et_ocs_160_2022',46,'datacenter_server_technical_support','documented_item','4.8. Por se tratarem de equipamentos que estão em produção não poderão ser aferidas informações de BIOS ou do processo de boot, apenas informações constantes na iDRAC, na iBMC ou log dos equipamentos.').
et_provenance('c160_2022_et_00046','et_ocs_160_2022',paragraphs([46])).
et_provenance_page('c160_2022_et_00046','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00046','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00047','ET 4.9','4.9. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado.').
clause_of('c160_2022_et_00047','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',47,'4.9. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado.').
et_source_item('et_ocs_160_2022',47,'4.9').
et_source_location('et_ocs_160_2022',47,pages([25])).
et_specification('et_ocs_160_2022',47,'datacenter_server_technical_support','documented_item','4.9. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento dos mesmos, decorrente de erros ou imperícias no levantamento executado.').
et_provenance('c160_2022_et_00047','et_ocs_160_2022',paragraphs([47])).
et_provenance_page('c160_2022_et_00047','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00047','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00048','ET 4.10','4.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
clause_of('c160_2022_et_00048','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',48,'4.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
et_source_item('et_ocs_160_2022',48,'4.10').
et_source_location('et_ocs_160_2022',48,pages([25])).
et_specification('et_ocs_160_2022',48,'datacenter_server_technical_support','documented_item','4.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
et_provenance('c160_2022_et_00048','et_ocs_160_2022',paragraphs([48])).
et_provenance_page('c160_2022_et_00048','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00048','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00049','ET 5','5. REQUISITOS DA PROPOSTA').
clause_of('c160_2022_et_00049','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',49,'5. REQUISITOS DA PROPOSTA').
et_source_item('et_ocs_160_2022',49,'5').
et_source_location('et_ocs_160_2022',49,pages([25])).
et_specification('et_ocs_160_2022',49,'datacenter_server_technical_support','documented_item','5. REQUISITOS DA PROPOSTA').
et_provenance('c160_2022_et_00049','et_ocs_160_2022',paragraphs([49])).
et_provenance_page('c160_2022_et_00049','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00049','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00050','ET 5.1','5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) item(ns) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
clause_of('c160_2022_et_00050','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',50,'5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) item(ns) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_160_2022',50,'5.1').
et_source_location('et_ocs_160_2022',50,pages([25])).
et_specification('et_ocs_160_2022',50,'datacenter_server_technical_support','documented_item','5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) item(ns) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_provenance('c160_2022_et_00050','et_ocs_160_2022',paragraphs([50])).
et_provenance_page('c160_2022_et_00050','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00050','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00051','ET 5.2','5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
clause_of('c160_2022_et_00051','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',51,'5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_source_item('et_ocs_160_2022',51,'5.2').
et_source_location('et_ocs_160_2022',51,pages([25])).
et_specification('et_ocs_160_2022',51,'datacenter_server_technical_support','documented_item','5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_provenance('c160_2022_et_00051','et_ocs_160_2022',paragraphs([51])).
et_provenance_page('c160_2022_et_00051','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00051','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00052','ET 5.2.1','5.2.1. Descrição clara do ITEM do OBJETO a que se refere.').
clause_of('c160_2022_et_00052','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',52,'5.2.1. Descrição clara do ITEM do OBJETO a que se refere.').
et_source_item('et_ocs_160_2022',52,'5.2.1').
et_source_location('et_ocs_160_2022',52,pages([25])).
et_specification('et_ocs_160_2022',52,'datacenter_server_technical_support','documented_item','5.2.1. Descrição clara do ITEM do OBJETO a que se refere.').
et_provenance('c160_2022_et_00052','et_ocs_160_2022',paragraphs([52])).
et_provenance_page('c160_2022_et_00052','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00052','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00053','ET 5.2.2','5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
clause_of('c160_2022_et_00053','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',53,'5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_source_item('et_ocs_160_2022',53,'5.2.2').
et_source_location('et_ocs_160_2022',53,pages([25])).
et_specification('et_ocs_160_2022',53,'datacenter_server_technical_support','documented_item','5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_provenance('c160_2022_et_00053','et_ocs_160_2022',paragraphs([53])).
et_provenance_page('c160_2022_et_00053','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00053','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00054','ET 5.2.3','5.2.3. Identificação do responsável, com seu CPF e e-mail.').
clause_of('c160_2022_et_00054','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',54,'5.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_source_item('et_ocs_160_2022',54,'5.2.3').
et_source_location('et_ocs_160_2022',54,pages([25])).
et_specification('et_ocs_160_2022',54,'datacenter_server_technical_support','documented_item','5.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_provenance('c160_2022_et_00054','et_ocs_160_2022',paragraphs([54])).
et_provenance_page('c160_2022_et_00054','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00054','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00055','ET 5.2.4','5.2.4. Data e assinatura do responsável.').
clause_of('c160_2022_et_00055','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',55,'5.2.4. Data e assinatura do responsável.').
et_source_item('et_ocs_160_2022',55,'5.2.4').
et_source_location('et_ocs_160_2022',55,pages([25])).
et_specification('et_ocs_160_2022',55,'datacenter_server_technical_support','documented_item','5.2.4. Data e assinatura do responsável.').
et_provenance('c160_2022_et_00055','et_ocs_160_2022',paragraphs([55])).
et_provenance_page('c160_2022_et_00055','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00055','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00056','ET 5.2.5','5.2.5. Prazo de validade da proposta.').
clause_of('c160_2022_et_00056','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',56,'5.2.5. Prazo de validade da proposta.').
et_source_item('et_ocs_160_2022',56,'5.2.5').
et_source_location('et_ocs_160_2022',56,pages([25])).
et_specification('et_ocs_160_2022',56,'datacenter_server_technical_support','documented_item','5.2.5. Prazo de validade da proposta.').
et_provenance('c160_2022_et_00056','et_ocs_160_2022',paragraphs([56])).
et_provenance_page('c160_2022_et_00056','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00056','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00057','ET 5.2.6','5.2.6. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital.').
clause_of('c160_2022_et_00057','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',57,'5.2.6. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital.').
et_source_item('et_ocs_160_2022',57,'5.2.6').
et_source_location('et_ocs_160_2022',57,pages([25])).
et_specification('et_ocs_160_2022',57,'datacenter_server_technical_support','documented_item','5.2.6. Planilhas com as cotações, conforme modelo em formato Excel disponibilizado junto ao edital.').
et_provenance('c160_2022_et_00057','et_ocs_160_2022',paragraphs([57])).
et_provenance_page('c160_2022_et_00057','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00057','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00058','ET 5.3','5.3. Deverá ser apresentada uma Proposta de Preços para cada ITEM de interesse da LICITANTE.').
clause_of('c160_2022_et_00058','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',58,'5.3. Deverá ser apresentada uma Proposta de Preços para cada ITEM de interesse da LICITANTE.').
et_source_item('et_ocs_160_2022',58,'5.3').
et_source_location('et_ocs_160_2022',58,pages([25])).
et_specification('et_ocs_160_2022',58,'datacenter_server_technical_support','documented_item','5.3. Deverá ser apresentada uma Proposta de Preços para cada ITEM de interesse da LICITANTE.').
et_provenance('c160_2022_et_00058','et_ocs_160_2022',paragraphs([58])).
et_provenance_page('c160_2022_et_00058','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00058','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00059','ET 5.4','5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
clause_of('c160_2022_et_00059','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',59,'5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_source_item('et_ocs_160_2022',59,'5.4').
et_source_location('et_ocs_160_2022',59,pages([25])).
et_specification('et_ocs_160_2022',59,'datacenter_server_technical_support','documented_item','5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_provenance('c160_2022_et_00059','et_ocs_160_2022',paragraphs([59])).
et_provenance_page('c160_2022_et_00059','et_ocs_160_2022',pages([25])).
et_clause_scope('c160_2022_et_00059','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00060','ET 5.5','5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
clause_of('c160_2022_et_00060','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',60,'5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_source_item('et_ocs_160_2022',60,'5.5').
et_source_location('et_ocs_160_2022',60,pages([26])).
et_specification('et_ocs_160_2022',60,'datacenter_server_technical_support','documented_item','5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_provenance('c160_2022_et_00060','et_ocs_160_2022',paragraphs([60])).
et_provenance_page('c160_2022_et_00060','et_ocs_160_2022',pages([26])).
et_clause_scope('c160_2022_et_00060','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00061','ET 5.6','5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c160_2022_et_00061','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',61,'5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_160_2022',61,'5.6').
et_source_location('et_ocs_160_2022',61,pages([26])).
et_specification('et_ocs_160_2022',61,'datacenter_server_technical_support','documented_item','5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_provenance('c160_2022_et_00061','et_ocs_160_2022',paragraphs([61])).
et_provenance_page('c160_2022_et_00061','et_ocs_160_2022',pages([26])).
et_clause_scope('c160_2022_et_00061','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00062','ET 5.7','5.7. A Proposta de Preço para cada ITEM deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c160_2022_et_00062','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',62,'5.7. A Proposta de Preço para cada ITEM deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_160_2022',62,'5.7').
et_source_location('et_ocs_160_2022',62,pages([26])).
et_specification('et_ocs_160_2022',62,'datacenter_server_technical_support','documented_item','5.7. A Proposta de Preço para cada ITEM deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_provenance('c160_2022_et_00062','et_ocs_160_2022',paragraphs([62])).
et_provenance_page('c160_2022_et_00062','et_ocs_160_2022',pages([26])).
et_clause_scope('c160_2022_et_00062','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00063','ET 5.8','5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
clause_of('c160_2022_et_00063','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',63,'5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_source_item('et_ocs_160_2022',63,'5.8').
et_source_location('et_ocs_160_2022',63,pages([26])).
et_specification('et_ocs_160_2022',63,'datacenter_server_technical_support','documented_item','5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_provenance('c160_2022_et_00063','et_ocs_160_2022',paragraphs([63])).
et_provenance_page('c160_2022_et_00063','et_ocs_160_2022',pages([26])).
et_clause_scope('c160_2022_et_00063','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00064','ET 5.9','5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos Serviços de Suporte Técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
clause_of('c160_2022_et_00064','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',64,'5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos Serviços de Suporte Técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_source_item('et_ocs_160_2022',64,'5.9').
et_source_location('et_ocs_160_2022',64,pages([26])).
et_specification('et_ocs_160_2022',64,'datacenter_server_technical_support','documented_item','5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos Serviços de Suporte Técnico, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_provenance('c160_2022_et_00064','et_ocs_160_2022',paragraphs([64])).
et_provenance_page('c160_2022_et_00064','et_ocs_160_2022',pages([26])).
et_clause_scope('c160_2022_et_00064','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00065','ET 5.10','5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
clause_of('c160_2022_et_00065','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',65,'5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
et_source_item('et_ocs_160_2022',65,'5.10').
et_source_location('et_ocs_160_2022',65,pages([26])).
et_specification('et_ocs_160_2022',65,'datacenter_server_technical_support','documented_item','5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
et_provenance('c160_2022_et_00065','et_ocs_160_2022',paragraphs([65])).
et_provenance_page('c160_2022_et_00065','et_ocs_160_2022',pages([26])).
et_clause_scope('c160_2022_et_00065','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00066','ET 5.11','5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
clause_of('c160_2022_et_00066','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',66,'5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
et_source_item('et_ocs_160_2022',66,'5.11').
et_source_location('et_ocs_160_2022',66,pages([26])).
et_specification('et_ocs_160_2022',66,'datacenter_server_technical_support','documented_item','5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
et_provenance('c160_2022_et_00066','et_ocs_160_2022',paragraphs([66])).
et_provenance_page('c160_2022_et_00066','et_ocs_160_2022',pages([26])).
et_clause_scope('c160_2022_et_00066','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00067','ET 5.11.1','5.11.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
clause_of('c160_2022_et_00067','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',67,'5.11.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
et_source_item('et_ocs_160_2022',67,'5.11.1').
et_source_location('et_ocs_160_2022',67,pages([26])).
et_specification('et_ocs_160_2022',67,'datacenter_server_technical_support','documented_item','5.11.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
et_provenance('c160_2022_et_00067','et_ocs_160_2022',paragraphs([67])).
et_provenance_page('c160_2022_et_00067','et_ocs_160_2022',pages([26])).
et_clause_scope('c160_2022_et_00067','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00068','ET 5.11.2','5.11.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas.').
clause_of('c160_2022_et_00068','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',68,'5.11.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas.').
et_source_item('et_ocs_160_2022',68,'5.11.2').
et_source_location('et_ocs_160_2022',68,pages([26])).
et_specification('et_ocs_160_2022',68,'datacenter_server_technical_support','documented_item','5.11.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas.').
et_provenance('c160_2022_et_00068','et_ocs_160_2022',paragraphs([68])).
et_provenance_page('c160_2022_et_00068','et_ocs_160_2022',pages([26])).
et_clause_scope('c160_2022_et_00068','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00069','ET 5.12','5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
clause_of('c160_2022_et_00069','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',69,'5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_source_item('et_ocs_160_2022',69,'5.12').
et_source_location('et_ocs_160_2022',69,pages([26])).
et_specification('et_ocs_160_2022',69,'datacenter_server_technical_support','documented_item','5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_provenance('c160_2022_et_00069','et_ocs_160_2022',paragraphs([69])).
et_provenance_page('c160_2022_et_00069','et_ocs_160_2022',pages([26])).
et_clause_scope('c160_2022_et_00069','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00070','ET 6','6. REQUISITOS PARA HABILITAÇÃO').
clause_of('c160_2022_et_00070','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',70,'6. REQUISITOS PARA HABILITAÇÃO').
et_source_item('et_ocs_160_2022',70,'6').
et_source_location('et_ocs_160_2022',70,pages([26])).
et_specification('et_ocs_160_2022',70,'datacenter_server_technical_support','documented_item','6. REQUISITOS PARA HABILITAÇÃO').
et_provenance('c160_2022_et_00070','et_ocs_160_2022',paragraphs([70])).
et_provenance_page('c160_2022_et_00070','et_ocs_160_2022',pages([26])).
et_clause_scope('c160_2022_et_00070','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00071','ET 6.1','6.1. Para cada um dos ITENS deve ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa, sem ressalvas quanto à qualidade, objeto da mesma natureza ou similar ao respectivo item da presente licitação.').
clause_of('c160_2022_et_00071','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',71,'6.1. Para cada um dos ITENS deve ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa, sem ressalvas quanto à qualidade, objeto da mesma natureza ou similar ao respectivo item da presente licitação.').
et_source_item('et_ocs_160_2022',71,'6.1').
et_source_location('et_ocs_160_2022',71,pages([26])).
et_specification('et_ocs_160_2022',71,'datacenter_server_technical_support','documented_item','6.1. Para cada um dos ITENS deve ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa, sem ressalvas quanto à qualidade, objeto da mesma natureza ou similar ao respectivo item da presente licitação.').
et_provenance('c160_2022_et_00071','et_ocs_160_2022',paragraphs([71])).
et_provenance_page('c160_2022_et_00071','et_ocs_160_2022',pages([26])).
et_clause_scope('c160_2022_et_00071','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00072','ET 6.1.1','6.1.1. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação a prestação de Serviço de Suporte Técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 40% (quarenta por cento) do quantitativo TOTAL de servidores físicos do respectivo item que deseja comprovar.').
clause_of('c160_2022_et_00072','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',72,'6.1.1. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação a prestação de Serviço de Suporte Técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 40% (quarenta por cento) do quantitativo TOTAL de servidores físicos do respectivo item que deseja comprovar.').
et_source_item('et_ocs_160_2022',72,'6.1.1').
et_source_location('et_ocs_160_2022',72,pages([26])).
et_specification('et_ocs_160_2022',72,'datacenter_server_technical_support','documented_item','6.1.1. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação a prestação de Serviço de Suporte Técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 40% (quarenta por cento) do quantitativo TOTAL de servidores físicos do respectivo item que deseja comprovar.').
et_provenance('c160_2022_et_00072','et_ocs_160_2022',paragraphs([72])).
et_provenance_page('c160_2022_et_00072','et_ocs_160_2022',pages([26])).
et_clause_scope('c160_2022_et_00072','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00073','ET 6.2','6.2. Será aceito o somatório de atestados para a comprovação da capacidade técnica desde que para serviços prestados em período concomitante de tempo.').
clause_of('c160_2022_et_00073','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',73,'6.2. Será aceito o somatório de atestados para a comprovação da capacidade técnica desde que para serviços prestados em período concomitante de tempo.').
et_source_item('et_ocs_160_2022',73,'6.2').
et_source_location('et_ocs_160_2022',73,pages([26])).
et_specification('et_ocs_160_2022',73,'datacenter_server_technical_support','documented_item','6.2. Será aceito o somatório de atestados para a comprovação da capacidade técnica desde que para serviços prestados em período concomitante de tempo.').
et_provenance('c160_2022_et_00073','et_ocs_160_2022',paragraphs([73])).
et_provenance_page('c160_2022_et_00073','et_ocs_160_2022',pages([26])).
et_clause_scope('c160_2022_et_00073','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00074','ET 6.3','6.3. O atestado deverá conter as seguintes informações mínimas:').
clause_of('c160_2022_et_00074','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',74,'6.3. O atestado deverá conter as seguintes informações mínimas:').
et_source_item('et_ocs_160_2022',74,'6.3').
et_source_location('et_ocs_160_2022',74,pages([27])).
et_specification('et_ocs_160_2022',74,'datacenter_server_technical_support','documented_item','6.3. O atestado deverá conter as seguintes informações mínimas:').
et_provenance('c160_2022_et_00074','et_ocs_160_2022',paragraphs([74])).
et_provenance_page('c160_2022_et_00074','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00074','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00075','ET 6.3.1','6.3.1. CNPJ, nome comercial, endereço e telefone da(s) sociedade(s) atestante(s);').
clause_of('c160_2022_et_00075','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',75,'6.3.1. CNPJ, nome comercial, endereço e telefone da(s) sociedade(s) atestante(s);').
et_source_item('et_ocs_160_2022',75,'6.3.1').
et_source_location('et_ocs_160_2022',75,pages([27])).
et_specification('et_ocs_160_2022',75,'datacenter_server_technical_support','documented_item','6.3.1. CNPJ, nome comercial, endereço e telefone da(s) sociedade(s) atestante(s);').
et_provenance('c160_2022_et_00075','et_ocs_160_2022',paragraphs([75])).
et_provenance_page('c160_2022_et_00075','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00075','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00076','ET 6.3.2','6.3.2. Nome, cargo/função, endereço, telefone e e-mail do(s) representante(s) da(s) sociedade(s) atestante(s) que vier(em) a assinar o(s) atestado(s), a fim de que o BNDES possa com ele(s) manter contato;').
clause_of('c160_2022_et_00076','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',76,'6.3.2. Nome, cargo/função, endereço, telefone e e-mail do(s) representante(s) da(s) sociedade(s) atestante(s) que vier(em) a assinar o(s) atestado(s), a fim de que o BNDES possa com ele(s) manter contato;').
et_source_item('et_ocs_160_2022',76,'6.3.2').
et_source_location('et_ocs_160_2022',76,pages([27])).
et_specification('et_ocs_160_2022',76,'datacenter_server_technical_support','documented_item','6.3.2. Nome, cargo/função, endereço, telefone e e-mail do(s) representante(s) da(s) sociedade(s) atestante(s) que vier(em) a assinar o(s) atestado(s), a fim de que o BNDES possa com ele(s) manter contato;').
et_provenance('c160_2022_et_00076','et_ocs_160_2022',paragraphs([76])).
et_provenance_page('c160_2022_et_00076','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00076','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00077','ET 6.3.3','6.3.3. O período de execução do serviço;').
clause_of('c160_2022_et_00077','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',77,'6.3.3. O período de execução do serviço;').
et_source_item('et_ocs_160_2022',77,'6.3.3').
et_source_location('et_ocs_160_2022',77,pages([27])).
et_specification('et_ocs_160_2022',77,'datacenter_server_technical_support','documented_item','6.3.3. O período de execução do serviço;').
et_provenance('c160_2022_et_00077','et_ocs_160_2022',paragraphs([77])).
et_provenance_page('c160_2022_et_00077','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00077','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00078','ET 6.3.4','6.3.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
clause_of('c160_2022_et_00078','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',78,'6.3.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
et_source_item('et_ocs_160_2022',78,'6.3.4').
et_source_location('et_ocs_160_2022',78,pages([27])).
et_specification('et_ocs_160_2022',78,'datacenter_server_technical_support','documented_item','6.3.4. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
et_provenance('c160_2022_et_00078','et_ocs_160_2022',paragraphs([78])).
et_provenance_page('c160_2022_et_00078','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00078','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00079','ET 6.3.5','6.3.5. Data da emissão do(s) atestado(s); e').
clause_of('c160_2022_et_00079','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',79,'6.3.5. Data da emissão do(s) atestado(s); e').
et_source_item('et_ocs_160_2022',79,'6.3.5').
et_source_location('et_ocs_160_2022',79,pages([27])).
et_specification('et_ocs_160_2022',79,'datacenter_server_technical_support','documented_item','6.3.5. Data da emissão do(s) atestado(s); e').
et_provenance('c160_2022_et_00079','et_ocs_160_2022',paragraphs([79])).
et_provenance_page('c160_2022_et_00079','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00079','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00080','ET 6.3.6','6.3.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s).').
clause_of('c160_2022_et_00080','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',80,'6.3.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s).').
et_source_item('et_ocs_160_2022',80,'6.3.6').
et_source_location('et_ocs_160_2022',80,pages([27])).
et_specification('et_ocs_160_2022',80,'datacenter_server_technical_support','documented_item','6.3.6. Assinatura do(s) representante(s) da(s) sociedade(s) atestante(s).').
et_provenance('c160_2022_et_00080','et_ocs_160_2022',paragraphs([80])).
et_provenance_page('c160_2022_et_00080','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00080','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00081','ET 6.4','6.4. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
clause_of('c160_2022_et_00081','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',81,'6.4. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
et_source_item('et_ocs_160_2022',81,'6.4').
et_source_location('et_ocs_160_2022',81,pages([27])).
et_specification('et_ocs_160_2022',81,'datacenter_server_technical_support','documented_item','6.4. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
et_provenance('c160_2022_et_00081','et_ocs_160_2022',paragraphs([81])).
et_provenance_page('c160_2022_et_00081','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00081','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00082','ET 7','7. ESPECIFICAÇÕES TÉCNICAS DO ITEM I – Servidores HUAWEI').
clause_of('c160_2022_et_00082','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',82,'7. ESPECIFICAÇÕES TÉCNICAS DO ITEM I – Servidores HUAWEI').
et_source_item('et_ocs_160_2022',82,'7').
et_source_location('et_ocs_160_2022',82,pages([27])).
et_specification('et_ocs_160_2022',82,'datacenter_server_technical_support','documented_item','7. ESPECIFICAÇÕES TÉCNICAS DO ITEM I – Servidores HUAWEI').
et_provenance('c160_2022_et_00082','et_ocs_160_2022',paragraphs([82])).
et_provenance_page('c160_2022_et_00082','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00082','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00083','ET 7.1','7.1. Todos os servidores de um modelo possuem a mesma configuração. MODELO: HUAWEI RH2288H V3').
clause_of('c160_2022_et_00083','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',83,'7.1. Todos os servidores de um modelo possuem a mesma configuração. MODELO: HUAWEI RH2288H V3').
et_source_item('et_ocs_160_2022',83,'7.1').
et_source_location('et_ocs_160_2022',83,pages([27])).
et_specification('et_ocs_160_2022',83,'datacenter_server_technical_support','documented_item','7.1. Todos os servidores de um modelo possuem a mesma configuração. MODELO: HUAWEI RH2288H V3').
et_provenance('c160_2022_et_00083','et_ocs_160_2022',paragraphs([83])).
et_provenance_page('c160_2022_et_00083','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00083','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00084','ET 7.2','7.2. As informações descritas abaixo foram obtidas a partir da iBMC:').
clause_of('c160_2022_et_00084','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',84,'7.2. As informações descritas abaixo foram obtidas a partir da iBMC:').
et_source_item('et_ocs_160_2022',84,'7.2').
et_source_location('et_ocs_160_2022',84,pages([27])).
et_specification('et_ocs_160_2022',84,'datacenter_server_technical_support','documented_item','7.2. As informações descritas abaixo foram obtidas a partir da iBMC:').
et_provenance('c160_2022_et_00084','et_ocs_160_2022',paragraphs([84])).
et_provenance_page('c160_2022_et_00084','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00084','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00085','ET 7.2.1','7.2.1. Modelo Huawei RH2288H V3, com 2 processadores Intel(R) Xeon(R) CPU E5-2680 v3 @ 2.50GHz, 48 Logical Processors , 6 interfaces de rede e 768 GB de memória.').
clause_of('c160_2022_et_00085','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',85,'7.2.1. Modelo Huawei RH2288H V3, com 2 processadores Intel(R) Xeon(R) CPU E5-2680 v3 @ 2.50GHz, 48 Logical Processors , 6 interfaces de rede e 768 GB de memória.').
et_source_item('et_ocs_160_2022',85,'7.2.1').
et_source_location('et_ocs_160_2022',85,pages([27])).
et_specification('et_ocs_160_2022',85,'datacenter_server_technical_support','documented_item','7.2.1. Modelo Huawei RH2288H V3, com 2 processadores Intel(R) Xeon(R) CPU E5-2680 v3 @ 2.50GHz, 48 Logical Processors , 6 interfaces de rede e 768 GB de memória.').
et_provenance('c160_2022_et_00085','et_ocs_160_2022',paragraphs([85])).
et_provenance_page('c160_2022_et_00085','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00085','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00086','ET 7.2.2','7.2.2. Placa mãe do fabricante Huawei e modelo BC11HGSA.').
clause_of('c160_2022_et_00086','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',86,'7.2.2. Placa mãe do fabricante Huawei e modelo BC11HGSA.').
et_source_item('et_ocs_160_2022',86,'7.2.2').
et_source_location('et_ocs_160_2022',86,pages([27])).
et_specification('et_ocs_160_2022',86,'datacenter_server_technical_support','documented_item','7.2.2. Placa mãe do fabricante Huawei e modelo BC11HGSA.').
et_provenance('c160_2022_et_00086','et_ocs_160_2022',paragraphs([86])).
et_provenance_page('c160_2022_et_00086','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00086','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00087','ET 7.2.3','7.2.3. Processadores Intel(R) Xeon(R) CPU E5-2680 v3 @ 2.50GHz, com Clock Speed de 2500 MHz, 12 cores e 24 threads. Os caches L1/L2/L3 são respectivamente de 32/256/30720 KB.').
clause_of('c160_2022_et_00087','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',87,'7.2.3. Processadores Intel(R) Xeon(R) CPU E5-2680 v3 @ 2.50GHz, com Clock Speed de 2500 MHz, 12 cores e 24 threads. Os caches L1/L2/L3 são respectivamente de 32/256/30720 KB.').
et_source_item('et_ocs_160_2022',87,'7.2.3').
et_source_location('et_ocs_160_2022',87,pages([27])).
et_specification('et_ocs_160_2022',87,'datacenter_server_technical_support','documented_item','7.2.3. Processadores Intel(R) Xeon(R) CPU E5-2680 v3 @ 2.50GHz, com Clock Speed de 2500 MHz, 12 cores e 24 threads. Os caches L1/L2/L3 são respectivamente de 32/256/30720 KB.').
et_provenance('c160_2022_et_00087','et_ocs_160_2022',paragraphs([87])).
et_provenance_page('c160_2022_et_00087','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00087','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00088','ET 7.2.4','7.2.4. Os servidores possuem 768 GB de memória RAM DDR4 com tecnologia de correção de erros ECC (Error Correction Code).').
clause_of('c160_2022_et_00088','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',88,'7.2.4. Os servidores possuem 768 GB de memória RAM DDR4 com tecnologia de correção de erros ECC (Error Correction Code).').
et_source_item('et_ocs_160_2022',88,'7.2.4').
et_source_location('et_ocs_160_2022',88,pages([27])).
et_specification('et_ocs_160_2022',88,'datacenter_server_technical_support','documented_item','7.2.4. Os servidores possuem 768 GB de memória RAM DDR4 com tecnologia de correção de erros ECC (Error Correction Code).').
et_provenance('c160_2022_et_00088','et_ocs_160_2022',paragraphs([88])).
et_provenance_page('c160_2022_et_00088','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00088','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00089','ET 7.2.5','7.2.5. Os pentes de memória são todos do mesmo tipo e modelo, compatíveis com as taxas máximas possíveis de transferência dos processadores e do barramento ofertados na solução.').
clause_of('c160_2022_et_00089','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',89,'7.2.5. Os pentes de memória são todos do mesmo tipo e modelo, compatíveis com as taxas máximas possíveis de transferência dos processadores e do barramento ofertados na solução.').
et_source_item('et_ocs_160_2022',89,'7.2.5').
et_source_location('et_ocs_160_2022',89,pages([27])).
et_specification('et_ocs_160_2022',89,'datacenter_server_technical_support','documented_item','7.2.5. Os pentes de memória são todos do mesmo tipo e modelo, compatíveis com as taxas máximas possíveis de transferência dos processadores e do barramento ofertados na solução.').
et_provenance('c160_2022_et_00089','et_ocs_160_2022',paragraphs([89])).
et_provenance_page('c160_2022_et_00089','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00089','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00090','ET 7.2.6','7.2.6. As memórias são pentes com capacidade de 32768 MB com Clock Speed de 2400MHz, tipo DDR4 do fabricante Hynix.').
clause_of('c160_2022_et_00090','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',90,'7.2.6. As memórias são pentes com capacidade de 32768 MB com Clock Speed de 2400MHz, tipo DDR4 do fabricante Hynix.').
et_source_item('et_ocs_160_2022',90,'7.2.6').
et_source_location('et_ocs_160_2022',90,pages([27])).
et_specification('et_ocs_160_2022',90,'datacenter_server_technical_support','documented_item','7.2.6. As memórias são pentes com capacidade de 32768 MB com Clock Speed de 2400MHz, tipo DDR4 do fabricante Hynix.').
et_provenance('c160_2022_et_00090','et_ocs_160_2022',paragraphs([90])).
et_provenance_page('c160_2022_et_00090','et_ocs_160_2022',pages([27])).
et_clause_scope('c160_2022_et_00090','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00091','ET 7.2.7','7.2.7. Controladora do tipo LSI SAS3108 que suporta os RAID Levels RAID(0/1/5/6/10/50/60), Mode RAID, com memória de 1024 MB, interface SAS 12G e Strip Size Range de 64 KB até1 MB.').
clause_of('c160_2022_et_00091','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',91,'7.2.7. Controladora do tipo LSI SAS3108 que suporta os RAID Levels RAID(0/1/5/6/10/50/60), Mode RAID, com memória de 1024 MB, interface SAS 12G e Strip Size Range de 64 KB até1 MB.').
et_source_item('et_ocs_160_2022',91,'7.2.7').
et_source_location('et_ocs_160_2022',91,pages([28])).
et_specification('et_ocs_160_2022',91,'datacenter_server_technical_support','documented_item','7.2.7. Controladora do tipo LSI SAS3108 que suporta os RAID Levels RAID(0/1/5/6/10/50/60), Mode RAID, com memória de 1024 MB, interface SAS 12G e Strip Size Range de 64 KB até1 MB.').
et_provenance('c160_2022_et_00091','et_ocs_160_2022',paragraphs([91])).
et_provenance_page('c160_2022_et_00091','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00091','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00092','ET 7.2.8','7.2.8. Os dois discos são do tipo SSD modelo HWE32SS3008L000N com 744.126 GB cada e estão organizados em 3 Logical drives com capacidade de 20.000, 384.000 e').
clause_of('c160_2022_et_00092','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',92,'7.2.8. Os dois discos são do tipo SSD modelo HWE32SS3008L000N com 744.126 GB cada e estão organizados em 3 Logical drives com capacidade de 20.000, 384.000 e').
et_source_item('et_ocs_160_2022',92,'7.2.8').
et_source_location('et_ocs_160_2022',92,pages([28])).
et_specification('et_ocs_160_2022',92,'datacenter_server_technical_support','documented_item','7.2.8. Os dois discos são do tipo SSD modelo HWE32SS3008L000N com 744.126 GB cada e estão organizados em 3 Logical drives com capacidade de 20.000, 384.000 e').
et_provenance('c160_2022_et_00092','et_ocs_160_2022',paragraphs([92])).
et_provenance_page('c160_2022_et_00092','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00092','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00093','ET 340.126','340.126 GB em RAID Level RAID1 com Strip Size de 256 KB.').
clause_of('c160_2022_et_00093','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',93,'340.126 GB em RAID Level RAID1 com Strip Size de 256 KB.').
et_source_item('et_ocs_160_2022',93,'340.126').
et_source_location('et_ocs_160_2022',93,pages([28])).
et_specification('et_ocs_160_2022',93,'datacenter_server_technical_support','documented_item','340.126 GB em RAID Level RAID1 com Strip Size de 256 KB.').
et_provenance('c160_2022_et_00093','et_ocs_160_2022',paragraphs([93])).
et_provenance_page('c160_2022_et_00093','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00093','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00094','ET 7.2.9','7.2.9. Os equipamentos possuem 4 Fan Module Front/Rear modelo 02310YKN 8056.').
clause_of('c160_2022_et_00094','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',94,'7.2.9. Os equipamentos possuem 4 Fan Module Front/Rear modelo 02310YKN 8056.').
et_source_item('et_ocs_160_2022',94,'7.2.9').
et_source_location('et_ocs_160_2022',94,pages([28])).
et_specification('et_ocs_160_2022',94,'datacenter_server_technical_support','documented_item','7.2.9. Os equipamentos possuem 4 Fan Module Front/Rear modelo 02310YKN 8056.').
et_provenance('c160_2022_et_00094','et_ocs_160_2022',paragraphs([94])).
et_provenance_page('c160_2022_et_00094','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00094','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00095','ET 7.2.10','7.2.10. As duas fontes de energia são da DELTA 1200W PLATINUM PS com Rated Power de 1200 e Input mode AC/DC. 7.2.11.Dispositivos de rede:').
clause_of('c160_2022_et_00095','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',95,'7.2.10. As duas fontes de energia são da DELTA 1200W PLATINUM PS com Rated Power de 1200 e Input mode AC/DC. 7.2.11.Dispositivos de rede:').
et_source_item('et_ocs_160_2022',95,'7.2.10').
et_source_location('et_ocs_160_2022',95,pages([28])).
et_specification('et_ocs_160_2022',95,'datacenter_server_technical_support','documented_item','7.2.10. As duas fontes de energia são da DELTA 1200W PLATINUM PS com Rated Power de 1200 e Input mode AC/DC. 7.2.11.Dispositivos de rede:').
et_provenance('c160_2022_et_00095','et_ocs_160_2022',paragraphs([95])).
et_provenance_page('c160_2022_et_00095','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00095','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00096','ET 7.2.11.1','7.2.11.1. Uma placa Huawei modelo: 2*10GE, modelo Chip: X540, fabricante Chip: Intel.').
clause_of('c160_2022_et_00096','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',96,'7.2.11.1. Uma placa Huawei modelo: 2*10GE, modelo Chip: X540, fabricante Chip: Intel.').
et_source_item('et_ocs_160_2022',96,'7.2.11.1').
et_source_location('et_ocs_160_2022',96,pages([28])).
et_specification('et_ocs_160_2022',96,'datacenter_server_technical_support','documented_item','7.2.11.1. Uma placa Huawei modelo: 2*10GE, modelo Chip: X540, fabricante Chip: Intel.').
et_provenance('c160_2022_et_00096','et_ocs_160_2022',paragraphs([96])).
et_provenance_page('c160_2022_et_00096','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00096','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00097','ET 7.2.11.2','7.2.11.2. Duas placas Emulex Corporation Modelo: 2*10GE, Modelo Chip: BE3, Fabricante Chip: Emulex.').
clause_of('c160_2022_et_00097','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',97,'7.2.11.2. Duas placas Emulex Corporation Modelo: 2*10GE, Modelo Chip: BE3, Fabricante Chip: Emulex.').
et_source_item('et_ocs_160_2022',97,'7.2.11.2').
et_source_location('et_ocs_160_2022',97,pages([28])).
et_specification('et_ocs_160_2022',97,'datacenter_server_technical_support','documented_item','7.2.11.2. Duas placas Emulex Corporation Modelo: 2*10GE, Modelo Chip: BE3, Fabricante Chip: Emulex.').
et_provenance('c160_2022_et_00097','et_ocs_160_2022',paragraphs([97])).
et_provenance_page('c160_2022_et_00097','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00097','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00098','ET 7.2.11.3','7.2.11.3. Duas FC Adapter Emulex Corporation Modelo: Single/Dual Port 8G FC HBA, Modelo: Single/Dual Port 8G FC HBA, Modelo Chip: LPE12000-AP/LPE12002-AP, Fabricante Chip: Emulex(Avago). 7.2.12.PCIe CARD').
clause_of('c160_2022_et_00098','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',98,'7.2.11.3. Duas FC Adapter Emulex Corporation Modelo: Single/Dual Port 8G FC HBA, Modelo: Single/Dual Port 8G FC HBA, Modelo Chip: LPE12000-AP/LPE12002-AP, Fabricante Chip: Emulex(Avago). 7.2.12.PCIe CARD').
et_source_item('et_ocs_160_2022',98,'7.2.11.3').
et_source_location('et_ocs_160_2022',98,pages([28])).
et_specification('et_ocs_160_2022',98,'datacenter_server_technical_support','documented_item','7.2.11.3. Duas FC Adapter Emulex Corporation Modelo: Single/Dual Port 8G FC HBA, Modelo: Single/Dual Port 8G FC HBA, Modelo Chip: LPE12000-AP/LPE12002-AP, Fabricante Chip: Emulex(Avago). 7.2.12.PCIe CARD').
et_provenance('c160_2022_et_00098','et_ocs_160_2022',paragraphs([98])).
et_provenance_page('c160_2022_et_00098','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00098','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00099','ET 7.2.12.1','7.2.12.1. 2 Saturn-X LightPulse Fibre Channel Host Adapter, fabricante Emulex Corporation.').
clause_of('c160_2022_et_00099','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',99,'7.2.12.1. 2 Saturn-X LightPulse Fibre Channel Host Adapter, fabricante Emulex Corporation.').
et_source_item('et_ocs_160_2022',99,'7.2.12.1').
et_source_location('et_ocs_160_2022',99,pages([28])).
et_specification('et_ocs_160_2022',99,'datacenter_server_technical_support','documented_item','7.2.12.1. 2 Saturn-X LightPulse Fibre Channel Host Adapter, fabricante Emulex Corporation.').
et_provenance('c160_2022_et_00099','et_ocs_160_2022',paragraphs([99])).
et_provenance_page('c160_2022_et_00099','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00099','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00100','ET 7.2.12.2','7.2.12.2. 2 OneConnect 10Gb NIC (be3), fabricante Emulex Corporation. 7.2.13.Outros dispositivos:').
clause_of('c160_2022_et_00100','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',100,'7.2.12.2. 2 OneConnect 10Gb NIC (be3), fabricante Emulex Corporation. 7.2.13.Outros dispositivos:').
et_source_item('et_ocs_160_2022',100,'7.2.12.2').
et_source_location('et_ocs_160_2022',100,pages([28])).
et_specification('et_ocs_160_2022',100,'datacenter_server_technical_support','documented_item','7.2.12.2. 2 OneConnect 10Gb NIC (be3), fabricante Emulex Corporation. 7.2.13.Outros dispositivos:').
et_provenance('c160_2022_et_00100','et_ocs_160_2022',paragraphs([100])).
et_provenance_page('c160_2022_et_00100','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00100','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00101','ET 7.2.13.1','7.2.13.1. Dois Riser Card: Fabricante: Huawei Tipo: Riser(X16*1+X8*1)').
clause_of('c160_2022_et_00101','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',101,'7.2.13.1. Dois Riser Card: Fabricante: Huawei Tipo: Riser(X16*1+X8*1)').
et_source_item('et_ocs_160_2022',101,'7.2.13.1').
et_source_location('et_ocs_160_2022',101,pages([28])).
et_specification('et_ocs_160_2022',101,'datacenter_server_technical_support','documented_item','7.2.13.1. Dois Riser Card: Fabricante: Huawei Tipo: Riser(X16*1+X8*1)').
et_provenance('c160_2022_et_00101','et_ocs_160_2022',paragraphs([101])).
et_provenance_page('c160_2022_et_00101','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00101','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00102','ET 7.2.13.2','7.2.13.2. HDD backplane Fabricante: Huawei, Tipo: 8*2.5 SAS/SATA').
clause_of('c160_2022_et_00102','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',102,'7.2.13.2. HDD backplane Fabricante: Huawei, Tipo: 8*2.5 SAS/SATA').
et_source_item('et_ocs_160_2022',102,'7.2.13.2').
et_source_location('et_ocs_160_2022',102,pages([28])).
et_specification('et_ocs_160_2022',102,'datacenter_server_technical_support','documented_item','7.2.13.2. HDD backplane Fabricante: Huawei, Tipo: 8*2.5 SAS/SATA').
et_provenance('c160_2022_et_00102','et_ocs_160_2022',paragraphs([102])).
et_provenance_page('c160_2022_et_00102','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00102','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00103','ET 7.2.13.3','7.2.13.3. RAID CARD:1 Fabricante: Huawei Tipo: LSI SAS3108 MODELO: HUAWEI RH5885H V3').
clause_of('c160_2022_et_00103','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',103,'7.2.13.3. RAID CARD:1 Fabricante: Huawei Tipo: LSI SAS3108 MODELO: HUAWEI RH5885H V3').
et_source_item('et_ocs_160_2022',103,'7.2.13.3').
et_source_location('et_ocs_160_2022',103,pages([28])).
et_specification('et_ocs_160_2022',103,'datacenter_server_technical_support','documented_item','7.2.13.3. RAID CARD:1 Fabricante: Huawei Tipo: LSI SAS3108 MODELO: HUAWEI RH5885H V3').
et_provenance('c160_2022_et_00103','et_ocs_160_2022',paragraphs([103])).
et_provenance_page('c160_2022_et_00103','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00103','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00104','ET 7.3','7.3. As informações descritas abaixo foram obtidas a partir da iBMC:').
clause_of('c160_2022_et_00104','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',104,'7.3. As informações descritas abaixo foram obtidas a partir da iBMC:').
et_source_item('et_ocs_160_2022',104,'7.3').
et_source_location('et_ocs_160_2022',104,pages([28])).
et_specification('et_ocs_160_2022',104,'datacenter_server_technical_support','documented_item','7.3. As informações descritas abaixo foram obtidas a partir da iBMC:').
et_provenance('c160_2022_et_00104','et_ocs_160_2022',paragraphs([104])).
et_provenance_page('c160_2022_et_00104','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00104','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00105','ET 7.3.1','7.3.1. Modelo Huawei RH5885H V3, com 4 processadores Intel(R) Xeon(R) CPU E7-4809 v4 @ 2.10GHz, 64 Logical Processors , 6 interfaces de rede e 1 TB de memória.').
clause_of('c160_2022_et_00105','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',105,'7.3.1. Modelo Huawei RH5885H V3, com 4 processadores Intel(R) Xeon(R) CPU E7-4809 v4 @ 2.10GHz, 64 Logical Processors , 6 interfaces de rede e 1 TB de memória.').
et_source_item('et_ocs_160_2022',105,'7.3.1').
et_source_location('et_ocs_160_2022',105,pages([28])).
et_specification('et_ocs_160_2022',105,'datacenter_server_technical_support','documented_item','7.3.1. Modelo Huawei RH5885H V3, com 4 processadores Intel(R) Xeon(R) CPU E7-4809 v4 @ 2.10GHz, 64 Logical Processors , 6 interfaces de rede e 1 TB de memória.').
et_provenance('c160_2022_et_00105','et_ocs_160_2022',paragraphs([105])).
et_provenance_page('c160_2022_et_00105','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00105','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00106','ET 7.3.2','7.3.2. Placa mãe do fabricante Huawei e modelo BC61BFSC.').
clause_of('c160_2022_et_00106','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',106,'7.3.2. Placa mãe do fabricante Huawei e modelo BC61BFSC.').
et_source_item('et_ocs_160_2022',106,'7.3.2').
et_source_location('et_ocs_160_2022',106,pages([28])).
et_specification('et_ocs_160_2022',106,'datacenter_server_technical_support','documented_item','7.3.2. Placa mãe do fabricante Huawei e modelo BC61BFSC.').
et_provenance('c160_2022_et_00106','et_ocs_160_2022',paragraphs([106])).
et_provenance_page('c160_2022_et_00106','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00106','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00107','ET 7.3.3','7.3.3. Processadores são Intel(R) Xeon(R) CPU E7-4809 v4 @ 2.10GHz, com Clock Speed de 2500 MHz, 8 cores e 16 threads. Os caches L1/L2/L3 são respectivamente de 32/256/20480 KB.').
clause_of('c160_2022_et_00107','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',107,'7.3.3. Processadores são Intel(R) Xeon(R) CPU E7-4809 v4 @ 2.10GHz, com Clock Speed de 2500 MHz, 8 cores e 16 threads. Os caches L1/L2/L3 são respectivamente de 32/256/20480 KB.').
et_source_item('et_ocs_160_2022',107,'7.3.3').
et_source_location('et_ocs_160_2022',107,pages([28])).
et_specification('et_ocs_160_2022',107,'datacenter_server_technical_support','documented_item','7.3.3. Processadores são Intel(R) Xeon(R) CPU E7-4809 v4 @ 2.10GHz, com Clock Speed de 2500 MHz, 8 cores e 16 threads. Os caches L1/L2/L3 são respectivamente de 32/256/20480 KB.').
et_provenance('c160_2022_et_00107','et_ocs_160_2022',paragraphs([107])).
et_provenance_page('c160_2022_et_00107','et_ocs_160_2022',pages([28])).
et_clause_scope('c160_2022_et_00107','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00108','ET 7.3.4','7.3.4. Os servidores possuem 1 TB de memória RAM DDR4 com tecnologia de correção de erros ECC (Error Correction Code).').
clause_of('c160_2022_et_00108','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',108,'7.3.4. Os servidores possuem 1 TB de memória RAM DDR4 com tecnologia de correção de erros ECC (Error Correction Code).').
et_source_item('et_ocs_160_2022',108,'7.3.4').
et_source_location('et_ocs_160_2022',108,pages([29])).
et_specification('et_ocs_160_2022',108,'datacenter_server_technical_support','documented_item','7.3.4. Os servidores possuem 1 TB de memória RAM DDR4 com tecnologia de correção de erros ECC (Error Correction Code).').
et_provenance('c160_2022_et_00108','et_ocs_160_2022',paragraphs([108])).
et_provenance_page('c160_2022_et_00108','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00108','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00109','ET 7.3.5','7.3.5. Os pentes de memória são todos do mesmo tipo e modelo, compatíveis com as taxas máximas possíveis de transferência dos processadores e do barramento ofertados na solução.').
clause_of('c160_2022_et_00109','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',109,'7.3.5. Os pentes de memória são todos do mesmo tipo e modelo, compatíveis com as taxas máximas possíveis de transferência dos processadores e do barramento ofertados na solução.').
et_source_item('et_ocs_160_2022',109,'7.3.5').
et_source_location('et_ocs_160_2022',109,pages([29])).
et_specification('et_ocs_160_2022',109,'datacenter_server_technical_support','documented_item','7.3.5. Os pentes de memória são todos do mesmo tipo e modelo, compatíveis com as taxas máximas possíveis de transferência dos processadores e do barramento ofertados na solução.').
et_provenance('c160_2022_et_00109','et_ocs_160_2022',paragraphs([109])).
et_provenance_page('c160_2022_et_00109','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00109','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00110','ET 7.3.6','7.3.6. As memórias são pentes com capacidade de 32768 MB com Clock Speed de 2400MHz, tipo DDR4 do fabricante Hynix.').
clause_of('c160_2022_et_00110','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',110,'7.3.6. As memórias são pentes com capacidade de 32768 MB com Clock Speed de 2400MHz, tipo DDR4 do fabricante Hynix.').
et_source_item('et_ocs_160_2022',110,'7.3.6').
et_source_location('et_ocs_160_2022',110,pages([29])).
et_specification('et_ocs_160_2022',110,'datacenter_server_technical_support','documented_item','7.3.6. As memórias são pentes com capacidade de 32768 MB com Clock Speed de 2400MHz, tipo DDR4 do fabricante Hynix.').
et_provenance('c160_2022_et_00110','et_ocs_160_2022',paragraphs([110])).
et_provenance_page('c160_2022_et_00110','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00110','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00111','ET 7.3.7','7.3.7. Controladora do tipo LSI SAS3108 que suporta os RAID Levels RAID (0/1/5/6/10/50/60), Mode RAID, com memória de 1024 MB, interface SAS 12G e Strip Size Range de 64 KB até1 MB.').
clause_of('c160_2022_et_00111','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',111,'7.3.7. Controladora do tipo LSI SAS3108 que suporta os RAID Levels RAID (0/1/5/6/10/50/60), Mode RAID, com memória de 1024 MB, interface SAS 12G e Strip Size Range de 64 KB até1 MB.').
et_source_item('et_ocs_160_2022',111,'7.3.7').
et_source_location('et_ocs_160_2022',111,pages([29])).
et_specification('et_ocs_160_2022',111,'datacenter_server_technical_support','documented_item','7.3.7. Controladora do tipo LSI SAS3108 que suporta os RAID Levels RAID (0/1/5/6/10/50/60), Mode RAID, com memória de 1024 MB, interface SAS 12G e Strip Size Range de 64 KB até1 MB.').
et_provenance('c160_2022_et_00111','et_ocs_160_2022',paragraphs([111])).
et_provenance_page('c160_2022_et_00111','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00111','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00112','ET 7.3.8','7.3.8. Os dois discos são do tipo SSD modelo HWE32SS3008L000N com 744.126 GB cada estão organizados em 3 Logical drives com capacidade de 20.000, 384.000 e').
clause_of('c160_2022_et_00112','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',112,'7.3.8. Os dois discos são do tipo SSD modelo HWE32SS3008L000N com 744.126 GB cada estão organizados em 3 Logical drives com capacidade de 20.000, 384.000 e').
et_source_item('et_ocs_160_2022',112,'7.3.8').
et_source_location('et_ocs_160_2022',112,pages([29])).
et_specification('et_ocs_160_2022',112,'datacenter_server_technical_support','documented_item','7.3.8. Os dois discos são do tipo SSD modelo HWE32SS3008L000N com 744.126 GB cada estão organizados em 3 Logical drives com capacidade de 20.000, 384.000 e').
et_provenance('c160_2022_et_00112','et_ocs_160_2022',paragraphs([112])).
et_provenance_page('c160_2022_et_00112','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00112','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00113','ET 340.126','340.126 GB em RAID Level RAID1 com Strip Size de 256 KB.').
clause_of('c160_2022_et_00113','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',113,'340.126 GB em RAID Level RAID1 com Strip Size de 256 KB.').
et_source_item('et_ocs_160_2022',113,'340.126').
et_source_location('et_ocs_160_2022',113,pages([29])).
et_specification('et_ocs_160_2022',113,'datacenter_server_technical_support','documented_item','340.126 GB em RAID Level RAID1 com Strip Size de 256 KB.').
et_provenance('c160_2022_et_00113','et_ocs_160_2022',paragraphs([113])).
et_provenance_page('c160_2022_et_00113','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00113','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00114','ET 7.3.9','7.3.9. Os equipamentos possuem 5 Fan Module Front/Rear modelo 02310STL FAN. 7.3.10.As duas fontes de energia são da HUAWEI 1 EPW2000-12A com Rated Power de 2000 e Input mode AC/DC. 7.3.11.Dispositivos de rede:').
clause_of('c160_2022_et_00114','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',114,'7.3.9. Os equipamentos possuem 5 Fan Module Front/Rear modelo 02310STL FAN. 7.3.10.As duas fontes de energia são da HUAWEI 1 EPW2000-12A com Rated Power de 2000 e Input mode AC/DC. 7.3.11.Dispositivos de rede:').
et_source_item('et_ocs_160_2022',114,'7.3.9').
et_source_location('et_ocs_160_2022',114,pages([29])).
et_specification('et_ocs_160_2022',114,'datacenter_server_technical_support','documented_item','7.3.9. Os equipamentos possuem 5 Fan Module Front/Rear modelo 02310STL FAN. 7.3.10.As duas fontes de energia são da HUAWEI 1 EPW2000-12A com Rated Power de 2000 e Input mode AC/DC. 7.3.11.Dispositivos de rede:').
et_provenance('c160_2022_et_00114','et_ocs_160_2022',paragraphs([114])).
et_provenance_page('c160_2022_et_00114','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00114','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00115','ET 7.3.11.1','7.3.11.1. Uma placa Huawei modelo: 2*10GE, modelo Chip: X540, fabricante Chip: Intel. Modelo: 2*10GE.').
clause_of('c160_2022_et_00115','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',115,'7.3.11.1. Uma placa Huawei modelo: 2*10GE, modelo Chip: X540, fabricante Chip: Intel. Modelo: 2*10GE.').
et_source_item('et_ocs_160_2022',115,'7.3.11.1').
et_source_location('et_ocs_160_2022',115,pages([29])).
et_specification('et_ocs_160_2022',115,'datacenter_server_technical_support','documented_item','7.3.11.1. Uma placa Huawei modelo: 2*10GE, modelo Chip: X540, fabricante Chip: Intel. Modelo: 2*10GE.').
et_provenance('c160_2022_et_00115','et_ocs_160_2022',paragraphs([115])).
et_provenance_page('c160_2022_et_00115','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00115','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00116','ET 7.3.11.2','7.3.11.2. Duas placas Emulex Corporation Modelo: 2*10GE, Modelo Chip: BE3, Fabricante Chip: Emulex Modelo: 2*10GE').
clause_of('c160_2022_et_00116','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',116,'7.3.11.2. Duas placas Emulex Corporation Modelo: 2*10GE, Modelo Chip: BE3, Fabricante Chip: Emulex Modelo: 2*10GE').
et_source_item('et_ocs_160_2022',116,'7.3.11.2').
et_source_location('et_ocs_160_2022',116,pages([29])).
et_specification('et_ocs_160_2022',116,'datacenter_server_technical_support','documented_item','7.3.11.2. Duas placas Emulex Corporation Modelo: 2*10GE, Modelo Chip: BE3, Fabricante Chip: Emulex Modelo: 2*10GE').
et_provenance('c160_2022_et_00116','et_ocs_160_2022',paragraphs([116])).
et_provenance_page('c160_2022_et_00116','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00116','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00117','ET 7.3.11.3','7.3.11.3. Duas FC Adapter Emulex Corporation Modelo: Single/Dual Port 8G FC HBA, Modelo: Single/Dual Port 8G FC HBA, Modelo Chip: LPE12000-AP/LPE12002-AP, Fabricante Chip: Emulex(Avago). 7.3.12.PCIe CARD').
clause_of('c160_2022_et_00117','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',117,'7.3.11.3. Duas FC Adapter Emulex Corporation Modelo: Single/Dual Port 8G FC HBA, Modelo: Single/Dual Port 8G FC HBA, Modelo Chip: LPE12000-AP/LPE12002-AP, Fabricante Chip: Emulex(Avago). 7.3.12.PCIe CARD').
et_source_item('et_ocs_160_2022',117,'7.3.11.3').
et_source_location('et_ocs_160_2022',117,pages([29])).
et_specification('et_ocs_160_2022',117,'datacenter_server_technical_support','documented_item','7.3.11.3. Duas FC Adapter Emulex Corporation Modelo: Single/Dual Port 8G FC HBA, Modelo: Single/Dual Port 8G FC HBA, Modelo Chip: LPE12000-AP/LPE12002-AP, Fabricante Chip: Emulex(Avago). 7.3.12.PCIe CARD').
et_provenance('c160_2022_et_00117','et_ocs_160_2022',paragraphs([117])).
et_provenance_page('c160_2022_et_00117','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00117','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00118','ET 7.3.12.1','7.3.12.1. 2 ISP2532-based 8Gb Fibre Channel to PCI Express HBA fabricante: QLogic Corp.').
clause_of('c160_2022_et_00118','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',118,'7.3.12.1. 2 ISP2532-based 8Gb Fibre Channel to PCI Express HBA fabricante: QLogic Corp.').
et_source_item('et_ocs_160_2022',118,'7.3.12.1').
et_source_location('et_ocs_160_2022',118,pages([29])).
et_specification('et_ocs_160_2022',118,'datacenter_server_technical_support','documented_item','7.3.12.1. 2 ISP2532-based 8Gb Fibre Channel to PCI Express HBA fabricante: QLogic Corp.').
et_provenance('c160_2022_et_00118','et_ocs_160_2022',paragraphs([118])).
et_provenance_page('c160_2022_et_00118','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00118','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00119','ET 7.3.12.2','7.3.12.2. 2 OneConnect 10Gb NIC (be3), fabricante Emulex Corporation. 7.3.13.Outros dispositivos:').
clause_of('c160_2022_et_00119','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',119,'7.3.12.2. 2 OneConnect 10Gb NIC (be3), fabricante Emulex Corporation. 7.3.13.Outros dispositivos:').
et_source_item('et_ocs_160_2022',119,'7.3.12.2').
et_source_location('et_ocs_160_2022',119,pages([29])).
et_specification('et_ocs_160_2022',119,'datacenter_server_technical_support','documented_item','7.3.12.2. 2 OneConnect 10Gb NIC (be3), fabricante Emulex Corporation. 7.3.13.Outros dispositivos:').
et_provenance('c160_2022_et_00119','et_ocs_160_2022',paragraphs([119])).
et_provenance_page('c160_2022_et_00119','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00119','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00120','ET 7.3.13.1','7.3.13.1. Dois Riser Card: Fabricante: Huawei Tipo: Riser(Riser(X8*4+X4*2) e Riser(X16*2+X4*2)').
clause_of('c160_2022_et_00120','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',120,'7.3.13.1. Dois Riser Card: Fabricante: Huawei Tipo: Riser(Riser(X8*4+X4*2) e Riser(X16*2+X4*2)').
et_source_item('et_ocs_160_2022',120,'7.3.13.1').
et_source_location('et_ocs_160_2022',120,pages([29])).
et_specification('et_ocs_160_2022',120,'datacenter_server_technical_support','documented_item','7.3.13.1. Dois Riser Card: Fabricante: Huawei Tipo: Riser(Riser(X8*4+X4*2) e Riser(X16*2+X4*2)').
et_provenance('c160_2022_et_00120','et_ocs_160_2022',paragraphs([120])).
et_provenance_page('c160_2022_et_00120','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00120','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00121','ET 7.3.13.2','7.3.13.2. HDD backplane Fabricante: Huawei, Tipo: 8*2.5 SAS/SATA').
clause_of('c160_2022_et_00121','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',121,'7.3.13.2. HDD backplane Fabricante: Huawei, Tipo: 8*2.5 SAS/SATA').
et_source_item('et_ocs_160_2022',121,'7.3.13.2').
et_source_location('et_ocs_160_2022',121,pages([29])).
et_specification('et_ocs_160_2022',121,'datacenter_server_technical_support','documented_item','7.3.13.2. HDD backplane Fabricante: Huawei, Tipo: 8*2.5 SAS/SATA').
et_provenance('c160_2022_et_00121','et_ocs_160_2022',paragraphs([121])).
et_provenance_page('c160_2022_et_00121','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00121','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00122','ET 7.3.13.3','7.3.13.3. RAID CARD:1 Fabricante: Huawei Tipo: LSI SAS3108').
clause_of('c160_2022_et_00122','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',122,'7.3.13.3. RAID CARD:1 Fabricante: Huawei Tipo: LSI SAS3108').
et_source_item('et_ocs_160_2022',122,'7.3.13.3').
et_source_location('et_ocs_160_2022',122,pages([29])).
et_specification('et_ocs_160_2022',122,'datacenter_server_technical_support','documented_item','7.3.13.3. RAID CARD:1 Fabricante: Huawei Tipo: LSI SAS3108').
et_provenance('c160_2022_et_00122','et_ocs_160_2022',paragraphs([122])).
et_provenance_page('c160_2022_et_00122','et_ocs_160_2022',pages([29])).
et_clause_scope('c160_2022_et_00122','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00123','ET 7.4','7.4. As listagens contendo o número de série dos equipamentos podem ser localizadas nos itens 17 e 18 e podem ser utilizadas para consultar o site do fabricante para obtenção de detalhes sobre características, drivers, modelos, manuais de configuração, operação e instalação dos equipamentos.').
clause_of('c160_2022_et_00123','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',123,'7.4. As listagens contendo o número de série dos equipamentos podem ser localizadas nos itens 17 e 18 e podem ser utilizadas para consultar o site do fabricante para obtenção de detalhes sobre características, drivers, modelos, manuais de configuração, operação e instalação dos equipamentos.').
et_source_item('et_ocs_160_2022',123,'7.4').
et_source_location('et_ocs_160_2022',123,pages([30])).
et_specification('et_ocs_160_2022',123,'datacenter_server_technical_support','documented_item','7.4. As listagens contendo o número de série dos equipamentos podem ser localizadas nos itens 17 e 18 e podem ser utilizadas para consultar o site do fabricante para obtenção de detalhes sobre características, drivers, modelos, manuais de configuração, operação e instalação dos equipamentos.').
et_provenance('c160_2022_et_00123','et_ocs_160_2022',paragraphs([123])).
et_provenance_page('c160_2022_et_00123','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00123','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00124','ET 8','8. ESPECIFICAÇÕES TÉCNICAS DO ITEM II – Servidores DELL').
clause_of('c160_2022_et_00124','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',124,'8. ESPECIFICAÇÕES TÉCNICAS DO ITEM II – Servidores DELL').
et_source_item('et_ocs_160_2022',124,'8').
et_source_location('et_ocs_160_2022',124,pages([30])).
et_specification('et_ocs_160_2022',124,'datacenter_server_technical_support','documented_item','8. ESPECIFICAÇÕES TÉCNICAS DO ITEM II – Servidores DELL').
et_provenance('c160_2022_et_00124','et_ocs_160_2022',paragraphs([124])).
et_provenance_page('c160_2022_et_00124','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00124','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00125','ET 8.1','8.1. Todos os servidores de um modelo possuem a mesma configuração, excetuando-se a quantidade de discos de alguns servidores DELL POWEREDGE R905. MODELO: DELL POWEREDGE R740').
clause_of('c160_2022_et_00125','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',125,'8.1. Todos os servidores de um modelo possuem a mesma configuração, excetuando-se a quantidade de discos de alguns servidores DELL POWEREDGE R905. MODELO: DELL POWEREDGE R740').
et_source_item('et_ocs_160_2022',125,'8.1').
et_source_location('et_ocs_160_2022',125,pages([30])).
et_specification('et_ocs_160_2022',125,'datacenter_server_technical_support','documented_item','8.1. Todos os servidores de um modelo possuem a mesma configuração, excetuando-se a quantidade de discos de alguns servidores DELL POWEREDGE R905. MODELO: DELL POWEREDGE R740').
et_provenance('c160_2022_et_00125','et_ocs_160_2022',paragraphs([125])).
et_provenance_page('c160_2022_et_00125','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00125','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00126','ET 8.2','8.2. As informações descritas abaixo foram obtidas a partir da iDRAC:').
clause_of('c160_2022_et_00126','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',126,'8.2. As informações descritas abaixo foram obtidas a partir da iDRAC:').
et_source_item('et_ocs_160_2022',126,'8.2').
et_source_location('et_ocs_160_2022',126,pages([30])).
et_specification('et_ocs_160_2022',126,'datacenter_server_technical_support','documented_item','8.2. As informações descritas abaixo foram obtidas a partir da iDRAC:').
et_provenance('c160_2022_et_00126','et_ocs_160_2022',paragraphs([126])).
et_provenance_page('c160_2022_et_00126','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00126','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00127','ET 8.2.1','8.2.1. Modelo Dell POWEREDGE R740, com 2 processadores Intel(R) Xeon(R) Gold 5118 CPU @ 2.30GHz, 48 Logical Processors , 8 interfaces de rede e 768 GB de memória.').
clause_of('c160_2022_et_00127','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',127,'8.2.1. Modelo Dell POWEREDGE R740, com 2 processadores Intel(R) Xeon(R) Gold 5118 CPU @ 2.30GHz, 48 Logical Processors , 8 interfaces de rede e 768 GB de memória.').
et_source_item('et_ocs_160_2022',127,'8.2.1').
et_source_location('et_ocs_160_2022',127,pages([30])).
et_specification('et_ocs_160_2022',127,'datacenter_server_technical_support','documented_item','8.2.1. Modelo Dell POWEREDGE R740, com 2 processadores Intel(R) Xeon(R) Gold 5118 CPU @ 2.30GHz, 48 Logical Processors , 8 interfaces de rede e 768 GB de memória.').
et_provenance('c160_2022_et_00127','et_ocs_160_2022',paragraphs([127])).
et_provenance_page('c160_2022_et_00127','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00127','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00128','ET 8.2.1.1','8.2.1.1. Processadores são Intel(R) Xeon(R) Gold 5118 CPU @ 2.30GHz, 12 cores e 24 threads. Os caches L1/L2/L3 são respectivamente de 768 / 12288 / 16896 KB.').
clause_of('c160_2022_et_00128','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',128,'8.2.1.1. Processadores são Intel(R) Xeon(R) Gold 5118 CPU @ 2.30GHz, 12 cores e 24 threads. Os caches L1/L2/L3 são respectivamente de 768 / 12288 / 16896 KB.').
et_source_item('et_ocs_160_2022',128,'8.2.1.1').
et_source_location('et_ocs_160_2022',128,pages([30])).
et_specification('et_ocs_160_2022',128,'datacenter_server_technical_support','documented_item','8.2.1.1. Processadores são Intel(R) Xeon(R) Gold 5118 CPU @ 2.30GHz, 12 cores e 24 threads. Os caches L1/L2/L3 são respectivamente de 768 / 12288 / 16896 KB.').
et_provenance('c160_2022_et_00128','et_ocs_160_2022',paragraphs([128])).
et_provenance_page('c160_2022_et_00128','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00128','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00129','ET 8.2.1.2','8.2.1.2. Chassis with up to 8 x 2.5" SAS/SATA Hard Drives for 2CPU Configuration').
clause_of('c160_2022_et_00129','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',129,'8.2.1.2. Chassis with up to 8 x 2.5" SAS/SATA Hard Drives for 2CPU Configuration').
et_source_item('et_ocs_160_2022',129,'8.2.1.2').
et_source_location('et_ocs_160_2022',129,pages([30])).
et_specification('et_ocs_160_2022',129,'datacenter_server_technical_support','documented_item','8.2.1.2. Chassis with up to 8 x 2.5" SAS/SATA Hard Drives for 2CPU Configuration').
et_provenance('c160_2022_et_00129','et_ocs_160_2022',paragraphs([129])).
et_provenance_page('c160_2022_et_00129','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00129','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00130','ET 8.2.1.3','8.2.1.3. No Internal Optical Drive').
clause_of('c160_2022_et_00130','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',130,'8.2.1.3. No Internal Optical Drive').
et_source_item('et_ocs_160_2022',130,'8.2.1.3').
et_source_location('et_ocs_160_2022',130,pages([30])).
et_specification('et_ocs_160_2022',130,'datacenter_server_technical_support','documented_item','8.2.1.3. No Internal Optical Drive').
et_provenance('c160_2022_et_00130','et_ocs_160_2022',paragraphs([130])).
et_provenance_page('c160_2022_et_00130','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00130','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00131','ET 8.2.1.4','8.2.1.4. UEFI BIOS Boot Mode with GPT Partition').
clause_of('c160_2022_et_00131','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',131,'8.2.1.4. UEFI BIOS Boot Mode with GPT Partition').
et_source_item('et_ocs_160_2022',131,'8.2.1.4').
et_source_location('et_ocs_160_2022',131,pages([30])).
et_specification('et_ocs_160_2022',131,'datacenter_server_technical_support','documented_item','8.2.1.4. UEFI BIOS Boot Mode with GPT Partition').
et_provenance('c160_2022_et_00131','et_ocs_160_2022',paragraphs([131])).
et_provenance_page('c160_2022_et_00131','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00131','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00132','ET 8.2.1.5','8.2.1.5. Standard 1U Heatsink').
clause_of('c160_2022_et_00132','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',132,'8.2.1.5. Standard 1U Heatsink').
et_source_item('et_ocs_160_2022',132,'8.2.1.5').
et_source_location('et_ocs_160_2022',132,pages([30])).
et_specification('et_ocs_160_2022',132,'datacenter_server_technical_support','documented_item','8.2.1.5. Standard 1U Heatsink').
et_provenance('c160_2022_et_00132','et_ocs_160_2022',paragraphs([132])).
et_provenance_page('c160_2022_et_00132','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00132','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00133','ET 8.2.1.6','8.2.1.6. SFP+, SR, Optical Transceiver, Intel, 10Gb-1Gb').
clause_of('c160_2022_et_00133','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',133,'8.2.1.6. SFP+, SR, Optical Transceiver, Intel, 10Gb-1Gb').
et_source_item('et_ocs_160_2022',133,'8.2.1.6').
et_source_location('et_ocs_160_2022',133,pages([30])).
et_specification('et_ocs_160_2022',133,'datacenter_server_technical_support','documented_item','8.2.1.6. SFP+, SR, Optical Transceiver, Intel, 10Gb-1Gb').
et_provenance('c160_2022_et_00133','et_ocs_160_2022',paragraphs([133])).
et_provenance_page('c160_2022_et_00133','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00133','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00134','ET 8.2.1.7','8.2.1.7. PERC H740P RAID Controller, LP Adapter').
clause_of('c160_2022_et_00134','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',134,'8.2.1.7. PERC H740P RAID Controller, LP Adapter').
et_source_item('et_ocs_160_2022',134,'8.2.1.7').
et_source_location('et_ocs_160_2022',134,pages([30])).
et_specification('et_ocs_160_2022',134,'datacenter_server_technical_support','documented_item','8.2.1.7. PERC H740P RAID Controller, LP Adapter').
et_provenance('c160_2022_et_00134','et_ocs_160_2022',paragraphs([134])).
et_provenance_page('c160_2022_et_00134','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00134','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00135','ET 8.2.1.8','8.2.1.8. No Trusted Platform Module').
clause_of('c160_2022_et_00135','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',135,'8.2.1.8. No Trusted Platform Module').
et_source_item('et_ocs_160_2022',135,'8.2.1.8').
et_source_location('et_ocs_160_2022',135,pages([30])).
et_specification('et_ocs_160_2022',135,'datacenter_server_technical_support','documented_item','8.2.1.8. No Trusted Platform Module').
et_provenance('c160_2022_et_00135','et_ocs_160_2022',paragraphs([135])).
et_provenance_page('c160_2022_et_00135','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00135','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00136','ET 8.2.2','8.2.2. Os servidores possuem 768 GB de memória RAM DDR4 com tecnologia de correção de erros ECC (Error Correction Code).').
clause_of('c160_2022_et_00136','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',136,'8.2.2. Os servidores possuem 768 GB de memória RAM DDR4 com tecnologia de correção de erros ECC (Error Correction Code).').
et_source_item('et_ocs_160_2022',136,'8.2.2').
et_source_location('et_ocs_160_2022',136,pages([30])).
et_specification('et_ocs_160_2022',136,'datacenter_server_technical_support','documented_item','8.2.2. Os servidores possuem 768 GB de memória RAM DDR4 com tecnologia de correção de erros ECC (Error Correction Code).').
et_provenance('c160_2022_et_00136','et_ocs_160_2022',paragraphs([136])).
et_provenance_page('c160_2022_et_00136','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00136','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00137','ET 8.2.3','8.2.3. Placa mãe do fabricante Dell modelo POWEREDGE R740/R740XD Motherboard.').
clause_of('c160_2022_et_00137','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',137,'8.2.3. Placa mãe do fabricante Dell modelo POWEREDGE R740/R740XD Motherboard.').
et_source_item('et_ocs_160_2022',137,'8.2.3').
et_source_location('et_ocs_160_2022',137,pages([30])).
et_specification('et_ocs_160_2022',137,'datacenter_server_technical_support','documented_item','8.2.3. Placa mãe do fabricante Dell modelo POWEREDGE R740/R740XD Motherboard.').
et_provenance('c160_2022_et_00137','et_ocs_160_2022',paragraphs([137])).
et_provenance_page('c160_2022_et_00137','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00137','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00138','ET 8.2.4','8.2.4. As memórias são pentes com capacidade de 32768 MB com Clock Speed de 2666MHz, tipo DDR4 do fabricante Dell.').
clause_of('c160_2022_et_00138','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',138,'8.2.4. As memórias são pentes com capacidade de 32768 MB com Clock Speed de 2666MHz, tipo DDR4 do fabricante Dell.').
et_source_item('et_ocs_160_2022',138,'8.2.4').
et_source_location('et_ocs_160_2022',138,pages([30])).
et_specification('et_ocs_160_2022',138,'datacenter_server_technical_support','documented_item','8.2.4. As memórias são pentes com capacidade de 32768 MB com Clock Speed de 2666MHz, tipo DDR4 do fabricante Dell.').
et_provenance('c160_2022_et_00138','et_ocs_160_2022',paragraphs([138])).
et_provenance_page('c160_2022_et_00138','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00138','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00139','ET 8.2.4.1','8.2.4.1. 32GB RDIMM 2666MT/s Dual Rank').
clause_of('c160_2022_et_00139','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',139,'8.2.4.1. 32GB RDIMM 2666MT/s Dual Rank').
et_source_item('et_ocs_160_2022',139,'8.2.4.1').
et_source_location('et_ocs_160_2022',139,pages([30])).
et_specification('et_ocs_160_2022',139,'datacenter_server_technical_support','documented_item','8.2.4.1. 32GB RDIMM 2666MT/s Dual Rank').
et_provenance('c160_2022_et_00139','et_ocs_160_2022',paragraphs([139])).
et_provenance_page('c160_2022_et_00139','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00139','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00140','ET 8.2.5','8.2.5. 6 Fan type Standard Performance 6000 RPM. Standard Fans for R740/740XD').
clause_of('c160_2022_et_00140','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',140,'8.2.5. 6 Fan type Standard Performance 6000 RPM. Standard Fans for R740/740XD').
et_source_item('et_ocs_160_2022',140,'8.2.5').
et_source_location('et_ocs_160_2022',140,pages([30])).
et_specification('et_ocs_160_2022',140,'datacenter_server_technical_support','documented_item','8.2.5. 6 Fan type Standard Performance 6000 RPM. Standard Fans for R740/740XD').
et_provenance('c160_2022_et_00140','et_ocs_160_2022',paragraphs([140])).
et_provenance_page('c160_2022_et_00140','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00140','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00141','ET 8.2.6','8.2.6. Duas fontes de energia são modelo PWR SPLY,1100W, RDNT, DELTA. Dual, Hot- plug, Redundant Power Supply (1+1), 1100W').
clause_of('c160_2022_et_00141','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',141,'8.2.6. Duas fontes de energia são modelo PWR SPLY,1100W, RDNT, DELTA. Dual, Hot- plug, Redundant Power Supply (1+1), 1100W').
et_source_item('et_ocs_160_2022',141,'8.2.6').
et_source_location('et_ocs_160_2022',141,pages([30])).
et_specification('et_ocs_160_2022',141,'datacenter_server_technical_support','documented_item','8.2.6. Duas fontes de energia são modelo PWR SPLY,1100W, RDNT, DELTA. Dual, Hot- plug, Redundant Power Supply (1+1), 1100W').
et_provenance('c160_2022_et_00141','et_ocs_160_2022',paragraphs([141])).
et_provenance_page('c160_2022_et_00141','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00141','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00142','ET 8.2.7','8.2.7. Dispositivos de rede:').
clause_of('c160_2022_et_00142','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',142,'8.2.7. Dispositivos de rede:').
et_source_item('et_ocs_160_2022',142,'8.2.7').
et_source_location('et_ocs_160_2022',142,pages([30])).
et_specification('et_ocs_160_2022',142,'datacenter_server_technical_support','documented_item','8.2.7. Dispositivos de rede:').
et_provenance('c160_2022_et_00142','et_ocs_160_2022',paragraphs([142])).
et_provenance_page('c160_2022_et_00142','et_ocs_160_2022',pages([30])).
et_clause_scope('c160_2022_et_00142','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00143','ET 8.2.7.1','8.2.7.1. Intel Ethernet i350 QP 1Gb Network Daughter Card').
clause_of('c160_2022_et_00143','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',143,'8.2.7.1. Intel Ethernet i350 QP 1Gb Network Daughter Card').
et_source_item('et_ocs_160_2022',143,'8.2.7.1').
et_source_location('et_ocs_160_2022',143,pages([31])).
et_specification('et_ocs_160_2022',143,'datacenter_server_technical_support','documented_item','8.2.7.1. Intel Ethernet i350 QP 1Gb Network Daughter Card').
et_provenance('c160_2022_et_00143','et_ocs_160_2022',paragraphs([143])).
et_provenance_page('c160_2022_et_00143','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00143','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00144','ET 8.2.7.1.1','8.2.7.1.1. Integrated NIC 1 Ports 1 to 4 Partition 1 - PCI').
clause_of('c160_2022_et_00144','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',144,'8.2.7.1.1. Integrated NIC 1 Ports 1 to 4 Partition 1 - PCI').
et_source_item('et_ocs_160_2022',144,'8.2.7.1.1').
et_source_location('et_ocs_160_2022',144,pages([31])).
et_specification('et_ocs_160_2022',144,'datacenter_server_technical_support','documented_item','8.2.7.1.1. Integrated NIC 1 Ports 1 to 4 Partition 1 - PCI').
et_provenance('c160_2022_et_00144','et_ocs_160_2022',paragraphs([144])).
et_provenance_page('c160_2022_et_00144','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00144','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00145','ET 8.2.7.1.2','8.2.7.1.2. Descrição: Gigabit 4P I350-t rNDC').
clause_of('c160_2022_et_00145','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',145,'8.2.7.1.2. Descrição: Gigabit 4P I350-t rNDC').
et_source_item('et_ocs_160_2022',145,'8.2.7.1.2').
et_source_location('et_ocs_160_2022',145,pages([31])).
et_specification('et_ocs_160_2022',145,'datacenter_server_technical_support','documented_item','8.2.7.1.2. Descrição: Gigabit 4P I350-t rNDC').
et_provenance('c160_2022_et_00145','et_ocs_160_2022',paragraphs([145])).
et_provenance_page('c160_2022_et_00145','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00145','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00146','ET 8.2.7.1.3','8.2.7.1.3. Tipo do dispositivo: PCIDevice').
clause_of('c160_2022_et_00146','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',146,'8.2.7.1.3. Tipo do dispositivo: PCIDevice').
et_source_item('et_ocs_160_2022',146,'8.2.7.1.3').
et_source_location('et_ocs_160_2022',146,pages([31])).
et_specification('et_ocs_160_2022',146,'datacenter_server_technical_support','documented_item','8.2.7.1.3. Tipo do dispositivo: PCIDevice').
et_provenance('c160_2022_et_00146','et_ocs_160_2022',paragraphs([146])).
et_provenance_page('c160_2022_et_00146','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00146','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00147','ET 8.2.7.1.4','8.2.7.1.4. Fabricante: Intel Corporation').
clause_of('c160_2022_et_00147','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',147,'8.2.7.1.4. Fabricante: Intel Corporation').
et_source_item('et_ocs_160_2022',147,'8.2.7.1.4').
et_source_location('et_ocs_160_2022',147,pages([31])).
et_specification('et_ocs_160_2022',147,'datacenter_server_technical_support','documented_item','8.2.7.1.4. Fabricante: Intel Corporation').
et_provenance('c160_2022_et_00147','et_ocs_160_2022',paragraphs([147])).
et_provenance_page('c160_2022_et_00147','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00147','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00148','ET 8.2.7.2','8.2.7.2. Intel X710 Dual Port 10GbE Direct Attach SFP+ Adapter, PCIe Full Height').
clause_of('c160_2022_et_00148','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',148,'8.2.7.2. Intel X710 Dual Port 10GbE Direct Attach SFP+ Adapter, PCIe Full Height').
et_source_item('et_ocs_160_2022',148,'8.2.7.2').
et_source_location('et_ocs_160_2022',148,pages([31])).
et_specification('et_ocs_160_2022',148,'datacenter_server_technical_support','documented_item','8.2.7.2. Intel X710 Dual Port 10GbE Direct Attach SFP+ Adapter, PCIe Full Height').
et_provenance('c160_2022_et_00148','et_ocs_160_2022',paragraphs([148])).
et_provenance_page('c160_2022_et_00148','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00148','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00149','ET 8.2.7.2.1','8.2.7.2.1. NIC in Slot 1 Port 1 Partition 1 - PCI Device').
clause_of('c160_2022_et_00149','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',149,'8.2.7.2.1. NIC in Slot 1 Port 1 Partition 1 - PCI Device').
et_source_item('et_ocs_160_2022',149,'8.2.7.2.1').
et_source_location('et_ocs_160_2022',149,pages([31])).
et_specification('et_ocs_160_2022',149,'datacenter_server_technical_support','documented_item','8.2.7.2.1. NIC in Slot 1 Port 1 Partition 1 - PCI Device').
et_provenance('c160_2022_et_00149','et_ocs_160_2022',paragraphs([149])).
et_provenance_page('c160_2022_et_00149','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00149','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00150','ET 8.2.7.2.2','8.2.7.2.2. NIC in Slot 1 Port 2 Partition 1 - PCI Device').
clause_of('c160_2022_et_00150','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',150,'8.2.7.2.2. NIC in Slot 1 Port 2 Partition 1 - PCI Device').
et_source_item('et_ocs_160_2022',150,'8.2.7.2.2').
et_source_location('et_ocs_160_2022',150,pages([31])).
et_specification('et_ocs_160_2022',150,'datacenter_server_technical_support','documented_item','8.2.7.2.2. NIC in Slot 1 Port 2 Partition 1 - PCI Device').
et_provenance('c160_2022_et_00150','et_ocs_160_2022',paragraphs([150])).
et_provenance_page('c160_2022_et_00150','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00150','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00151','ET 8.2.7.2.3','8.2.7.2.3. NIC in Slot 7 Port 1 Partition 1 - PCI Device').
clause_of('c160_2022_et_00151','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',151,'8.2.7.2.3. NIC in Slot 7 Port 1 Partition 1 - PCI Device').
et_source_item('et_ocs_160_2022',151,'8.2.7.2.3').
et_source_location('et_ocs_160_2022',151,pages([31])).
et_specification('et_ocs_160_2022',151,'datacenter_server_technical_support','documented_item','8.2.7.2.3. NIC in Slot 7 Port 1 Partition 1 - PCI Device').
et_provenance('c160_2022_et_00151','et_ocs_160_2022',paragraphs([151])).
et_provenance_page('c160_2022_et_00151','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00151','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00152','ET 8.2.7.2.4','8.2.7.2.4. NIC in Slot 7 Port 2 Partition 1 - PCI Device').
clause_of('c160_2022_et_00152','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',152,'8.2.7.2.4. NIC in Slot 7 Port 2 Partition 1 - PCI Device').
et_source_item('et_ocs_160_2022',152,'8.2.7.2.4').
et_source_location('et_ocs_160_2022',152,pages([31])).
et_specification('et_ocs_160_2022',152,'datacenter_server_technical_support','documented_item','8.2.7.2.4. NIC in Slot 7 Port 2 Partition 1 - PCI Device').
et_provenance('c160_2022_et_00152','et_ocs_160_2022',paragraphs([152])).
et_provenance_page('c160_2022_et_00152','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00152','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00153','ET 8.2.7.2.5','8.2.7.2.5. Descrição: Ethernet 10G 2P X710 Adapter / Ethernet Converged Network Adapter X710').
clause_of('c160_2022_et_00153','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',153,'8.2.7.2.5. Descrição: Ethernet 10G 2P X710 Adapter / Ethernet Converged Network Adapter X710').
et_source_item('et_ocs_160_2022',153,'8.2.7.2.5').
et_source_location('et_ocs_160_2022',153,pages([31])).
et_specification('et_ocs_160_2022',153,'datacenter_server_technical_support','documented_item','8.2.7.2.5. Descrição: Ethernet 10G 2P X710 Adapter / Ethernet Converged Network Adapter X710').
et_provenance('c160_2022_et_00153','et_ocs_160_2022',paragraphs([153])).
et_provenance_page('c160_2022_et_00153','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00153','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00154','ET 8.2.7.2.6','8.2.7.2.6. Tipo do dispositivo: PCIDevice').
clause_of('c160_2022_et_00154','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',154,'8.2.7.2.6. Tipo do dispositivo: PCIDevice').
et_source_item('et_ocs_160_2022',154,'8.2.7.2.6').
et_source_location('et_ocs_160_2022',154,pages([31])).
et_specification('et_ocs_160_2022',154,'datacenter_server_technical_support','documented_item','8.2.7.2.6. Tipo do dispositivo: PCIDevice').
et_provenance('c160_2022_et_00154','et_ocs_160_2022',paragraphs([154])).
et_provenance_page('c160_2022_et_00154','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00154','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00155','ET 8.2.7.2.7','8.2.7.2.7. Fabricante: Intel Corporation').
clause_of('c160_2022_et_00155','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',155,'8.2.7.2.7. Fabricante: Intel Corporation').
et_source_item('et_ocs_160_2022',155,'8.2.7.2.7').
et_source_location('et_ocs_160_2022',155,pages([31])).
et_specification('et_ocs_160_2022',155,'datacenter_server_technical_support','documented_item','8.2.7.2.7. Fabricante: Intel Corporation').
et_provenance('c160_2022_et_00155','et_ocs_160_2022',paragraphs([155])).
et_provenance_page('c160_2022_et_00155','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00155','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00156','ET 8.2.7.2.8','8.2.7.2.8. Tipo de slot: PCI Express Gen 3 x16').
clause_of('c160_2022_et_00156','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',156,'8.2.7.2.8. Tipo de slot: PCI Express Gen 3 x16').
et_source_item('et_ocs_160_2022',156,'8.2.7.2.8').
et_source_location('et_ocs_160_2022',156,pages([31])).
et_specification('et_ocs_160_2022',156,'datacenter_server_technical_support','documented_item','8.2.7.2.8. Tipo de slot: PCI Express Gen 3 x16').
et_provenance('c160_2022_et_00156','et_ocs_160_2022',paragraphs([156])).
et_provenance_page('c160_2022_et_00156','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00156','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00157','ET 8.2.7.3','8.2.7.3. Quatro (4) dispositivos FIBRE CHANNEL').
clause_of('c160_2022_et_00157','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',157,'8.2.7.3. Quatro (4) dispositivos FIBRE CHANNEL').
et_source_item('et_ocs_160_2022',157,'8.2.7.3').
et_source_location('et_ocs_160_2022',157,pages([31])).
et_specification('et_ocs_160_2022',157,'datacenter_server_technical_support','documented_item','8.2.7.3. Quatro (4) dispositivos FIBRE CHANNEL').
et_provenance('c160_2022_et_00157','et_ocs_160_2022',paragraphs([157])).
et_provenance_page('c160_2022_et_00157','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00157','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00158','ET 8.2.7.3.1','8.2.7.3.1. Fibre Channel in Slot 2 Port 1 - PCI Device').
clause_of('c160_2022_et_00158','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',158,'8.2.7.3.1. Fibre Channel in Slot 2 Port 1 - PCI Device').
et_source_item('et_ocs_160_2022',158,'8.2.7.3.1').
et_source_location('et_ocs_160_2022',158,pages([31])).
et_specification('et_ocs_160_2022',158,'datacenter_server_technical_support','documented_item','8.2.7.3.1. Fibre Channel in Slot 2 Port 1 - PCI Device').
et_provenance('c160_2022_et_00158','et_ocs_160_2022',paragraphs([158])).
et_provenance_page('c160_2022_et_00158','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00158','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00159','ET 8.2.7.3.2','8.2.7.3.2. Fibre Channel in Slot 2 Port 2 - PCI Device').
clause_of('c160_2022_et_00159','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',159,'8.2.7.3.2. Fibre Channel in Slot 2 Port 2 - PCI Device').
et_source_item('et_ocs_160_2022',159,'8.2.7.3.2').
et_source_location('et_ocs_160_2022',159,pages([31])).
et_specification('et_ocs_160_2022',159,'datacenter_server_technical_support','documented_item','8.2.7.3.2. Fibre Channel in Slot 2 Port 2 - PCI Device').
et_provenance('c160_2022_et_00159','et_ocs_160_2022',paragraphs([159])).
et_provenance_page('c160_2022_et_00159','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00159','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00160','ET 8.2.7.3.3','8.2.7.3.3. Fibre Channel in Slot 3 Port 1 - PCI Device').
clause_of('c160_2022_et_00160','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',160,'8.2.7.3.3. Fibre Channel in Slot 3 Port 1 - PCI Device').
et_source_item('et_ocs_160_2022',160,'8.2.7.3.3').
et_source_location('et_ocs_160_2022',160,pages([31])).
et_specification('et_ocs_160_2022',160,'datacenter_server_technical_support','documented_item','8.2.7.3.3. Fibre Channel in Slot 3 Port 1 - PCI Device').
et_provenance('c160_2022_et_00160','et_ocs_160_2022',paragraphs([160])).
et_provenance_page('c160_2022_et_00160','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00160','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00161','ET 8.2.7.3.4','8.2.7.3.4. Fibre Channel in Slot 3 Port 2 - PCI Device').
clause_of('c160_2022_et_00161','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',161,'8.2.7.3.4. Fibre Channel in Slot 3 Port 2 - PCI Device').
et_source_item('et_ocs_160_2022',161,'8.2.7.3.4').
et_source_location('et_ocs_160_2022',161,pages([31])).
et_specification('et_ocs_160_2022',161,'datacenter_server_technical_support','documented_item','8.2.7.3.4. Fibre Channel in Slot 3 Port 2 - PCI Device').
et_provenance('c160_2022_et_00161','et_ocs_160_2022',paragraphs([161])).
et_provenance_page('c160_2022_et_00161','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00161','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00162','ET 8.2.8','8.2.8. Descrição:QLE2562 PCI Express to 8Gb FC Dual Channel - QLogic 2562 Dual Port 8Gb Fibre Channel HBA, PCIe Full Height').
clause_of('c160_2022_et_00162','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',162,'8.2.8. Descrição:QLE2562 PCI Express to 8Gb FC Dual Channel - QLogic 2562 Dual Port 8Gb Fibre Channel HBA, PCIe Full Height').
et_source_item('et_ocs_160_2022',162,'8.2.8').
et_source_location('et_ocs_160_2022',162,pages([31])).
et_specification('et_ocs_160_2022',162,'datacenter_server_technical_support','documented_item','8.2.8. Descrição:QLE2562 PCI Express to 8Gb FC Dual Channel - QLogic 2562 Dual Port 8Gb Fibre Channel HBA, PCIe Full Height').
et_provenance('c160_2022_et_00162','et_ocs_160_2022',paragraphs([162])).
et_provenance_page('c160_2022_et_00162','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00162','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00163','ET 8.2.8.1.1','8.2.8.1.1. Tipo do dispositivo: PCIDevice').
clause_of('c160_2022_et_00163','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',163,'8.2.8.1.1. Tipo do dispositivo: PCIDevice').
et_source_item('et_ocs_160_2022',163,'8.2.8.1.1').
et_source_location('et_ocs_160_2022',163,pages([31])).
et_specification('et_ocs_160_2022',163,'datacenter_server_technical_support','documented_item','8.2.8.1.1. Tipo do dispositivo: PCIDevice').
et_provenance('c160_2022_et_00163','et_ocs_160_2022',paragraphs([163])).
et_provenance_page('c160_2022_et_00163','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00163','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00164','ET 8.2.8.1.2','8.2.8.1.2. Fabricante: QLogic Corp.').
clause_of('c160_2022_et_00164','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',164,'8.2.8.1.2. Fabricante: QLogic Corp.').
et_source_item('et_ocs_160_2022',164,'8.2.8.1.2').
et_source_location('et_ocs_160_2022',164,pages([31])).
et_specification('et_ocs_160_2022',164,'datacenter_server_technical_support','documented_item','8.2.8.1.2. Fabricante: QLogic Corp.').
et_provenance('c160_2022_et_00164','et_ocs_160_2022',paragraphs([164])).
et_provenance_page('c160_2022_et_00164','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00164','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00165','ET 8.2.8.1.3','8.2.8.1.3. Tipo de slot: PCI Express Gen 3 x16').
clause_of('c160_2022_et_00165','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',165,'8.2.8.1.3. Tipo de slot: PCI Express Gen 3 x16').
et_source_item('et_ocs_160_2022',165,'8.2.8.1.3').
et_source_location('et_ocs_160_2022',165,pages([31])).
et_specification('et_ocs_160_2022',165,'datacenter_server_technical_support','documented_item','8.2.8.1.3. Tipo de slot: PCI Express Gen 3 x16').
et_provenance('c160_2022_et_00165','et_ocs_160_2022',paragraphs([165])).
et_provenance_page('c160_2022_et_00165','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00165','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00166','ET 8.2.9','8.2.9. Dois discos do tipo SSD do fabricante TOSHIBA modelo PX05SMB040Y com 372 GB cada estão organizados em 3 Logical drives com capacidade de 256, 20 e 96 GB em RAID Level RAID1.').
clause_of('c160_2022_et_00166','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',166,'8.2.9. Dois discos do tipo SSD do fabricante TOSHIBA modelo PX05SMB040Y com 372 GB cada estão organizados em 3 Logical drives com capacidade de 256, 20 e 96 GB em RAID Level RAID1.').
et_source_item('et_ocs_160_2022',166,'8.2.9').
et_source_location('et_ocs_160_2022',166,pages([31])).
et_specification('et_ocs_160_2022',166,'datacenter_server_technical_support','documented_item','8.2.9. Dois discos do tipo SSD do fabricante TOSHIBA modelo PX05SMB040Y com 372 GB cada estão organizados em 3 Logical drives com capacidade de 256, 20 e 96 GB em RAID Level RAID1.').
et_provenance('c160_2022_et_00166','et_ocs_160_2022',paragraphs([166])).
et_provenance_page('c160_2022_et_00166','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00166','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00167','ET 8.2.9.1','8.2.9.1. RAID Controller in Slot 6').
clause_of('c160_2022_et_00167','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',167,'8.2.9.1. RAID Controller in Slot 6').
et_source_item('et_ocs_160_2022',167,'8.2.9.1').
et_source_location('et_ocs_160_2022',167,pages([31])).
et_specification('et_ocs_160_2022',167,'datacenter_server_technical_support','documented_item','8.2.9.1. RAID Controller in Slot 6').
et_provenance('c160_2022_et_00167','et_ocs_160_2022',paragraphs([167])).
et_provenance_page('c160_2022_et_00167','et_ocs_160_2022',pages([31])).
et_clause_scope('c160_2022_et_00167','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00168','ET 8.2.9.1.1','8.2.9.1.1. Cachecade Capability:Cachecade Virtual Disk not supported').
clause_of('c160_2022_et_00168','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',168,'8.2.9.1.1. Cachecade Capability:Cachecade Virtual Disk not supported').
et_source_item('et_ocs_160_2022',168,'8.2.9.1.1').
et_source_location('et_ocs_160_2022',168,pages([32])).
et_specification('et_ocs_160_2022',168,'datacenter_server_technical_support','documented_item','8.2.9.1.1. Cachecade Capability:Cachecade Virtual Disk not supported').
et_provenance('c160_2022_et_00168','et_ocs_160_2022',paragraphs([168])).
et_provenance_page('c160_2022_et_00168','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00168','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00169','ET 8.2.9.1.2','8.2.9.1.2. CacheSizeInMB:8192 MB').
clause_of('c160_2022_et_00169','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',169,'8.2.9.1.2. CacheSizeInMB:8192 MB').
et_source_item('et_ocs_160_2022',169,'8.2.9.1.2').
et_source_location('et_ocs_160_2022',169,pages([32])).
et_specification('et_ocs_160_2022',169,'datacenter_server_technical_support','documented_item','8.2.9.1.2. CacheSizeInMB:8192 MB').
et_provenance('c160_2022_et_00169','et_ocs_160_2022',paragraphs([169])).
et_provenance_page('c160_2022_et_00169','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00169','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00170','ET 8.2.9.1.3','8.2.9.1.3. ConnectorCount:2').
clause_of('c160_2022_et_00170','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',170,'8.2.9.1.3. ConnectorCount:2').
et_source_item('et_ocs_160_2022',170,'8.2.9.1.3').
et_source_location('et_ocs_160_2022',170,pages([32])).
et_specification('et_ocs_160_2022',170,'datacenter_server_technical_support','documented_item','8.2.9.1.3. ConnectorCount:2').
et_provenance('c160_2022_et_00170','et_ocs_160_2022',paragraphs([170])).
et_provenance_page('c160_2022_et_00170','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00170','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00171','ET 8.2.9.1.4','8.2.9.1.4. DeviceCardDataBusWidth:8x or x8').
clause_of('c160_2022_et_00171','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',171,'8.2.9.1.4. DeviceCardDataBusWidth:8x or x8').
et_source_item('et_ocs_160_2022',171,'8.2.9.1.4').
et_source_location('et_ocs_160_2022',171,pages([32])).
et_specification('et_ocs_160_2022',171,'datacenter_server_technical_support','documented_item','8.2.9.1.4. DeviceCardDataBusWidth:8x or x8').
et_provenance('c160_2022_et_00171','et_ocs_160_2022',paragraphs([171])).
et_provenance_page('c160_2022_et_00171','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00171','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00172','ET 8.2.9.1.5','8.2.9.1.5. DeviceCardManufacturer:DELL').
clause_of('c160_2022_et_00172','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',172,'8.2.9.1.5. DeviceCardManufacturer:DELL').
et_source_item('et_ocs_160_2022',172,'8.2.9.1.5').
et_source_location('et_ocs_160_2022',172,pages([32])).
et_specification('et_ocs_160_2022',172,'datacenter_server_technical_support','documented_item','8.2.9.1.5. DeviceCardManufacturer:DELL').
et_provenance('c160_2022_et_00172','et_ocs_160_2022',paragraphs([172])).
et_provenance_page('c160_2022_et_00172','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00172','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00173','ET 8.2.9.1.6','8.2.9.1.6. DeviceCardSlotLength:LongLength').
clause_of('c160_2022_et_00173','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',173,'8.2.9.1.6. DeviceCardSlotLength:LongLength').
et_source_item('et_ocs_160_2022',173,'8.2.9.1.6').
et_source_location('et_ocs_160_2022',173,pages([32])).
et_specification('et_ocs_160_2022',173,'datacenter_server_technical_support','documented_item','8.2.9.1.6. DeviceCardSlotLength:LongLength').
et_provenance('c160_2022_et_00173','et_ocs_160_2022',paragraphs([173])).
et_provenance_page('c160_2022_et_00173','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00173','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00174','ET 8.2.9.1.7','8.2.9.1.7. DeviceCardSlotType:PCI Express Gen3 x16').
clause_of('c160_2022_et_00174','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',174,'8.2.9.1.7. DeviceCardSlotType:PCI Express Gen3 x16').
et_source_item('et_ocs_160_2022',174,'8.2.9.1.7').
et_source_location('et_ocs_160_2022',174,pages([32])).
et_specification('et_ocs_160_2022',174,'datacenter_server_technical_support','documented_item','8.2.9.1.7. DeviceCardSlotType:PCI Express Gen3 x16').
et_provenance('c160_2022_et_00174','et_ocs_160_2022',paragraphs([174])).
et_provenance_page('c160_2022_et_00174','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00174','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00175','ET 8.2.9.1.8','8.2.9.1.8. DeviceType:Controller').
clause_of('c160_2022_et_00175','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',175,'8.2.9.1.8. DeviceType:Controller').
et_source_item('et_ocs_160_2022',175,'8.2.9.1.8').
et_source_location('et_ocs_160_2022',175,pages([32])).
et_specification('et_ocs_160_2022',175,'datacenter_server_technical_support','documented_item','8.2.9.1.8. DeviceType:Controller').
et_provenance('c160_2022_et_00175','et_ocs_160_2022',paragraphs([175])).
et_provenance_page('c160_2022_et_00175','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00175','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00176','ET 8.2.9.2','8.2.9.2. RAID Controller in Slot 6 - PCI Device').
clause_of('c160_2022_et_00176','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',176,'8.2.9.2. RAID Controller in Slot 6 - PCI Device').
et_source_item('et_ocs_160_2022',176,'8.2.9.2').
et_source_location('et_ocs_160_2022',176,pages([32])).
et_specification('et_ocs_160_2022',176,'datacenter_server_technical_support','documented_item','8.2.9.2. RAID Controller in Slot 6 - PCI Device').
et_provenance('c160_2022_et_00176','et_ocs_160_2022',paragraphs([176])).
et_provenance_page('c160_2022_et_00176','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00176','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00177','ET 8.2.9.2.1','8.2.9.2.1. Description:PERC H740P Adapter').
clause_of('c160_2022_et_00177','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',177,'8.2.9.2.1. Description:PERC H740P Adapter').
et_source_item('et_ocs_160_2022',177,'8.2.9.2.1').
et_source_location('et_ocs_160_2022',177,pages([32])).
et_specification('et_ocs_160_2022',177,'datacenter_server_technical_support','documented_item','8.2.9.2.1. Description:PERC H740P Adapter').
et_provenance('c160_2022_et_00177','et_ocs_160_2022',paragraphs([177])).
et_provenance_page('c160_2022_et_00177','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00177','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00178','ET 8.2.9.2.2','8.2.9.2.2. DeviceType:PCIDevice').
clause_of('c160_2022_et_00178','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',178,'8.2.9.2.2. DeviceType:PCIDevice').
et_source_item('et_ocs_160_2022',178,'8.2.9.2.2').
et_source_location('et_ocs_160_2022',178,pages([32])).
et_specification('et_ocs_160_2022',178,'datacenter_server_technical_support','documented_item','8.2.9.2.2. DeviceType:PCIDevice').
et_provenance('c160_2022_et_00178','et_ocs_160_2022',paragraphs([178])).
et_provenance_page('c160_2022_et_00178','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00178','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00179','ET 8.2.9.2.3','8.2.9.2.3. Manufacturer:Broadcom / LSI').
clause_of('c160_2022_et_00179','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',179,'8.2.9.2.3. Manufacturer:Broadcom / LSI').
et_source_item('et_ocs_160_2022',179,'8.2.9.2.3').
et_source_location('et_ocs_160_2022',179,pages([32])).
et_specification('et_ocs_160_2022',179,'datacenter_server_technical_support','documented_item','8.2.9.2.3. Manufacturer:Broadcom / LSI').
et_provenance('c160_2022_et_00179','et_ocs_160_2022',paragraphs([179])).
et_provenance_page('c160_2022_et_00179','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00179','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00180','ET 8.2.9.2.4','8.2.9.2.4. SlotLength:Long Length').
clause_of('c160_2022_et_00180','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',180,'8.2.9.2.4. SlotLength:Long Length').
et_source_item('et_ocs_160_2022',180,'8.2.9.2.4').
et_source_location('et_ocs_160_2022',180,pages([32])).
et_specification('et_ocs_160_2022',180,'datacenter_server_technical_support','documented_item','8.2.9.2.4. SlotLength:Long Length').
et_provenance('c160_2022_et_00180','et_ocs_160_2022',paragraphs([180])).
et_provenance_page('c160_2022_et_00180','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00180','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00181','ET 8.2.9.2.5','8.2.9.2.5. SlotType:PCI Express Gen 3 x16').
clause_of('c160_2022_et_00181','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',181,'8.2.9.2.5. SlotType:PCI Express Gen 3 x16').
et_source_item('et_ocs_160_2022',181,'8.2.9.2.5').
et_source_location('et_ocs_160_2022',181,pages([32])).
et_specification('et_ocs_160_2022',181,'datacenter_server_technical_support','documented_item','8.2.9.2.5. SlotType:PCI Express Gen 3 x16').
et_provenance('c160_2022_et_00181','et_ocs_160_2022',paragraphs([181])).
et_provenance_page('c160_2022_et_00181','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00181','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00182','ET 8.2.9.3','8.2.9.3. Virtual Disks 0, 1 and 2 on RAID Controller').
clause_of('c160_2022_et_00182','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',182,'8.2.9.3. Virtual Disks 0, 1 and 2 on RAID Controller').
et_source_item('et_ocs_160_2022',182,'8.2.9.3').
et_source_location('et_ocs_160_2022',182,pages([32])).
et_specification('et_ocs_160_2022',182,'datacenter_server_technical_support','documented_item','8.2.9.3. Virtual Disks 0, 1 and 2 on RAID Controller').
et_provenance('c160_2022_et_00182','et_ocs_160_2022',paragraphs([182])).
et_provenance_page('c160_2022_et_00182','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00182','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00183','ET 8.2.9.3.1','8.2.9.3.1. DeviceType:VirtualDisk').
clause_of('c160_2022_et_00183','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',183,'8.2.9.3.1. DeviceType:VirtualDisk').
et_source_item('et_ocs_160_2022',183,'8.2.9.3.1').
et_source_location('et_ocs_160_2022',183,pages([32])).
et_specification('et_ocs_160_2022',183,'datacenter_server_technical_support','documented_item','8.2.9.3.1. DeviceType:VirtualDisk').
et_provenance('c160_2022_et_00183','et_ocs_160_2022',paragraphs([183])).
et_provenance_page('c160_2022_et_00183','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00183','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00184','ET 8.2.9.3.2','8.2.9.3.2. MediaType:Solid State Drive').
clause_of('c160_2022_et_00184','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',184,'8.2.9.3.2. MediaType:Solid State Drive').
et_source_item('et_ocs_160_2022',184,'8.2.9.3.2').
et_source_location('et_ocs_160_2022',184,pages([32])).
et_specification('et_ocs_160_2022',184,'datacenter_server_technical_support','documented_item','8.2.9.3.2. MediaType:Solid State Drive').
et_provenance('c160_2022_et_00184','et_ocs_160_2022',paragraphs([184])).
et_provenance_page('c160_2022_et_00184','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00184','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00185','ET 8.2.9.3.3','8.2.9.3.3. RAIDTypes:RAID1').
clause_of('c160_2022_et_00185','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',185,'8.2.9.3.3. RAIDTypes:RAID1').
et_source_item('et_ocs_160_2022',185,'8.2.9.3.3').
et_source_location('et_ocs_160_2022',185,pages([32])).
et_specification('et_ocs_160_2022',185,'datacenter_server_technical_support','documented_item','8.2.9.3.3. RAIDTypes:RAID1').
et_provenance('c160_2022_et_00185','et_ocs_160_2022',paragraphs([185])).
et_provenance_page('c160_2022_et_00185','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00185','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00186','ET 8.3','8.3. Informações adicionais podem ser obtidas com o service tag no site do fabricante (https://www.dell.com/support/kbdoc/pt-br/000125283/como-verificar-a- configura%C3%A7%C3%A3o-de-sistema-no-seu-sistema-dell). MODELO: DELL POWEREDGE R905').
clause_of('c160_2022_et_00186','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',186,'8.3. Informações adicionais podem ser obtidas com o service tag no site do fabricante (https://www.dell.com/support/kbdoc/pt-br/000125283/como-verificar-a- configura%C3%A7%C3%A3o-de-sistema-no-seu-sistema-dell). MODELO: DELL POWEREDGE R905').
et_source_item('et_ocs_160_2022',186,'8.3').
et_source_location('et_ocs_160_2022',186,pages([32])).
et_specification('et_ocs_160_2022',186,'datacenter_server_technical_support','documented_item','8.3. Informações adicionais podem ser obtidas com o service tag no site do fabricante (https://www.dell.com/support/kbdoc/pt-br/000125283/como-verificar-a- configura%C3%A7%C3%A3o-de-sistema-no-seu-sistema-dell). MODELO: DELL POWEREDGE R905').
et_provenance('c160_2022_et_00186','et_ocs_160_2022',paragraphs([186])).
et_provenance_page('c160_2022_et_00186','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00186','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00187','ET 8.4','8.4. 30 servidores DELL POWEREDGE R905 possuem 4 discos físicos que totalizam 1,09 TB.').
clause_of('c160_2022_et_00187','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',187,'8.4. 30 servidores DELL POWEREDGE R905 possuem 4 discos físicos que totalizam 1,09 TB.').
et_source_item('et_ocs_160_2022',187,'8.4').
et_source_location('et_ocs_160_2022',187,pages([32])).
et_specification('et_ocs_160_2022',187,'datacenter_server_technical_support','documented_item','8.4. 30 servidores DELL POWEREDGE R905 possuem 4 discos físicos que totalizam 1,09 TB.').
et_provenance('c160_2022_et_00187','et_ocs_160_2022',paragraphs([187])).
et_provenance_page('c160_2022_et_00187','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00187','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00188','ET 8.5','8.5. 3 servidores DELL POWEREDGE R905 possuem 6 discos físicos que totalizam 1,63 TB. Os números seriais dos respectivos servidores são D1R0FN1, CSFGFN1 e 33R0FN1 e podem ser vistos no item 20.').
clause_of('c160_2022_et_00188','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',188,'8.5. 3 servidores DELL POWEREDGE R905 possuem 6 discos físicos que totalizam 1,63 TB. Os números seriais dos respectivos servidores são D1R0FN1, CSFGFN1 e 33R0FN1 e podem ser vistos no item 20.').
et_source_item('et_ocs_160_2022',188,'8.5').
et_source_location('et_ocs_160_2022',188,pages([32])).
et_specification('et_ocs_160_2022',188,'datacenter_server_technical_support','documented_item','8.5. 3 servidores DELL POWEREDGE R905 possuem 6 discos físicos que totalizam 1,63 TB. Os números seriais dos respectivos servidores são D1R0FN1, CSFGFN1 e 33R0FN1 e podem ser vistos no item 20.').
et_provenance('c160_2022_et_00188','et_ocs_160_2022',paragraphs([188])).
et_provenance_page('c160_2022_et_00188','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00188','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00189','ET 8.6','8.6. As informações descritas abaixo foram obtidas a partir da iDRAC:').
clause_of('c160_2022_et_00189','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',189,'8.6. As informações descritas abaixo foram obtidas a partir da iDRAC:').
et_source_item('et_ocs_160_2022',189,'8.6').
et_source_location('et_ocs_160_2022',189,pages([32])).
et_specification('et_ocs_160_2022',189,'datacenter_server_technical_support','documented_item','8.6. As informações descritas abaixo foram obtidas a partir da iDRAC:').
et_provenance('c160_2022_et_00189','et_ocs_160_2022',paragraphs([189])).
et_provenance_page('c160_2022_et_00189','et_ocs_160_2022',pages([32])).
et_clause_scope('c160_2022_et_00189','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00190','ET 8.6.1','8.6.1. Modelo Dell POWEREDGE R905, com Six-Core AMD Opteron(tm) Processor 8435 CPU @ 2.593GHz, 24 Logical Processors , 12 interfaces de rede e 256 GB de memória.').
clause_of('c160_2022_et_00190','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',190,'8.6.1. Modelo Dell POWEREDGE R905, com Six-Core AMD Opteron(tm) Processor 8435 CPU @ 2.593GHz, 24 Logical Processors , 12 interfaces de rede e 256 GB de memória.').
et_source_item('et_ocs_160_2022',190,'8.6.1').
et_source_location('et_ocs_160_2022',190,pages([33])).
et_specification('et_ocs_160_2022',190,'datacenter_server_technical_support','documented_item','8.6.1. Modelo Dell POWEREDGE R905, com Six-Core AMD Opteron(tm) Processor 8435 CPU @ 2.593GHz, 24 Logical Processors , 12 interfaces de rede e 256 GB de memória.').
et_provenance('c160_2022_et_00190','et_ocs_160_2022',paragraphs([190])).
et_provenance_page('c160_2022_et_00190','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00190','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00191','ET 8.6.1.1','8.6.1.1. Processor Type: Six-Core AMD Opteron(tm) Processor 8435 - 6x512K Cache, HT3,PPB.').
clause_of('c160_2022_et_00191','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',191,'8.6.1.1. Processor Type: Six-Core AMD Opteron(tm) Processor 8435 - 6x512K Cache, HT3,PPB.').
et_source_item('et_ocs_160_2022',191,'8.6.1.1').
et_source_location('et_ocs_160_2022',191,pages([33])).
et_specification('et_ocs_160_2022',191,'datacenter_server_technical_support','documented_item','8.6.1.1. Processor Type: Six-Core AMD Opteron(tm) Processor 8435 - 6x512K Cache, HT3,PPB.').
et_provenance('c160_2022_et_00191','et_ocs_160_2022',paragraphs([191])).
et_provenance_page('c160_2022_et_00191','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00191','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00192','ET 8.6.1.2','8.6.1.2. CPU Cores: 24 CPUs x 2.59 GHz. 4 Sockets, 6 Cores per Socket and 24 logical Processors.').
clause_of('c160_2022_et_00192','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',192,'8.6.1.2. CPU Cores: 24 CPUs x 2.59 GHz. 4 Sockets, 6 Cores per Socket and 24 logical Processors.').
et_source_item('et_ocs_160_2022',192,'8.6.1.2').
et_source_location('et_ocs_160_2022',192,pages([33])).
et_specification('et_ocs_160_2022',192,'datacenter_server_technical_support','documented_item','8.6.1.2. CPU Cores: 24 CPUs x 2.59 GHz. 4 Sockets, 6 Cores per Socket and 24 logical Processors.').
et_provenance('c160_2022_et_00192','et_ocs_160_2022',paragraphs([192])).
et_provenance_page('c160_2022_et_00192','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00192','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00193','ET 8.6.1.3','8.6.1.3. 256GB Memory, 32X8GB, 667MHz').
clause_of('c160_2022_et_00193','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',193,'8.6.1.3. 256GB Memory, 32X8GB, 667MHz').
et_source_item('et_ocs_160_2022',193,'8.6.1.3').
et_source_location('et_ocs_160_2022',193,pages([33])).
et_specification('et_ocs_160_2022',193,'datacenter_server_technical_support','documented_item','8.6.1.3. 256GB Memory, 32X8GB, 667MHz').
et_provenance('c160_2022_et_00193','et_ocs_160_2022',paragraphs([193])).
et_provenance_page('c160_2022_et_00193','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00193','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00194','ET 8.6.1.4','8.6.1.4. DVD-ROM Drive, Internal, SATA').
clause_of('c160_2022_et_00194','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',194,'8.6.1.4. DVD-ROM Drive, Internal, SATA').
et_source_item('et_ocs_160_2022',194,'8.6.1.4').
et_source_location('et_ocs_160_2022',194,pages([33])).
et_specification('et_ocs_160_2022',194,'datacenter_server_technical_support','documented_item','8.6.1.4. DVD-ROM Drive, Internal, SATA').
et_provenance('c160_2022_et_00194','et_ocs_160_2022',paragraphs([194])).
et_provenance_page('c160_2022_et_00194','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00194','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00195','ET 8.6.1.5','8.6.1.5. 1X8 SAS Backplane, for 2.5 Inch SAS Hard Drives only POWEREDGE R905').
clause_of('c160_2022_et_00195','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',195,'8.6.1.5. 1X8 SAS Backplane, for 2.5 Inch SAS Hard Drives only POWEREDGE R905').
et_source_item('et_ocs_160_2022',195,'8.6.1.5').
et_source_location('et_ocs_160_2022',195,pages([33])).
et_specification('et_ocs_160_2022',195,'datacenter_server_technical_support','documented_item','8.6.1.5. 1X8 SAS Backplane, for 2.5 Inch SAS Hard Drives only POWEREDGE R905').
et_provenance('c160_2022_et_00195','et_ocs_160_2022',paragraphs([195])).
et_provenance_page('c160_2022_et_00195','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00195','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00196','ET 8.6.1.6','8.6.1.6. PERC6i SAS RAID Controller Internal with Battery Qlogic 2462 Dual Channel 4GB Optical Fiber Channel HBA PCI-E Card').
clause_of('c160_2022_et_00196','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',196,'8.6.1.6. PERC6i SAS RAID Controller Internal with Battery Qlogic 2462 Dual Channel 4GB Optical Fiber Channel HBA PCI-E Card').
et_source_item('et_ocs_160_2022',196,'8.6.1.6').
et_source_location('et_ocs_160_2022',196,pages([33])).
et_specification('et_ocs_160_2022',196,'datacenter_server_technical_support','documented_item','8.6.1.6. PERC6i SAS RAID Controller Internal with Battery Qlogic 2462 Dual Channel 4GB Optical Fiber Channel HBA PCI-E Card').
et_provenance('c160_2022_et_00196','et_ocs_160_2022',paragraphs([196])).
et_provenance_page('c160_2022_et_00196','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00196','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00197','ET 8.6.1.7','8.6.1.7. 4x Broadcom NetXtreme II 5708 1GbE Onboard NICs with TOE').
clause_of('c160_2022_et_00197','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',197,'8.6.1.7. 4x Broadcom NetXtreme II 5708 1GbE Onboard NICs with TOE').
et_source_item('et_ocs_160_2022',197,'8.6.1.7').
et_source_location('et_ocs_160_2022',197,pages([33])).
et_specification('et_ocs_160_2022',197,'datacenter_server_technical_support','documented_item','8.6.1.7. 4x Broadcom NetXtreme II 5708 1GbE Onboard NICs with TOE').
et_provenance('c160_2022_et_00197','et_ocs_160_2022',paragraphs([197])).
et_provenance_page('c160_2022_et_00197','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00197','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00198','ET 8.6.2','8.6.2. 4x 300GB 10K RPM Serial-Attach SCSI 3Gbps 2.5-in HotPlug Hard Drive (NÚMERO DE PEÇA: C975M HD, 300G, SAS, 10K, 2.5, SGT, FRFLY)').
clause_of('c160_2022_et_00198','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',198,'8.6.2. 4x 300GB 10K RPM Serial-Attach SCSI 3Gbps 2.5-in HotPlug Hard Drive (NÚMERO DE PEÇA: C975M HD, 300G, SAS, 10K, 2.5, SGT, FRFLY)').
et_source_item('et_ocs_160_2022',198,'8.6.2').
et_source_location('et_ocs_160_2022',198,pages([33])).
et_specification('et_ocs_160_2022',198,'datacenter_server_technical_support','documented_item','8.6.2. 4x 300GB 10K RPM Serial-Attach SCSI 3Gbps 2.5-in HotPlug Hard Drive (NÚMERO DE PEÇA: C975M HD, 300G, SAS, 10K, 2.5, SGT, FRFLY)').
et_provenance('c160_2022_et_00198','et_ocs_160_2022',paragraphs([198])).
et_provenance_page('c160_2022_et_00198','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00198','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00199','ET 8.6.3','8.6.3. Interface de rede QLogic Corporation QLogic NetXtreme II BCM5708 1000Base-T, adapter (VNICs 0, 1, 2 e 3)').
clause_of('c160_2022_et_00199','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',199,'8.6.3. Interface de rede QLogic Corporation QLogic NetXtreme II BCM5708 1000Base-T, adapter (VNICs 0, 1, 2 e 3)').
et_source_item('et_ocs_160_2022',199,'8.6.3').
et_source_location('et_ocs_160_2022',199,pages([33])).
et_specification('et_ocs_160_2022',199,'datacenter_server_technical_support','documented_item','8.6.3. Interface de rede QLogic Corporation QLogic NetXtreme II BCM5708 1000Base-T, adapter (VNICs 0, 1, 2 e 3)').
et_provenance('c160_2022_et_00199','et_ocs_160_2022',paragraphs([199])).
et_provenance_page('c160_2022_et_00199','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00199','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00200','ET 8.6.4','8.6.4. 2 placas de rede com 4 portas cada modelo Intel Corporation PRO/1000 PF Quad Port Server adapter (VNICs 4, 5, 6, 7, 8, 9, 10 e 11)').
clause_of('c160_2022_et_00200','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',200,'8.6.4. 2 placas de rede com 4 portas cada modelo Intel Corporation PRO/1000 PF Quad Port Server adapter (VNICs 4, 5, 6, 7, 8, 9, 10 e 11)').
et_source_item('et_ocs_160_2022',200,'8.6.4').
et_source_location('et_ocs_160_2022',200,pages([33])).
et_specification('et_ocs_160_2022',200,'datacenter_server_technical_support','documented_item','8.6.4. 2 placas de rede com 4 portas cada modelo Intel Corporation PRO/1000 PF Quad Port Server adapter (VNICs 4, 5, 6, 7, 8, 9, 10 e 11)').
et_provenance('c160_2022_et_00200','et_ocs_160_2022',paragraphs([200])).
et_provenance_page('c160_2022_et_00200','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00200','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00201','ET 8.7','8.7. Informações adicionais podem ser obtidas com o service tag no site do fabricante (https://www.dell.com/support/kbdoc/pt-br/000125283/como-verificar-a- configura%C3%A7%C3%A3o-de-sistema-no-seu-sistema-dell).').
clause_of('c160_2022_et_00201','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',201,'8.7. Informações adicionais podem ser obtidas com o service tag no site do fabricante (https://www.dell.com/support/kbdoc/pt-br/000125283/como-verificar-a- configura%C3%A7%C3%A3o-de-sistema-no-seu-sistema-dell).').
et_source_item('et_ocs_160_2022',201,'8.7').
et_source_location('et_ocs_160_2022',201,pages([33])).
et_specification('et_ocs_160_2022',201,'datacenter_server_technical_support','documented_item','8.7. Informações adicionais podem ser obtidas com o service tag no site do fabricante (https://www.dell.com/support/kbdoc/pt-br/000125283/como-verificar-a- configura%C3%A7%C3%A3o-de-sistema-no-seu-sistema-dell).').
et_provenance('c160_2022_et_00201','et_ocs_160_2022',paragraphs([201])).
et_provenance_page('c160_2022_et_00201','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00201','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00202','ET 8.8','8.8. As listagens contendo o número de série dos equipamentos podem ser localizadas nos itens 19 e 20 e podem ser utilizadas para consultar o site do fabricante para obtenção de detalhes sobre características, drivers, modelos, manuais de configuração, operação e instalação dos equipamentos.').
clause_of('c160_2022_et_00202','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',202,'8.8. As listagens contendo o número de série dos equipamentos podem ser localizadas nos itens 19 e 20 e podem ser utilizadas para consultar o site do fabricante para obtenção de detalhes sobre características, drivers, modelos, manuais de configuração, operação e instalação dos equipamentos.').
et_source_item('et_ocs_160_2022',202,'8.8').
et_source_location('et_ocs_160_2022',202,pages([33])).
et_specification('et_ocs_160_2022',202,'datacenter_server_technical_support','documented_item','8.8. As listagens contendo o número de série dos equipamentos podem ser localizadas nos itens 19 e 20 e podem ser utilizadas para consultar o site do fabricante para obtenção de detalhes sobre características, drivers, modelos, manuais de configuração, operação e instalação dos equipamentos.').
et_provenance('c160_2022_et_00202','et_ocs_160_2022',paragraphs([202])).
et_provenance_page('c160_2022_et_00202','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00202','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00203','ET 8.9','8.9. O Serviço de Suporte Técnico dos servidores DELL POWEREDGE, item II do objeto, será realizada somente nas unidades funcionais Rio-DC1 e Rio-DC2.').
clause_of('c160_2022_et_00203','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',203,'8.9. O Serviço de Suporte Técnico dos servidores DELL POWEREDGE, item II do objeto, será realizada somente nas unidades funcionais Rio-DC1 e Rio-DC2.').
et_source_item('et_ocs_160_2022',203,'8.9').
et_source_location('et_ocs_160_2022',203,pages([33])).
et_specification('et_ocs_160_2022',203,'datacenter_server_technical_support','documented_item','8.9. O Serviço de Suporte Técnico dos servidores DELL POWEREDGE, item II do objeto, será realizada somente nas unidades funcionais Rio-DC1 e Rio-DC2.').
et_provenance('c160_2022_et_00203','et_ocs_160_2022',paragraphs([203])).
et_provenance_page('c160_2022_et_00203','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00203','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00204','ET 9','9. SERVIÇO DE SUPORTE TÉCNICO').
clause_of('c160_2022_et_00204','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',204,'9. SERVIÇO DE SUPORTE TÉCNICO').
et_source_item('et_ocs_160_2022',204,'9').
et_source_location('et_ocs_160_2022',204,pages([33])).
et_specification('et_ocs_160_2022',204,'datacenter_server_technical_support','documented_item','9. SERVIÇO DE SUPORTE TÉCNICO').
et_provenance('c160_2022_et_00204','et_ocs_160_2022',paragraphs([204])).
et_provenance_page('c160_2022_et_00204','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00204','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00205','ET 9.1','9.1. Não há obrigatoriedade de contratação do suporte oficial do fabricante pela CONTRATADA.').
clause_of('c160_2022_et_00205','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',205,'9.1. Não há obrigatoriedade de contratação do suporte oficial do fabricante pela CONTRATADA.').
et_source_item('et_ocs_160_2022',205,'9.1').
et_source_location('et_ocs_160_2022',205,pages([33])).
et_specification('et_ocs_160_2022',205,'datacenter_server_technical_support','documented_item','9.1. Não há obrigatoriedade de contratação do suporte oficial do fabricante pela CONTRATADA.').
et_provenance('c160_2022_et_00205','et_ocs_160_2022',paragraphs([205])).
et_provenance_page('c160_2022_et_00205','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00205','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00206','ET 9.2','9.2. São obrigações do serviço de suporte Técnico:').
clause_of('c160_2022_et_00206','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',206,'9.2. São obrigações do serviço de suporte Técnico:').
et_source_item('et_ocs_160_2022',206,'9.2').
et_source_location('et_ocs_160_2022',206,pages([33])).
et_specification('et_ocs_160_2022',206,'datacenter_server_technical_support','documented_item','9.2. São obrigações do serviço de suporte Técnico:').
et_provenance('c160_2022_et_00206','et_ocs_160_2022',paragraphs([206])).
et_provenance_page('c160_2022_et_00206','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00206','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00207','ET 9.2.1','9.2.1. instalar atualizações, correções (patches) disponibilizadas publicamente pelo fabricante (incluindo firmwares) que integrem o equipamento;').
clause_of('c160_2022_et_00207','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',207,'9.2.1. instalar atualizações, correções (patches) disponibilizadas publicamente pelo fabricante (incluindo firmwares) que integrem o equipamento;').
et_source_item('et_ocs_160_2022',207,'9.2.1').
et_source_location('et_ocs_160_2022',207,pages([33])).
et_specification('et_ocs_160_2022',207,'datacenter_server_technical_support','documented_item','9.2.1. instalar atualizações, correções (patches) disponibilizadas publicamente pelo fabricante (incluindo firmwares) que integrem o equipamento;').
et_provenance('c160_2022_et_00207','et_ocs_160_2022',paragraphs([207])).
et_provenance_page('c160_2022_et_00207','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_et_00207','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00208','ET 9.2.2','9.2.2. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades, tanto dos hardwares quanto dos softwares envolvidos na administração dos equipamentos;').
clause_of('c160_2022_et_00208','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',208,'9.2.2. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades, tanto dos hardwares quanto dos softwares envolvidos na administração dos equipamentos;').
et_source_item('et_ocs_160_2022',208,'9.2.2').
et_source_location('et_ocs_160_2022',208,pages([34])).
et_specification('et_ocs_160_2022',208,'datacenter_server_technical_support','documented_item','9.2.2. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades, tanto dos hardwares quanto dos softwares envolvidos na administração dos equipamentos;').
et_provenance('c160_2022_et_00208','et_ocs_160_2022',paragraphs([208])).
et_provenance_page('c160_2022_et_00208','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_et_00208','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00209','ET 9.2.3','9.2.3. comunicar ao BNDES a descoberta de problemas, bugs, ou limitações em qualquer componente do item ofertado;').
clause_of('c160_2022_et_00209','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',209,'9.2.3. comunicar ao BNDES a descoberta de problemas, bugs, ou limitações em qualquer componente do item ofertado;').
et_source_item('et_ocs_160_2022',209,'9.2.3').
et_source_location('et_ocs_160_2022',209,pages([34])).
et_specification('et_ocs_160_2022',209,'datacenter_server_technical_support','documented_item','9.2.3. comunicar ao BNDES a descoberta de problemas, bugs, ou limitações em qualquer componente do item ofertado;').
et_provenance('c160_2022_et_00209','et_ocs_160_2022',paragraphs([209])).
et_provenance_page('c160_2022_et_00209','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_et_00209','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00210','ET 9.2.4','9.2.4. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades;').
clause_of('c160_2022_et_00210','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',210,'9.2.4. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades;').
et_source_item('et_ocs_160_2022',210,'9.2.4').
et_source_location('et_ocs_160_2022',210,pages([34])).
et_specification('et_ocs_160_2022',210,'datacenter_server_technical_support','documented_item','9.2.4. responder a dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades;').
et_provenance('c160_2022_et_00210','et_ocs_160_2022',paragraphs([210])).
et_provenance_page('c160_2022_et_00210','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_et_00210','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00211','ET 9.2.5','9.2.5. resolver quaisquer problemas de hardware;').
clause_of('c160_2022_et_00211','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',211,'9.2.5. resolver quaisquer problemas de hardware;').
et_source_item('et_ocs_160_2022',211,'9.2.5').
et_source_location('et_ocs_160_2022',211,pages([34])).
et_specification('et_ocs_160_2022',211,'datacenter_server_technical_support','documented_item','9.2.5. resolver quaisquer problemas de hardware;').
et_provenance('c160_2022_et_00211','et_ocs_160_2022',paragraphs([211])).
et_provenance_page('c160_2022_et_00211','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_et_00211','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00212','ET 9.2.6','9.2.6. instalar, atualizar e substituir peças, componentes quando da constatação de falhas ou defeitos nestes itens;').
clause_of('c160_2022_et_00212','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',212,'9.2.6. instalar, atualizar e substituir peças, componentes quando da constatação de falhas ou defeitos nestes itens;').
et_source_item('et_ocs_160_2022',212,'9.2.6').
et_source_location('et_ocs_160_2022',212,pages([34])).
et_specification('et_ocs_160_2022',212,'datacenter_server_technical_support','documented_item','9.2.6. instalar, atualizar e substituir peças, componentes quando da constatação de falhas ou defeitos nestes itens;').
et_provenance('c160_2022_et_00212','et_ocs_160_2022',paragraphs([212])).
et_provenance_page('c160_2022_et_00212','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_et_00212','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00213','ET 9.2.7','9.2.7. solucionar os chamados automáticos efetuados pelo equipamento, propondo a substituição de peças, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha;').
clause_of('c160_2022_et_00213','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',213,'9.2.7. solucionar os chamados automáticos efetuados pelo equipamento, propondo a substituição de peças, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha;').
et_source_item('et_ocs_160_2022',213,'9.2.7').
et_source_location('et_ocs_160_2022',213,pages([34])).
et_specification('et_ocs_160_2022',213,'datacenter_server_technical_support','documented_item','9.2.7. solucionar os chamados automáticos efetuados pelo equipamento, propondo a substituição de peças, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha;').
et_provenance('c160_2022_et_00213','et_ocs_160_2022',paragraphs([213])).
et_provenance_page('c160_2022_et_00213','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_et_00213','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00214','ET 9.2.8','9.2.8. orientar e acompanhar a execução de procedimentos de atualização de software e firmware do item ofertado;').
clause_of('c160_2022_et_00214','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',214,'9.2.8. orientar e acompanhar a execução de procedimentos de atualização de software e firmware do item ofertado;').
et_source_item('et_ocs_160_2022',214,'9.2.8').
et_source_location('et_ocs_160_2022',214,pages([34])).
et_specification('et_ocs_160_2022',214,'datacenter_server_technical_support','documented_item','9.2.8. orientar e acompanhar a execução de procedimentos de atualização de software e firmware do item ofertado;').
et_provenance('c160_2022_et_00214','et_ocs_160_2022',paragraphs([214])).
et_provenance_page('c160_2022_et_00214','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_et_00214','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00215','ET 9.2.9','9.2.9. instalação ou atualização de versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, já disponibilizados publicamente pelo fabricante da solução, nas instalações do BNDES.').
clause_of('c160_2022_et_00215','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',215,'9.2.9. instalação ou atualização de versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, já disponibilizados publicamente pelo fabricante da solução, nas instalações do BNDES.').
et_source_item('et_ocs_160_2022',215,'9.2.9').
et_source_location('et_ocs_160_2022',215,pages([34])).
et_specification('et_ocs_160_2022',215,'datacenter_server_technical_support','documented_item','9.2.9. instalação ou atualização de versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, já disponibilizados publicamente pelo fabricante da solução, nas instalações do BNDES.').
et_provenance('c160_2022_et_00215','et_ocs_160_2022',paragraphs([215])).
et_provenance_page('c160_2022_et_00215','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_et_00215','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00216','ET 9.2.10','9.2.10. caso seja necessária a substituição do equipamento ou de algum de seus componentes, a CONTRATADA poderá utilizar componentes novos ou recondicionados, com características iguais ou superiores, sem ônus adicionais para o BNDES, dentro do tempo de resposta estabelecido.').
clause_of('c160_2022_et_00216','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',216,'9.2.10. caso seja necessária a substituição do equipamento ou de algum de seus componentes, a CONTRATADA poderá utilizar componentes novos ou recondicionados, com características iguais ou superiores, sem ônus adicionais para o BNDES, dentro do tempo de resposta estabelecido.').
et_source_item('et_ocs_160_2022',216,'9.2.10').
et_source_location('et_ocs_160_2022',216,pages([34])).
et_specification('et_ocs_160_2022',216,'datacenter_server_technical_support','documented_item','9.2.10. caso seja necessária a substituição do equipamento ou de algum de seus componentes, a CONTRATADA poderá utilizar componentes novos ou recondicionados, com características iguais ou superiores, sem ônus adicionais para o BNDES, dentro do tempo de resposta estabelecido.').
et_provenance('c160_2022_et_00216','et_ocs_160_2022',paragraphs([216])).
et_provenance_page('c160_2022_et_00216','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_et_00216','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00217','ET 9.3','9.3. O Serviço de Suporte Técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana.').
clause_of('c160_2022_et_00217','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',217,'9.3. O Serviço de Suporte Técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana.').
et_source_item('et_ocs_160_2022',217,'9.3').
et_source_location('et_ocs_160_2022',217,pages([34])).
et_specification('et_ocs_160_2022',217,'datacenter_server_technical_support','documented_item','9.3. O Serviço de Suporte Técnico deverá funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutenção, inclusive em feriados e fins de semana.').
et_provenance('c160_2022_et_00217','et_ocs_160_2022',paragraphs([217])).
et_provenance_page('c160_2022_et_00217','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_et_00217','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00218','ET 9.4','9.4. O Serviço de Suporte Técnico englobará as seguintes atividades, sem ônus adicionais para o BNDES:').
clause_of('c160_2022_et_00218','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',218,'9.4. O Serviço de Suporte Técnico englobará as seguintes atividades, sem ônus adicionais para o BNDES:').
et_source_item('et_ocs_160_2022',218,'9.4').
et_source_location('et_ocs_160_2022',218,pages([34])).
et_specification('et_ocs_160_2022',218,'datacenter_server_technical_support','documented_item','9.4. O Serviço de Suporte Técnico englobará as seguintes atividades, sem ônus adicionais para o BNDES:').
et_provenance('c160_2022_et_00218','et_ocs_160_2022',paragraphs([218])).
et_provenance_page('c160_2022_et_00218','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_et_00218','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00219','ET 9.4.1','9.4.1. Manutenção corretiva dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 24 (vinte e quatro) horas corridas após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
clause_of('c160_2022_et_00219','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',219,'9.4.1. Manutenção corretiva dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 24 (vinte e quatro) horas corridas após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
et_source_item('et_ocs_160_2022',219,'9.4.1').
et_source_location('et_ocs_160_2022',219,pages([34])).
et_specification('et_ocs_160_2022',219,'datacenter_server_technical_support','documented_item','9.4.1. Manutenção corretiva dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 24 (vinte e quatro) horas corridas após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
et_provenance('c160_2022_et_00219','et_ocs_160_2022',paragraphs([219])).
et_provenance_page('c160_2022_et_00219','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_et_00219','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00220','ET 9.4.2','9.4.2. Atendimento, para a resolução de problemas de operação e configuração dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 48 (quarenta e oito) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail;').
clause_of('c160_2022_et_00220','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',220,'9.4.2. Atendimento, para a resolução de problemas de operação e configuração dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 48 (quarenta e oito) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail;').
et_source_item('et_ocs_160_2022',220,'9.4.2').
et_source_location('et_ocs_160_2022',220,pages([34])).
et_specification('et_ocs_160_2022',220,'datacenter_server_technical_support','documented_item','9.4.2. Atendimento, para a resolução de problemas de operação e configuração dos equipamentos, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 48 (quarenta e oito) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail;').
et_provenance('c160_2022_et_00220','et_ocs_160_2022',paragraphs([220])).
et_provenance_page('c160_2022_et_00220','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_et_00220','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00221','ET 9.4.3','9.4.3. Manutenção preventiva dos equipamentos, com tempo de início de atendimento de até 5 (cinco) dias úteis e tempo de resolução de até 20 (vinte)').
clause_of('c160_2022_et_00221','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',221,'9.4.3. Manutenção preventiva dos equipamentos, com tempo de início de atendimento de até 5 (cinco) dias úteis e tempo de resolução de até 20 (vinte)').
et_source_item('et_ocs_160_2022',221,'9.4.3').
et_source_location('et_ocs_160_2022',221,pages([34])).
et_specification('et_ocs_160_2022',221,'datacenter_server_technical_support','documented_item','9.4.3. Manutenção preventiva dos equipamentos, com tempo de início de atendimento de até 5 (cinco) dias úteis e tempo de resolução de até 20 (vinte)').
et_provenance('c160_2022_et_00221','et_ocs_160_2022',paragraphs([221])).
et_provenance_page('c160_2022_et_00221','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_et_00221','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00222','ET 9.4.3','dias úteis após a comunicação formal do BNDES, por meio de telefone ou e- mail;').
clause_of('c160_2022_et_00222','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',222,'dias úteis após a comunicação formal do BNDES, por meio de telefone ou e- mail;').
et_source_item('et_ocs_160_2022',222,'pagina_35').
et_source_location('et_ocs_160_2022',222,pages([35])).
et_specification('et_ocs_160_2022',222,'datacenter_server_technical_support','documented_item','dias úteis após a comunicação formal do BNDES, por meio de telefone ou e- mail;').
et_provenance('c160_2022_et_00222','et_ocs_160_2022',paragraphs([222])).
et_provenance_page('c160_2022_et_00222','et_ocs_160_2022',pages([35])).
et_clause_scope('c160_2022_et_00222','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00223','ET 9.4.4','9.4.4. A tabela abaixo resume os tempos de atendimento (SLA service level agreement): Início de atendimento Tempo de resolução Manutenção Corretiva Até 4 (quatro) horas corridas Até 24 (vinte e quatro) horas corridas Problemas de operação e Até 4 (quatro) horas corridas Até 48 (quarenta e oito) configuração dos horas corridas equipamentos Manutenção preventiva Até 5 (cinco) dias úteis Até 20 (vinte) dias úteis').
clause_of('c160_2022_et_00223','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',223,'9.4.4. A tabela abaixo resume os tempos de atendimento (SLA service level agreement): Início de atendimento Tempo de resolução Manutenção Corretiva Até 4 (quatro) horas corridas Até 24 (vinte e quatro) horas corridas Problemas de operação e Até 4 (quatro) horas corridas Até 48 (quarenta e oito) configuração dos horas corridas equipamentos Manutenção preventiva Até 5 (cinco) dias úteis Até 20 (vinte) dias úteis').
et_source_item('et_ocs_160_2022',223,'9.4.4').
et_source_location('et_ocs_160_2022',223,pages([35])).
et_specification('et_ocs_160_2022',223,'datacenter_server_technical_support','documented_item','9.4.4. A tabela abaixo resume os tempos de atendimento (SLA service level agreement): Início de atendimento Tempo de resolução Manutenção Corretiva Até 4 (quatro) horas corridas Até 24 (vinte e quatro) horas corridas Problemas de operação e Até 4 (quatro) horas corridas Até 48 (quarenta e oito) configuração dos horas corridas equipamentos Manutenção preventiva Até 5 (cinco) dias úteis Até 20 (vinte) dias úteis').
et_provenance('c160_2022_et_00223','et_ocs_160_2022',paragraphs([223])).
et_provenance_page('c160_2022_et_00223','et_ocs_160_2022',pages([35])).
et_clause_scope('c160_2022_et_00223','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00224','ET 9.5','9.5. O Serviço de Suporte Técnico deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do prazo máximo estipulado no nível mínimo de serviço na seção 10, a qualquer hora do dia.').
clause_of('c160_2022_et_00224','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',224,'9.5. O Serviço de Suporte Técnico deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do prazo máximo estipulado no nível mínimo de serviço na seção 10, a qualquer hora do dia.').
et_source_item('et_ocs_160_2022',224,'9.5').
et_source_location('et_ocs_160_2022',224,pages([35])).
et_specification('et_ocs_160_2022',224,'datacenter_server_technical_support','documented_item','9.5. O Serviço de Suporte Técnico deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do prazo máximo estipulado no nível mínimo de serviço na seção 10, a qualquer hora do dia.').
et_provenance('c160_2022_et_00224','et_ocs_160_2022',paragraphs([224])).
et_provenance_page('c160_2022_et_00224','et_ocs_160_2022',pages([35])).
et_clause_scope('c160_2022_et_00224','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00225','ET 9.6','9.6. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos equipamentos, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte.').
clause_of('c160_2022_et_00225','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',225,'9.6. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos equipamentos, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte.').
et_source_item('et_ocs_160_2022',225,'9.6').
et_source_location('et_ocs_160_2022',225,pages([35])).
et_specification('et_ocs_160_2022',225,'datacenter_server_technical_support','documented_item','9.6. O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos equipamentos, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2 e seus subitens, sem que com isso haja qualquer descontinuidade dos serviços de suporte.').
et_provenance('c160_2022_et_00225','et_ocs_160_2022',paragraphs([225])).
et_provenance_page('c160_2022_et_00225','et_ocs_160_2022',pages([35])).
et_clause_scope('c160_2022_et_00225','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00226','ET 9.6.1','9.6.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação.').
clause_of('c160_2022_et_00226','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',226,'9.6.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação.').
et_source_item('et_ocs_160_2022',226,'9.6.1').
et_source_location('et_ocs_160_2022',226,pages([35])).
et_specification('et_ocs_160_2022',226,'datacenter_server_technical_support','documented_item','9.6.1. O procedimento de movimentação não está abrangido pelo objeto desta licitação.').
et_provenance('c160_2022_et_00226','et_ocs_160_2022',paragraphs([226])).
et_provenance_page('c160_2022_et_00226','et_ocs_160_2022',pages([35])).
et_clause_scope('c160_2022_et_00226','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00227','ET 9.6.2','9.6.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de acordo com as recomendações do fabricante, de forma a certificar sua integridade.').
clause_of('c160_2022_et_00227','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',227,'9.6.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de acordo com as recomendações do fabricante, de forma a certificar sua integridade.').
et_source_item('et_ocs_160_2022',227,'9.6.2').
et_source_location('et_ocs_160_2022',227,pages([35])).
et_specification('et_ocs_160_2022',227,'datacenter_server_technical_support','documented_item','9.6.2. O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de acordo com as recomendações do fabricante, de forma a certificar sua integridade.').
et_provenance('c160_2022_et_00227','et_ocs_160_2022',paragraphs([227])).
et_provenance_page('c160_2022_et_00227','et_ocs_160_2022',pages([35])).
et_clause_scope('c160_2022_et_00227','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00228','ET 9.6.3','9.6.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
clause_of('c160_2022_et_00228','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',228,'9.6.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
et_source_item('et_ocs_160_2022',228,'9.6.3').
et_source_location('et_ocs_160_2022',228,pages([35])).
et_specification('et_ocs_160_2022',228,'datacenter_server_technical_support','documented_item','9.6.3. Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
et_provenance('c160_2022_et_00228','et_ocs_160_2022',paragraphs([228])).
et_provenance_page('c160_2022_et_00228','et_ocs_160_2022',pages([35])).
et_clause_scope('c160_2022_et_00228','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00229','ET 9.7','9.7. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de Suporte Técnico.').
clause_of('c160_2022_et_00229','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',229,'9.7. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de Suporte Técnico.').
et_source_item('et_ocs_160_2022',229,'9.7').
et_source_location('et_ocs_160_2022',229,pages([35])).
et_specification('et_ocs_160_2022',229,'datacenter_server_technical_support','documented_item','9.7. A CONTRATADA deverá fornecer lista de todos os dados necessários para abertura de chamados técnicos, assim como um número telefônico tipo “0800” (tarifação reversa), ou outro que permita ligação local a partir do Rio de Janeiro, para a abertura dos chamados de Suporte Técnico.').
et_provenance('c160_2022_et_00229','et_ocs_160_2022',paragraphs([229])).
et_provenance_page('c160_2022_et_00229','et_ocs_160_2022',pages([35])).
et_clause_scope('c160_2022_et_00229','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00230','ET 9.8','9.8. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo:').
clause_of('c160_2022_et_00230','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',230,'9.8. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo:').
et_source_item('et_ocs_160_2022',230,'9.8').
et_source_location('et_ocs_160_2022',230,pages([35])).
et_specification('et_ocs_160_2022',230,'datacenter_server_technical_support','documented_item','9.8. Todos os chamados abertos como parte desse serviço deverão ser registrados pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no mínimo:').
et_provenance('c160_2022_et_00230','et_ocs_160_2022',paragraphs([230])).
et_provenance_page('c160_2022_et_00230','et_ocs_160_2022',pages([35])).
et_clause_scope('c160_2022_et_00230','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00231','ET 9.8.1','9.8.1. data e hora em que ocorreu o problema;').
clause_of('c160_2022_et_00231','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',231,'9.8.1. data e hora em que ocorreu o problema;').
et_source_item('et_ocs_160_2022',231,'9.8.1').
et_source_location('et_ocs_160_2022',231,pages([35])).
et_specification('et_ocs_160_2022',231,'datacenter_server_technical_support','documented_item','9.8.1. data e hora em que ocorreu o problema;').
et_provenance('c160_2022_et_00231','et_ocs_160_2022',paragraphs([231])).
et_provenance_page('c160_2022_et_00231','et_ocs_160_2022',pages([35])).
et_clause_scope('c160_2022_et_00231','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00232','ET 9.8.2','9.8.2. data e hora da abertura do chamado;').
clause_of('c160_2022_et_00232','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',232,'9.8.2. data e hora da abertura do chamado;').
et_source_item('et_ocs_160_2022',232,'9.8.2').
et_source_location('et_ocs_160_2022',232,pages([35])).
et_specification('et_ocs_160_2022',232,'datacenter_server_technical_support','documented_item','9.8.2. data e hora da abertura do chamado;').
et_provenance('c160_2022_et_00232','et_ocs_160_2022',paragraphs([232])).
et_provenance_page('c160_2022_et_00232','et_ocs_160_2022',pages([35])).
et_clause_scope('c160_2022_et_00232','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00233','ET 9.8.3','9.8.3. classificação da gravidade do problema;').
clause_of('c160_2022_et_00233','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',233,'9.8.3. classificação da gravidade do problema;').
et_source_item('et_ocs_160_2022',233,'9.8.3').
et_source_location('et_ocs_160_2022',233,pages([35])).
et_specification('et_ocs_160_2022',233,'datacenter_server_technical_support','documented_item','9.8.3. classificação da gravidade do problema;').
et_provenance('c160_2022_et_00233','et_ocs_160_2022',paragraphs([233])).
et_provenance_page('c160_2022_et_00233','et_ocs_160_2022',pages([35])).
et_clause_scope('c160_2022_et_00233','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00234','ET 9.8.4','9.8.4. descrição do problema;').
clause_of('c160_2022_et_00234','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',234,'9.8.4. descrição do problema;').
et_source_item('et_ocs_160_2022',234,'9.8.4').
et_source_location('et_ocs_160_2022',234,pages([36])).
et_specification('et_ocs_160_2022',234,'datacenter_server_technical_support','documented_item','9.8.4. descrição do problema;').
et_provenance('c160_2022_et_00234','et_ocs_160_2022',paragraphs([234])).
et_provenance_page('c160_2022_et_00234','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00234','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00235','ET 9.8.5','9.8.5. componentes afetados (quantidade e descrição);').
clause_of('c160_2022_et_00235','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',235,'9.8.5. componentes afetados (quantidade e descrição);').
et_source_item('et_ocs_160_2022',235,'9.8.5').
et_source_location('et_ocs_160_2022',235,pages([36])).
et_specification('et_ocs_160_2022',235,'datacenter_server_technical_support','documented_item','9.8.5. componentes afetados (quantidade e descrição);').
et_provenance('c160_2022_et_00235','et_ocs_160_2022',paragraphs([235])).
et_provenance_page('c160_2022_et_00235','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00235','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00236','ET 9.8.6','9.8.6. custo estimado da substituição (peças e mão de obra);').
clause_of('c160_2022_et_00236','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',236,'9.8.6. custo estimado da substituição (peças e mão de obra);').
et_source_item('et_ocs_160_2022',236,'9.8.6').
et_source_location('et_ocs_160_2022',236,pages([36])).
et_specification('et_ocs_160_2022',236,'datacenter_server_technical_support','documented_item','9.8.6. custo estimado da substituição (peças e mão de obra);').
et_provenance('c160_2022_et_00236','et_ocs_160_2022',paragraphs([236])).
et_provenance_page('c160_2022_et_00236','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00236','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00237','ET 9.8.7','9.8.7. componentes trocados, se houver (quantidade e descrição);').
clause_of('c160_2022_et_00237','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',237,'9.8.7. componentes trocados, se houver (quantidade e descrição);').
et_source_item('et_ocs_160_2022',237,'9.8.7').
et_source_location('et_ocs_160_2022',237,pages([36])).
et_specification('et_ocs_160_2022',237,'datacenter_server_technical_support','documented_item','9.8.7. componentes trocados, se houver (quantidade e descrição);').
et_provenance('c160_2022_et_00237','et_ocs_160_2022',paragraphs([237])).
et_provenance_page('c160_2022_et_00237','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00237','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00238','ET 9.8.8','9.8.8. data e hora da resolução do problema (fechamento do chamado).').
clause_of('c160_2022_et_00238','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',238,'9.8.8. data e hora da resolução do problema (fechamento do chamado).').
et_source_item('et_ocs_160_2022',238,'9.8.8').
et_source_location('et_ocs_160_2022',238,pages([36])).
et_specification('et_ocs_160_2022',238,'datacenter_server_technical_support','documented_item','9.8.8. data e hora da resolução do problema (fechamento do chamado).').
et_provenance('c160_2022_et_00238','et_ocs_160_2022',paragraphs([238])).
et_provenance_page('c160_2022_et_00238','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00238','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00239','ET 9.9','9.9. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha.').
clause_of('c160_2022_et_00239','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',239,'9.9. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha.').
et_source_item('et_ocs_160_2022',239,'9.9').
et_source_location('et_ocs_160_2022',239,pages([36])).
et_specification('et_ocs_160_2022',239,'datacenter_server_technical_support','documented_item','9.9. Essa planilha será validada pelo BNDES. Caso haja divergências, o BNDES irá notificar a CONTRATADA para retificar a planilha.').
et_provenance('c160_2022_et_00239','et_ocs_160_2022',paragraphs([239])).
et_provenance_page('c160_2022_et_00239','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00239','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00240','ET 9.10','9.10. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço.').
clause_of('c160_2022_et_00240','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',240,'9.10. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço.').
et_source_item('et_ocs_160_2022',240,'9.10').
et_source_location('et_ocs_160_2022',240,pages([36])).
et_specification('et_ocs_160_2022',240,'datacenter_server_technical_support','documented_item','9.10. Essa planilha será utilizada para o acompanhamento dos níveis mínimos de serviço.').
et_provenance('c160_2022_et_00240','et_ocs_160_2022',paragraphs([240])).
et_provenance_page('c160_2022_et_00240','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00240','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00241','ET 9.11','9.11. Serviço automático de Serviço de Suporte Técnico – CALL HOME').
clause_of('c160_2022_et_00241','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',241,'9.11. Serviço automático de Serviço de Suporte Técnico – CALL HOME').
et_source_item('et_ocs_160_2022',241,'9.11').
et_source_location('et_ocs_160_2022',241,pages([36])).
et_specification('et_ocs_160_2022',241,'datacenter_server_technical_support','documented_item','9.11. Serviço automático de Serviço de Suporte Técnico – CALL HOME').
et_provenance('c160_2022_et_00241','et_ocs_160_2022',paragraphs([241])).
et_provenance_page('c160_2022_et_00241','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00241','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00242','ET 9.11.1','9.11.1. O serviço de acionamento automático de Serviço de Suporte Técnico (call home) se aplica aos servidores HUAWEI e aos servidores DELL POWEREDGE R740. Os servidores DELL POWEREDGE R905 não serão configurados para abrir chamados por Call-Home.').
clause_of('c160_2022_et_00242','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',242,'9.11.1. O serviço de acionamento automático de Serviço de Suporte Técnico (call home) se aplica aos servidores HUAWEI e aos servidores DELL POWEREDGE R740. Os servidores DELL POWEREDGE R905 não serão configurados para abrir chamados por Call-Home.').
et_source_item('et_ocs_160_2022',242,'9.11.1').
et_source_location('et_ocs_160_2022',242,pages([36])).
et_specification('et_ocs_160_2022',242,'datacenter_server_technical_support','documented_item','9.11.1. O serviço de acionamento automático de Serviço de Suporte Técnico (call home) se aplica aos servidores HUAWEI e aos servidores DELL POWEREDGE R740. Os servidores DELL POWEREDGE R905 não serão configurados para abrir chamados por Call-Home.').
et_provenance('c160_2022_et_00242','et_ocs_160_2022',paragraphs([242])).
et_provenance_page('c160_2022_et_00242','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00242','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00243','ET 9.11.2','9.11.2. O BNDES possui licenças permanentes / vitalícias dos softwares de Administração dos Servidores, Huawei Esight (eSight V300R006C00SPC200) e Dell Open Manager (Version 3.7.0).').
clause_of('c160_2022_et_00243','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',243,'9.11.2. O BNDES possui licenças permanentes / vitalícias dos softwares de Administração dos Servidores, Huawei Esight (eSight V300R006C00SPC200) e Dell Open Manager (Version 3.7.0).').
et_source_item('et_ocs_160_2022',243,'9.11.2').
et_source_location('et_ocs_160_2022',243,pages([36])).
et_specification('et_ocs_160_2022',243,'datacenter_server_technical_support','documented_item','9.11.2. O BNDES possui licenças permanentes / vitalícias dos softwares de Administração dos Servidores, Huawei Esight (eSight V300R006C00SPC200) e Dell Open Manager (Version 3.7.0).').
et_provenance('c160_2022_et_00243','et_ocs_160_2022',paragraphs([243])).
et_provenance_page('c160_2022_et_00243','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00243','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00244','ET 9.11.3','9.11.3. O software de Administração dos Servidores deve ser configurado para que o Serviço de Acionamento Automático de Serviço de Suporte Técnico (call home) seja direcionado para a CONTRATADA.').
clause_of('c160_2022_et_00244','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',244,'9.11.3. O software de Administração dos Servidores deve ser configurado para que o Serviço de Acionamento Automático de Serviço de Suporte Técnico (call home) seja direcionado para a CONTRATADA.').
et_source_item('et_ocs_160_2022',244,'9.11.3').
et_source_location('et_ocs_160_2022',244,pages([36])).
et_specification('et_ocs_160_2022',244,'datacenter_server_technical_support','documented_item','9.11.3. O software de Administração dos Servidores deve ser configurado para que o Serviço de Acionamento Automático de Serviço de Suporte Técnico (call home) seja direcionado para a CONTRATADA.').
et_provenance('c160_2022_et_00244','et_ocs_160_2022',paragraphs([244])).
et_provenance_page('c160_2022_et_00244','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00244','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00245','ET 9.11.4','9.11.4. O Serviço de Acionamento Automático de Serviço de Suporte Técnico (call home) deve ser capaz de abrir chamados de Serviço de Suporte Técnico de forma automática quando forem detectadas falhas ou condição de pré-falha em componentes dos Servidores, através de conexão com a Internet disponibilizada através da rede do BNDES.').
clause_of('c160_2022_et_00245','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',245,'9.11.4. O Serviço de Acionamento Automático de Serviço de Suporte Técnico (call home) deve ser capaz de abrir chamados de Serviço de Suporte Técnico de forma automática quando forem detectadas falhas ou condição de pré-falha em componentes dos Servidores, através de conexão com a Internet disponibilizada através da rede do BNDES.').
et_source_item('et_ocs_160_2022',245,'9.11.4').
et_source_location('et_ocs_160_2022',245,pages([36])).
et_specification('et_ocs_160_2022',245,'datacenter_server_technical_support','documented_item','9.11.4. O Serviço de Acionamento Automático de Serviço de Suporte Técnico (call home) deve ser capaz de abrir chamados de Serviço de Suporte Técnico de forma automática quando forem detectadas falhas ou condição de pré-falha em componentes dos Servidores, através de conexão com a Internet disponibilizada através da rede do BNDES.').
et_provenance('c160_2022_et_00245','et_ocs_160_2022',paragraphs([245])).
et_provenance_page('c160_2022_et_00245','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00245','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00246','ET 9.11.5','9.11.5. Os chamados técnicos oriundos de acionamento automático do Serviço de Suporte Técnico estão sujeitos aos mesmos prazos e demais obrigações relativas aos chamados técnicos abertos pela equipe do BNDES, especificados no item 9.4.4 e seus subitens.').
clause_of('c160_2022_et_00246','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',246,'9.11.5. Os chamados técnicos oriundos de acionamento automático do Serviço de Suporte Técnico estão sujeitos aos mesmos prazos e demais obrigações relativas aos chamados técnicos abertos pela equipe do BNDES, especificados no item 9.4.4 e seus subitens.').
et_source_item('et_ocs_160_2022',246,'9.11.5').
et_source_location('et_ocs_160_2022',246,pages([36])).
et_specification('et_ocs_160_2022',246,'datacenter_server_technical_support','documented_item','9.11.5. Os chamados técnicos oriundos de acionamento automático do Serviço de Suporte Técnico estão sujeitos aos mesmos prazos e demais obrigações relativas aos chamados técnicos abertos pela equipe do BNDES, especificados no item 9.4.4 e seus subitens.').
et_provenance('c160_2022_et_00246','et_ocs_160_2022',paragraphs([246])).
et_provenance_page('c160_2022_et_00246','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00246','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00247','ET 9.11.6','9.11.6. O serviço de Acionamento Automático de Serviço de Suporte Técnico (call home) deve ser prestado durante toda a vigência do CONTRATO. Este serviço deve ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
clause_of('c160_2022_et_00247','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',247,'9.11.6. O serviço de Acionamento Automático de Serviço de Suporte Técnico (call home) deve ser prestado durante toda a vigência do CONTRATO. Este serviço deve ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
et_source_item('et_ocs_160_2022',247,'9.11.6').
et_source_location('et_ocs_160_2022',247,pages([36])).
et_specification('et_ocs_160_2022',247,'datacenter_server_technical_support','documented_item','9.11.6. O serviço de Acionamento Automático de Serviço de Suporte Técnico (call home) deve ser prestado durante toda a vigência do CONTRATO. Este serviço deve ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
et_provenance('c160_2022_et_00247','et_ocs_160_2022',paragraphs([247])).
et_provenance_page('c160_2022_et_00247','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00247','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00248','ET 9.11.7','9.11.7. A funcionalidade de acionamento automático via call home deverá ser prestada exclusivamente na modalidade via Internet.').
clause_of('c160_2022_et_00248','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',248,'9.11.7. A funcionalidade de acionamento automático via call home deverá ser prestada exclusivamente na modalidade via Internet.').
et_source_item('et_ocs_160_2022',248,'9.11.7').
et_source_location('et_ocs_160_2022',248,pages([36])).
et_specification('et_ocs_160_2022',248,'datacenter_server_technical_support','documented_item','9.11.7. A funcionalidade de acionamento automático via call home deverá ser prestada exclusivamente na modalidade via Internet.').
et_provenance('c160_2022_et_00248','et_ocs_160_2022',paragraphs([248])).
et_provenance_page('c160_2022_et_00248','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00248','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00249','ET 9.12','9.12. Qualquer dano causado ao CPD ou aos equipamentos nele existentes, durante o transporte ou instalação de quaisquer componentes, deve ser reparado pela CONTRATADA conforme recomendação do fabricante ou representante autorizado.').
clause_of('c160_2022_et_00249','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',249,'9.12. Qualquer dano causado ao CPD ou aos equipamentos nele existentes, durante o transporte ou instalação de quaisquer componentes, deve ser reparado pela CONTRATADA conforme recomendação do fabricante ou representante autorizado.').
et_source_item('et_ocs_160_2022',249,'9.12').
et_source_location('et_ocs_160_2022',249,pages([36])).
et_specification('et_ocs_160_2022',249,'datacenter_server_technical_support','documented_item','9.12. Qualquer dano causado ao CPD ou aos equipamentos nele existentes, durante o transporte ou instalação de quaisquer componentes, deve ser reparado pela CONTRATADA conforme recomendação do fabricante ou representante autorizado.').
et_provenance('c160_2022_et_00249','et_ocs_160_2022',paragraphs([249])).
et_provenance_page('c160_2022_et_00249','et_ocs_160_2022',pages([36])).
et_clause_scope('c160_2022_et_00249','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00250','ET 10','10. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
clause_of('c160_2022_et_00250','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',250,'10. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_160_2022',250,'10').
et_source_location('et_ocs_160_2022',250,pages([37])).
et_specification('et_ocs_160_2022',250,'datacenter_server_technical_support','documented_item','10. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_provenance('c160_2022_et_00250','et_ocs_160_2022',paragraphs([250])).
et_provenance_page('c160_2022_et_00250','et_ocs_160_2022',pages([37])).
et_clause_scope('c160_2022_et_00250','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00251','ET 10.1','10.1. O descumprimento dos prazos estabelecidos no item 9.4.4 sujeitará a CONTRATADA à redução de 5% do valor da fatura mensal do serviço de Suporte Técnico por cada unidade de tempo que exceda os prazos especificados naqueles itens, conforme tabela a seguir. Tipo de chamado Início de atendimento Ajuste de pagamento Manutenção Corretiva Até 4 (quatro) horas corridas Redução de 5% do valor da Problemas de operação e Até 4 (quatro) horas corridas fatura mensal do serviço de configuração dos Suporte Técnico por hora equipamentos corrida de atraso Manutenção preventiva Até 5 (cinco) dias úteis Redução de 5% do valor da fatura mensal do serviço de Suporte Técnico por dia útil de atraso Tipo de chamado Tempo de resolução Ajuste de pagamento Manutenção Corretiva Até 24 (vinte e quatro) horas Redução de 5% do valor da corridas a partir do início do fatura mensal do serviço de atendimento Suporte Técnico por hora Problemas de operação e Até 48 (quarenta e oito) corrida de atraso. configuração dos horas corridas a partir do equipamentos início do atendimento Manutenção preventiva Até 20 (vinte) dias úteis a Redução de 5% do valor da partir do início do fatura mensal do serviço de atendimento Suporte Técnico por dia útil de atraso.').
clause_of('c160_2022_et_00251','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',251,'10.1. O descumprimento dos prazos estabelecidos no item 9.4.4 sujeitará a CONTRATADA à redução de 5% do valor da fatura mensal do serviço de Suporte Técnico por cada unidade de tempo que exceda os prazos especificados naqueles itens, conforme tabela a seguir. Tipo de chamado Início de atendimento Ajuste de pagamento Manutenção Corretiva Até 4 (quatro) horas corridas Redução de 5% do valor da Problemas de operação e Até 4 (quatro) horas corridas fatura mensal do serviço de configuração dos Suporte Técnico por hora equipamentos corrida de atraso Manutenção preventiva Até 5 (cinco) dias úteis Redução de 5% do valor da fatura mensal do serviço de Suporte Técnico por dia útil de atraso Tipo de chamado Tempo de resolução Ajuste de pagamento Manutenção Corretiva Até 24 (vinte e quatro) horas Redução de 5% do valor da corridas a partir do início do fatura mensal do serviço de atendimento Suporte Técnico por hora Problemas de operação e Até 48 (quarenta e oito) corrida de atraso. configuração dos horas corridas a partir do equipamentos início do atendimento Manutenção preventiva Até 20 (vinte) dias úteis a Redução de 5% do valor da partir do início do fatura mensal do serviço de atendimento Suporte Técnico por dia útil de atraso.').
et_source_item('et_ocs_160_2022',251,'10.1').
et_source_location('et_ocs_160_2022',251,pages([37])).
et_specification('et_ocs_160_2022',251,'datacenter_server_technical_support','documented_item','10.1. O descumprimento dos prazos estabelecidos no item 9.4.4 sujeitará a CONTRATADA à redução de 5% do valor da fatura mensal do serviço de Suporte Técnico por cada unidade de tempo que exceda os prazos especificados naqueles itens, conforme tabela a seguir. Tipo de chamado Início de atendimento Ajuste de pagamento Manutenção Corretiva Até 4 (quatro) horas corridas Redução de 5% do valor da Problemas de operação e Até 4 (quatro) horas corridas fatura mensal do serviço de configuração dos Suporte Técnico por hora equipamentos corrida de atraso Manutenção preventiva Até 5 (cinco) dias úteis Redução de 5% do valor da fatura mensal do serviço de Suporte Técnico por dia útil de atraso Tipo de chamado Tempo de resolução Ajuste de pagamento Manutenção Corretiva Até 24 (vinte e quatro) horas Redução de 5% do valor da corridas a partir do início do fatura mensal do serviço de atendimento Suporte Técnico por hora Problemas de operação e Até 48 (quarenta e oito) corrida de atraso. configuração dos horas corridas a partir do equipamentos início do atendimento Manutenção preventiva Até 20 (vinte) dias úteis a Redução de 5% do valor da partir do início do fatura mensal do serviço de atendimento Suporte Técnico por dia útil de atraso.').
et_provenance('c160_2022_et_00251','et_ocs_160_2022',paragraphs([251])).
et_provenance_page('c160_2022_et_00251','et_ocs_160_2022',pages([37])).
et_clause_scope('c160_2022_et_00251','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00252','ET 10.2','10.2. Os ajustes estabelecidos no item 10.1 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
clause_of('c160_2022_et_00252','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',252,'10.2. Os ajustes estabelecidos no item 10.1 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
et_source_item('et_ocs_160_2022',252,'10.2').
et_source_location('et_ocs_160_2022',252,pages([37])).
et_specification('et_ocs_160_2022',252,'datacenter_server_technical_support','documented_item','10.2. Os ajustes estabelecidos no item 10.1 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
et_provenance('c160_2022_et_00252','et_ocs_160_2022',paragraphs([252])).
et_provenance_page('c160_2022_et_00252','et_ocs_160_2022',pages([37])).
et_clause_scope('c160_2022_et_00252','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00253','ET 10.3','10.3. Os prazos máximos estipulados no item 9.4.4 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
clause_of('c160_2022_et_00253','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',253,'10.3. Os prazos máximos estipulados no item 9.4.4 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_source_item('et_ocs_160_2022',253,'10.3').
et_source_location('et_ocs_160_2022',253,pages([37])).
et_specification('et_ocs_160_2022',253,'datacenter_server_technical_support','documented_item','10.3. Os prazos máximos estipulados no item 9.4.4 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_provenance('c160_2022_et_00253','et_ocs_160_2022',paragraphs([253])).
et_provenance_page('c160_2022_et_00253','et_ocs_160_2022',pages([37])).
et_clause_scope('c160_2022_et_00253','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00254','ET 10.4','10.4. A contagem do tempo de atendimento/Resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c160_2022_et_00254','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',254,'10.4. A contagem do tempo de atendimento/Resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_160_2022',254,'10.4').
et_source_location('et_ocs_160_2022',254,pages([37])).
et_specification('et_ocs_160_2022',254,'datacenter_server_technical_support','documented_item','10.4. A contagem do tempo de atendimento/Resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_provenance('c160_2022_et_00254','et_ocs_160_2022',paragraphs([254])).
et_provenance_page('c160_2022_et_00254','et_ocs_160_2022',pages([37])).
et_clause_scope('c160_2022_et_00254','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00255','ET 10.5','10.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c160_2022_et_00255','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',255,'10.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_160_2022',255,'10.5').
et_source_location('et_ocs_160_2022',255,pages([37])).
et_specification('et_ocs_160_2022',255,'datacenter_server_technical_support','documented_item','10.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_provenance('c160_2022_et_00255','et_ocs_160_2022',paragraphs([255])).
et_provenance_page('c160_2022_et_00255','et_ocs_160_2022',pages([37])).
et_clause_scope('c160_2022_et_00255','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00256','ET 10.6','10.6. O Gestor do Contrato também poderá alterar o tipo de chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c160_2022_et_00256','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',256,'10.6. O Gestor do Contrato também poderá alterar o tipo de chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_160_2022',256,'10.6').
et_source_location('et_ocs_160_2022',256,pages([37])).
et_specification('et_ocs_160_2022',256,'datacenter_server_technical_support','documented_item','10.6. O Gestor do Contrato também poderá alterar o tipo de chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_provenance('c160_2022_et_00256','et_ocs_160_2022',paragraphs([256])).
et_provenance_page('c160_2022_et_00256','et_ocs_160_2022',pages([37])).
et_clause_scope('c160_2022_et_00256','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00257','ET 10.7','10.7. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
clause_of('c160_2022_et_00257','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',257,'10.7. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_item('et_ocs_160_2022',257,'10.7').
et_source_location('et_ocs_160_2022',257,pages([38])).
et_specification('et_ocs_160_2022',257,'datacenter_server_technical_support','documented_item','10.7. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_provenance('c160_2022_et_00257','et_ocs_160_2022',paragraphs([257])).
et_provenance_page('c160_2022_et_00257','et_ocs_160_2022',pages([38])).
et_clause_scope('c160_2022_et_00257','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00258','ET 10.7.1','10.7.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
clause_of('c160_2022_et_00258','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',258,'10.7.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_item('et_ocs_160_2022',258,'10.7.1').
et_source_location('et_ocs_160_2022',258,pages([38])).
et_specification('et_ocs_160_2022',258,'datacenter_server_technical_support','documented_item','10.7.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_provenance('c160_2022_et_00258','et_ocs_160_2022',paragraphs([258])).
et_provenance_page('c160_2022_et_00258','et_ocs_160_2022',pages([38])).
et_clause_scope('c160_2022_et_00258','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00259','ET 10.7.2','10.7.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
clause_of('c160_2022_et_00259','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',259,'10.7.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_source_item('et_ocs_160_2022',259,'10.7.2').
et_source_location('et_ocs_160_2022',259,pages([38])).
et_specification('et_ocs_160_2022',259,'datacenter_server_technical_support','documented_item','10.7.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_provenance('c160_2022_et_00259','et_ocs_160_2022',paragraphs([259])).
et_provenance_page('c160_2022_et_00259','et_ocs_160_2022',pages([38])).
et_clause_scope('c160_2022_et_00259','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00260','ET 10.8','10.8. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
clause_of('c160_2022_et_00260','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',260,'10.8. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_item('et_ocs_160_2022',260,'10.8').
et_source_location('et_ocs_160_2022',260,pages([38])).
et_specification('et_ocs_160_2022',260,'datacenter_server_technical_support','documented_item','10.8. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_provenance('c160_2022_et_00260','et_ocs_160_2022',paragraphs([260])).
et_provenance_page('c160_2022_et_00260','et_ocs_160_2022',pages([38])).
et_clause_scope('c160_2022_et_00260','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00261','ET 11','11. PENALIDADES').
clause_of('c160_2022_et_00261','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',261,'11. PENALIDADES').
et_source_item('et_ocs_160_2022',261,'11').
et_source_location('et_ocs_160_2022',261,pages([38])).
et_specification('et_ocs_160_2022',261,'datacenter_server_technical_support','documented_item','11. PENALIDADES').
et_provenance('c160_2022_et_00261','et_ocs_160_2022',paragraphs([261])).
et_provenance_page('c160_2022_et_00261','et_ocs_160_2022',pages([38])).
et_clause_scope('c160_2022_et_00261','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00262','ET 11.1','11.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
clause_of('c160_2022_et_00262','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',262,'11.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_source_item('et_ocs_160_2022',262,'11.1').
et_source_location('et_ocs_160_2022',262,pages([38])).
et_specification('et_ocs_160_2022',262,'datacenter_server_technical_support','documented_item','11.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_provenance('c160_2022_et_00262','et_ocs_160_2022',paragraphs([262])).
et_provenance_page('c160_2022_et_00262','et_ocs_160_2022',pages([38])).
et_clause_scope('c160_2022_et_00262','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00263','ET 11.1.1','11.1.1. Advertência;').
clause_of('c160_2022_et_00263','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',263,'11.1.1. Advertência;').
et_source_item('et_ocs_160_2022',263,'11.1.1').
et_source_location('et_ocs_160_2022',263,pages([38])).
et_specification('et_ocs_160_2022',263,'datacenter_server_technical_support','documented_item','11.1.1. Advertência;').
et_provenance('c160_2022_et_00263','et_ocs_160_2022',paragraphs([263])).
et_provenance_page('c160_2022_et_00263','et_ocs_160_2022',pages([38])).
et_clause_scope('c160_2022_et_00263','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00264','ET 11.1.2','11.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
clause_of('c160_2022_et_00264','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',264,'11.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
et_source_item('et_ocs_160_2022',264,'11.1.2').
et_source_location('et_ocs_160_2022',264,pages([38])).
et_specification('et_ocs_160_2022',264,'datacenter_server_technical_support','documented_item','11.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
et_provenance('c160_2022_et_00264','et_ocs_160_2022',paragraphs([264])).
et_provenance_page('c160_2022_et_00264','et_ocs_160_2022',pages([38])).
et_clause_scope('c160_2022_et_00264','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00265','ET 11.1.3','11.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
clause_of('c160_2022_et_00265','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',265,'11.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_source_item('et_ocs_160_2022',265,'11.1.3').
et_source_location('et_ocs_160_2022',265,pages([38])).
et_specification('et_ocs_160_2022',265,'datacenter_server_technical_support','documented_item','11.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_provenance('c160_2022_et_00265','et_ocs_160_2022',paragraphs([265])).
et_provenance_page('c160_2022_et_00265','et_ocs_160_2022',pages([38])).
et_clause_scope('c160_2022_et_00265','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00266','ET 11.1.4','11.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c160_2022_et_00266','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',266,'11.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_source_item('et_ocs_160_2022',266,'11.1.4').
et_source_location('et_ocs_160_2022',266,pages([38])).
et_specification('et_ocs_160_2022',266,'datacenter_server_technical_support','documented_item','11.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_provenance('c160_2022_et_00266','et_ocs_160_2022',paragraphs([266])).
et_provenance_page('c160_2022_et_00266','et_ocs_160_2022',pages([38])).
et_clause_scope('c160_2022_et_00266','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00267','ET 11.2','11.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of('c160_2022_et_00267','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',267,'11.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_item('et_ocs_160_2022',267,'11.2').
et_source_location('et_ocs_160_2022',267,pages([38])).
et_specification('et_ocs_160_2022',267,'datacenter_server_technical_support','documented_item','11.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_provenance('c160_2022_et_00267','et_ocs_160_2022',paragraphs([267])).
et_provenance_page('c160_2022_et_00267','et_ocs_160_2022',pages([38])).
et_clause_scope('c160_2022_et_00267','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00268','ET 11.3','11.3. Em qualquer hipdtese de aplicagao de penalidades, serao assegurados a CONTRATADA em questao 0 contraditério e a ampla defesa.').
clause_of('c160_2022_et_00268','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',268,'11.3. Em qualquer hipdtese de aplicagao de penalidades, serao assegurados a CONTRATADA em questao 0 contraditério e a ampla defesa.').
et_source_item('et_ocs_160_2022',268,'11.3').
et_source_location('et_ocs_160_2022',268,pages([39])).
et_specification('et_ocs_160_2022',268,'datacenter_server_technical_support','documented_item','11.3. Em qualquer hipdtese de aplicagao de penalidades, serao assegurados a CONTRATADA em questao 0 contraditério e a ampla defesa.').
et_provenance('c160_2022_et_00268','et_ocs_160_2022',paragraphs([268])).
et_provenance_page('c160_2022_et_00268','et_ocs_160_2022',pages([39])).
et_clause_scope('c160_2022_et_00268','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00269','ET 11.4','11.4. O somatério de todas as penalidades aplicadas em razao do item 11.1 acima estara limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigéncia contratual.').
clause_of('c160_2022_et_00269','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',269,'11.4. O somatério de todas as penalidades aplicadas em razao do item 11.1 acima estara limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigéncia contratual.').
et_source_item('et_ocs_160_2022',269,'11.4').
et_source_location('et_ocs_160_2022',269,pages([39])).
et_specification('et_ocs_160_2022',269,'datacenter_server_technical_support','documented_item','11.4. O somatério de todas as penalidades aplicadas em razao do item 11.1 acima estara limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigéncia contratual.').
et_provenance('c160_2022_et_00269','et_ocs_160_2022',paragraphs([269])).
et_provenance_page('c160_2022_et_00269','et_ocs_160_2022',pages([39])).
et_clause_scope('c160_2022_et_00269','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00270','ET 11.5','11.5. A aplicagdo das sangdes previstas nado impede a rescisao unilateral do CONTRATO pelo BNDES, nas hipdoteses legalmente previstas e conforme estabelecido no mesmo.').
clause_of('c160_2022_et_00270','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',270,'11.5. A aplicagdo das sangdes previstas nado impede a rescisao unilateral do CONTRATO pelo BNDES, nas hipdoteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_item('et_ocs_160_2022',270,'11.5').
et_source_location('et_ocs_160_2022',270,pages([39])).
et_specification('et_ocs_160_2022',270,'datacenter_server_technical_support','documented_item','11.5. A aplicagdo das sangdes previstas nado impede a rescisao unilateral do CONTRATO pelo BNDES, nas hipdoteses legalmente previstas e conforme estabelecido no mesmo.').
et_provenance('c160_2022_et_00270','et_ocs_160_2022',paragraphs([270])).
et_provenance_page('c160_2022_et_00270','et_ocs_160_2022',pages([39])).
et_clause_scope('c160_2022_et_00270','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00271','ET 12','12. PRAZO DE VIGENCIA DO CONTRATO').
clause_of('c160_2022_et_00271','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',271,'12. PRAZO DE VIGENCIA DO CONTRATO').
et_source_item('et_ocs_160_2022',271,'12').
et_source_location('et_ocs_160_2022',271,pages([39])).
et_specification('et_ocs_160_2022',271,'datacenter_server_technical_support','documented_item','12. PRAZO DE VIGENCIA DO CONTRATO').
et_provenance('c160_2022_et_00271','et_ocs_160_2022',paragraphs([271])).
et_provenance_page('c160_2022_et_00271','et_ocs_160_2022',pages([39])).
et_clause_scope('c160_2022_et_00271','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00272','ET 12.1','12.1. A vigéncia dos Contratos sera de 24 (vinte e quatro) meses, contados a partir de 29/08/2022 ou da data de assinatura do contrato, o que ocorrer por ultimo, com possibilidade de prorrogacao até o limite legal de 5 anos.').
clause_of('c160_2022_et_00272','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',272,'12.1. A vigéncia dos Contratos sera de 24 (vinte e quatro) meses, contados a partir de 29/08/2022 ou da data de assinatura do contrato, o que ocorrer por ultimo, com possibilidade de prorrogacao até o limite legal de 5 anos.').
et_source_item('et_ocs_160_2022',272,'12.1').
et_source_location('et_ocs_160_2022',272,pages([39])).
et_specification('et_ocs_160_2022',272,'datacenter_server_technical_support','documented_item','12.1. A vigéncia dos Contratos sera de 24 (vinte e quatro) meses, contados a partir de 29/08/2022 ou da data de assinatura do contrato, o que ocorrer por ultimo, com possibilidade de prorrogacao até o limite legal de 5 anos.').
et_provenance('c160_2022_et_00272','et_ocs_160_2022',paragraphs([272])).
et_provenance_page('c160_2022_et_00272','et_ocs_160_2022',pages([39])).
et_clause_scope('c160_2022_et_00272','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00273','ET 12.2','12.2. Importante observar que, dentro de cada contrato, a efetiva prestagao do servigo de Suporte Técnico tera periodos diferentes, de acordo com os grupos de ativos suportados, conforme indicado na tabela abaixo.').
clause_of('c160_2022_et_00273','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',273,'12.2. Importante observar que, dentro de cada contrato, a efetiva prestagao do servigo de Suporte Técnico tera periodos diferentes, de acordo com os grupos de ativos suportados, conforme indicado na tabela abaixo.').
et_source_item('et_ocs_160_2022',273,'12.2').
et_source_location('et_ocs_160_2022',273,pages([39])).
et_specification('et_ocs_160_2022',273,'datacenter_server_technical_support','documented_item','12.2. Importante observar que, dentro de cada contrato, a efetiva prestagao do servigo de Suporte Técnico tera periodos diferentes, de acordo com os grupos de ativos suportados, conforme indicado na tabela abaixo.').
et_provenance('c160_2022_et_00273','et_ocs_160_2022',paragraphs([273])).
et_provenance_page('c160_2022_et_00273','et_ocs_160_2022',pages([39])).
et_clause_scope('c160_2022_et_00273','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00274','ET 12.2','Tabela 1 - Periodos de prestacao do servigo contratado').
clause_of('c160_2022_et_00274','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',274,'Tabela 1 - Periodos de prestacao do servigo contratado').
et_source_item('et_ocs_160_2022',274,'pagina_39').
et_source_location('et_ocs_160_2022',274,pages([39])).
et_specification('et_ocs_160_2022',274,'datacenter_server_technical_support','documented_item','Tabela 1 - Periodos de prestacao do servigo contratado').
et_provenance('c160_2022_et_00274','et_ocs_160_2022',paragraphs([274])).
et_provenance_page('c160_2022_et_00274','et_ocs_160_2022',pages([39])).
et_clause_scope('c160_2022_et_00274','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00275','ET 12.2','Modelo Qtd Inicio da prestagao Fim da Renovavel do servico prestacao do até: servico Huawei 29/08/2022 oua 5 anos RH2288H').
clause_of('c160_2022_et_00275','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',275,'Modelo Qtd Inicio da prestagao Fim da Renovavel do servico prestacao do até: servico Huawei 29/08/2022 oua 5 anos RH2288H').
et_source_item('et_ocs_160_2022',275,'pagina_39').
et_source_location('et_ocs_160_2022',275,pages([39])).
et_specification('et_ocs_160_2022',275,'datacenter_server_technical_support','documented_item','Modelo Qtd Inicio da prestagao Fim da Renovavel do servico prestacao do até: servico Huawei 29/08/2022 oua 5 anos RH2288H').
et_provenance('c160_2022_et_00275','et_ocs_160_2022',paragraphs([275])).
et_provenance_page('c160_2022_et_00275','et_ocs_160_2022',pages([39])).
et_clause_scope('c160_2022_et_00275','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00276','ET 12.2','partir da assinatura do contrato, o que ocorrer por ultimo Huawei 29/08/2022 oua 5 anos RH5885H partir da assinatura 28/08/2024 do contrato, o que ocorrer por ultimo Huawei 07/03/2023 oua 5 anos RH5885H partir da assinatura 28/08/2024 do contrato, o que ocorrer por Ultimo DELL 07/03/2023 oua 5 anos Se 10 partir da assinatura 28/08/2024 do contrato, o que ocorrer por Ultimo DELL 29/08/2022 oua 5 anos Roos 33 partir da assinatura 28/08/2024 do contrato, o que ocorrer por Ultimo').
clause_of('c160_2022_et_00276','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',276,'partir da assinatura do contrato, o que ocorrer por ultimo Huawei 29/08/2022 oua 5 anos RH5885H partir da assinatura 28/08/2024 do contrato, o que ocorrer por ultimo Huawei 07/03/2023 oua 5 anos RH5885H partir da assinatura 28/08/2024 do contrato, o que ocorrer por Ultimo DELL 07/03/2023 oua 5 anos Se 10 partir da assinatura 28/08/2024 do contrato, o que ocorrer por Ultimo DELL 29/08/2022 oua 5 anos Roos 33 partir da assinatura 28/08/2024 do contrato, o que ocorrer por Ultimo').
et_source_item('et_ocs_160_2022',276,'pagina_39').
et_source_location('et_ocs_160_2022',276,pages([39])).
et_specification('et_ocs_160_2022',276,'datacenter_server_technical_support','documented_item','partir da assinatura do contrato, o que ocorrer por ultimo Huawei 29/08/2022 oua 5 anos RH5885H partir da assinatura 28/08/2024 do contrato, o que ocorrer por ultimo Huawei 07/03/2023 oua 5 anos RH5885H partir da assinatura 28/08/2024 do contrato, o que ocorrer por Ultimo DELL 07/03/2023 oua 5 anos Se 10 partir da assinatura 28/08/2024 do contrato, o que ocorrer por Ultimo DELL 29/08/2022 oua 5 anos Roos 33 partir da assinatura 28/08/2024 do contrato, o que ocorrer por Ultimo').
et_provenance('c160_2022_et_00276','et_ocs_160_2022',paragraphs([276])).
et_provenance_page('c160_2022_et_00276','et_ocs_160_2022',pages([39])).
et_clause_scope('c160_2022_et_00276','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00277','ET 12.2','72 28/08/2024').
clause_of('c160_2022_et_00277','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',277,'72 28/08/2024').
et_source_item('et_ocs_160_2022',277,'pagina_39').
et_source_location('et_ocs_160_2022',277,pages([39])).
et_specification('et_ocs_160_2022',277,'datacenter_server_technical_support','documented_item','72 28/08/2024').
et_provenance('c160_2022_et_00277','et_ocs_160_2022',paragraphs([277])).
et_provenance_page('c160_2022_et_00277','et_ocs_160_2022',pages([39])).
et_clause_scope('c160_2022_et_00277','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00278','ET 12.3','12.3. Ao fim da vigéncia inicial de 24 (vinte e quatro) meses, os contratos poderao ser prorrogados, por 6 (seis) ou 12 (doze) meses adicionais, até o limite legal de 5 (cinco)').
clause_of('c160_2022_et_00278','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',278,'12.3. Ao fim da vigéncia inicial de 24 (vinte e quatro) meses, os contratos poderao ser prorrogados, por 6 (seis) ou 12 (doze) meses adicionais, até o limite legal de 5 (cinco)').
et_source_item('et_ocs_160_2022',278,'12.3').
et_source_location('et_ocs_160_2022',278,pages([39])).
et_specification('et_ocs_160_2022',278,'datacenter_server_technical_support','documented_item','12.3. Ao fim da vigéncia inicial de 24 (vinte e quatro) meses, os contratos poderao ser prorrogados, por 6 (seis) ou 12 (doze) meses adicionais, até o limite legal de 5 (cinco)').
et_provenance('c160_2022_et_00278','et_ocs_160_2022',paragraphs([278])).
et_provenance_page('c160_2022_et_00278','et_ocs_160_2022',pages([39])).
et_clause_scope('c160_2022_et_00278','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00279','ET 12.3','anos, podendo a cada renovagao ser reduzida a quantidade de equipamentos suportados, mediante anuéncia da Contratada.').
clause_of('c160_2022_et_00279','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',279,'anos, podendo a cada renovagao ser reduzida a quantidade de equipamentos suportados, mediante anuéncia da Contratada.').
et_source_item('et_ocs_160_2022',279,'pagina_40').
et_source_location('et_ocs_160_2022',279,pages([40])).
et_specification('et_ocs_160_2022',279,'datacenter_server_technical_support','documented_item','anos, podendo a cada renovagao ser reduzida a quantidade de equipamentos suportados, mediante anuéncia da Contratada.').
et_provenance('c160_2022_et_00279','et_ocs_160_2022',paragraphs([279])).
et_provenance_page('c160_2022_et_00279','et_ocs_160_2022',pages([40])).
et_clause_scope('c160_2022_et_00279','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00280','ET 13','13. Condigdes de Pagamento:').
clause_of('c160_2022_et_00280','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',280,'13. Condigdes de Pagamento:').
et_source_item('et_ocs_160_2022',280,'13').
et_source_location('et_ocs_160_2022',280,pages([40])).
et_specification('et_ocs_160_2022',280,'datacenter_server_technical_support','documented_item','13. Condigdes de Pagamento:').
et_provenance('c160_2022_et_00280','et_ocs_160_2022',paragraphs([280])).
et_provenance_page('c160_2022_et_00280','et_ocs_160_2022',pages([40])).
et_clause_scope('c160_2022_et_00280','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00281','ET 13','O pagamento do servico de suporte e manutengao sera efetuado em parcelas mensais no més subsequente a prestagao do servico. O inicio da efetiva prestagao do servigo e, portanto, do seu pagamento, ocorrera conforme as datas estabelecidas na Tabela 1 — Periodos de prestagado do servico contratado.').
clause_of('c160_2022_et_00281','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',281,'O pagamento do servico de suporte e manutengao sera efetuado em parcelas mensais no més subsequente a prestagao do servico. O inicio da efetiva prestagao do servigo e, portanto, do seu pagamento, ocorrera conforme as datas estabelecidas na Tabela 1 — Periodos de prestagado do servico contratado.').
et_source_item('et_ocs_160_2022',281,'pagina_40').
et_source_location('et_ocs_160_2022',281,pages([40])).
et_specification('et_ocs_160_2022',281,'datacenter_server_technical_support','documented_item','O pagamento do servico de suporte e manutengao sera efetuado em parcelas mensais no més subsequente a prestagao do servico. O inicio da efetiva prestagao do servigo e, portanto, do seu pagamento, ocorrera conforme as datas estabelecidas na Tabela 1 — Periodos de prestagado do servico contratado.').
et_provenance('c160_2022_et_00281','et_ocs_160_2022',paragraphs([281])).
et_provenance_page('c160_2022_et_00281','et_ocs_160_2022',pages([40])).
et_clause_scope('c160_2022_et_00281','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00282','ET 13.1.1','13.1.1. A data base para o pagamento das faturas mensais sera definida pelo BNDES, sendo os valores do primeiro e do ultimo més de prestacao do servigo cobrados proporcionalmente ao tempo de prestacao do servico.').
clause_of('c160_2022_et_00282','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',282,'13.1.1. A data base para o pagamento das faturas mensais sera definida pelo BNDES, sendo os valores do primeiro e do ultimo més de prestacao do servigo cobrados proporcionalmente ao tempo de prestacao do servico.').
et_source_item('et_ocs_160_2022',282,'13.1.1').
et_source_location('et_ocs_160_2022',282,pages([40])).
et_specification('et_ocs_160_2022',282,'datacenter_server_technical_support','documented_item','13.1.1. A data base para o pagamento das faturas mensais sera definida pelo BNDES, sendo os valores do primeiro e do ultimo més de prestacao do servigo cobrados proporcionalmente ao tempo de prestacao do servico.').
et_provenance('c160_2022_et_00282','et_ocs_160_2022',paragraphs([282])).
et_provenance_page('c160_2022_et_00282','et_ocs_160_2022',pages([40])).
et_clause_scope('c160_2022_et_00282','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00283','ET 13.1.1','As faturas serao analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisao.').
clause_of('c160_2022_et_00283','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',283,'As faturas serao analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisao.').
et_source_item('et_ocs_160_2022',283,'pagina_40').
et_source_location('et_ocs_160_2022',283,pages([40])).
et_specification('et_ocs_160_2022',283,'datacenter_server_technical_support','documented_item','As faturas serao analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisao.').
et_provenance('c160_2022_et_00283','et_ocs_160_2022',paragraphs([283])).
et_provenance_page('c160_2022_et_00283','et_ocs_160_2022',pages([40])).
et_clause_scope('c160_2022_et_00283','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00284','ET 13.1.1','14, REAJUSTE').
clause_of('c160_2022_et_00284','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',284,'14, REAJUSTE').
et_source_item('et_ocs_160_2022',284,'pagina_40').
et_source_location('et_ocs_160_2022',284,pages([40])).
et_specification('et_ocs_160_2022',284,'datacenter_server_technical_support','documented_item','14, REAJUSTE').
et_provenance('c160_2022_et_00284','et_ocs_160_2022',paragraphs([284])).
et_provenance_page('c160_2022_et_00284','et_ocs_160_2022',pages([40])).
et_clause_scope('c160_2022_et_00284','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00285','ET 13.1.1','O equilibrio econédmico-financeiro do contrato sera mantido, conforme o caso, pela revisao ou pelo reajuste, observados os limites e condigdes constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estara limitado ao Indice de Custo de Tecnologia da Informagao - ICTI, divulgado pelo Instituto de Pesquisa Econémica Aplicada — IPEA, ou outro indice que vier a substitui-lo. Ressalte-se que este indice vem sendo utilizado nos contratos cujo objeto compreenda bens e servigos de TI').
clause_of('c160_2022_et_00285','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',285,'O equilibrio econédmico-financeiro do contrato sera mantido, conforme o caso, pela revisao ou pelo reajuste, observados os limites e condigdes constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estara limitado ao Indice de Custo de Tecnologia da Informagao - ICTI, divulgado pelo Instituto de Pesquisa Econémica Aplicada — IPEA, ou outro indice que vier a substitui-lo. Ressalte-se que este indice vem sendo utilizado nos contratos cujo objeto compreenda bens e servigos de TI').
et_source_item('et_ocs_160_2022',285,'pagina_40').
et_source_location('et_ocs_160_2022',285,pages([40])).
et_specification('et_ocs_160_2022',285,'datacenter_server_technical_support','documented_item','O equilibrio econédmico-financeiro do contrato sera mantido, conforme o caso, pela revisao ou pelo reajuste, observados os limites e condigdes constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estara limitado ao Indice de Custo de Tecnologia da Informagao - ICTI, divulgado pelo Instituto de Pesquisa Econémica Aplicada — IPEA, ou outro indice que vier a substitui-lo. Ressalte-se que este indice vem sendo utilizado nos contratos cujo objeto compreenda bens e servigos de TI').
et_provenance('c160_2022_et_00285','et_ocs_160_2022',paragraphs([285])).
et_provenance_page('c160_2022_et_00285','et_ocs_160_2022',pages([40])).
et_clause_scope('c160_2022_et_00285','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00286','ET 15','15. MATRIZ DE RISCO').
clause_of('c160_2022_et_00286','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',286,'15. MATRIZ DE RISCO').
et_source_item('et_ocs_160_2022',286,'15').
et_source_location('et_ocs_160_2022',286,pages([40])).
et_specification('et_ocs_160_2022',286,'datacenter_server_technical_support','documented_item','15. MATRIZ DE RISCO').
et_provenance('c160_2022_et_00286','et_ocs_160_2022',paragraphs([286])).
et_provenance_page('c160_2022_et_00286','et_ocs_160_2022',pages([40])).
et_clause_scope('c160_2022_et_00286','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00287','ET 15','Categoria do Descricdo (Consecneneial Medidas Alocacgao Risco iS 4 Mitigadoras do Risco Periodo sem cobertura dos Diligéncia da Atraso na execugdo do objeto servicos de Contratada na Contratada Risen contratual por culpa da Contratada. suporte e execu¢ao “ Atinente Ao aplicacao de contratual. Tempo da penalidades. Execugao Fatos retardadores ou impeditivos da Periodo sem execucdo do Contrato préprios do cobertura dos Planejamento Contratada risco ordinario da atividade servicos de empresarial. . empresarial ou da execugdo. suporte.').
clause_of('c160_2022_et_00287','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',287,'Categoria do Descricdo (Consecneneial Medidas Alocacgao Risco iS 4 Mitigadoras do Risco Periodo sem cobertura dos Diligéncia da Atraso na execugdo do objeto servicos de Contratada na Contratada Risen contratual por culpa da Contratada. suporte e execu¢ao “ Atinente Ao aplicacao de contratual. Tempo da penalidades. Execugao Fatos retardadores ou impeditivos da Periodo sem execucdo do Contrato préprios do cobertura dos Planejamento Contratada risco ordinario da atividade servicos de empresarial. . empresarial ou da execugdo. suporte.').
et_source_item('et_ocs_160_2022',287,'pagina_40').
et_source_location('et_ocs_160_2022',287,pages([40])).
et_specification('et_ocs_160_2022',287,'datacenter_server_technical_support','documented_item','Categoria do Descricdo (Consecneneial Medidas Alocacgao Risco iS 4 Mitigadoras do Risco Periodo sem cobertura dos Diligéncia da Atraso na execugdo do objeto servicos de Contratada na Contratada Risen contratual por culpa da Contratada. suporte e execu¢ao “ Atinente Ao aplicacao de contratual. Tempo da penalidades. Execugao Fatos retardadores ou impeditivos da Periodo sem execucdo do Contrato préprios do cobertura dos Planejamento Contratada risco ordinario da atividade servicos de empresarial. . empresarial ou da execugdo. suporte.').
et_provenance('c160_2022_et_00287','et_ocs_160_2022',paragraphs([287])).
et_provenance_page('c160_2022_et_00287','et_ocs_160_2022',pages([40])).
et_clause_scope('c160_2022_et_00287','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00288','ET 15','Atraso na execugdo do objeto').
clause_of('c160_2022_et_00288','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',288,'Atraso na execugdo do objeto').
et_source_item('et_ocs_160_2022',288,'pagina_41').
et_source_location('et_ocs_160_2022',288,pages([41])).
et_specification('et_ocs_160_2022',288,'datacenter_server_technical_support','documented_item','Atraso na execugdo do objeto').
et_provenance('c160_2022_et_00288','et_ocs_160_2022',paragraphs([288])).
et_provenance_page('c160_2022_et_00288','et_ocs_160_2022',pages([41])).
et_clause_scope('c160_2022_et_00288','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00289','ET 15','Periodo sem cobertura dos').
clause_of('c160_2022_et_00289','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',289,'Periodo sem cobertura dos').
et_source_item('et_ocs_160_2022',289,'pagina_41').
et_source_location('et_ocs_160_2022',289,pages([41])).
et_specification('et_ocs_160_2022',289,'datacenter_server_technical_support','documented_item','Periodo sem cobertura dos').
et_provenance('c160_2022_et_00289','et_ocs_160_2022',paragraphs([289])).
et_provenance_page('c160_2022_et_00289','et_ocs_160_2022',pages([41])).
et_clause_scope('c160_2022_et_00289','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00290','ET 15','Cumprimento pelo BNDES das atividades').
clause_of('c160_2022_et_00290','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',290,'Cumprimento pelo BNDES das atividades').
et_source_item('et_ocs_160_2022',290,'pagina_41').
et_source_location('et_ocs_160_2022',290,pages([41])).
et_specification('et_ocs_160_2022',290,'datacenter_server_technical_support','documented_item','Cumprimento pelo BNDES das atividades').
et_provenance('c160_2022_et_00290','et_ocs_160_2022',paragraphs([290])).
et_provenance_page('c160_2022_et_00290','et_ocs_160_2022',pages([41])).
et_clause_scope('c160_2022_et_00290','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00291','ET 15',': necessarias a BNDES contratual por culpa do BNDES servicos de regular suporte. gular execu¢ao contratual. Fatos retardadores ou impeditivos da execucdo do Contrato que nao estejam na sua dlea ordinaria, tais ae A Aumento do como fatos do principe, caso fortuito a 4 custo do Revisdo de ou de forga maior, bem como 0 roduto e/ou reco. BNDES retardamento determinado pelo Pp " Prego. do servico. BNDES, que comprovadamente repercuta no preco contratado, observada a disciplina contratual. Alteragdo de enquadramento tributario, em razdo do resultado ou Aumento ou de mudanga da atividade empresarial, diminuicdo do Planejamento Contratada bem como por erro da Contratada na lucro da tributario. . avaliacdo da hipotese de incidéncia Contratada. tributaria. Aumento do Instrumentos custo do financeiros Variacdo da taxa de cambio roduto e/ou de protegao Contratada me servico cambial So. (hedge). Risco da Elevacao dos custos operacionais para Atividade o desenvolvimento da atividade Aumento do Empresarial empresarial em geral e para a custo do Reajuste anual BNDES execucao do objeto em particular, tais produto e/ou de preco. como aumento de preco de insumos, do servico. prestadores de servico e mao de obra. Elevacao dos custos operacionais definidos na linha anterior, quando Aumento do Planejamento superior ao indice de reajuste previsto custo do em het al Contratado na Clausula de Equilibrio Econdmico- roduto e/ou P “ Financeiro do Contrato. i lo servico. Geracao de 5 ¢ Ressarcimento, custos ela trabalhistas Pr e/ou Contratada, ou Responsabilizagéo do BNDES por revidencidrios retencado de Riscos verbas trabalhistas e previdencidrias te ° BNDES pagamento e Trabalhista e dos profissionais da Contratada ven de ’ compensagao Contratada Previdencidrio | alocados na execugao do objeto eventuais com valores a contratual. 7 esta devidos, honorarios - an da quantia advocaticios, . multas e verbas despendida pelo BNDES.').
clause_of('c160_2022_et_00291','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',291,': necessarias a BNDES contratual por culpa do BNDES servicos de regular suporte. gular execu¢ao contratual. Fatos retardadores ou impeditivos da execucdo do Contrato que nao estejam na sua dlea ordinaria, tais ae A Aumento do como fatos do principe, caso fortuito a 4 custo do Revisdo de ou de forga maior, bem como 0 roduto e/ou reco. BNDES retardamento determinado pelo Pp " Prego. do servico. BNDES, que comprovadamente repercuta no preco contratado, observada a disciplina contratual. Alteragdo de enquadramento tributario, em razdo do resultado ou Aumento ou de mudanga da atividade empresarial, diminuicdo do Planejamento Contratada bem como por erro da Contratada na lucro da tributario. . avaliacdo da hipotese de incidéncia Contratada. tributaria. Aumento do Instrumentos custo do financeiros Variacdo da taxa de cambio roduto e/ou de protegao Contratada me servico cambial So. (hedge). Risco da Elevacao dos custos operacionais para Atividade o desenvolvimento da atividade Aumento do Empresarial empresarial em geral e para a custo do Reajuste anual BNDES execucao do objeto em particular, tais produto e/ou de preco. como aumento de preco de insumos, do servico. prestadores de servico e mao de obra. Elevacao dos custos operacionais definidos na linha anterior, quando Aumento do Planejamento superior ao indice de reajuste previsto custo do em het al Contratado na Clausula de Equilibrio Econdmico- roduto e/ou P “ Financeiro do Contrato. i lo servico. Geracao de 5 ¢ Ressarcimento, custos ela trabalhistas Pr e/ou Contratada, ou Responsabilizagéo do BNDES por revidencidrios retencado de Riscos verbas trabalhistas e previdencidrias te ° BNDES pagamento e Trabalhista e dos profissionais da Contratada ven de ’ compensagao Contratada Previdencidrio | alocados na execugao do objeto eventuais com valores a contratual. 7 esta devidos, honorarios - an da quantia advocaticios, . multas e verbas despendida pelo BNDES.').
et_source_item('et_ocs_160_2022',291,'pagina_41').
et_source_location('et_ocs_160_2022',291,pages([41])).
et_specification('et_ocs_160_2022',291,'datacenter_server_technical_support','documented_item',': necessarias a BNDES contratual por culpa do BNDES servicos de regular suporte. gular execu¢ao contratual. Fatos retardadores ou impeditivos da execucdo do Contrato que nao estejam na sua dlea ordinaria, tais ae A Aumento do como fatos do principe, caso fortuito a 4 custo do Revisdo de ou de forga maior, bem como 0 roduto e/ou reco. BNDES retardamento determinado pelo Pp " Prego. do servico. BNDES, que comprovadamente repercuta no preco contratado, observada a disciplina contratual. Alteragdo de enquadramento tributario, em razdo do resultado ou Aumento ou de mudanga da atividade empresarial, diminuicdo do Planejamento Contratada bem como por erro da Contratada na lucro da tributario. . avaliacdo da hipotese de incidéncia Contratada. tributaria. Aumento do Instrumentos custo do financeiros Variacdo da taxa de cambio roduto e/ou de protegao Contratada me servico cambial So. (hedge). Risco da Elevacao dos custos operacionais para Atividade o desenvolvimento da atividade Aumento do Empresarial empresarial em geral e para a custo do Reajuste anual BNDES execucao do objeto em particular, tais produto e/ou de preco. como aumento de preco de insumos, do servico. prestadores de servico e mao de obra. Elevacao dos custos operacionais definidos na linha anterior, quando Aumento do Planejamento superior ao indice de reajuste previsto custo do em het al Contratado na Clausula de Equilibrio Econdmico- roduto e/ou P “ Financeiro do Contrato. i lo servico. Geracao de 5 ¢ Ressarcimento, custos ela trabalhistas Pr e/ou Contratada, ou Responsabilizagéo do BNDES por revidencidrios retencado de Riscos verbas trabalhistas e previdencidrias te ° BNDES pagamento e Trabalhista e dos profissionais da Contratada ven de ’ compensagao Contratada Previdencidrio | alocados na execugao do objeto eventuais com valores a contratual. 7 esta devidos, honorarios - an da quantia advocaticios, . multas e verbas despendida pelo BNDES.').
et_provenance('c160_2022_et_00291','et_ocs_160_2022',paragraphs([291])).
et_provenance_page('c160_2022_et_00291','et_ocs_160_2022',pages([41])).
et_clause_scope('c160_2022_et_00291','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00292','ET 15','sucumbenciais.').
clause_of('c160_2022_et_00292','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',292,'sucumbenciais.').
et_source_item('et_ocs_160_2022',292,'pagina_41').
et_source_location('et_ocs_160_2022',292,pages([41])).
et_specification('et_ocs_160_2022',292,'datacenter_server_technical_support','documented_item','sucumbenciais.').
et_provenance('c160_2022_et_00292','et_ocs_160_2022',paragraphs([292])).
et_provenance_page('c160_2022_et_00292','et_ocs_160_2022',pages([41])).
et_clause_scope('c160_2022_et_00292','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00293','ET 15','Ressarcimento, pela Contratada,').
clause_of('c160_2022_et_00293','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',293,'Ressarcimento, pela Contratada,').
et_source_item('et_ocs_160_2022',293,'pagina_42').
et_source_location('et_ocs_160_2022',293,pages([42])).
et_specification('et_ocs_160_2022',293,'datacenter_server_technical_support','documented_item','Ressarcimento, pela Contratada,').
et_provenance('c160_2022_et_00293','et_ocs_160_2022',paragraphs([293])).
et_provenance_page('c160_2022_et_00293','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00293','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00294','ET 15','ou retencdo de Responsabilizagéo do BNDES por Débito ou pagamento e').
clause_of('c160_2022_et_00294','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',294,'ou retencdo de Responsabilizagéo do BNDES por Débito ou pagamento e').
et_source_item('et_ocs_160_2022',294,'pagina_42').
et_source_location('et_ocs_160_2022',294,pages([42])).
et_specification('et_ocs_160_2022',294,'datacenter_server_technical_support','documented_item','ou retencdo de Responsabilizagéo do BNDES por Débito ou pagamento e').
et_provenance('c160_2022_et_00294','et_ocs_160_2022',paragraphs([294])).
et_provenance_page('c160_2022_et_00294','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00294','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00295','ET 15','Risco - A . Ade ~ recolhimento indevido em valor menor crédito compensagao').
clause_of('c160_2022_et_00295','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',295,'Risco - A . Ade ~ recolhimento indevido em valor menor crédito compensagao').
et_source_item('et_ocs_160_2022',295,'pagina_42').
et_source_location('et_ocs_160_2022',295,pages([42])).
et_specification('et_ocs_160_2022',295,'datacenter_server_technical_support','documented_item','Risco - A . Ade ~ recolhimento indevido em valor menor crédito compensagao').
et_provenance('c160_2022_et_00295','et_ocs_160_2022',paragraphs([295])).
et_provenance_page('c160_2022_et_00295','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00295','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00296','ET 15','Tributario e Fiscal (nado').
clause_of('c160_2022_et_00296','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',296,'Tributario e Fiscal (nado').
et_source_item('et_ocs_160_2022',296,'pagina_42').
et_source_location('et_ocs_160_2022',296,pages([42])).
et_specification('et_ocs_160_2022',296,'datacenter_server_technical_support','documented_item','Tributario e Fiscal (nado').
et_provenance('c160_2022_et_00296','et_ocs_160_2022',paragraphs([296])).
et_provenance_page('c160_2022_et_00296','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00296','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00297','ET 15','nerd de auséncia de recolhimento, quando ou fiscal (nado esta devidos, tributario).').
clause_of('c160_2022_et_00297','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',297,'nerd de auséncia de recolhimento, quando ou fiscal (nado esta devidos, tributario).').
et_source_item('et_ocs_160_2022',297,'pagina_42').
et_source_location('et_ocs_160_2022',297,pages([42])).
et_specification('et_ocs_160_2022',297,'datacenter_server_technical_support','documented_item','nerd de auséncia de recolhimento, quando ou fiscal (nado esta devidos, tributario).').
et_provenance('c160_2022_et_00297','et_ocs_160_2022',paragraphs([297])).
et_provenance_page('c160_2022_et_00297','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00297','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00298','ET 15','devido, sem que haja culpa do BNDES. tributario). da').
clause_of('c160_2022_et_00298','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',298,'devido, sem que haja culpa do BNDES. tributario). da').
et_source_item('et_ocs_160_2022',298,'pagina_42').
et_source_location('et_ocs_160_2022',298,pages([42])).
et_specification('et_ocs_160_2022',298,'datacenter_server_technical_support','documented_item','devido, sem que haja culpa do BNDES. tributario). da').
et_provenance('c160_2022_et_00298','et_ocs_160_2022',paragraphs([298])).
et_provenance_page('c160_2022_et_00298','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00298','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00299','ET 15','quantia despendida pelo BNDES.').
clause_of('c160_2022_et_00299','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',299,'quantia despendida pelo BNDES.').
et_source_item('et_ocs_160_2022',299,'pagina_42').
et_source_location('et_ocs_160_2022',299,pages([42])).
et_specification('et_ocs_160_2022',299,'datacenter_server_technical_support','documented_item','quantia despendida pelo BNDES.').
et_provenance('c160_2022_et_00299','et_ocs_160_2022',paragraphs([299])).
et_provenance_page('c160_2022_et_00299','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00299','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00300','ET 15','ou maior que o necessario, ou ainda tributario com valores a Contratada').
clause_of('c160_2022_et_00300','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',300,'ou maior que o necessario, ou ainda tributario com valores a Contratada').
et_source_item('et_ocs_160_2022',300,'pagina_42').
et_source_location('et_ocs_160_2022',300,pages([42])).
et_specification('et_ocs_160_2022',300,'datacenter_server_technical_support','documented_item','ou maior que o necessario, ou ainda tributario com valores a Contratada').
et_provenance('c160_2022_et_00300','et_ocs_160_2022',paragraphs([300])).
et_provenance_page('c160_2022_et_00300','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00300','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00301','ET 16','16. OBRIGACOES ESPECIAIS DA(S) CONTRATADA(S)').
clause_of('c160_2022_et_00301','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',301,'16. OBRIGACOES ESPECIAIS DA(S) CONTRATADA(S)').
et_source_item('et_ocs_160_2022',301,'16').
et_source_location('et_ocs_160_2022',301,pages([42])).
et_specification('et_ocs_160_2022',301,'datacenter_server_technical_support','documented_item','16. OBRIGACOES ESPECIAIS DA(S) CONTRATADA(S)').
et_provenance('c160_2022_et_00301','et_ocs_160_2022',paragraphs([301])).
et_provenance_page('c160_2022_et_00301','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00301','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00302','ET 16.1','16.1. Além das demais obrigagdes estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigagdes da Contratada:').
clause_of('c160_2022_et_00302','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',302,'16.1. Além das demais obrigagdes estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigagdes da Contratada:').
et_source_item('et_ocs_160_2022',302,'16.1').
et_source_location('et_ocs_160_2022',302,pages([42])).
et_specification('et_ocs_160_2022',302,'datacenter_server_technical_support','documented_item','16.1. Além das demais obrigagdes estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigagdes da Contratada:').
et_provenance('c160_2022_et_00302','et_ocs_160_2022',paragraphs([302])).
et_provenance_page('c160_2022_et_00302','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00302','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00303','ET 16.1','16.1.1.Informar, em até 10 (dez) dias Uteis apds a convocagao do BNDES, o numero de telefone com tarifagao reversa (tipo 0800) para abertura de chamados referentes ao Servigo de Suporte Técnico.').
clause_of('c160_2022_et_00303','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',303,'16.1.1.Informar, em até 10 (dez) dias Uteis apds a convocagao do BNDES, o numero de telefone com tarifagao reversa (tipo 0800) para abertura de chamados referentes ao Servigo de Suporte Técnico.').
et_source_item('et_ocs_160_2022',303,'pagina_42').
et_source_location('et_ocs_160_2022',303,pages([42])).
et_specification('et_ocs_160_2022',303,'datacenter_server_technical_support','documented_item','16.1.1.Informar, em até 10 (dez) dias Uteis apds a convocagao do BNDES, o numero de telefone com tarifagao reversa (tipo 0800) para abertura de chamados referentes ao Servigo de Suporte Técnico.').
et_provenance('c160_2022_et_00303','et_ocs_160_2022',paragraphs([303])).
et_provenance_page('c160_2022_et_00303','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00303','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00304','ET 16.1','16.1.2.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, nao podendo, em qualquer hipdtese, transferir a outras empresas a responsabilidade por problemas ocorridos na execugao do servico.').
clause_of('c160_2022_et_00304','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',304,'16.1.2.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, nao podendo, em qualquer hipdtese, transferir a outras empresas a responsabilidade por problemas ocorridos na execugao do servico.').
et_source_item('et_ocs_160_2022',304,'pagina_42').
et_source_location('et_ocs_160_2022',304,pages([42])).
et_specification('et_ocs_160_2022',304,'datacenter_server_technical_support','documented_item','16.1.2.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, nao podendo, em qualquer hipdtese, transferir a outras empresas a responsabilidade por problemas ocorridos na execugao do servico.').
et_provenance('c160_2022_et_00304','et_ocs_160_2022',paragraphs([304])).
et_provenance_page('c160_2022_et_00304','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00304','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00305','ET 16.1','16.1.3.Indicar um profissional para a fungao de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigacdes contratuais, e para participar de reunibes de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of('c160_2022_et_00305','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',305,'16.1.3.Indicar um profissional para a fungao de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigacdes contratuais, e para participar de reunibes de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_160_2022',305,'pagina_42').
et_source_location('et_ocs_160_2022',305,pages([42])).
et_specification('et_ocs_160_2022',305,'datacenter_server_technical_support','documented_item','16.1.3.Indicar um profissional para a fungao de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigacdes contratuais, e para participar de reunibes de acompanhamento, sempre que solicitado pelo BNDES.').
et_provenance('c160_2022_et_00305','et_ocs_160_2022',paragraphs([305])).
et_provenance_page('c160_2022_et_00305','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00305','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00306','ET 16.1','16.1.4.Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais e demais informagées, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, sendo vedada a divulgagao das informagées obtidas a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados;').
clause_of('c160_2022_et_00306','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',306,'16.1.4.Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais e demais informagées, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, sendo vedada a divulgagao das informagées obtidas a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados;').
et_source_item('et_ocs_160_2022',306,'pagina_42').
et_source_location('et_ocs_160_2022',306,pages([42])).
et_specification('et_ocs_160_2022',306,'datacenter_server_technical_support','documented_item','16.1.4.Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais e demais informagées, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, sendo vedada a divulgagao das informagées obtidas a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados;').
et_provenance('c160_2022_et_00306','et_ocs_160_2022',paragraphs([306])).
et_provenance_page('c160_2022_et_00306','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00306','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00307','ET 16.1','16.1.5.Apresentar, antes do inicio da prestagao dos servigos, Termo de Confidencialidade — Modelo A (Representante), cuja minuta 6 apresentada no Edital, assinado por seus representantes legais;').
clause_of('c160_2022_et_00307','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',307,'16.1.5.Apresentar, antes do inicio da prestagao dos servigos, Termo de Confidencialidade — Modelo A (Representante), cuja minuta 6 apresentada no Edital, assinado por seus representantes legais;').
et_source_item('et_ocs_160_2022',307,'pagina_42').
et_source_location('et_ocs_160_2022',307,pages([42])).
et_specification('et_ocs_160_2022',307,'datacenter_server_technical_support','documented_item','16.1.5.Apresentar, antes do inicio da prestagao dos servigos, Termo de Confidencialidade — Modelo A (Representante), cuja minuta 6 apresentada no Edital, assinado por seus representantes legais;').
et_provenance('c160_2022_et_00307','et_ocs_160_2022',paragraphs([307])).
et_provenance_page('c160_2022_et_00307','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00307','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00308','ET 16.1','16.1.6.Apresentar, antes do inicio da prestagao dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade — Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
clause_of('c160_2022_et_00308','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',308,'16.1.6.Apresentar, antes do inicio da prestagao dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade — Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
et_source_item('et_ocs_160_2022',308,'pagina_42').
et_source_location('et_ocs_160_2022',308,pages([42])).
et_specification('et_ocs_160_2022',308,'datacenter_server_technical_support','documented_item','16.1.6.Apresentar, antes do inicio da prestagao dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade — Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
et_provenance('c160_2022_et_00308','et_ocs_160_2022',paragraphs([308])).
et_provenance_page('c160_2022_et_00308','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00308','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00309','ET 16.1','16.1.7.Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no subitem anterior desta Clausula;').
clause_of('c160_2022_et_00309','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',309,'16.1.7.Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no subitem anterior desta Clausula;').
et_source_item('et_ocs_160_2022',309,'pagina_42').
et_source_location('et_ocs_160_2022',309,pages([42])).
et_specification('et_ocs_160_2022',309,'datacenter_server_technical_support','documented_item','16.1.7.Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no subitem anterior desta Clausula;').
et_provenance('c160_2022_et_00309','et_ocs_160_2022',paragraphs([309])).
et_provenance_page('c160_2022_et_00309','et_ocs_160_2022',pages([42])).
et_clause_scope('c160_2022_et_00309','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00310','ET 16.1','16.1.8.Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c160_2022_et_00310','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',310,'16.1.8.Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_item('et_ocs_160_2022',310,'pagina_43').
et_source_location('et_ocs_160_2022',310,pages([43])).
et_specification('et_ocs_160_2022',310,'datacenter_server_technical_support','documented_item','16.1.8.Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_provenance('c160_2022_et_00310','et_ocs_160_2022',paragraphs([310])).
et_provenance_page('c160_2022_et_00310','et_ocs_160_2022',pages([43])).
et_clause_scope('c160_2022_et_00310','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00311','ET 16.1','16.1.9.Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of('c160_2022_et_00311','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',311,'16.1.9.Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_source_item('et_ocs_160_2022',311,'pagina_43').
et_source_location('et_ocs_160_2022',311,pages([43])).
et_specification('et_ocs_160_2022',311,'datacenter_server_technical_support','documented_item','16.1.9.Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_provenance('c160_2022_et_00311','et_ocs_160_2022',paragraphs([311])).
et_provenance_page('c160_2022_et_00311','et_ocs_160_2022',pages([43])).
et_clause_scope('c160_2022_et_00311','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00312','ET 16.1.10','16.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
clause_of('c160_2022_et_00312','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',312,'16.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
et_source_item('et_ocs_160_2022',312,'16.1.10').
et_source_location('et_ocs_160_2022',312,pages([43])).
et_specification('et_ocs_160_2022',312,'datacenter_server_technical_support','documented_item','16.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
et_provenance('c160_2022_et_00312','et_ocs_160_2022',paragraphs([312])).
et_provenance_page('c160_2022_et_00312','et_ocs_160_2022',pages([43])).
et_clause_scope('c160_2022_et_00312','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00313','ET 17','17. Listagem de servidores - Item I - Huawei RH2288H V3 Modelo Início do Suporte Huawei RH2288H V3 29/08/2022 Localização Número de Série Rio - DC1 2102311GHE10GC000472 Rio - DC1 2102311GHE10GC000539 Rio - DC1 2102311GHE10GC000482 Rio - DC1 2102311GHE10GC000500 Rio - DC1 2102311GHE10GC000484 Rio - DC1 2102311GHE10GC000526 Rio - DC1 2102311GHE10GC000540 Rio - DC1 2102311GHE10GC000498 Rio - DC1 2102311GHE10GC000481 Rio - DC1 2102311GHE10GC000492 Rio - DC1 2102311GHE10GC000490 Rio - DC1 2102311GHE10GC000499 Rio - DC1 2102311GHE10GC000480 Rio - DC1 2102311GHE10GC000491 Rio - DC1 2102311GHE10GC000470 Rio - DC1 2102311GHE10GC000483 Rio - DC1 2102311GHE10GC000493 Rio - DC1 2102311GHE10GC000473 Rio - DC1 2102311GHE10GC000471 Rio - DC1 2102311GHE10GC000524 Rio - DC1 2102311GHE10GC000505 Rio - DC1 2102311GHE10GC000527 Rio - DC1 2102311GHE10GC000523 Rio - DC1 2102311GHE10GC000520 Rio - DC1 2102311GHE10GC000497 Rio - DC1 2102311GHE10GC000496 Rio - DC1 2102311GHE10GC000474 Rio - DC1 2102311GHE10GC000495 Rio - DC1 2102311GHE10GC000536').
clause_of('c160_2022_et_00313','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',313,'17. Listagem de servidores - Item I - Huawei RH2288H V3 Modelo Início do Suporte Huawei RH2288H V3 29/08/2022 Localização Número de Série Rio - DC1 2102311GHE10GC000472 Rio - DC1 2102311GHE10GC000539 Rio - DC1 2102311GHE10GC000482 Rio - DC1 2102311GHE10GC000500 Rio - DC1 2102311GHE10GC000484 Rio - DC1 2102311GHE10GC000526 Rio - DC1 2102311GHE10GC000540 Rio - DC1 2102311GHE10GC000498 Rio - DC1 2102311GHE10GC000481 Rio - DC1 2102311GHE10GC000492 Rio - DC1 2102311GHE10GC000490 Rio - DC1 2102311GHE10GC000499 Rio - DC1 2102311GHE10GC000480 Rio - DC1 2102311GHE10GC000491 Rio - DC1 2102311GHE10GC000470 Rio - DC1 2102311GHE10GC000483 Rio - DC1 2102311GHE10GC000493 Rio - DC1 2102311GHE10GC000473 Rio - DC1 2102311GHE10GC000471 Rio - DC1 2102311GHE10GC000524 Rio - DC1 2102311GHE10GC000505 Rio - DC1 2102311GHE10GC000527 Rio - DC1 2102311GHE10GC000523 Rio - DC1 2102311GHE10GC000520 Rio - DC1 2102311GHE10GC000497 Rio - DC1 2102311GHE10GC000496 Rio - DC1 2102311GHE10GC000474 Rio - DC1 2102311GHE10GC000495 Rio - DC1 2102311GHE10GC000536').
et_source_item('et_ocs_160_2022',313,'17').
et_source_location('et_ocs_160_2022',313,pages([43])).
et_specification('et_ocs_160_2022',313,'datacenter_server_technical_support','documented_item','17. Listagem de servidores - Item I - Huawei RH2288H V3 Modelo Início do Suporte Huawei RH2288H V3 29/08/2022 Localização Número de Série Rio - DC1 2102311GHE10GC000472 Rio - DC1 2102311GHE10GC000539 Rio - DC1 2102311GHE10GC000482 Rio - DC1 2102311GHE10GC000500 Rio - DC1 2102311GHE10GC000484 Rio - DC1 2102311GHE10GC000526 Rio - DC1 2102311GHE10GC000540 Rio - DC1 2102311GHE10GC000498 Rio - DC1 2102311GHE10GC000481 Rio - DC1 2102311GHE10GC000492 Rio - DC1 2102311GHE10GC000490 Rio - DC1 2102311GHE10GC000499 Rio - DC1 2102311GHE10GC000480 Rio - DC1 2102311GHE10GC000491 Rio - DC1 2102311GHE10GC000470 Rio - DC1 2102311GHE10GC000483 Rio - DC1 2102311GHE10GC000493 Rio - DC1 2102311GHE10GC000473 Rio - DC1 2102311GHE10GC000471 Rio - DC1 2102311GHE10GC000524 Rio - DC1 2102311GHE10GC000505 Rio - DC1 2102311GHE10GC000527 Rio - DC1 2102311GHE10GC000523 Rio - DC1 2102311GHE10GC000520 Rio - DC1 2102311GHE10GC000497 Rio - DC1 2102311GHE10GC000496 Rio - DC1 2102311GHE10GC000474 Rio - DC1 2102311GHE10GC000495 Rio - DC1 2102311GHE10GC000536').
et_provenance('c160_2022_et_00313','et_ocs_160_2022',paragraphs([313])).
et_provenance_page('c160_2022_et_00313','et_ocs_160_2022',pages([43])).
et_clause_scope('c160_2022_et_00313','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00314','ET 17','Rio - DC1 2102311GHE10GC000525 Rio - DC1 2102311GHE10GC000509 Rio - DC1 2102311GHE10GC000521 Rio - DC1 2102311GHE10GC000508 Rio - DC1 2102311GHE10GC000479 Rio - DC1 2102311GHE10GC000528 Rio - DC1 2102311GHE10GC000522 Rio - DC1 2102311GHE10GC000477 Rio - DC1 2102311GHE10GC000519 Rio - DC1 2102311GHE10GC000506 Brasília 2102311GHE10GC000517 Brasília 2102311GHE10GC000518 São Paulo 2102311GHE10GC000469 São Paulo 2102311GHE10GC000538 Recife 2102311GHE10GC000516 Recife 2102311GHE10GC000515 Rio - DC2 2102311GHE10GC000486 Rio - DC2 2102311GHE10GC000534 Rio - DC2 2102311GHE10GC000485 Rio - DC2 2102311GHE10GC000476 Rio - DC2 2102311GHE10GC000510 Rio - DC2 2102311GHE10GC000494 Rio - DC2 2102311GHE10GC000512 Rio - DC2 2102311GHE10GC000531 Rio - DC2 2102311GHE10GC000511 Rio - DC2 2102311GHE10GC000533 Rio - DC2 2102311GHE10GC000537 Rio - DC2 2102311GHE10GC000489 Rio - DC2 2102311GHE10GC000513 Rio - DC2 2102311GHE10GC000488 Rio - DC2 2102311GHE10GC000478 Rio - DC2 2102311GHE10GC000507 Rio - DC2 2102311GHE10GC000487 Rio - DC2 2102311GHE10GC000529 Rio - DC2 2102311GHE10GC000514 Rio - DC2 2102311GHE10GC000532 Rio - DC2 2102311GHE10GC000530 Rio - DC2 2102311GHE10GC000501 Rio - DC2 2102311GHE10GC000475 Rio - DC2 2102311GHE10GC000502 Rio - DC2 2102311GHE10GC000503 Rio - DC2 2102311GHE10GC000504 Rio - DC2 2102311GHE10GC000535').
clause_of('c160_2022_et_00314','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',314,'Rio - DC1 2102311GHE10GC000525 Rio - DC1 2102311GHE10GC000509 Rio - DC1 2102311GHE10GC000521 Rio - DC1 2102311GHE10GC000508 Rio - DC1 2102311GHE10GC000479 Rio - DC1 2102311GHE10GC000528 Rio - DC1 2102311GHE10GC000522 Rio - DC1 2102311GHE10GC000477 Rio - DC1 2102311GHE10GC000519 Rio - DC1 2102311GHE10GC000506 Brasília 2102311GHE10GC000517 Brasília 2102311GHE10GC000518 São Paulo 2102311GHE10GC000469 São Paulo 2102311GHE10GC000538 Recife 2102311GHE10GC000516 Recife 2102311GHE10GC000515 Rio - DC2 2102311GHE10GC000486 Rio - DC2 2102311GHE10GC000534 Rio - DC2 2102311GHE10GC000485 Rio - DC2 2102311GHE10GC000476 Rio - DC2 2102311GHE10GC000510 Rio - DC2 2102311GHE10GC000494 Rio - DC2 2102311GHE10GC000512 Rio - DC2 2102311GHE10GC000531 Rio - DC2 2102311GHE10GC000511 Rio - DC2 2102311GHE10GC000533 Rio - DC2 2102311GHE10GC000537 Rio - DC2 2102311GHE10GC000489 Rio - DC2 2102311GHE10GC000513 Rio - DC2 2102311GHE10GC000488 Rio - DC2 2102311GHE10GC000478 Rio - DC2 2102311GHE10GC000507 Rio - DC2 2102311GHE10GC000487 Rio - DC2 2102311GHE10GC000529 Rio - DC2 2102311GHE10GC000514 Rio - DC2 2102311GHE10GC000532 Rio - DC2 2102311GHE10GC000530 Rio - DC2 2102311GHE10GC000501 Rio - DC2 2102311GHE10GC000475 Rio - DC2 2102311GHE10GC000502 Rio - DC2 2102311GHE10GC000503 Rio - DC2 2102311GHE10GC000504 Rio - DC2 2102311GHE10GC000535').
et_source_item('et_ocs_160_2022',314,'pagina_44').
et_source_location('et_ocs_160_2022',314,pages([44])).
et_specification('et_ocs_160_2022',314,'datacenter_server_technical_support','documented_item','Rio - DC1 2102311GHE10GC000525 Rio - DC1 2102311GHE10GC000509 Rio - DC1 2102311GHE10GC000521 Rio - DC1 2102311GHE10GC000508 Rio - DC1 2102311GHE10GC000479 Rio - DC1 2102311GHE10GC000528 Rio - DC1 2102311GHE10GC000522 Rio - DC1 2102311GHE10GC000477 Rio - DC1 2102311GHE10GC000519 Rio - DC1 2102311GHE10GC000506 Brasília 2102311GHE10GC000517 Brasília 2102311GHE10GC000518 São Paulo 2102311GHE10GC000469 São Paulo 2102311GHE10GC000538 Recife 2102311GHE10GC000516 Recife 2102311GHE10GC000515 Rio - DC2 2102311GHE10GC000486 Rio - DC2 2102311GHE10GC000534 Rio - DC2 2102311GHE10GC000485 Rio - DC2 2102311GHE10GC000476 Rio - DC2 2102311GHE10GC000510 Rio - DC2 2102311GHE10GC000494 Rio - DC2 2102311GHE10GC000512 Rio - DC2 2102311GHE10GC000531 Rio - DC2 2102311GHE10GC000511 Rio - DC2 2102311GHE10GC000533 Rio - DC2 2102311GHE10GC000537 Rio - DC2 2102311GHE10GC000489 Rio - DC2 2102311GHE10GC000513 Rio - DC2 2102311GHE10GC000488 Rio - DC2 2102311GHE10GC000478 Rio - DC2 2102311GHE10GC000507 Rio - DC2 2102311GHE10GC000487 Rio - DC2 2102311GHE10GC000529 Rio - DC2 2102311GHE10GC000514 Rio - DC2 2102311GHE10GC000532 Rio - DC2 2102311GHE10GC000530 Rio - DC2 2102311GHE10GC000501 Rio - DC2 2102311GHE10GC000475 Rio - DC2 2102311GHE10GC000502 Rio - DC2 2102311GHE10GC000503 Rio - DC2 2102311GHE10GC000504 Rio - DC2 2102311GHE10GC000535').
et_provenance('c160_2022_et_00314','et_ocs_160_2022',paragraphs([314])).
et_provenance_page('c160_2022_et_00314','et_ocs_160_2022',pages([44])).
et_clause_scope('c160_2022_et_00314','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00315','ET 18','18. Listagem de servidores - Item I - Huawei RH5885H V3 Modelo Início do Suporte Huawei RH5885H V3 29/08/2022').
clause_of('c160_2022_et_00315','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',315,'18. Listagem de servidores - Item I - Huawei RH5885H V3 Modelo Início do Suporte Huawei RH5885H V3 29/08/2022').
et_source_item('et_ocs_160_2022',315,'18').
et_source_location('et_ocs_160_2022',315,pages([44])).
et_specification('et_ocs_160_2022',315,'datacenter_server_technical_support','documented_item','18. Listagem de servidores - Item I - Huawei RH5885H V3 Modelo Início do Suporte Huawei RH5885H V3 29/08/2022').
et_provenance('c160_2022_et_00315','et_ocs_160_2022',paragraphs([315])).
et_provenance_page('c160_2022_et_00315','et_ocs_160_2022',pages([44])).
et_clause_scope('c160_2022_et_00315','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00316','ET 18','Localização Número de Série Rio - DC1 2102311PQH10GC000059 Rio - DC1 2102311PQH10GC000064 Rio - DC1 2102311PQH10GC000053 Rio - DC1 2102311PQH10GC000060 Rio - DC1 2102311PQH10GC000056 Rio - DC1 2102311PQH10GC000049 Rio - DC1 2102311PQH10GC000062 Rio - DC1 2102311PQH10GC000057 Rio - DC1 2102311PQH10GC000050 Rio - DC1 2102311PQH10GC000054 Rio - DC1 2102311PQH10GC000063 Rio - DC2 2102311PQH10GC000051 Rio - DC2 2102311PQH10GC000065 Rio - DC2 2102311PQH10GC000061 Rio - DC2 2102311PQH10GC000052 Rio - DC2 2102311PQH10GC000058 Rio - DC2 2102311PQH10GC000055 Modelo Início do Suporte Huawei RH5885H V3 07/03/2023 Localização Número de Série Rio - DC2 2102311PQH10HC000023 Rio - DC2 2102311PQH10HC000021 Rio - DC2 2102311PQH10HC000022').
clause_of('c160_2022_et_00316','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',316,'Localização Número de Série Rio - DC1 2102311PQH10GC000059 Rio - DC1 2102311PQH10GC000064 Rio - DC1 2102311PQH10GC000053 Rio - DC1 2102311PQH10GC000060 Rio - DC1 2102311PQH10GC000056 Rio - DC1 2102311PQH10GC000049 Rio - DC1 2102311PQH10GC000062 Rio - DC1 2102311PQH10GC000057 Rio - DC1 2102311PQH10GC000050 Rio - DC1 2102311PQH10GC000054 Rio - DC1 2102311PQH10GC000063 Rio - DC2 2102311PQH10GC000051 Rio - DC2 2102311PQH10GC000065 Rio - DC2 2102311PQH10GC000061 Rio - DC2 2102311PQH10GC000052 Rio - DC2 2102311PQH10GC000058 Rio - DC2 2102311PQH10GC000055 Modelo Início do Suporte Huawei RH5885H V3 07/03/2023 Localização Número de Série Rio - DC2 2102311PQH10HC000023 Rio - DC2 2102311PQH10HC000021 Rio - DC2 2102311PQH10HC000022').
et_source_item('et_ocs_160_2022',316,'pagina_45').
et_source_location('et_ocs_160_2022',316,pages([45])).
et_specification('et_ocs_160_2022',316,'datacenter_server_technical_support','documented_item','Localização Número de Série Rio - DC1 2102311PQH10GC000059 Rio - DC1 2102311PQH10GC000064 Rio - DC1 2102311PQH10GC000053 Rio - DC1 2102311PQH10GC000060 Rio - DC1 2102311PQH10GC000056 Rio - DC1 2102311PQH10GC000049 Rio - DC1 2102311PQH10GC000062 Rio - DC1 2102311PQH10GC000057 Rio - DC1 2102311PQH10GC000050 Rio - DC1 2102311PQH10GC000054 Rio - DC1 2102311PQH10GC000063 Rio - DC2 2102311PQH10GC000051 Rio - DC2 2102311PQH10GC000065 Rio - DC2 2102311PQH10GC000061 Rio - DC2 2102311PQH10GC000052 Rio - DC2 2102311PQH10GC000058 Rio - DC2 2102311PQH10GC000055 Modelo Início do Suporte Huawei RH5885H V3 07/03/2023 Localização Número de Série Rio - DC2 2102311PQH10HC000023 Rio - DC2 2102311PQH10HC000021 Rio - DC2 2102311PQH10HC000022').
et_provenance('c160_2022_et_00316','et_ocs_160_2022',paragraphs([316])).
et_provenance_page('c160_2022_et_00316','et_ocs_160_2022',pages([45])).
et_clause_scope('c160_2022_et_00316','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00317','ET 19','19. Listagem de servidores - Item II - Dell PowerEdge R740 Modelo Início do Suporte Dell PowerEdge R740 07/03/2023 Localização Número de Série Rio - DC1 78QHQM2 Rio - DC1 78QDQM2 Rio - DC1 78QGQM2 Rio - DC1 78QFQM2 Rio - DC1 78P8QM2 Rio - DC2 78R7QM2 Rio - DC2 78P9QM2 Rio - DC2 78P7QM2 Rio - DC2 78NGQM2 Rio - DC2 78PDQM2').
clause_of('c160_2022_et_00317','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',317,'19. Listagem de servidores - Item II - Dell PowerEdge R740 Modelo Início do Suporte Dell PowerEdge R740 07/03/2023 Localização Número de Série Rio - DC1 78QHQM2 Rio - DC1 78QDQM2 Rio - DC1 78QGQM2 Rio - DC1 78QFQM2 Rio - DC1 78P8QM2 Rio - DC2 78R7QM2 Rio - DC2 78P9QM2 Rio - DC2 78P7QM2 Rio - DC2 78NGQM2 Rio - DC2 78PDQM2').
et_source_item('et_ocs_160_2022',317,'19').
et_source_location('et_ocs_160_2022',317,pages([45])).
et_specification('et_ocs_160_2022',317,'datacenter_server_technical_support','documented_item','19. Listagem de servidores - Item II - Dell PowerEdge R740 Modelo Início do Suporte Dell PowerEdge R740 07/03/2023 Localização Número de Série Rio - DC1 78QHQM2 Rio - DC1 78QDQM2 Rio - DC1 78QGQM2 Rio - DC1 78QFQM2 Rio - DC1 78P8QM2 Rio - DC2 78R7QM2 Rio - DC2 78P9QM2 Rio - DC2 78P7QM2 Rio - DC2 78NGQM2 Rio - DC2 78PDQM2').
et_provenance('c160_2022_et_00317','et_ocs_160_2022',paragraphs([317])).
et_provenance_page('c160_2022_et_00317','et_ocs_160_2022',pages([45])).
et_clause_scope('c160_2022_et_00317','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00318','ET 20','20. Listagem de servidores - Item II - Dell PowerEdge R905 Modelo Dell PowerEdge R905 Localização Máscara interna Número de Série | Service Tag Rio - DC1 1. XXXXXXX30 FD50FN1 Rio - DC1 2. XXXXXXX31 HD50FN1 Rio - DC1 3. XXXXXXX32 1N50FN1 Rio - DC1 4. XXXXXXX33 9NZYDN1 Rio - DC1 5. XXXXXXX36 1KNYDN1 Rio - DC1 6. XXXXXXX37 BBZZDN1 Rio - DC1 7. XXXXXXX38 DSFGFN1 Rio - DC1 8. XXXXXXX39 7SFGFN1 Rio - DC1 9. XXXXXXX40 FSFGFN1 Rio - DC1 10. XXXXXXX41 BNZYDN1 Rio - DC1 11. XXXXXXX46 G1L0FN1 Rio - DC1 12. XXXXXXX48 D860FN1 Rio - DC1 13. XXXXXXX49 8860FN1 Rio - DC1 14. XXXXXXX51 D1R0FN1 Rio - DC1 15. XXXXXXX52 CSFGFN1 Rio - DC1 16. XXXXXXX54 HSFGFN1 Rio - DC1 17. XXXXXXX59 33R0FN1 Rio - DC1 18. XXXXXXX60 B1R0FN1 Rio - DC1 19. XXXXXXX66 9860FN1 Rio - DC1 20. XXXXXXX71 JM50FN1 Rio - DC1 21. XXXXXXX75 JJNYDN1 Rio – DC1 22. XXXXXXX80 J860FN1 Rio - DC1 23. XXXXXXX83 GGH3GN1 Rio - DC1 24. XXXXXXX84 DHH76L1 Rio - DC1 25. XXXXXXX86 61D3GN1 Rio - DC1 26. XXXXXXX63 &5)1 Rio - DC1 27. XXXXXXX96 -6)*)1 Rio - DC1 28. XXXXXXX93 *)1 Rio – DC2 29. XXXXXXX01 ''*1 Rio – DC2 30. XXXXXXX04 1=<''1 Rio – DC2 31. XXXXXXX04 6)*)1 Rio - DC1 32. XXXXXXX53 %6)*)1 Rio - DC1 33. XXXXXXX61 5)1').
clause_of('c160_2022_et_00318','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',318,'20. Listagem de servidores - Item II - Dell PowerEdge R905 Modelo Dell PowerEdge R905 Localização Máscara interna Número de Série | Service Tag Rio - DC1 1. XXXXXXX30 FD50FN1 Rio - DC1 2. XXXXXXX31 HD50FN1 Rio - DC1 3. XXXXXXX32 1N50FN1 Rio - DC1 4. XXXXXXX33 9NZYDN1 Rio - DC1 5. XXXXXXX36 1KNYDN1 Rio - DC1 6. XXXXXXX37 BBZZDN1 Rio - DC1 7. XXXXXXX38 DSFGFN1 Rio - DC1 8. XXXXXXX39 7SFGFN1 Rio - DC1 9. XXXXXXX40 FSFGFN1 Rio - DC1 10. XXXXXXX41 BNZYDN1 Rio - DC1 11. XXXXXXX46 G1L0FN1 Rio - DC1 12. XXXXXXX48 D860FN1 Rio - DC1 13. XXXXXXX49 8860FN1 Rio - DC1 14. XXXXXXX51 D1R0FN1 Rio - DC1 15. XXXXXXX52 CSFGFN1 Rio - DC1 16. XXXXXXX54 HSFGFN1 Rio - DC1 17. XXXXXXX59 33R0FN1 Rio - DC1 18. XXXXXXX60 B1R0FN1 Rio - DC1 19. XXXXXXX66 9860FN1 Rio - DC1 20. XXXXXXX71 JM50FN1 Rio - DC1 21. XXXXXXX75 JJNYDN1 Rio – DC1 22. XXXXXXX80 J860FN1 Rio - DC1 23. XXXXXXX83 GGH3GN1 Rio - DC1 24. XXXXXXX84 DHH76L1 Rio - DC1 25. XXXXXXX86 61D3GN1 Rio - DC1 26. XXXXXXX63 &5)1 Rio - DC1 27. XXXXXXX96 -6)*)1 Rio - DC1 28. XXXXXXX93 *)1 Rio – DC2 29. XXXXXXX01 ''*1 Rio – DC2 30. XXXXXXX04 1=<''1 Rio – DC2 31. XXXXXXX04 6)*)1 Rio - DC1 32. XXXXXXX53 %6)*)1 Rio - DC1 33. XXXXXXX61 5)1').
et_source_item('et_ocs_160_2022',318,'20').
et_source_location('et_ocs_160_2022',318,pages([46])).
et_specification('et_ocs_160_2022',318,'datacenter_server_technical_support','documented_item','20. Listagem de servidores - Item II - Dell PowerEdge R905 Modelo Dell PowerEdge R905 Localização Máscara interna Número de Série | Service Tag Rio - DC1 1. XXXXXXX30 FD50FN1 Rio - DC1 2. XXXXXXX31 HD50FN1 Rio - DC1 3. XXXXXXX32 1N50FN1 Rio - DC1 4. XXXXXXX33 9NZYDN1 Rio - DC1 5. XXXXXXX36 1KNYDN1 Rio - DC1 6. XXXXXXX37 BBZZDN1 Rio - DC1 7. XXXXXXX38 DSFGFN1 Rio - DC1 8. XXXXXXX39 7SFGFN1 Rio - DC1 9. XXXXXXX40 FSFGFN1 Rio - DC1 10. XXXXXXX41 BNZYDN1 Rio - DC1 11. XXXXXXX46 G1L0FN1 Rio - DC1 12. XXXXXXX48 D860FN1 Rio - DC1 13. XXXXXXX49 8860FN1 Rio - DC1 14. XXXXXXX51 D1R0FN1 Rio - DC1 15. XXXXXXX52 CSFGFN1 Rio - DC1 16. XXXXXXX54 HSFGFN1 Rio - DC1 17. XXXXXXX59 33R0FN1 Rio - DC1 18. XXXXXXX60 B1R0FN1 Rio - DC1 19. XXXXXXX66 9860FN1 Rio - DC1 20. XXXXXXX71 JM50FN1 Rio - DC1 21. XXXXXXX75 JJNYDN1 Rio – DC1 22. XXXXXXX80 J860FN1 Rio - DC1 23. XXXXXXX83 GGH3GN1 Rio - DC1 24. XXXXXXX84 DHH76L1 Rio - DC1 25. XXXXXXX86 61D3GN1 Rio - DC1 26. XXXXXXX63 &5)1 Rio - DC1 27. XXXXXXX96 -6)*)1 Rio - DC1 28. XXXXXXX93 *)1 Rio – DC2 29. XXXXXXX01 ''*1 Rio – DC2 30. XXXXXXX04 1=<''1 Rio – DC2 31. XXXXXXX04 6)*)1 Rio - DC1 32. XXXXXXX53 %6)*)1 Rio - DC1 33. XXXXXXX61 5)1').
et_provenance('c160_2022_et_00318','et_ocs_160_2022',paragraphs([318])).
et_provenance_page('c160_2022_et_00318','et_ocs_160_2022',pages([46])).
et_clause_scope('c160_2022_et_00318','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00319','ET 21','21. VALOR ESTIMADO DA LICITAÇÃO').
clause_of('c160_2022_et_00319','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',319,'21. VALOR ESTIMADO DA LICITAÇÃO').
et_source_item('et_ocs_160_2022',319,'21').
et_source_location('et_ocs_160_2022',319,pages([47])).
et_specification('et_ocs_160_2022',319,'datacenter_server_technical_support','documented_item','21. VALOR ESTIMADO DA LICITAÇÃO').
et_provenance('c160_2022_et_00319','et_ocs_160_2022',paragraphs([319])).
et_provenance_page('c160_2022_et_00319','et_ocs_160_2022',pages([47])).
et_clause_scope('c160_2022_et_00319','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00320','ET 21.1','21.1. O valor global máximo estimado para a contratação é R$ 1.119.134,54 (um milhão, cento e dezenove mil, cento e trinta e quatro reais e cinquenta e quatro centavos), distribuídos conforme a seguir: Ź Item I: Até R$ 736.590,24 (setecentos e trinta e seis mil, quinhentos e noventa reais e vinte e quatro centavos), referentes à prestação do serviço de Suporte Técnico aos servidores da fabricante HUAWEI; e Ź Item II: Até R$ 382.544,30 (trezentos e oitenta e dois mil, quinhentos e quarenta e quatro reais e trinta centavos), referentes à prestação do serviço de Suporte Técnico aos servidores da fabricante DELL.').
clause_of('c160_2022_et_00320','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',320,'21.1. O valor global máximo estimado para a contratação é R$ 1.119.134,54 (um milhão, cento e dezenove mil, cento e trinta e quatro reais e cinquenta e quatro centavos), distribuídos conforme a seguir: Ź Item I: Até R$ 736.590,24 (setecentos e trinta e seis mil, quinhentos e noventa reais e vinte e quatro centavos), referentes à prestação do serviço de Suporte Técnico aos servidores da fabricante HUAWEI; e Ź Item II: Até R$ 382.544,30 (trezentos e oitenta e dois mil, quinhentos e quarenta e quatro reais e trinta centavos), referentes à prestação do serviço de Suporte Técnico aos servidores da fabricante DELL.').
et_source_item('et_ocs_160_2022',320,'21.1').
et_source_location('et_ocs_160_2022',320,pages([47])).
et_specification('et_ocs_160_2022',320,'datacenter_server_technical_support','documented_item','21.1. O valor global máximo estimado para a contratação é R$ 1.119.134,54 (um milhão, cento e dezenove mil, cento e trinta e quatro reais e cinquenta e quatro centavos), distribuídos conforme a seguir: Ź Item I: Até R$ 736.590,24 (setecentos e trinta e seis mil, quinhentos e noventa reais e vinte e quatro centavos), referentes à prestação do serviço de Suporte Técnico aos servidores da fabricante HUAWEI; e Ź Item II: Até R$ 382.544,30 (trezentos e oitenta e dois mil, quinhentos e quarenta e quatro reais e trinta centavos), referentes à prestação do serviço de Suporte Técnico aos servidores da fabricante DELL.').
et_provenance('c160_2022_et_00320','et_ocs_160_2022',paragraphs([320])).
et_provenance_page('c160_2022_et_00320','et_ocs_160_2022',pages([47])).
et_clause_scope('c160_2022_et_00320','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00321','ET 21.2','21.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos admitidos no certame: ,WHP, Servidores HUAWEI V3 - ITEM I Quantidade de servidores HUAWEI RH2288H V3 (A1) 72 Valor unitário mensal (A2) R$ 325,33 Quantidade de meses (A3) 24 Subtotal (Sub1) Sub1=(A1*A2*A3) R$ 562.170,24 Quantidade de servidores HUAWEI RH5885H V3 (A4) 20 Valor unitário mensal (A5) R$ 380,00 Quantidade servidores início suporte agosto/2022 (A6) 17 Quantidade de meses (A7) 24 Quantidade servidores inicio suporte março/2023(A8) 3 Quantidade de meses (A9) 17 Subtotal (Sub2) Sub2=A5*(A6*A7) + A5*(A8*A9) R$ 174.420,00 Valor Global da Proposta (A) = (Sub1 + Sub2) R$ 736.590,24 ,WHP,,').
clause_of('c160_2022_et_00321','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',321,'21.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos admitidos no certame: ,WHP, Servidores HUAWEI V3 - ITEM I Quantidade de servidores HUAWEI RH2288H V3 (A1) 72 Valor unitário mensal (A2) R$ 325,33 Quantidade de meses (A3) 24 Subtotal (Sub1) Sub1=(A1*A2*A3) R$ 562.170,24 Quantidade de servidores HUAWEI RH5885H V3 (A4) 20 Valor unitário mensal (A5) R$ 380,00 Quantidade servidores início suporte agosto/2022 (A6) 17 Quantidade de meses (A7) 24 Quantidade servidores inicio suporte março/2023(A8) 3 Quantidade de meses (A9) 17 Subtotal (Sub2) Sub2=A5*(A6*A7) + A5*(A8*A9) R$ 174.420,00 Valor Global da Proposta (A) = (Sub1 + Sub2) R$ 736.590,24 ,WHP,,').
et_source_item('et_ocs_160_2022',321,'21.2').
et_source_location('et_ocs_160_2022',321,pages([47])).
et_specification('et_ocs_160_2022',321,'datacenter_server_technical_support','documented_item','21.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos admitidos no certame: ,WHP, Servidores HUAWEI V3 - ITEM I Quantidade de servidores HUAWEI RH2288H V3 (A1) 72 Valor unitário mensal (A2) R$ 325,33 Quantidade de meses (A3) 24 Subtotal (Sub1) Sub1=(A1*A2*A3) R$ 562.170,24 Quantidade de servidores HUAWEI RH5885H V3 (A4) 20 Valor unitário mensal (A5) R$ 380,00 Quantidade servidores início suporte agosto/2022 (A6) 17 Quantidade de meses (A7) 24 Quantidade servidores inicio suporte março/2023(A8) 3 Quantidade de meses (A9) 17 Subtotal (Sub2) Sub2=A5*(A6*A7) + A5*(A8*A9) R$ 174.420,00 Valor Global da Proposta (A) = (Sub1 + Sub2) R$ 736.590,24 ,WHP,,').
et_provenance('c160_2022_et_00321','et_ocs_160_2022',paragraphs([321])).
et_provenance_page('c160_2022_et_00321','et_ocs_160_2022',pages([47])).
et_clause_scope('c160_2022_et_00321','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00322','ET 21.2','Servidores DELL POWEREDGE - ITEM II').
clause_of('c160_2022_et_00322','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',322,'Servidores DELL POWEREDGE - ITEM II').
et_source_item('et_ocs_160_2022',322,'pagina_48').
et_source_location('et_ocs_160_2022',322,pages([48])).
et_specification('et_ocs_160_2022',322,'datacenter_server_technical_support','documented_item','Servidores DELL POWEREDGE - ITEM II').
et_provenance('c160_2022_et_00322','et_ocs_160_2022',paragraphs([322])).
et_provenance_page('c160_2022_et_00322','et_ocs_160_2022',pages([48])).
et_clause_scope('c160_2022_et_00322','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00323','ET 21.2','Quantidade de servidores DELL POWEREDGE R740 (A1) 10 Valor unitário mensal suporte por servidor (A2) R$ 340,99 Quantidade de meses (A3) 17').
clause_of('c160_2022_et_00323','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',323,'Quantidade de servidores DELL POWEREDGE R740 (A1) 10 Valor unitário mensal suporte por servidor (A2) R$ 340,99 Quantidade de meses (A3) 17').
et_source_item('et_ocs_160_2022',323,'pagina_48').
et_source_location('et_ocs_160_2022',323,pages([48])).
et_specification('et_ocs_160_2022',323,'datacenter_server_technical_support','documented_item','Quantidade de servidores DELL POWEREDGE R740 (A1) 10 Valor unitário mensal suporte por servidor (A2) R$ 340,99 Quantidade de meses (A3) 17').
et_provenance('c160_2022_et_00323','et_ocs_160_2022',paragraphs([323])).
et_provenance_page('c160_2022_et_00323','et_ocs_160_2022',pages([48])).
et_clause_scope('c160_2022_et_00323','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00324','ET 21.2','Subtotal do item (Sub1) Sub1=(A1*A2*A3) R$ 57.968,30').
clause_of('c160_2022_et_00324','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',324,'Subtotal do item (Sub1) Sub1=(A1*A2*A3) R$ 57.968,30').
et_source_item('et_ocs_160_2022',324,'pagina_48').
et_source_location('et_ocs_160_2022',324,pages([48])).
et_specification('et_ocs_160_2022',324,'datacenter_server_technical_support','documented_item','Subtotal do item (Sub1) Sub1=(A1*A2*A3) R$ 57.968,30').
et_provenance('c160_2022_et_00324','et_ocs_160_2022',paragraphs([324])).
et_provenance_page('c160_2022_et_00324','et_ocs_160_2022',pages([48])).
et_clause_scope('c160_2022_et_00324','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00325','ET 21.2','Quantidade de servidores DELL POWEREDGE R905 (SEM DISCO - HD) (A4) Quantidade de discos - HD (A5) 138 Valor unitário mensal suporte por servidor (SEM DISCO) (A6) R$ 253,00 Valor unitário mensal suporte por disco HD (A7) R$ 37,50 Quantidade de meses (A8) 24').
clause_of('c160_2022_et_00325','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',325,'Quantidade de servidores DELL POWEREDGE R905 (SEM DISCO - HD) (A4) Quantidade de discos - HD (A5) 138 Valor unitário mensal suporte por servidor (SEM DISCO) (A6) R$ 253,00 Valor unitário mensal suporte por disco HD (A7) R$ 37,50 Quantidade de meses (A8) 24').
et_source_item('et_ocs_160_2022',325,'pagina_48').
et_source_location('et_ocs_160_2022',325,pages([48])).
et_specification('et_ocs_160_2022',325,'datacenter_server_technical_support','documented_item','Quantidade de servidores DELL POWEREDGE R905 (SEM DISCO - HD) (A4) Quantidade de discos - HD (A5) 138 Valor unitário mensal suporte por servidor (SEM DISCO) (A6) R$ 253,00 Valor unitário mensal suporte por disco HD (A7) R$ 37,50 Quantidade de meses (A8) 24').
et_provenance('c160_2022_et_00325','et_ocs_160_2022',paragraphs([325])).
et_provenance_page('c160_2022_et_00325','et_ocs_160_2022',pages([48])).
et_clause_scope('c160_2022_et_00325','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00326','ET 21.2','Subtotal do item (Sub2) Sub2=(A4*A6*A8)+(A5*A7*A8) R$ 324.576,00').
clause_of('c160_2022_et_00326','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',326,'Subtotal do item (Sub2) Sub2=(A4*A6*A8)+(A5*A7*A8) R$ 324.576,00').
et_source_item('et_ocs_160_2022',326,'pagina_48').
et_source_location('et_ocs_160_2022',326,pages([48])).
et_specification('et_ocs_160_2022',326,'datacenter_server_technical_support','documented_item','Subtotal do item (Sub2) Sub2=(A4*A6*A8)+(A5*A7*A8) R$ 324.576,00').
et_provenance('c160_2022_et_00326','et_ocs_160_2022',paragraphs([326])).
et_provenance_page('c160_2022_et_00326','et_ocs_160_2022',pages([48])).
et_clause_scope('c160_2022_et_00326','general').
contract_clause('contrato_ocs_160_2022','c160_2022_et_00327','ET 21.2','Valor Global da Proposta (A) = (Sub1 + Sub2) R$ 382.544,30').
clause_of('c160_2022_et_00327','contrato_ocs_160_2022').
et_source_paragraph('et_ocs_160_2022',327,'Valor Global da Proposta (A) = (Sub1 + Sub2) R$ 382.544,30').
et_source_item('et_ocs_160_2022',327,'pagina_48').
et_source_location('et_ocs_160_2022',327,pages([48])).
et_specification('et_ocs_160_2022',327,'datacenter_server_technical_support','documented_item','Valor Global da Proposta (A) = (Sub1 + Sub2) R$ 382.544,30').
et_provenance('c160_2022_et_00327','et_ocs_160_2022',paragraphs([327])).
et_provenance_page('c160_2022_et_00327','et_ocs_160_2022',pages([48])).
et_clause_scope('c160_2022_et_00327','general').
et_document('et_ocs_160_2022','Contrato_OCS_160_2022.pdf','236655698548d574a222f5b48bba1e748cafbc9aab32553ba8b66ef5cd6e31a2').
et_document_for_contract('et_ocs_160_2022','contrato_ocs_160_2022').
et_document_pdf_pages('et_ocs_160_2022',[22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48]).
et_document_link('et_ocs_160_2022','contrato_ocs_160_2022','c160_2022_main_00004').
annex_document_status('contrato_ocs_160_2022',2,'contract_annex_document').
annex_source_unit('doc_ocs_160_2022',2,'page_49',[49],'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 UNITECH Proposta Comercial | BNDES PREGAO ELETRONICO N° 021/2022 - BNDES Contratacao de servico de suporte técnico para equipamentos servidores de Tl,na modalidade Pregao Eletrénico, por menor preco global e modo de disputa aberto e fechado, conforme as especificacdes deste Edital e de seus Anexos, observados os seguintes ITENS: ITEM| -Suporte Técnico aos servidores da fabricante HUAWEI e ITEM Il -Suporte Técnico aos servidores da fabricante DELL. 21 de Junho de 2022. UNITECH Proposta elaborada por: Rebecca Reis = BNDES - Pagina 3 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
annex_source_unit('doc_ocs_160_2022',2,'page_50',[50],'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 indice 1 Sobre a UNITECH ..........ssccsesseccsececeeececesceecensesecesceeeceecescenesseseees D 2 Estrutura Unitech 2.1 Central de Atendimento Unitech (CAU) 3 Objetivo.. 4 CondigGes Comerciais ............sscsecscsccscsscscsccscsscsvscescscsscsscscssesesees 11 4.1 Proposta Comercial 4.2 Demais Termos e Condi¢ées Comerciais BNDES - Pagina 4 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
annex_source_unit('doc_ocs_160_2022',2,'page_51',[51],'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 1 Sobre a UNITECH Ha 30 anos, a UNITECH-RIO COMERCIO E SERVICOS LTDA. figura entre as principais integradoras de TI no mercado brasileiro. Com matriz no Rio de Janeiro e filiais em Sao Paulo, Brasilia, Belo Horizonte e Salvador, a empresa prové solucées de infraestrutura de Tl e servicos de manuten¢ao multivendor, com equipe técnica especializada e certificada pelos fabricantes, cobrindo todo o pais. Aliada a lideres mundiais em solucées de TI, como Dell EMC, VMWARE, Quantum e Commvault, e com uma estrutura tecnicamente capacitada, a UNITECH busca consolidar-se como a melhor integradora de solugdes de TI para ambientes multiplataforma, priorizando a qualidade, agilidade e sustentabilidade na oferta de produtos e servicos prestados, e tem como MISSAO fornecer solugdes tecnolégicas com qualidade, ética, transparéncia e valor, cultivando relacionamentos duradouros com os colaboradores, parceiros e fornecedores. D@LLEMC COMMVAULT@ Quantum. vmware 9) TREND. BROCADE \\vecam Destacamos a alianca com a DellEMC, onde somos por 2 anos consecutivos, a maior revenda da América Latina, além de sermos parceiros “TechDirect” (“Service Authorized”). Certificagées Realizadas D@LLEMC unmecn 584 138 Wey TechDirect Para atender as demandas de TI, racionalizando e otimizando os recursos existentes, a UNITECH oferece a sua empresa: v SN NNN Solug6es de Infraestrutura de TI Servicgos de Mantutencao Multivendor Servicos de Conversao de midias, locagao de equipamentos Alavancagem do Legado de Servidores, Armazenamento e Rede Solugdes em Formato “as a Service” Viabilizacao ao acesso de Novas Tecnologias BNDES - Pagina 5 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
annex_source_unit('doc_ocs_160_2022',2,'page_52',[52],'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 —— EEE Servicos de Manutencao, Aluguel de Equipamentos e Conversao de Midias A UNITECH proporciona aos seus clientes a experiéncia de ter um fornecedor Unico capaz de prover servigos de manuten¢ao para atender demandas fisicas e logicas associadas a produtos de lideres mundiais de tecnologia. Para otimizar os recursos existentes, a UNITECH faz 0 diagndéstico do ambiente, equaliza a logistica e proporciona a reducao dos custos de qualquer contrato ou servi¢o técnico. Atuando com cobertura técnica a nivel nacional, apenas em 2018 a UNITECH atendeu 8250 chamados corretivos em mais de 115 diferentes cidades. Outro bom indicador que demonstra a satisfagao de nossos clientes esta na longevidade dos contratos, muitos deles vigentes ha mais de 10 anos, incluindo segmento de Telecom, como por exemplo o Grupo Ol. Hoje a UNITECH possui mais de 300 contratos ativos, garantindo a manutencéo de mais de 22.000 maquinas. Para otimizar os recursos existentes, a UNITECH faz 0 diagndéstico do ambiente, equaliza a logistica e proporciona a reducao dos custos de qualquer contrato ou servi¢o técnico. A equipe técnica de campo da UNITECH é composta de profissionais experientes, com notoria capacita¢gaéo e multiplas certificagées nos principais fabricantes de tecnologia do mercado, e se destaca pelo baixissimo turnover (rotatividade de pessoal - média 6,5 anos) em todo o territorio nacional. A UNITECH prové atendimento “on site” e remoto de primeiro, segundo e terceiro niveis aos seus clientes utilizando-se de uma Central de Atendimento (CAU) e Suporte Telefénico, em regime 24x7 que tem como meta a prestacao de um servi¢o transparente e diferenciado. O acesso a CAU pode ser feito pelo telefone 0800-702-7373, email ou via web. Com 5 (cinco) Centros de Distribuigao de Pecas estrategicamente localizados nos estados do Rio de Janeiro, Sao Paulo, Curitiba, Brasilia, Belo Horizonte, sendo o Centro de Distribuig¢éo Matriz localizado no Rio de Janeiro. A Unitech é considerada uma referéncia neste segmento por termos o maior estoque multivendor do pais, capacitando-a a prestar atendimento em TODOS os estados. A disponibilidade logistica de pecas (tracking e reposicaéo) e equipamentos, call back imediato, suporte técnico remoto e capacitagéo comprovada em plataformas heterogéneas configuram-se como alguns dos diferenciais da UNITECH, além da AGILIDADE, FLEXIBILIDADE, E COMPETITIVIDADE, consolidando sua abordagem no mercado. Alguns dos clientes UNITECH: MINISTERIO DA JUSTICA & CVM GVT tv ARQUIVO NACIONAL a] Ss Bo ocaxan mT oy Estaco de Sa BNDES anane FURNAS = BNDES - Pagina 6 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
annex_source_unit('doc_ocs_160_2022',2,'page_53',[53],'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 oN &. #° SSIBGE ese ete Brasillelecom ie ~~. G SESC bE N A P ® Light ‘j NCA ot, Bradesco & CARA DA MODACO BARE immapuice © BAHIAGAS HOSPITAL yl SANTO AMARO at = BNDES - Pagina 7 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
annex_source_unit('doc_ocs_160_2022',2,'page_54',[54],'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 —L wets UNIRIO AMVISA Eletrobras '' PI Llij PETROBRAS ELEITORAL DA PARAIBA ®serasa_ * experian. | | UNIVERSIDADE F To} MserPRoyssireg iy CP UE RY esti UNISYS Bradesco SOGEFI oo» Sevac © mandic CLOUD SOLUTIONS Visao: Consolidar-se como a melhor integradora de solu¢ées de TI para ambientes multiplataforma, priorizando a qualidade, agilidade e sustentabilidade na oferta de produtos e servicos prestados. Missao: Fornecer solugdes tecnologicas com qualidade, ética, transparéncia e valor, cultivando relacionamentos duradouros com os colaboradores, parceiros e fornecedores. Valores: A Unitech tem em cada um dos seus colaboradores seu maior patriménio. Proporciona a todos um ambiente saudavel e dinamico, valorizando os talentos e as boas praticas na empresa. = BNDES - Pagina 8 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
annex_source_unit('doc_ocs_160_2022',2,'page_55',[55],'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 2 Estrutura Unitech A Unitech ao longo de 30 anos de atua¢ao no segmento de manutencao e suporte técnico construiu uma estrutura diferenciada com 5 Centros de Distribuicao de Pecas estrategicamente localizados nos estados do Rio de Janeiro, Sao Paulo, Curitiba, Brasilia, Belo Horizonte, sendo o Centro de Distribui¢ao Matriz localizado no Rio de Janeiro. A UNITECH possui 0 maior estoque multivendor de pecas do pais, e somos considerados uma referéncia neste segmento. Temos estrutura logistica e de Atendimento (Central de Atendimento e Suporte Técnico Telefénico em regime 24x7x365), expertise técnica com corpo técnico capacitado de 10, 20 e 30 nivel, atuando remotamente e in loco, utilizando ferramentas e processos para gerir, monitorar e executar todas as atividades que envolvem o servico de manutencao e suporte Multivendor. ~ vege Servico de Gestdo de Suporte Interno +) Logistica Campo ental a Centro Técnico de centro de Logistica Servico de . Suporte Suporte On Site Unitech (CAU) » Abertura de chamado > Determinagao Problema || » Monitoramento de > Gestao e Planejamento > Atendimento local (telefone ou web) > Suporte aos técnicos de todo 0 ciclo do de Pecas (Level 1) de HW com > Registro de chamado campo chamado > Delivery com SLA SLA acordado > Ponto tinico para > Level 2 e 3 support. > Gestiio dos > Logistica Reversa > Manutencdo Preventiva acompanhamentodo | |> Equipe de suporte Terceirizados > Laboratérios > Moving, Upgrade, chamado Multivendor > Gestio e Controle de > Salas de Testes Instalacéo, > Encerramento do > Gestéo de Base de Pedido pecas. > Descarte Implementago Chamado com Avaliagio| | _conhecimento. > Monitoramento HW e » 5 Centros de > Equipes residentes Gestéio do SLA Distrubuicao: > Emisséo de Relatérios 2.1 Central de Atendimento Unitech (CAU) A Unitech possui Central de Atendimento (CAU) que opera em regime 24x7, com atendimento em portugues, que pode ser contactada por email, web ou telefone. A Central de Atendimento é responsavel desde a abertura do chamado, até seu fechamento com a correcao definitiva do problema. A Central de Atendimento também é responsavel pelo registro, acompanhamento e monitoramento e gestao de todo o fluxo do chamado, assim como pelo armazenamento de todas as informacées relativas ao mesmo. Em caso de problema ou consulta, um numero de chamado sera gerado e esse sera o registro para acompanhamento de todo o ciclo do chamado. E ele sera referenciado em todos as comunica¢ées trocadas a respeito do chamado em questao. Formas de acesso a Central de Atendimento Unitech CAU): Central de Atendimento (CAU): 0800 702 7373 (contingéncia: 21 9 9648-1953) Registro pela Web: www.unitech-rio.com.br (Opcao Contato, Atendimento Unitech) E-mail: cau@unitech-rio.com.br = BNDES - Pagina 9 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
annex_source_unit('doc_ocs_160_2022',2,'page_56',[56],'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 3 Objetivo Contratacao de servico de suporte técnico para equipamentos servidores de Tl,na modalidade Pregao Eletrénico, por menor preco global e modo de disputa aberto e fechado, conforme as especificacdes deste Edital e de seus Anexos, observados os seguintes ITENS: ITEM -Suporte Técnico aos servidores da fabricante HUAWEI e ITEM II -Suporte Técnico aos servidores da fabricante DELL. = BNDES - Pagina 10 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
annex_source_unit('doc_ocs_160_2022',2,'page_57',[57],'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 —— EEE 4 Condicdes Comerciais 4.1 Proposta Comercial LICITANTE: UNITECH RIO COMERCIO E SERVICOS LTDA | CNPJ: 32.578.387/0001-54 ENDERECO: RUA ALMIRANTE MARIATH, 288 - CEP: 20.931-720 - SAO CRISTOVAO - RIO DE JANEIRO/RJ TELEFONE: (21) 97234-1615 | E-MAIL: rebecca.reis@unitech-rio.com.br REPRESENTANTE LEGAL: REBECCA CRISTINA MACHADO REIS NACIONALIDADE: BRASILEIRA | ESTADO CIVIL: CASADA PROFISSAO: GERENTE DE CONTAS FUNCAO NA SOCIEDADE: REPRESENTANTE COMERCIAL RG: 204682934 /DETRANRJ | CPF: 121.859.177-30 ESTABELECIMENTOS VINCULADOS A EXECUCAO CONTRATUAL (MATRIZ/FILIAL): RAZAO SOCIAL: UNITECH RIO COMERCIO E SERVICOS LTDA CNPJ: 32.578.387/0001-54 ENDERECO: RUA ALMIRANTE MARIATH, 288 - CEP: 20.931-720 - SAO CRISTOVAO - RIO DE JANEIRO /RJ DESCRICAO DO OBJETO OFERTADO: Contratacao de servicos de Suporte Técnico para equipamentos servidores de TI em itens. ITEM | - Suporte Técnico aos servidores da fabricante HUAWEI Servidores HUAWEI V3 - ITEM Quantidade de servidores HUAWEI RH2288H V3 (A1) 72 Valor unitario mensal (A2) R$ 101,51 Quantidade de meses (A3) 24 Subtotal (Sub1) Sub1=(A1 3) R$ Quantidade de servidores HUAWEI RH5885H V3 (A4) Valor unitario mensal (A5) R$ 261,31 Quantidade servidores inicio suporte agosto/2022 (A6) 17 Quantidade de meses (A7) 24 Quantidade servidores inicio suporte margo/2023(A8) iS Quantidade de meses (A9) 17 Subtotal (Sub2) Sub2=A5*(A6*A7) + A5*(A8*A9) 119.941 ,29 Valor Global da Proposta (A) = (Sub1 + Sub2) R$ 295.350,57 Duzentos e noventa e cinco mil, trezentos e cinquenta reais e cinquenta e sete centavos. Valor Global da Proposta por extenso de (A) = BNDES - Pagina 11 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
annex_source_unit('doc_ocs_160_2022',2,'page_58',[58],'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 ITEM Il - Suporte Técnico aos servidores da fabricante DELL Servidores DELL POWEREDGE - ITEM II Quantidade de servidores DELL POWEREDGE R740 (A1) 10 Valor unitario mensal suporte por servidor (A2) R$ 120,04 Quantidade de meses (A3) Subtotal do item (Sub1) Sub1=(A1*A2*A3) 20.406,80 Quantidade de servidores DELL POWEREDGE R905 (SEM DISCO - HD) (A4) Quantidade de discos - HD (A5) 138 Valor unitario mensal suporte por servidor (SEM DISCO) (A6) R$ 45,00 Valor unitario mensal suporte por disco HD (A7) R$ 6,67 Quantidade de meses (A8) Subtotal do item (Sub2) Sub2=(A4*A6*A8)+(A5*A7*A8) R$ 57.731,04 Valor Global da Proposta (A) = (Sub1 + Sub2) R$ 78.137,84 Setenta e oito mil, cento e trinta e sete reais e oitenta e quatro centavos Valor Global da Proposta por extenso de (A) A Licitante UNITECH RIO COMERCIO E SERVICOS LTDA declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregao em referéncia, bem como todas as condicdes de execucao do objeto, propondo sua execucao pelo valor global do ITEM 1 no valor de R$ 295.350,57 edo ITEM 2 no valor de R$ 78.137,84, observado(s) o(s) valor(es) unitario(s) cotado(s) na(s) planilha(s) acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribui¢des, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, a Licitante UNITECH RIO COMERCIO E SERVICOS LTDA informa que a validade da presente proposta é de 60 (sessenta) dias. = BNDES - Pagina 12 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
annex_source_unit('doc_ocs_160_2022',2,'page_59',[59],'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 De 4.1 Detalhamento Técnico OBJETO Servigo de Suporte Técnico para equipamentos servidores de datacenter, prestados conforme estas Especificagées Técnicas e observados os seguintes itens detalhados a seguir. Item | - Servico de Suporte Técnico para o conjunto de servidores da fabricante HUAWEI e seus componentes, de acordo com as especificacées constantes deste documento: - 72 (setenta e dois) servidores HUAWEI RH2288H V3. A listagem com numero de série dos equipamentos pode ser localizada no item 17. - 20 (vinte) servidores HUAWEI RH5885H V3. A listagem com numero de série dos equipamentos pode ser localizada no item 18. Item _2 - Servico de Suporte Técnico para o conjunto de servidores da fabricante DELL e seus componentes, de acordo com as especificacées constantes deste documento: - 10 (dez) servidores DELL POWEREDGE R740. A listagem com numero de série dos equipamentos pode ser localizada no item 19. - 33 (trinta e trés) servidores DELL POWEREDGE R905. A listagem com numero de série dos equipamentos pode ser localizada no item 20. e Servigo de Suporte Técnico a ser contratado envolvera suporte para questdes de hardware e correcées de software que tenham sido disponibilizadas publicamente pelo fabricante. Nao é obrigatoria a contratacao do servico de suporte oficial do fabricante do equipamento. = BNDES - Pagina 13 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
annex_source_unit('doc_ocs_160_2022',2,'page_60',[60],'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 —— EEE SERVICO DE SUPORTE TECNICO 9.1. Nao ha obrigatoriedade de contratacao do suporte oficial do fabricante pela UNITECH-RJ. 9.2. Sao obrigacdes do servicgo de suporte Técnico: 9.2.1. instalar atualizacdes, corregées (patches) disponibilizadas publicamente pelo fabricante (incluindo firmwares) que integrem o equipamento; 9.2.2. responder a duvidas e esclarecimentos relativos a utilizagao e configuragao das funcionalidades, tanto dos hardwares quanto dos softwares envolvidos na administracao dos equipamentos; 9.2.3. comunicar ao BNDES a descoberta de problemas, bugs, ou limitacdes em qualquer componente do item ofertado; 9.2.4. responder a duvidas e esclarecimentos relativos a utilizagao e configuragao das funcionalidades; 9.2.5. resolver quaisquer problemas de hardware; 9.2.6. instalar, atualizar e substituir pecas, componentes quando da constatacao de falhas ou defeitos nestes itens; 9.2.7. solucionar os chamados automaticos efetuados pelo equipamento, propondo a substituigao de pecas, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha; 9.2.8. orientar e acompanhar a execucao de procedimentos de atualizagao de software e firmware do item ofertado; 9.2.9. instalacdo ou atualizacado de versdes ou releases dos componentes da solu¢ao, incluindo seus softwares e firmwares, ja disponibilizados publicamente pelo fabricante da solucao, nas instalacdes do BNDES. 9.2.10. caso seja necessaria a substituigao do equipamento ou de algum de seus componentes, a UNITECH-RJ podera utilizar componentes novos ou recondicionados, com caracteristicas iguais ou superiores, sem 6nus adicionais para o BNDES, dentro do tempo de resposta estabelecido. 9.3. O Servico de Suporte Técnico devera funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutengao, inclusive em feriados e fins de semana. 9.4. O Servico de Suporte Técnico englobara as seguintes atividades, sem Gnus adicionais para o BNDES: 9.4.1. Manutengao corretiva dos equipamentos, com tempo de inicio de atendimento de até 4 (quatro) horas corridas e tempo de resolucao de até 24 (vinte e quatro) horas corridas apOs a comunicacao formal do BNDES, por meio de telefone ou e-mail; = BNDES - Pagina 14 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
annex_source_unit('doc_ocs_160_2022',2,'page_61',[61],'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 —— EEE 9.4.2. Atendimento, para a resolugao de problemas de operacao e configuragao dos equipamentos, com tempo de inicio de atendimento de até 4 (quatro) horas corridas e tempo de resolucao de até 48 (quarenta e oito) horas corridas apds a requisi¢ao formal do BNDES, por meio de telefone ou e-mail; 9.4.3. Manutencao preventiva dos equipamentos, com tempo de inicio de atendimento de até 5 (cinco) dias Uteis e tempo de resolugao de até 20 (vinte) dias Uteis apos a comunicacao formal do BNDES, por meio de telefone ou email; 9.5. O Servico de Suporte Técnico devera ser ou seja, deve ser possivel que um on site, técnico da CONTRATADA seja deslocado as dependéncias do BNDES descritas no item 2 a fim de resolver 0 problema dentro do prazo maximo estipulado no nivel minimo de servico na secao 10, a qualquer hora do dia. 9.6. O BNDES podera, durante a vigéncia do contrato, realizar a movimentagao dos equipamentos, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2 e seus subitens, sem que com isso haja qualquer descontinuidade dos servicos de suporte. 9.6.1. O procedimento de movimentacao nao esta abrangido pelo objeto desta licitagao. 9.6.2. O BNDES ira comunicar a movimentacéo em questao a CONTRATADA com antecedéncia minima de 48 (quarenta e oito) horas, a qual devera executar uma lista de verificagao das condigées do equipamento antes e apds a movimentacao, de acordo com as recomendacées do fabricante, de forma a certificar sua integridade. 9.6.3. Eventuais falhas apuradas na lista de verificacao, decorrentes da movimentacao do equipamento, serao tratadas pela empresa responsavel pelo processo de movimentacao. 9.7. A CONTRATADA devera fornecer lista de todos os dados necessarios para abertura de chamados técnicos, assim como um numero telefénico tipo “0800” (tarifacao reversa), ou outro que permita ligacao local a partir do Rio de Janeiro, para a abertura dos chamados de Suporte Técnico. 9.8. Todos os chamados abertos como parte desse servi¢o deverao ser registrados pela CONTRATADA e enviados mensalmente ao BNDES em uma planilha onde conste no minimo: . data e hora em que ocorreu o problema; . data e hora da abertura do chamado; . Classificagao da gravidade do problema; . descricao do problema; . componentes afetados (quantidade e descricao); . custo estimado da substituicao (pecas e mao de obra); . componentes trocados, se houver (quantidade e descri¢ao); . data e hora da resolu¢ao do problema (fechamento do chamado). 30 30 30 39 0 9 30 0 @0 00 ©0 00 0 00 00 Oo ONAUAWNHo 9.9. Essa planilha sera validada pelo BNDES. Caso haja divergéncias, o BNDES ira notificar a CONTRATADA para retificar a planilha. 9.10. Essa planilha sera utilizada para o acompanhamento dos niveis minimos de servico. 9.11. Servico automatico de Servico de Suporte Técnico - CALL HOME = BNDES - Pagina 15 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
annex_source_unit('doc_ocs_160_2022',2,'page_62',[62],'Unitech-Rio Com. e Servicos Ltda 21 de Junho de 2022 9.11.1. O servico de acionamento automatico de Servico de Suporte Técnico (call home) se aplica aos servidores HUAWEI e aos servidores DELL POWEREDGE R740. Os servidores DELL POWEREDGE R905 nao serao configurados para abrir chamados por Call-Home. 9.11.2. O BNDES possui licengas permanentes / vitalicias dos softwares de Administracao dos Servidores, Huawei Esight (eSight V300RO06COOSPC200) e Dell Open Manager (Version 3.7.0). A UNITECH nao é responsavel pela manuten¢ao de nenhum Software envolvido. 9.11.3. O software de Administragao dos Servidores deve ser configurado para que o Servico de Acionamento Automatico de Servico de Suporte Técnico (call home) seja direcionado para a CONTRATADA. 9.11.4. O Servico de Acionamento Automatico de Servico de Suporte Técnico (call home) deve ser capaz de abrir chamados de Servico de Suporte Técnico de forma automatica quando forem detectadas falhas ou condi¢ao de pré-falha em componentes dos Servidores, através de conexao com a Internet disponibilizada através da rede do BNDES. 9.11.5. Os chamados técnicos oriundos de acionamento automatico do Servico de Suporte Técnico estao sujeitos aos mesmos prazos e demais obrigacées relativas aos chamados técnicos abertos pela equipe do BNDES, especificados no item 9.4.4 e seus subitens. 9.11.6. O servico de Acionamento Automatico de Servico de Suporte Técnico (call home) deve ser prestado durante toda a vigéncia do CONTRATO. Este servico deve ser prestado em egime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana. 9.11.7. A funcionalidade de acionamento automatico via call home devera ser prestada exclusivamente na modalidade via Internet. 9.12. Qualquer dano causado ao CPD ou aos equipamentos nele existentes, durante o transporte ou instalagao de quaisquer componentes, deve ser reparado pela CONTRATADA conforme recomendacao do fabricante ou representante autorizado. 4.2 Demais Termos e Condicées Comerciais A proposta da UNITECH aqui apresentada esta sujeita aos Termos e Condic6es descritos do PE N°021/2022. Rio de Janeiro, 21 de Junho de 2022. fr} /)—{\\a> — sory Kt ta Cristina M. Reis rente de Contas CPF 121859177-30 REBECCA CRISTINA MACHADO REIS Cargo: Gerente de Contas Telefone: (21) 97234-1615 E-mail: rebecca.reis@unitech-rio.com.br ID: 204682934 / DETRAN RJ | CPF: 121.859.177-30 = BNDES - Pagina 16 Proposta Comercial PREGAO ELETRONICO N° 021/2022 - BNDES UNITECH').
annex_document_status('contrato_ocs_160_2022',3,'contract_annex_document').
annex_source_unit('doc_ocs_160_2022',3,'page_63',[63],'ANEXO Ill — MATRIZ DE RISCOS Categoria do Descricao (Consecneneial Medidas Alocagao Risco Gs q Mitigadoras do Risco Periodo sem ~ cobertura dos Diligéncia da Atraso na execugao do , . servicos de Contratada na objeto contratual por = Contratada suporte e execu¢ao culpa da Contratada. a aplicagdo de contratual. penalidades. Risco Atinente Ao Tempo da Execucao Fatos retardadores ou impeditivos da execucdo do Contrato prdprios do risco ordinario da atividade empresarial ou da execucao. Periodo sem cobertura dos servicos de suporte. Planejamento empresarial. Contratada Atraso na execugdo do objeto contratual por culpa do BNDES Periodo sem cobertura dos servicos de suporte. Cumprimento pelo BNDES das atividades necessarias a regular execugao contratual. BNDES Fatos retardadores ou impeditivos da execucdo do Contrato que nao estejam na sua dlea ordinaria, tais como fatos do principe, caso fortuito ou de forga maior, bem como 0 retardamento determinado pelo BNDES, que comprovadamente repercuta no prego contratado, observada a disciplina contratual. Aumento do custo do produto e/ou do servico. Revisdo de preco. BNDES Risco da Atividade Empresarial Alteragdo de enquadramento tributario, em razao do resultado ou de mudanga da atividade empresarial, bem como por erro da Contratada na avaliagdo da hipdtese de incidéncia tributaria. Aumento ou diminuicdo do lucro da Contratada. Planejamento tributdrio. Contratada Aumento do Instrumentos Variagdo da taxa de custo do financeiros pants de protecao Contratada cambio produto e/ou " do servico. cambial : (hedge). 63').
annex_source_unit('doc_ocs_160_2022',3,'page_64',[64],'Elevacao dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a Aumento do execucao do objeto custo do Reajuste anual BNDES em particular, tais produto e/ou de preco. como aumento de do servico. preco de insumos, prestadores de servico e mao de obra. Elevacao dos custos operacionais definidos na linha anterior, quando superior ao Aumento do Planejamento indice de reajuste . Contratado previsto na Clausula de ae do empresarial. Equilibrio Economico- proce sfou Financeiro do co. Contrato. Geracdo de custos Ressarcimento, Responsabilizagao do trabalhistas pela BNDES por verbas e/ou ee Contratada, ou trabalhistas e previdencidrios retencado de Riscos . wa para o BNDES, pagamento e Trabalhista e previdencidrias dos além de compensagao Contratada Previdencidrio pe otada . | 7 d eventuais com valores a na execucio do objeto honorarios esta devidos, contratual. advocaticios, da quantia multas e despendida verbas pelo BNDES. sucumbenciais. Ressarcimento, pela Responsabilizagao do Contratada, BNDES por ou retengao. recolhimento indevido Débito ou de Risco em valor menor ou crédito pagamento e Tributario maior que 0 tributario compensagao Contratada e Fiscal (nado necessario, ou ainda de ou fiscal (nao com valores a . tributario). auséncia de tributario) esta devidos, recolhimento, quando . da devido, sem que haja quantia culpa do BNDES. despendida pelo BNDES. 64').
annex_document_status('contrato_ocs_160_2022',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_160_2022',4,'page_65',[65],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL UNITECH RIO COMERCIO E SERVICOS LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 160/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 65').
annex_source_unit('doc_ocs_160_2022',4,'page_66',[66],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 160/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 160/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 160/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o 66').
annex_source_unit('doc_ocs_160_2022',4,'page_67',[67],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 160/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. 67').
annex_source_unit('doc_ocs_160_2022',4,'page_68',[68],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 160/2022. DE ACORDO, Rio de Janeiro, 06 de julho de 2022. RAMON HASKY Assinado de forma digital por RAMON HASKY VALDEOLIVAS:1 VALDEOLIVAS:11428140760 Dados: 2022.07.14 15:15:21 1428140760 -03''00'' _______________________________________ RESPONSÁVEL 68').
annex_document_status('contrato_ocs_160_2022',5,'template_only').
annex_source_unit('doc_ocs_160_2022',5,'page_69',[69],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 160/2022, , estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES;').
annex_source_unit('doc_ocs_160_2022',5,'page_70',[70],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 160/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 160/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 160/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou').
annex_source_unit('doc_ocs_160_2022',5,'page_71',[71],'Classificação: Documento Ostensivo Unidade Gestora: AIC/DEROC confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 160/2022, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RAMON HASKY Assinado de forma digital por RAMON HASKY VALDEOLIVAS:114 VALDEOLIVAS:11428140760 Dados: 2022.07.14 15:15:44 28140760 -03''00'' RESPONSÁVEL').
document_unit_parent('c160_2022_norm_0001','c160_2022_main_00004').
contract_provenance('c160_2022_norm_0001','doc_ocs_160_2022',paragraphs([4])).
contract_provenance_page('c160_2022_norm_0001','doc_ocs_160_2022',pages([1])).
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico para equipamentos servidores de TI, Itens I e II, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 021/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c160_2022_norm_0001','contrato_ocs_160_2022').
contract_legal_relation('c160_2022_norm_0001','duty_to_act','c160_2022_provider','perform_contracted_service','none','general').
contract_action_target('c160_2022_norm_0001','perform_contracted_service','datacenter_server_technical_support').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c160_2022_lm_0001','duty_to_act').
instance_of('c160_2022_lm_0001','hsp_burden_or_lack').
legal_moment_source('c160_2022_lm_0001','c160_2022_norm_0001').
legal_moment_bearer('c160_2022_lm_0001','c160_2022_provider').
legal_moment_action('c160_2022_lm_0001','perform_contracted_service').
legal_moment_condition('c160_2022_lm_0001','none').
legal_moment_part_of_agreement('c160_2022_lm_0001','contrato_ocs_160_2022').
legal_relation_instance('c160_2022_norm_0001','duty_to_act','c160_2022_provider','perform_contracted_service').
document_unit_parent('c160_2022_norm_0002','c160_2022_main_00139').
contract_provenance('c160_2022_norm_0002','doc_ocs_160_2022',paragraphs([139])).
contract_provenance_page('c160_2022_norm_0002','doc_ocs_160_2022',pages([15])).
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0002','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, José Maciel Franco Junior, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c160_2022_norm_0002','contrato_ocs_160_2022').
contract_legal_relation('c160_2022_norm_0002','right_to_action','c160_2022_customer','audit_contract_execution','none','general').
contract_action_target('c160_2022_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c160_2022_lm_0002','right_to_action').
instance_of('c160_2022_lm_0002','sc_entitlement').
legal_moment_source('c160_2022_lm_0002','c160_2022_norm_0002').
legal_moment_bearer('c160_2022_lm_0002','c160_2022_customer').
legal_moment_action('c160_2022_lm_0002','audit_contract_execution').
legal_moment_condition('c160_2022_lm_0002','none').
legal_moment_part_of_agreement('c160_2022_lm_0002','contrato_ocs_160_2022').
legal_relation_instance('c160_2022_norm_0002','right_to_action','c160_2022_customer','audit_contract_execution').
document_unit_parent('c160_2022_norm_0003','c160_2022_main_00112').
contract_provenance('c160_2022_norm_0003','doc_ocs_160_2022',paragraphs([112])).
contract_provenance_page('c160_2022_norm_0003','doc_ocs_160_2022',pages([12])).
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0003','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c160_2022_norm_0003','contrato_ocs_160_2022').
contract_legal_relation('c160_2022_norm_0003','duty_to_act','c160_2022_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c160_2022_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c160_2022_lm_0003','duty_to_act').
instance_of('c160_2022_lm_0003','hsp_burden_or_lack').
legal_moment_source('c160_2022_lm_0003','c160_2022_norm_0003').
legal_moment_bearer('c160_2022_lm_0003','c160_2022_provider').
legal_moment_action('c160_2022_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c160_2022_lm_0003','none').
legal_moment_part_of_agreement('c160_2022_lm_0003','contrato_ocs_160_2022').
legal_relation_instance('c160_2022_norm_0003','duty_to_act','c160_2022_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c160_2022_norm_0004','c160_2022_main_00093').
contract_provenance('c160_2022_norm_0004','doc_ocs_160_2022',paragraphs([93])).
contract_provenance_page('c160_2022_norm_0004','doc_ocs_160_2022',pages([10])).
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0004','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XX. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c160_2022_norm_0004','contrato_ocs_160_2022').
contract_legal_relation('c160_2022_norm_0004','duty_to_act','c160_2022_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c160_2022_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c160_2022_lm_0004','duty_to_act').
instance_of('c160_2022_lm_0004','hsp_burden_or_lack').
legal_moment_source('c160_2022_lm_0004','c160_2022_norm_0004').
legal_moment_bearer('c160_2022_lm_0004','c160_2022_provider').
legal_moment_action('c160_2022_lm_0004','return_customer_resources').
legal_moment_condition('c160_2022_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c160_2022_lm_0004','contrato_ocs_160_2022').
document_unit_parent('c160_2022_norm_0005','c160_2022_main_00093').
contract_provenance('c160_2022_norm_0005','doc_ocs_160_2022',paragraphs([93])).
contract_provenance_page('c160_2022_norm_0005','doc_ocs_160_2022',pages([10])).
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0005','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XX. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c160_2022_norm_0005','contrato_ocs_160_2022').
contract_legal_relation('c160_2022_norm_0005','duty_to_act','c160_2022_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c160_2022_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c160_2022_lm_0005','duty_to_act').
instance_of('c160_2022_lm_0005','hsp_burden_or_lack').
legal_moment_source('c160_2022_lm_0005','c160_2022_norm_0005').
legal_moment_bearer('c160_2022_lm_0005','c160_2022_provider').
legal_moment_action('c160_2022_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c160_2022_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c160_2022_lm_0005','contrato_ocs_160_2022').
document_unit_parent('c160_2022_norm_0006','c160_2022_main_00093').
contract_provenance('c160_2022_norm_0006','doc_ocs_160_2022',paragraphs([93])).
contract_provenance_page('c160_2022_norm_0006','doc_ocs_160_2022',pages([10])).
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0006','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XX. Devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c160_2022_norm_0006','contrato_ocs_160_2022').
contract_legal_relation('c160_2022_norm_0006','duty_to_act','c160_2022_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c160_2022_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c160_2022_lm_0006','duty_to_act').
instance_of('c160_2022_lm_0006','hsp_burden_or_lack').
legal_moment_source('c160_2022_lm_0006','c160_2022_norm_0006').
legal_moment_bearer('c160_2022_lm_0006','c160_2022_provider').
legal_moment_action('c160_2022_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c160_2022_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c160_2022_lm_0006','contrato_ocs_160_2022').
annex_source_unit('doc_ocs_160_2022',4,'clausula_primeira',[65],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 160/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_160_2022',4,'clausula_primeira','c160_2022_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c160_2022_norm_0007','doc_ocs_160_2022',4,'clausula_primeira',[65]).
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0007','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 160/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c160_2022_norm_0007','contrato_ocs_160_2022').
annex_legal_relation('c160_2022_norm_0007','duty_to_act','c160_2022_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c160_2022_norm_0007','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c160_2022_lm_0007','duty_to_act').
instance_of('c160_2022_lm_0007','hsp_burden_or_lack').
legal_moment_source('c160_2022_lm_0007','c160_2022_norm_0007').
legal_moment_bearer('c160_2022_lm_0007','c160_2022_provider').
legal_moment_action('c160_2022_lm_0007','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c160_2022_lm_0007','none').
legal_moment_part_of_agreement('c160_2022_lm_0007','contrato_ocs_160_2022').
legal_relation_instance('c160_2022_norm_0007','duty_to_act','c160_2022_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c160_2022_norm_0008','c160_2022_et_00003').
et_provenance('c160_2022_norm_0008','et_ocs_160_2022',paragraphs([3])).
et_provenance_page('c160_2022_norm_0008','et_ocs_160_2022',pages([22])).
et_clause_scope('c160_2022_norm_0008','general').
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0008','ET 1.1','1.1. Serviço de Suporte Técnico para equipamentos servidores de datacenter, prestados conforme estas Especificações Técnicas e observados os seguintes itens detalhados a seguir.').
clause_of('c160_2022_norm_0008','contrato_ocs_160_2022').
et_legal_relation('c160_2022_norm_0008','duty_to_act','c160_2022_provider','provide_technical_support','none','general').
et_action_target('c160_2022_norm_0008','provide_technical_support','customer_it_equipment').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c160_2022_lm_0008','duty_to_act').
instance_of('c160_2022_lm_0008','hsp_burden_or_lack').
legal_moment_source('c160_2022_lm_0008','c160_2022_norm_0008').
legal_moment_bearer('c160_2022_lm_0008','c160_2022_provider').
legal_moment_action('c160_2022_lm_0008','provide_technical_support').
legal_moment_condition('c160_2022_lm_0008','none').
legal_moment_part_of_agreement('c160_2022_lm_0008','contrato_ocs_160_2022').
legal_relation_instance('c160_2022_norm_0008','duty_to_act','c160_2022_provider','provide_technical_support').
document_unit_parent('c160_2022_norm_0009','c160_2022_et_00224').
et_provenance('c160_2022_norm_0009','et_ocs_160_2022',paragraphs([224])).
et_provenance_page('c160_2022_norm_0009','et_ocs_160_2022',pages([35])).
et_clause_scope('c160_2022_norm_0009','general').
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0009','ET 9.5','9.5. O Serviço de Suporte Técnico deverá ser on site, ou seja, deve ser possível que um técnico da CONTRATADA seja deslocado às dependências do BNDES descritas no item 2 a fim de resolver o problema dentro do prazo máximo estipulado no nível mínimo de serviço na seção 10, a qualquer hora do dia.').
clause_of('c160_2022_norm_0009','contrato_ocs_160_2022').
et_legal_relation('c160_2022_norm_0009','duty_to_act','c160_2022_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c160_2022_norm_0009','make_technician_available_for_on_site_support','customer_facilities').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
instance_of('c160_2022_lm_0009','duty_to_act').
instance_of('c160_2022_lm_0009','hsp_burden_or_lack').
legal_moment_source('c160_2022_lm_0009','c160_2022_norm_0009').
legal_moment_bearer('c160_2022_lm_0009','c160_2022_provider').
legal_moment_action('c160_2022_lm_0009','make_technician_available_for_on_site_support').
legal_moment_condition('c160_2022_lm_0009','none').
legal_moment_part_of_agreement('c160_2022_lm_0009','contrato_ocs_160_2022').
legal_relation_instance('c160_2022_norm_0009','duty_to_act','c160_2022_provider','make_technician_available_for_on_site_support').
document_unit_parent('c160_2022_norm_0010','c160_2022_et_00215').
et_provenance('c160_2022_norm_0010','et_ocs_160_2022',paragraphs([215])).
et_provenance_page('c160_2022_norm_0010','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_norm_0010','general').
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0010','ET 9.2.9','9.2.9. instalação ou atualização de versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, já disponibilizados publicamente pelo fabricante da solução, nas instalações do BNDES.').
clause_of('c160_2022_norm_0010','contrato_ocs_160_2022').
et_legal_relation('c160_2022_norm_0010','duty_to_act','c160_2022_provider','provide_software_updates_and_support','none','general').
et_action_target('c160_2022_norm_0010','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c160_2022_lm_0010','duty_to_act').
instance_of('c160_2022_lm_0010','hsp_burden_or_lack').
legal_moment_source('c160_2022_lm_0010','c160_2022_norm_0010').
legal_moment_bearer('c160_2022_lm_0010','c160_2022_provider').
legal_moment_action('c160_2022_lm_0010','provide_software_updates_and_support').
legal_moment_condition('c160_2022_lm_0010','none').
legal_moment_part_of_agreement('c160_2022_lm_0010','contrato_ocs_160_2022').
legal_relation_instance('c160_2022_norm_0010','duty_to_act','c160_2022_provider','provide_software_updates_and_support').
document_unit_parent('c160_2022_norm_0011','c160_2022_et_00207').
et_provenance('c160_2022_norm_0011','et_ocs_160_2022',paragraphs([207])).
et_provenance_page('c160_2022_norm_0011','et_ocs_160_2022',pages([33])).
et_clause_scope('c160_2022_norm_0011','general').
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0011','ET 9.2.1','9.2.1. instalar atualizações, correções (patches) disponibilizadas publicamente pelo fabricante (incluindo firmwares) que integrem o equipamento;').
clause_of('c160_2022_norm_0011','contrato_ocs_160_2022').
et_legal_relation('c160_2022_norm_0011','duty_to_act','c160_2022_provider','apply_public_equipment_patches','none','general').
et_action_target('c160_2022_norm_0011','apply_public_equipment_patches','customer_server_hardware_and_firmware').
action_type('apply_public_equipment_patches').
action_label('apply_public_equipment_patches','apply public equipment patches').
instance_of('c160_2022_lm_0011','duty_to_act').
instance_of('c160_2022_lm_0011','hsp_burden_or_lack').
legal_moment_source('c160_2022_lm_0011','c160_2022_norm_0011').
legal_moment_bearer('c160_2022_lm_0011','c160_2022_provider').
legal_moment_action('c160_2022_lm_0011','apply_public_equipment_patches').
legal_moment_condition('c160_2022_lm_0011','none').
legal_moment_part_of_agreement('c160_2022_lm_0011','contrato_ocs_160_2022').
legal_relation_instance('c160_2022_norm_0011','duty_to_act','c160_2022_provider','apply_public_equipment_patches').
document_unit_parent('c160_2022_norm_0012','c160_2022_et_00212').
et_provenance('c160_2022_norm_0012','et_ocs_160_2022',paragraphs([212])).
et_provenance_page('c160_2022_norm_0012','et_ocs_160_2022',pages([34])).
et_clause_scope('c160_2022_norm_0012','general').
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0012','ET 9.2.6','9.2.6. instalar, atualizar e substituir peças, componentes quando da constatação de falhas ou defeitos nestes itens;').
clause_of('c160_2022_norm_0012','contrato_ocs_160_2022').
et_legal_relation('c160_2022_norm_0012','duty_to_act','c160_2022_provider','replace_defective_hardware','when_failures_or_defects_detected','general').
et_action_target('c160_2022_norm_0012','replace_defective_hardware','customer_it_equipment').
action_type('replace_defective_hardware').
action_label('replace_defective_hardware','replace defective hardware').
instance_of('c160_2022_lm_0012','duty_to_act').
instance_of('c160_2022_lm_0012','hsp_burden_or_lack').
legal_moment_source('c160_2022_lm_0012','c160_2022_norm_0012').
legal_moment_bearer('c160_2022_lm_0012','c160_2022_provider').
legal_moment_action('c160_2022_lm_0012','replace_defective_hardware').
legal_moment_condition('c160_2022_lm_0012','when_failures_or_defects_detected').
legal_moment_part_of_agreement('c160_2022_lm_0012','contrato_ocs_160_2022').
document_unit_parent('c160_2022_norm_0013','c160_2022_et_00032').
et_provenance('c160_2022_norm_0013','et_ocs_160_2022',paragraphs([32])).
et_provenance_page('c160_2022_norm_0013','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_norm_0013','general').
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0013','ET 3.4','3.4. A coleta de discos removidos dos equipamentos servidores para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES.').
clause_of('c160_2022_norm_0013','contrato_ocs_160_2022').
et_legal_relation('c160_2022_norm_0013','duty_to_act','c160_2022_customer','erase_data_before_disk_removal','before_external_disk_removal','general').
et_action_target('c160_2022_norm_0013','erase_data_before_disk_removal','customer_disk_data').
action_type('erase_data_before_disk_removal').
action_label('erase_data_before_disk_removal','erase data before disk removal').
instance_of('c160_2022_lm_0013','duty_to_act').
instance_of('c160_2022_lm_0013','sc_burden_or_lack').
legal_moment_source('c160_2022_lm_0013','c160_2022_norm_0013').
legal_moment_bearer('c160_2022_lm_0013','c160_2022_customer').
legal_moment_action('c160_2022_lm_0013','erase_data_before_disk_removal').
legal_moment_condition('c160_2022_lm_0013','before_external_disk_removal').
legal_moment_part_of_agreement('c160_2022_lm_0013','contrato_ocs_160_2022').
document_unit_parent('c160_2022_norm_0014','c160_2022_et_00032').
et_provenance('c160_2022_norm_0014','et_ocs_160_2022',paragraphs([32])).
et_provenance_page('c160_2022_norm_0014','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_norm_0014','general').
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0014','ET 3.4','3.4. A coleta de discos removidos dos equipamentos servidores para localidades externas às dependências do BNDES somente poderá ser realizada mediante procedimento prévio de eliminação definitiva dos dados armazenados por parte do BNDES.').
clause_of('c160_2022_norm_0014','contrato_ocs_160_2022').
et_legal_relation('c160_2022_norm_0014','permission_to_act','c160_2022_provider','remove_disks','only_after_customer_data_erasure','general').
et_action_target('c160_2022_norm_0014','remove_disks','customer_disks').
action_type('remove_disks').
action_label('remove_disks','remove disks').
instance_of('c160_2022_lm_0014','permission_to_act').
instance_of('c160_2022_lm_0014','hsp_entitlement').
legal_moment_source('c160_2022_lm_0014','c160_2022_norm_0014').
legal_moment_bearer('c160_2022_lm_0014','c160_2022_provider').
legal_moment_action('c160_2022_lm_0014','remove_disks').
legal_moment_condition('c160_2022_lm_0014','only_after_customer_data_erasure').
legal_moment_part_of_agreement('c160_2022_lm_0014','contrato_ocs_160_2022').
document_unit_parent('c160_2022_norm_0015','c160_2022_et_00033').
et_provenance('c160_2022_norm_0015','et_ocs_160_2022',paragraphs([33])).
et_provenance_page('c160_2022_norm_0015','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_norm_0015','general').
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0015','ET 3.4.1','3.4.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
clause_of('c160_2022_norm_0015','contrato_ocs_160_2022').
et_legal_relation('c160_2022_norm_0015','duty_to_act','c160_2022_customer','destroy_nonerasable_disks','if_data_cannot_be_removed','general').
et_action_target('c160_2022_norm_0015','destroy_nonerasable_disks','customer_disks').
action_type('destroy_nonerasable_disks').
action_label('destroy_nonerasable_disks','destroy nonerasable disks').
instance_of('c160_2022_lm_0015','duty_to_act').
instance_of('c160_2022_lm_0015','sc_burden_or_lack').
legal_moment_source('c160_2022_lm_0015','c160_2022_norm_0015').
legal_moment_bearer('c160_2022_lm_0015','c160_2022_customer').
legal_moment_action('c160_2022_lm_0015','destroy_nonerasable_disks').
legal_moment_condition('c160_2022_lm_0015','if_data_cannot_be_removed').
legal_moment_part_of_agreement('c160_2022_lm_0015','contrato_ocs_160_2022').
document_unit_parent('c160_2022_norm_0016','c160_2022_et_00033').
et_provenance('c160_2022_norm_0016','et_ocs_160_2022',paragraphs([33])).
et_provenance_page('c160_2022_norm_0016','et_ocs_160_2022',pages([24])).
et_clause_scope('c160_2022_norm_0016','general').
contract_clause('contrato_ocs_160_2022','c160_2022_norm_0016','ET 3.4.1','3.4.1. Caso não seja possível remover os dados que estejam no disco, o mesmo será destruído pelo BNDES e não poderá ser levado pela CONTRATADA.').
clause_of('c160_2022_norm_0016','contrato_ocs_160_2022').
et_legal_relation('c160_2022_norm_0016','duty_to_omit','c160_2022_provider','remove_disks','if_data_cannot_be_removed','general').
et_action_target('c160_2022_norm_0016','remove_disks','customer_disks').
instance_of('c160_2022_lm_0016','duty_to_omit').
instance_of('c160_2022_lm_0016','hsp_burden_or_lack').
legal_moment_source('c160_2022_lm_0016','c160_2022_norm_0016').
legal_moment_bearer('c160_2022_lm_0016','c160_2022_provider').
legal_moment_action('c160_2022_lm_0016','remove_disks').
legal_moment_condition('c160_2022_lm_0016','if_data_cannot_be_removed').
legal_moment_part_of_agreement('c160_2022_lm_0016','contrato_ocs_160_2022').
contract_risk_allocation('contrato_ocs_160_2022','risk_160_2022_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e aplicação de penalidades.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_160_2022_001','doc_ocs_160_2022',63,107).
contract_risk_allocation('contrato_ocs_160_2022','risk_160_2022_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_160_2022_002','doc_ocs_160_2022',63,108).
contract_risk_allocation('contrato_ocs_160_2022','risk_160_2022_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_160_2022_003','doc_ocs_160_2022',63,109).
contract_risk_allocation('contrato_ocs_160_2022','risk_160_2022_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_160_2022_004','doc_ocs_160_2022',63,115).
contract_risk_allocation('contrato_ocs_160_2022','risk_160_2022_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_160_2022_005','doc_ocs_160_2022',63,116).
contract_risk_allocation('contrato_ocs_160_2022','risk_160_2022_006','Risco da Atividade Empresarial','Variação da taxa de câmbio','Aumento do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada').
contract_risk_allocation_source('risk_160_2022_006','doc_ocs_160_2022',63,121).
contract_risk_allocation('contrato_ocs_160_2022','risk_160_2022_007','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra.','Aumento do custo do produto e/ou do serviço.','Reajuste anual de preço.','BNDES').
contract_risk_allocation_source('risk_160_2022_007','doc_ocs_160_2022',64,101).
contract_risk_allocation('contrato_ocs_160_2022','risk_160_2022_008','Risco da Atividade Empresarial','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico-Financeiro do Contrato.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratado').
contract_risk_allocation_source('risk_160_2022_008','doc_ocs_160_2022',64,102).
contract_risk_allocation('contrato_ocs_160_2022','risk_160_2022_009','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_160_2022_009','doc_ocs_160_2022',64,103).
contract_risk_allocation('contrato_ocs_160_2022','risk_160_2022_010','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_160_2022_010','doc_ocs_160_2022',64,108).
