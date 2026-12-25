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
onboarding_source('doc_ocs_278_2023','Contrato_OCS_278_2023.pdf','4f18143daa85706037aa622bbfd9e00801a2d76747a85ec3b86e27439087a52f',53).
fkm_document_for_contract('doc_ocs_278_2023','contrato_ocs_278_2023').
source_page('doc_ocs_278_2023',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 278/2023 CONTRATO SAP Nº 4400005628 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ORACLE DO BRASIL SISTEMAS LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ORACLE DO BRASIL SISTEMAS LTDA, com sede em São Paulo – SP, na Rua Doutor José Áureo Bustamante, nº 455, CEP 04710-090, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 59.456.277/0001-76 e filial na Rua Hélios Seelinger, nº 155, salas 03- 131, Barra da Tijuca, Rio de Janeiro-RJ, CEP 22640-040, inscrita no CNPJ sob nº 59.456.277/0002-57, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento de inexigibilidade de licitação, autorizado em 23/10/2023, por intermédio da IP ATI/DEGAT nº 11/2023, de 11/10/2023, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN000040000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviços de suporte técnico com direito de atualização de versão de software para o Sistema Gerenciador de Banco de Dados (SGBD) composto pelos programas Oracle Database Enterprise Edition, Oracle Diagnostics Pack, Oracle Partitioning, Oracle Real Application Cluster e Oracle Tuning Pack na modalidade Premier Support, incluindo os serviços do Oracle Priority Support, conforme especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. Parágrafo Primeiro Em caso de divergência entre os termos deste Contrato e do Termo de Referência, as disposições do Contrato prevalecerão sobre as disposições do Termo de Referência. 1 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura ou de 26/10/2023, o que ocorrer por último, podendo ser prorrogado, mediante aditivo até o limite total de 60 (sessenta) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar. Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com a Política de Suporte do CONTRATADO e com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará na aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. 2 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 11.562.493,02 (onze milhões, quinhentos e sessenta e dois mil, quatrocentos e noventa e três reais e dois centavos, conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. 3 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; 4 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, 5 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado da data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do ICTI acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e 6 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. 7 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 578.124,65 (quinhentos e setenta e oito mil, cento e vinte e quatro reais e sessenta e cinco centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. 8 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; 9 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados, nos termos da proposta comercial do CONTRATADO; IV. reparar todos os danos causados diretamente ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; 10 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir fiscalizações e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. Para fins de fiscalização, seguir as instruções e aos procedimentos de fiscalização estabelecidos pelo BNDES, para a adequada execução do objeto contratado de acordo com as especificações do Contrato e da proposta comercial; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento, exceto para assuntos de caráter técnico; XI. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados sob este contrato, bem como acesso ao local da prestação de serviço, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017 XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo, observados os termos da proposta da CONTRATADA; XIII. responsabilizar-se pelo cumprimento dos aspectos de segurança no acesso às dependências do BNDES por parte dos profissionais alocados na execução dos serviços, no que concerne ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao 11 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 término da vigência deste Contrato; CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. conhecer a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, sendo que a CONTRATADA se vincula ao seu próprio Código de Ética; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar sempre que solicitado pelo BNDES a ocorrência de potencial situação de conflito de interesses entre os colaboradores do CONTRATADO diretamente relacionados à prestação de serviços objeto do presente instrumento e o BNDES, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar em tempo razoável o BNDES sobre justificada investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, , referentes a este Contrato. 12 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). As irregularidades ou descumprimentos da legislação vigente aplicável também poderá ser reportada para o canal de denúncias do CONTRATADO, conforme o disposto em seu Código de Ética e Conduta Profissional disponibilizado no seguinte link https://www.oracle.com/webfolder/assets/ebook/employee-code-of-conduct-and- ethics/pdf/PT.pdf , bem como por email no seguinte endereço: lad-compliance- appr_ww@oracle.com. CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão pelo prazo de 10 (dez) anos após a cessação do vínculo contratual e da prestação dos serviços: I. conhecer as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações, observando a CONTRATADA as suas próprias políticas de segurança de informação; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, desde que identificadas como tal no momento de sua divulgaçaãp, não podendo copiá-las, reproduzi-las, retê-las ou 13 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e informar em menor prazo possível ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes, sendo o Contratante eventual contratolador e o Contratado eventual operador de dados pessoais, assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias 14 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. 15 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou vazamento de dados pessoais deverá ser comunicado em prazo não superior a 24 horas ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. 16 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. Parágrafo Sétimo A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e se dará exclusicamente para fins de execução do objeto contrato e entre empresas do mesmo grupo. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Alexandre Goes Zattar, que atualmente exerce a função de coordenador de serviços a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, Antony Seabra de Medeiros, para atuar em sua eventual ausência; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; 17 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES quanto à continuidade deste contrato, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e 18 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. manutenção de todas as condições contratuais e requisitos de habilitação originais, previstos no Termo de Referência. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e danos diretos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, sob esta contratação, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. 19 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. Parágrafo Nono As multas e demais penalidades previstas neste Contrato são independentes entre si, podendo ser aplicadas isoladamente ou cumulativamente, sendo que não deverão ultrapassar em sua totalidade o limite máximo de 20% (vinte por cento) do valor global do Contrato. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. 20 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. quando for decretada a falência do CONTRATADO; V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; X. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. 21 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ ORACLE DO BRASIL SISTEMAS LTDA Testemunhas __________________________________ __________________________________ 22 Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
source_page('doc_ocs_278_2023',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 23').
source_page('doc_ocs_278_2023',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 1. OBJETO 1.1. Contratação direta, por inexigibilidade de licitação, da Oracle do Brasil Sistemas Ltda. Para prestação de serviços de suporte técnico com direito de atualização de versão de software para o Sistema Gerenciador de Banco de Dados (SGBD) composto pelos programas Oracle Database Enterprise Edition, Oracle Diagnostics Pack, Oracle Partitioning, Oracle Real Application Cluster e Oracle Tuning Pack na modalidade Premier Support, incluindo os serviços do Oracle Priority Support. 2. DETALHAMENTO DO OBJETO 2.1. Os serviços acima relacionados deverão ser prestados considerando-se a seguinte quantidade de licenças dos softwares: Quantidade de Programa CSI Núcleos licenças Oracle Database Enterprise Edition 17634956 1032 516 Oracle Real Application Clusters 17634956 656 328 Oracle Partitioning 17634956 1032 516 Diagnostics Pack 17634956 1032 516 Oracle Tuning Pack 17634956 1032 516 2.2. As licenças adquiridas pelo BNDES no âmbito do Contrato OCS nº 212/2010 previam o uso ilimitado durante a vigência do respectivo Contrato (ULA – Unlimited License Agreement). A tabela acima considera o quantitativo de licenças após o término da vigência do Contrato OCS nº 212/2010, quando as licenças do BNDES foram certificadas e passaram a ser limitadas, e os quantitativos foram somados ao total de licenças atendidas pelo Contrato OCS nº 248/2010. 2.3. O BNDES se reserva o direito de efetuar conexão dos produtos listados no item 2.1 com produtos de outros fornecedores, seja hardware ou software, Elaborado por: Revisado por: 24 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
source_page('doc_ocs_278_2023',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 desde que tal iniciativa não implique incompatibilidade entre os produtos. A efetivação de tal medida não poderá, sob qualquer hipótese, servir de pretexto para a Contratada desobrigar-se da prestação do serviço de suporte técnico e de demais compromissos previstos no Contrato. 2.4. O SERVIÇO DE SUPORTE TÉCNICO CONSISTE: 2.4.1. Todas as atividades necessárias para garantir a operação contínua dos softwares componentes da solução. 2.4.2. Oracle Premier Support com Oracle Priority Support com o seguinte descritivo: 2.4.2.1. Deverá ser fornecido pela CONTRATADA m ponto de contato principal para garantir que todas as necessidades de suporte sejam atendidas de forma eficaz; 2.4.2.2. Deverão ser providos os seguintes serviços: 2.4.2.2.1. Documentar os detalhes de contato dos principais contatos da Oracle, os seus contatos técnicos para o Suporte Premier Support da Oracle, a equipe de escalação para a gestão; 2.4.2.2.2. Oferecer acesso a um portal da web específico para clientes a partir da assinatura do contrato. 2.4.2.2.3. Rever todas as atividades dos Serviços de Suporte da Oracle, incluindo as atividades de solicitação de serviços (“SR’s”) referentes às solicitações de serviços individuais registradas por seus contatos de clientes. A revisão pode consistir em relatórios de status, próximos passos, se houver, e na revisão de suas prioridades da solicitação; 2.4.2.2.4. Gestão, priorização e escalação da SR; 2.4.2.2.5. Informar o status de suas SR’s, conforme solicitado; 2.4.2.2.6. Facilitar a comunicação entre a Oracle e corpo técnico do BNDES; 2.4.2.2.7. Informar, no que se refere aos serviços do suporte técnico, sobre alertas, lançamentos, atualizações de firmware e correções da Oracle relacionados com os produtos da Oracle, incluindo atualizações de correções críticas dentro do portal do fabricante. 2.4.2.3. Resolução de dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades relacionadas a cada software Elaborado por: Revisado por: 25 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
source_page('doc_ocs_278_2023',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 componentes da solução; 2.4.2.4. Resolução de problemas de desempenho do ambiente; e 2.4.2.5. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades dos softwares que compõem a solução. 2.4.3. O serviço de suporte técnico será prestado nas modalidades via Web e telefônica. 2.4.4. O serviço de suporte técnico telefônico será prestado em idioma português do Brasil. 2.4.5. O serviço de suporte técnico deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados), em ambas as modalidades. 2.4.6. O BNDES deverá ser informado pela Contratada sobre a descoberta de erros no Sistema Gerenciador de Banco de Dados Oracle durante toda a vigência do Contrato. A descrição destes erros e seus possíveis impactos devem ser devidamente comunicados ao BNDES. 2.4.7. A Contratada deverá garantir o funcionamento dos softwares componentes da solução e o fornecimento de novas versões pelo prazo de vigência do Contrato. 2.4.8. Durante o prazo de vigência contratual todas as ocorrências verificadas no objeto contratado deverão ser atendidas pela Contratada sem ônus adicional para o BNDES. 2.4.9. A Contratada deverá disponibilizar, através de um sistema de suporte técnico via Internet, as informações sobre patches de correção, com as respectivas plataformas suportadas, para todos os programas da Oracle listados no item 2.1. As correções lançadas (patches) deverão estar disponíveis para download no referido sistema de suporte via Internet. 2.4.10. A Contratada também deverá comunicar e disponibilizar, através do sistema de suporte técnico via Internet mencionado no item anterior, o lançamento de versões de produtos, com as respectivas plataformas suportadas, para todos os programas da Oracle listados no item 2.1. As versões lançadas deverão estar disponíveis para download no referido sistema de suporte via Internet. 2.4.11. O BNDES deverá ter como opção executar ou não as atualizações de softwares disponibilizadas. Elaborado por: Revisado por: 26 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
source_page('doc_ocs_278_2023',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 2.4.12. Ao final do prazo de vigência contratual, o BNDES terá as licenças de uso dos softwares componentes da solução por tempo indeterminado, na última versão disponível quando do término do Contrato. 2.4.13. A Contratada deverá disponibilizar ao BNDES estrutura de pesquisa em base de conhecimento de solução de problemas e documentos técnicos. 2.4.14. O BNDES poderá efetuar um número ilimitado de chamados de suporte técnico durante a vigência do contrato para suprir suas necessidades de utilização do Sistema Gerenciador do Banco de Dados. 2.4.15. A Contratada deverá fornecer ao BNDES um número de telefone que possibilite ligações gratuitas para sua central de suporte técnico (tipo 0800), para fins de abertura e acompanhamento de chamados. 2.4.16. A Contratada deverá fornecer um conjunto mínimo de 12 identificadores e respectivas senhas de acesso para pessoas autorizadas a abrir e acompanhar os chamados de suporte. 2.4.17. Ao final da abertura de cada atendimento, a Contratada deverá emitir um registro do chamado técnico contendo no mínimo: 2.4.17.1. Número do chamado; 2.4.17.2. Data e hora do chamado; 2.4.17.3. Severidade do erro. 2.4.18. Ao abrir um chamado, o BNDES poderá classificá-lo em 4 (quatro) níveis de severidade: 2.4.18.1. Severidade 1 – Interrupção Crítica - O uso em produção do SGBD é paralisado ou está severamente impactado de tal forma que é impossível continuar trabalhando de forma razoável. A operação passa a ser crítica para o negócio e a situação constitui uma emergência. Um problema com severidade 1 pode possuir uma ou mais das seguintes características: informação corrompida; uma função crítica documentada não está disponível; o SGBD se desliga, causando demoras inaceitáveis ou indefinidas para recursos ou respostas; o SGBD falha repetidamente, após tentativas de reinicialização. 2.4.18.2. Severidade 2 – Redução Significativa - O problema causa uma grave perda de funcionalidade. Não está disponível nenhuma alternativa ou workaround (solução de contorno), no entanto, a operação pode continuar de modo restrito. 2.4.18.3. Severidade 3 – Problema Técnico - O problema causa uma Elaborado por: Revisado por: 27 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
source_page('doc_ocs_278_2023',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 pequena perda do serviço. O impacto é uma inconveniência, a qual pode exigir uma alternativa ou um workaround para restaurar as funcionalidades. 2.4.18.4. Severidade 4 – Orientação Geral - O problema não causa nenhuma perda de funcionalidade, nem impede a operação dos sistemas. Os chamados podem tratar de requisição de informações, melhorias ou esclarecimentos relativos à documentação sem impacto na operação do SGBD. 2.4.19. O direito de atualização de versão de software consiste em fornecer: a) Atualizações de programas, correções, alertas de segurança e atualizações críticas de patches; b) Atualizações fiscais, legais e reguladoras; c) Scripts de atualização; e d) Versões principais de produtos e tecnologias, o que inclui: versões de manutenção geral, versões de funcionalidade escolhidas e atualizações de documentação. 3. GARANTIA DO SERVIÇO 3.1. A Contratada dará garantia de 90 (noventa) dias, nos termos do contrato e seus anexos. 4. NÍVEIS DE SERVIÇO 4.1. A Contratada deverá respeitar os seguintes níveis mínimos de serviço para o suporte técnico (item 1.1): Elaborado por: Revisado por: 28 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
source_page('doc_ocs_278_2023',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Severidade Nível de Serviço 1 90% das solicitações de serviços deverão ser respondidas dentro de 1 hora, com disponibilidade 24x7. 2 90% das solicitações de serviços deverão ser respondidas dentro de 2 horas e 30 minutos. 3 90% das solicitações de serviços deverão ser respondidas até no próximo dia útil. 4 90% das solicitações de serviços deverão ser respondidas até no próximo dia útil. 5. AJUSTES DE PAGAMENTO 5.1. O Contratado deverá garantir os Níveis Mínimos de Serviço definidos, providenciando a apuração mensal desses níveis e sua apresentação detalhada, em um relatório, apresentado até o 10º (décimo) dia útil do mês seguinte para análise e validação do BNDES durante a prestação do serviço, definidos no item 4. 5.2. Na hipótese de a Contratada deixar de garantir os níveis de serviço previstos no item acima, por problemas alheios ao BNDES, ficará sujeita à aplicação de ajuste na fatura mensal, calculado sobre o valor da mesma. 5.3. Tal ajuste será calculado através da aplicação de desconto de 0,25% (vinte e cinco décimos por cento) sobre a fatura mensal para cada meia hora de atraso. 5.4. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. 5.5. Os descontos serão efetuados na fatura mensal correspondente à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço. 5.6. Os descontos mensais serão limitados a 10% (dez por cento) do valor da fatura mensal. Na hipótese em que a soma dos ajustes de pagamento exceda esse limite no período de um mês, além da aplicação do ajuste nesse percentual, a Contratada estará sujeita à aplicação das penalidades previstas no item 10. Elaborado por: Revisado por: 29 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
source_page('doc_ocs_278_2023',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 6. GARANTIA CONTRATUAL 6.1. A Contratada deverá prestar garantia contratual no montante de 5% (cinco por cento) do valor global do Contrato, na modalidade que vier a escolher, dentre as previstas no art. 70, § 1º da Lei nº 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da assinatura do Contrato, prorrogável a critério do BNDES, sob pena de aplicação de multa nos termos do Contrato. 7. VIGÊNCIA CONTRATUAL 7.1. O Contrato terá vigência de 24 (vinte e quatro) meses contados da data de assinatura do Contrato ou da data de término da vigência do Contrato OCS nº 423/2018 (26/10/2023), o que ocorrer por último, para o serviço de suporte técnico com direito de atualização, podendo ser prorrogado até o limite legal de 60 (sessenta) meses. 8. OBRIGAÇÕES DA CONTRATADA 8.1. Não efetuar a contratação nem a alocação, na execução dos serviços, de familiares de dirigente, empregado do sistema BNDES ou autoridade do ente público a que o sistema BNDES estiver subordinado, nos termos do art. 38, parágrafo único, inciso II, da Lei nº 13.303/2016 e do Decreto nº 7.203/2010. 8.2. Observar, na execução do objeto do Contrato, todas as condições estabelecidas na sua proposta e nestas Especificações Técnicas. 8.3. Conhecer as Diretrizes de Política de Segurança estabelecidas pelo BNDES, necessárias para assegurar a integridade e o sigilo das informações, observando a CONTRATADA as suas próprias políticas de segurança de informação. 8.4. Notificar ao BNDES, por escrito, quaisquer fatos que possam por em risco a execução do presente objeto. 8.5. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato. 8.6. Notificar ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso. 8.7. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Elaborado por: Revisado por: 30 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
source_page('doc_ocs_278_2023',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 8.8. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato. 8.9. Exigir que seus empregados utilizem as informações decorrentes do Contrato como informações classificadas como confidenciais. 8.10. Entregar, impreterivelmente, ao término do Contrato - ou a qualquer tempo, a pedido do BNDES - todas as documentações que o BNDES tenha lhe fornecido. 8.11. Observar as demais normas relativas ao sigilo e à confidencialidade de informações e dados disponibilizados, conforme determinado no Termo de Confidencialidade a ser assinado pelo representante legal da Contratada. 8.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no item 8.11. 8.13. Observar as normas de segurança no acesso às dependências do BNDES. 8.14. Observar, durante a execução dos serviços contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a única responsável pelas infrações que venham a ser cometidas. 8.15. Substituir, sem ônus adicional para o BNDES, a mídia que porventura for danificada acidentalmente mediante comprovação de técnico da Contratada. 8.16. Ser responsável por quaisquer encargos, de natureza civil, fiscal, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES tão somente o pagamento do preço na forma ajustada. 8.17. Ser responsável pela reparação de danos diretos causados ao BNDES ou a terceiros por culpa ou dolo de seus representantes legais, prepostos ou empregados, em decorrência da relação contratual, não excluindo ou reduzindo essa responsabilidade a fiscalização ou o acompanhamento da execução das atividades previstas pelo BNDES. 8.18. Aceitar, em todos os aspectos, a fiscalização, por parte do BNDES, nos serviços executados. 8.19. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES. 8.20. Informar o nome do Responsável pelos serviços contratados, bem como telefone, e-mail e fax para contato a fim de atender as solicitações do BNDES. 8.21. Manter, durante o período de vigência do Contrato, compatibilidade com as obrigações assumidas, bem como todas as condições de habilitação e qualificação exigidas na contratação. Elaborado por: Revisado por: 31 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
source_page('doc_ocs_278_2023',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 8.22. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados sob este contrato, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. 9. CONDIÇÕES DE PAGAMENTO 9.1. O valor correspondente ao serviço de suporte técnico considerando os possíveis descontos previstos no item 5.3, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço. 9.2. A data base para o pagamento das faturas será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço. 10. PENALIDADES 10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades: 10.1.1. Advertência; 10.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, caso a soma dos ajustes de pagamento exceda o limite estabelecido no item 5.6 no período de um mês; 10.1.3. Multa de até 0,003%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão do descumprimento do item 2.4.2.2.2; 10.1.4. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão de qualquer descumprimento de obrigações contratuais; e 10.1.5. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo legalmente previsto, apurado em razão da natureza e gravidade da infração cometida. 10.2. O valor da multa poderá ser descontado da Nota Fiscal ou de crédito existente em favor do BNDES em relação à Contratada decorrente da presente relação contratual. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. Elaborado por: Revisado por: 32 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
source_page('doc_ocs_278_2023',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 10.3. Em qualquer hipótese de aplicação de sanções serão assegurados à Contratada o contraditório e a ampla defesa. 10.4. A penalidade de multa poderá ser aplicada juntamente com as previstas nos subitens 10.1.1 e 10.1.5. 10.5. O somatório de todas as penalidades aplicadas sob o contrato estará limitado a 20% (vinte por cento) do valor global do Contrato. 11. EXTINÇÃO DO CONTRATO 11.1. O contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução: 11.1.1. Em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; 11.1.2. Na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; 11.1.3. Quando for decretada a falência da contratada; 11.1.4. Na hipótese de descumprimento do previsto na cláusula de cessão de créditos, sucessão contratual e subcontratação; 11.1.5. Caso a contratada seja declarada inidônea pela união, por estado ou pelo distrito federal; 11.1.6. Em função da suspensão do direito de a contratada licitar ou contratar com o BNDES; 11.1.7. Na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei N.º 12.846/2013, cometido pela Contratada no processo de contratação ou por ocasião da execução contratual; 11.1.8. Em razão da dissolução da contratada; 11.1.9. Quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do contrato; 11.1.10. Em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do contrato, que caracterize a impossibilidade de sua conclusão no prazo pactuado; 11.1.11. Caracteriza inadimplemento das obrigações de pagamento pecuniário do contrato a mora superior a 90 (noventa) dias; Elaborado por: Revisado por: 33 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
source_page('doc_ocs_278_2023',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 11.1.12. Os casos de extinção contratual convencionadas no subitem 11.1 acima deverão ser precedidos de notificação escrita à outra parte do contrato e oportunidade de defesa, dispensada a necessidade de interpelação judicial; 11.1.13. O contrato será extinto antes do término de sua vigência caso a Contratada deixe de comercializar, em condições de exclusividade, os serviços que compõem seu objeto; e 11.1.14. O pagamento será devido de forma proporcional, até a data do efetivo encerramento do contrato, obrigando-se a contratada a realizar as atividades demandadas pelo banco até o respectivo termo final. 12. REAJUSTE 12.1. O Contrato poderá ser reajustado, anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior. 12.2. O reajuste do preço decorrerá da aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato. 12.3. A disciplina do reajuste observará o disposto nos instrumentos contratuais padrão do BNDES. Elaborado por: Revisado por: 34 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
source_page('doc_ocs_278_2023',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II – PROPOSTA 35').
source_page('doc_ocs_278_2023',36,'11-Mai-23 Prezado(a) Terreo Protocolo Geral do BNDES, Uma renovação de serviço de suporte expirou ou está prestes a expirar. Os serviços de suporte técnico sob o número de serviço de suporte 4562704 vencerão, ou venceram, em 26-Out-23. É fácil renovar esses serviços. Basta clicar no botão Quick checkout abaixo e concluir sua renovação online. Quando sua renovação for concluída, o novo Período de Suporte desses serviços começará na data de início determinada para esta renovação na sua conta da My Support Renewals e será prestado até a data de término, conforme mostrado para esta renovação na sua conta da My Support Renewals. Um pedido de renovação contendo todas as informações sobre sua renovação também está anexado para referência. Para que não ocorra interrupção dos serviços, conclua sua renovação antes ou até 27-Set-22. Você pode ver e gerenciar todas as suas renovações dos serviços de suporte a qualquer momento na My Support Renewals, clicando no botão Gerenciar suas renovações abaixo. Quick Checkout Gerenciar suas renovações Para acessar My Support Renewals, Você precisará do seu nome de usuário e senha: Seu nome de usuário da Oracle.com é: Novo cliente? Esqueceu sua senha? Redefinição. Se Você não puder concluir sua renovação na My Support Renewals, poderá fazê-lo seguindo as instruções no pedido de renovação em anexo. Para que não ocorra interrupção dos serviços, conclua sua renovação antes ou até 27-Set-22. Se aplicável, o pedido de renovação anexo poderá incluir serviços adicionais, solicitados e somados aos serviços de suporte técnico renovados. Tem dúvidas sobre sua renovação? Ligue para ou envie um email para a Oracle em @oracle.com. Página 1 de 8 Número de Serviço de Suporte: 4562704 RL_Global_v061621 ORACLE 41-Mai-23 Prezado(a) Terreo Protocolo Geral do BNDES, Uma renovagao de servigo de suporte expirou ou esta prestes a expirar. Os servigos de suporte técnico sob o nlimero de servigo de suporte 4562704 vencerdo, ou venceram, em 26-Out-23. E facil renovar esses servicos. Basta clicar no bot&o Quick checkout abaixo e concluir sua renovagao online. Quando sua renovacao for concluida, 0 novo Periodo de Suporte desses servigos comegara na data de inicio determinada para esta renovacao na sua conta da My Support Renewals e sera prestado até a data de término, conforme mostrado para esta renovacao na sua conta da My Support Renewals. Um pedido de renovacao contendo todas as informacées sobre sua renovacdo também esta anexado para referéncia. Para que nao ocorra interrupgao dos servigos, conclua sua renovacdo antes ou até 27-Set-22. Vocé pode ver e gerenciar todas as suas renovagées dos servigos de suporte a qualquer momento na My Support Renewals, clicando no botéo Gerenciar suas renovagdes abaixo. Quick Check Gerenciar suas renovacdes Para acessar My Support Renewals, Vocé precisard do seu nome de usuario e senha: Seu nome de usuario da Oracle.com é: Novo cliente? Esqueceu sua senha? Redefinicao. Se Vocé nao puder concluir sua renovagéo na My Support Renewals, poderd fazé-lo seguindo as instrugdes no pedido de renovacao em anexo. Para que nao ocorra interrupcdo dos servicos, conclua sua renovagao antes ou até 27-Set-22. Se aplicavel, 0 pedido de renovagao anexo podera incluir servicos adicionais, solicitados e somados aos servigos de suporte técnico renovados. Tem duvidas sobre sua renovacéo? Ligue para ou envie um email para a Oracle em Pagina 1 de 8 Numero de Servigo de Suporte: 4562704 RL_Global_v061621').
source_page('doc_ocs_278_2023',37,'ORACL&= PEDIDO DE RENOVACAO DOS SERVICOS DE SUPORTE TECNICO INFORMACOES GERAIS Vencimento da Oferta: 26-Out-23 VALIDADE DA OFERTA ‘ORACLE: Oracle do Brasil Sistemas Lida. Numero do Servigo informagdes de contato da Oracle: de Suporte: 4562704 Guilherme Araujo Telefone: E-mail: MEE @012c1c com CLIENTE: Banco Nacional De Desenvolvimento Economico E Social CLIENTE A ORCAR . Terreo Protocolo Geral Contato: do BNDES Banco Nacional De Nome do Cliente: Desenvolvimento Economico E Social Av Republica do Chile 100 CRB-NC 33657248000189 Rio De Janeiro RJ 20031-917 Brasil 21217 Enderego: Telefone: degesp-gecon@bndes.go E-mail: vibr ‘CLIENTE AFATURAR . Terreo Protocolo Geral do Contato: BNDES Banco Nacional De Desenvolvimento Economico E Social Av Republica do Chile 100 CRB-NC 33657248000189 Rio De Janeiro RJ 20031-917, Brasil 212172 Nome do Cliente: Endereco: Telefone: E-mail: degesp-gcon@bndes.gov.br "Vocé" e "Seu", conforme usado neste pedido de renovacao, referem-se ao Cliente listado acima. Tome um momento para garantir que as informagdes de email inseridas acima est&o corretas. Seu enderego de email é especialmente importante porque a Oracle pode enviar determinadas notificagdes por email sobre os servigos de suporte técnico. Se Vocé precisar fazer alteragées as informacées do Cliente acima, podera fazer login na sua conta da My Support Renewals e selecionar “Atualizar informagdes de contato" para editar suas informagées de "Contato"; Vocé podera editar suas informagées de "Cobranca” ao finalizar a compra. Como alternativa, estas informagées podem ser atualizadas, fornecendo Suas informagées atuais com o seu nimero de servico de suporte 4562704 a Oracle de acordo com a secdo de Informagées Gerais acima. Pagina 2 de 8 RL_Global_vo61621 Numero de Servico de Suporte: 4562704').
source_page('doc_ocs_278_2023',38,'DETALHES DO SERVICO Servicgos de Suporte Técnico de Software Nivel de Software Updates Servigo: Descri¢ao do Produto Num.csi Oracle Database Enterprise 17634956 Edition - Processor Perpetual Oracle Diagnostics Pack - 17634956 Processor Perpetual Oracle Partitioning - Processor 17634956 Perpetual Oracle Real Application Clusters 17634956 - Processor Perpetual Oracle Tuning Pack - Processor 17634956 Perpetual Qtd. 516 516 516 328 516 Licenga Tipo! Nivel de Licenga FULL USE FULL USE FULL USE FULL USE FULL USE 27-Out-23 27-Out-23 27-Out-23 27-Out-23 Subtotal: R$ Prego 3.990.265,20 386.812,00 1966.058,52 4.129.986,22 257.759,02 6,730,881.86 ‘Servigos de Suporte Técnico de Software Nivel de Product Support Servico: Descrigéo do Produto Nam.csi Oracle Database Enterprise 17634956 Edition - Processor Perpetual Oracle Diagnostics Pack - 17634956 Processor Perpetual Oracle Partitioning - Processor 17634956 Perpetual Oracle Real Application Clusters 17634956 ~ Processor Perpetual Oracle Tuning Pack - Processor 17634956 Perpetual Pagina 3 de 8 RL_Global_vo61621 Qtd. 516 516 516 328 516 Metrica Licenca Tipo! Nivel de Licenca FULL USE. FULL USE FULL USE FULL USE FULL USE Data de Inicio 27-Out-23 21-Out-23 27-Out-23 27-Out-23 27-Out-23 ‘Subtotal: Data de Termino 26-Out-25 26-Out-25 26-Out-25 26-Out-25 26-Out-25 RS Prego 1.762.659,36 170.870,70 426.746,60 113,862.46 R$ 2,973,299.16 Numero de Servico de Suporte: 4562704').
source_page('doc_ocs_278_2023',39,'Servicos de Suporte Técnico de Software Oracle Priority Support Descrigao do Produto Num.cs! td. Métrica Tipo! Datade Datade Prego da Nivel de Inicio Termino Licenga —_Licenca Oracle Database Enterprise 17634956516 FULLUSE 27-Out2326-Out.25 1.101.662,12 Edition - Processor Perpetual Oracle Diagnostics Pack - 17634956 516 FULLUSE 27-Out-23.26-Out.25 106,794.18 Processor Perpetual Oracle Partitioning - Processor 17634956 516 FULLUSE 27-Out-23. 26-Out.25 266,716.64 Perpetual Oracle Real Application Clusters 17634956 328 FULLUSE 27-Out23 26-Out25 311,975.02 - Processor Perpetual Oracle Tuning Pack -Processor 17634956. 516 FULLUSE 27-Out-23.26-Out.25 71,164.04 Perpetual Subtotal: R$ 1,858,312.00 *Prego Total: R$ 11,562,493.02 *Estdo acrescidos aos valores supra citados, as contribuigdes e impostos decorrentes da opera¢do contratada (ISS, PIS e Cofins). ATENGAO: Pagina 4 de 8 Se a Oracle aceitar seu pedido de renovacdo, a data determinada na tabela “Detalhes do Servigo” acima sera a data de inicio dos servigos de suporte técnico, e os servigos de suporte técnico solicitados neste pedido de renovagao serao realizados até a data de término especificada na tabela para softwares e/ou hardwares aplicaveis ("Periodo de Suporte"). Se algum dos campos listados na tabela de Detalhes do Servico acima estiver em branco, significa que eles ndo so aplicaveis a Sua renovacdo. Se durante 0 prazo de vigéncia do Contrato ocorrer a cria¢do de novos tributos, a alteracao de aliquotas e/ou alteragdo de base de calculo, ou ainda, a extingdo de tributos existentes, que, de forma direta, venham a majorar ou reduzir, comprovadamente, o énus da CONTRATADA, o prego sera revisto proporcionalmente a majoracdo ou redugdo ocorrida, compensando-se, na primeira oportunidade, a diferenga decorrente das respectivas alteragdes. Numero de Servico de Suporte: 4562704 RL_Global_vo61621').
source_page('doc_ocs_278_2023',40,'TERMOS DOS SERVIÇO DE SUPORTE TÉCNICO Se o Cliente e o nome do Contato do Cliente identificados na tabela Informações Gerais acima não forem iguais, Banco Nacional De Desenvolvimento Economico E Social declara que o Cliente autorizou a Banco Nacional De Desenvolvimento Economico E Social a executar esse pedido de renovação em nome do Cliente e a vincular o Cliente aos termos descritos neste pedido de renovação. Os serviços de Banco Nacional De Desenvolvimento Economico E Social solicitados destinam-se ao uso exclusivo do Cliente e apenas serão utilizados pelo Cliente. Banco Nacional De Desenvolvimento Economico E Social concorda em notificar o Cliente sobre os termos deste pedido de renovação, além de qualquer comunicação recebida da Oracle relacionada aos serviços. Se o nome do "Cliente" e "Cliente a Faturar" identificados na tabela Informações Gerais acima não forem os mesmos, o Cliente concorda que: a) o Cliente será o responsável final pelos pagamentos deste pedido de renovação; e b) a falha de Banco Nacional De Desenvolvimento Economico E Social em fazer pontualmente os pagamentos, de acordo com os termos deste pedido de renovação, será considerado uma violação do Cliente e, além de outros recursos disponíveis à Oracle, a Oracle poderá rescindir o serviço de suporte técnico do Cliente sob este pedido de renovação. O suporte técnico é prestado de acordo com as Políticas de Suporte Técnico da Oracle vigentes no momento da prestação dos serviços. As Políticas de Suporte Técnico estão sujeitas à alteração a critério da Oracle; no entanto, a Oracle não reduzirá substancialmente o nível dos serviços prestados para os softwares e/ou hardwares suportados durante o período pelo qual as remunerações de suporte técnico foram pagas. Você deve rever as políticas de suporte técnico antes de preencher este pedido de renovação. A versão atual das Políticas de Suporte Técnico podem ser acessadas em https://www.oracle.com/support/policies.html. Os serviços de suporte técnico adquiridos neste pedido de renovação seguem os termos e condições do acordo aplicável identificado abaixo ("acordo"): • O acordo relativo a serviços de suporte técnico para programas e/ou hardware listados na seção de Detalhes do Serviço acima é celebrado com a Oracle ou um fornecedor adquirido pela Oracle. Qualquer utilização dos programas e/ou hardware, que inclui atualizações e outros materiais fornecidos ou disponibilizados pela Oracle como parte dos serviços de suporte técnico, está sujeita aos direitos concedidos para os programas e/ou hardware indicados no pedido em que os programas e/ou hardware foram adquiridos; ou • Caso não possua um acordo com a Oracle para serviços de suporte técnico, concorda que os termos do Contrato Online Transactional Oracle Master, disponível em https://www.oracle.com/corporate/contracts/contract-documents/master-agreement.html e em vigor no momento em que você aceita o pedido de renovação, regem a prestação de serviços de suporte técnico encomendados ao abrigo deste pedido de renovação, bem como seus direitos de utilização de atualizações e outros materiais fornecidos ou disponibilizados pela Oracle em serviços de suporte técnico. Caso se aplique, deverá rever o Contrato Online Transactional Oracle Master antes de enviar este pedido de renovação. Este pedido de renovação incorpora o contrato para referência. Em caso de inconsistências entre os termos contidos neste pedido de renovação e no contrato, este pedido de renovação deve prevalecer. Página 5 de 8 Número de Serviço de Suporte: 4562704 RL_Global_v061621 TERMOS DOS SERVICO DE SUPORTE TECNICO Se 0 Cliente e o nome do Contato do Cliente identificados na tabela Informagdes Gerais acima nao forem iguais, Banco Nacional De Desenvolvimento Economico E Social declara que o Cliente autorizou a Banco Nacional De Desenvolvimento Economico E Social a executar esse pedido de renovagéo em nome do Cliente e a vincular o Cliente aos termos descritos neste pedido de renovagao. Os servigos de Banco Nacional De Desenvolvimento Economico E Social solicitados destinam-se ao uso exclusivo do Cliente e apenas sero utilizados pelo Cliente. Banco Nacional De Desenvolvimento Economico E Social concorda em notificar o Cliente sobre os termos deste pedido de renovacdo, além de qualquer comunicagao recebida da Oracle relacionada aos servicos. Se 0 nome do "Cliente" e "Cliente a Faturar" identificados na tabela Informagées Gerais acima nao forem 0s mesmos, 0 Cliente concorda que: a) 0 Cliente ser o responsdvel final pelos pagamentos deste pedido de renovagao; e b) a falha de Banco Nacional De Desenvolvimento Economico E Social em fazer pontualmente os pagamentos, de acordo com os termos deste pedido de renovacao, sera considerado uma violacdo do Cliente e, além de outros recursos disponiveis A Oracle, a Oracle poder rescindir 0 servico de suporte técnico do Cliente sob este pedido de renovacao. © suporte técnico é prestado de acordo com as Politicas de Suporte Técnico da Oracle vigentes no momento da prestacao dos servigos. As Politicas de Suporte Técnico esto sujeitas a alteragdo a critério da Oracle; no entanto, a Oracle nao reduzird substancialmente 0 nivel dos servigos prestados para os softwares e/ou hardwares suportados durante o periodo pelo qual as remuneragdes de suporte técnico foram pagas. Vocé deve rever as politicas de suporte técnico antes de preencher este pedido de renovacao. A versao atual das Politicas de Suporte Técnico podem ser acessadas em https://www.oracle.com/support/policies. html. Os servigos de suporte técnico adquiridos neste pedido de renovagao seguem os termos e condigdes do acordo aplicavel identificado abaixo ("acordo"): * Oacordo relativo a servicos de suporte técnico para programas e/ou hardware listados na segao de Detalhes do Servic acima é celebrado com a Oracle ou um fornecedor adquirido pela Oracle. Qualquer utilizagao dos programas e/ou hardware, que inclui atualizagdes e outros materiais fornecidos ou disponibilizados pela Oracle como parte dos servicos de suporte técnico, esta sujeita aos direitos concedidos para os programas e/ou hardware indicados no pedido em que os programas e/ou hardware foram adquiridos; ou * Caso nao possua um acordo com a Oracle para servigos de suporte técnico, concorda que os termos do Contrato. += Online_-~— Transactional. ~=»«Oracle. = Master, —disponivel em https:/www.oracle.com/corporate/contracts/contract-documents/master-agreement.html e em vigor no momento em que vocé aceita o pedido de renovacao, regem a prestacdo de servicos de suporte técnico encomendados ao abrigo deste pedido de renovagao, bem como seus direitos de utilizagéo de atualizagées e outros materiais fornecidos ou disponibilizados pela Oracle em servigos de suporte técnico. Caso se aplique, deverd rever o Contrato Online Transactional Oracle Master antes de enviar este pedido de renovacao. Este pedido de renovagao incorpora 0 contrat para referéncia. Em caso de inconsisténcias entre os termos contidos neste pedido de renovacao e no contrato, este pedido de renovagao deve prevalecer. Pagina 5 de 8 Numero de Servigo de Suporte: 4562704 RL_Global_v061621').
source_page('doc_ocs_278_2023',41,'DETALHES DO PROCESSAMENTO DA RENOVACAO Renove seus servicos de suporte técnico sob este pedido de renovagao na My Support Renewals. ‘Se ndo puder renovar através da My Support Renewals, podera renovar usando as op¢ées abaixo. Este pedido de renovagdo esta sujeito ao aceite da Oracle. Sua renovagao sera considerada completa quando Vocé fornecer a Oracle os detalhes de pagamento da renova¢ao, conforme especificado abaixo ou em um contrato de Financiamento celebrado com a Oracle. Uma vez concluida, Sua renovagao nao podera ser cancelada e Seu pagamento nao sera reembolsavel, exceto conforme especificado no contrato. A Oracle emitira uma fatura mediante o recebimento de um pedido de compra ou um formulario de pagamento aceitavel a Oracle. Por favor, note que se o valor sem impostos deste pedido de compra é de R$ 7.500,00 ou menor, os servicos de suporte técnico deverdio ser pagos através de carto de crédito; ou Vocé devera renovar Seu suporte na My Support Renewals. Os valores referentes aos Servigos de Suporte Técnico sao faturados no seu total e antes da prestacdo dos servigos. Os valores devem ser pagos até BR_30 NET apés a emissdo da fatura. A Oracle emitira uma fatura mediante o recebimento de uma ordem de compra ou uma forma de pagamento aceitavel 4 Oracle. As contribuigdes e impostos decorrentes da operagao contratada serao incluidas no valor final da nota fiscal. DETALHES DE PAGAMENTO Pedido de Compra Se Vocé estiver enviando um pedido de compra para o pagamento da renovagdo dos servigos de suporte técnico sob este pedido de renovagao, a ordem de compra deve ser no formato nao editavel (p.ex., PDF) e deve incluir as seguintes informacées: - Numero do servigo de suporte: 4562704 - Prego Total: * RS 11.562.493,02 “Esto acrescidos aos valores supra citados, as contribuigdes e impostos decorrentes da operac¢ao contratada Ao emitir um pedido de compra, Banco Nacional De Desenvolvimento Economico E Social concorda que os termos deste pedido de renovagdo e o acordo prevalecem sobre os termos no pedido de compra ou outro documento que nao seja da Oracle, e os termos no pedido de compra ou em outro documento que nao seja da Oracle nao se aplicarao aos servigos de suporte técnico renovados neste pedido de renovagao. A assinatura abaixo afirma o compromisso de Banco Nacional De Desenvolvimento Economico E Social de pagar pelos servicos solicitados de acordo com os termos do presente pedido de compra. Oracle do Brasil Sistemas Ltda Banco Nacional De Desenvolvimento Economico E Social Assinatura Assinatura Nome Nome Pagina 6 de 8 Numero de Servico de Suporte: 4562704 RL_Global_vo61621').
source_page('doc_ocs_278_2023',42,'Cargo do Signatário Cargo do Signatário __________________________________ __________________________________ Data Data Entre em contato com a Oracle de acordo com a seção de Informações Gerais acima para emitir seu pedido de compra. Informação do Cartão de Crédito Se Você quiser usar o cartão de crédito para pagar pela renovação dos serviços de suporte técnico sob este pedido de renovação, entre em contato com a Oracle de acordo com a seção de Informações Gerais acima. Observe que a Oracle não é capaz de processar transações de cartão de crédito iguais ou superiores a US$ 100.000 (cem mil dólares norte-americanos, ou transações que não estão em R$ (reais). Confirmação de Pagamento Se Você não puder efetuar o pagamento por qualquer uma das formas de pagamento descritas acima, conclua esta confirmação de pagamento e envie-a para a Oracle. Rubrique a declaração a seguir que melhor se aplica a Você. ____ Banco Nacional De Desenvolvimento Economico E Social não emite pedidos de compra. ____ Banco Nacional De Desenvolvimento Economico E Social não requer um pedido de compra para os serviços encomendados aqui. Banco Nacional De Desenvolvimento Economico E Social certifica que as informações fornecidas acima são precisas e estão em conformidade com as práticas comerciais da Banco Nacional De Desenvolvimento Economico E Social''s ao firmar este pedido de renovação, incluindo a obtenção de todas as aprovações necessárias para liberar os recursos para esta renovação. Ao emitir esta confirmação de pagamento, Banco Nacional De Desenvolvimento Economico E Social concorda que os termos deste pedido de renovação e o contrato se aplicarão aos serviços de suporte técnico solicitados sob este pedido de renovação. Os termos anexados ou enviados com a confirmação de pagamento não serão aplicáveis. A assinatura abaixo ratifica o compromisso de Banco Nacional De Desenvolvimento Economico E Social'' s em pagar pelos serviços solicitados de acordo com os termos deste pedido de renovação. Banco Nacional De Desenvolvimento Economico E Social __________________________________ Assinatura __________________________________ Nome __________________________________ Cargo do Signatário __________________________________ Data Página 7 de 8 Número de Serviço de Suporte: 4562704 RL_Global_v061621 Cargo do Signatario Cargo do Signatario Data Data Entre em contato com a Oracle de acordo com a segdo de Informagées Gerais acima para emitir seu pedido de compra. Informagaio do Cartao de Crédito Se Vocé quiser usar 0 cartao de crédito para pagar pela renovago dos servigos de suporte técnico sob este pedido de renovacdo, entre em contato com a Oracle de acordo com a segdo de Informagées Gerais acima. Observe que a Oracle nao 6 capaz de processar transagées de cartdo de crédito iguais ou superiores a US$ 100.000 (cem mil délares norte-americanos, ou transagdes que no estao em R$ (reais). Confirmagao de Pagamento Se Vocé nao puder efetuar o pagamento por qualquer uma das formas de pagamento descritas acima, conclua esta confirmagao de pagamento e envie-a para a Oracle. Rubrique a declaracdo a seguir que melhor se aplica a Vocé. Banco Nacional De Desenvolvimento Economico E Social nao emite pedidos de compra. Banco Nacional De Desenvolvimento Economico E Social no requer um pedido de compra para 08 servigos encomendados aqui. Banco Nacional De Desenvolvimento Economico E Social certifica que as informagées fornecidas acima s&o precisas e estéo em conformidade com as praticas comerciais da Banco Nacional De Desenvolvimento Economico E Social''s ao firmar este pedido de renovacao, incluindo a obtengao de todas as aprovacées necessdrias para liberar os recursos para esta renovacao. Ao emitir esta confirmagao de pagamento, Banco Nacional De Desenvolvimento Economico E Social concorda que os termos deste pedido de renovagao e o contrato se aplicarao aos servigos de suporte técnico solicitados sob este pedido de renovacao. Os termos anexados ou enviados com a confirmagao de pagamento nao sero aplicaveis. Aassinatura abaixo ratifica 0 compromisso de Banco Nacional De Desenvolvimento Economico E Social’ s em pagar pelos servicos solicitados de acordo com os termos deste pedido de renovagao. Banco Nacional De Desenvolvimento Economico E Social Assinatura Nome Cargo do Signatario Data Pagina 7 de 8 Numero de Servigo de Suporte: 4562704 RL_Global_v061621').
source_page('doc_ocs_278_2023',43,'Destaque em Serviços de Suporte e Ofertas Especiais O Suporte Estendido oferece manutenção e atualizações adicionais para a Oracle Database, Oracle Fusion Middleware e Oracle Applications por uma taxa adicional, o que permite controlar sua Database, Middleware e estratégia de atualização de Aplicativos. Acesse https://www.oracle.com/support/lifetime-support/resources.html ou entre em contato com a Oracle para saber mais sobre o Suporte Estendido. Saiba mais sobre a Suporte Estendido Deseja reduzir seus custos de gerenciamento de aplicativos, melhorando o desempenho e a segurança dos Oracle Applications no local de trabalho? Com o Oracle Managed Applications Unlimited, você pode perceber esses benefícios sem custos iniciais, além de fazer uma transição suave para o Oracle Cloud de todos Oracle Applications importantes para seu trabalho. Saiba mais sobre Oracle Advanced Customer Services Treinamento Gratuito por Tempo Limitado do Oracle University Anunciando o treinamento gratuito do Oracle Cloud Infrastructure (OCI). A Oracle está comprometida em melhorar as qualificações profissionais de funcionários, clientes e comunidades oferecendo treinamentos relevantes e práticos de treinamento de computação em nuvem. Para expandir esse compromisso, agora estamos oferecendo acesso gratuito e ilimitado a todo o nosso catálogo de treinamentos digitais do OCI criados por especialistas. Avance em sua carreira mantendo-se competitivo na mais recente tecnologia em nuvem; melhore a formação profissional da força de trabalho corporativa com habilidades relevantes de computação em nuvem, que ajudam a impulsionar a inovação e o crescimento. Visite https://education.oracle.com/pt_BR/learn/oracle-cloud-infrastructure/pPillar_640 para mais detalhes e para começar hoje sua jornada de treinamentos gratuitos. Saiba mais sobre a Oracle University Página 8 de 8 Número de Serviço de Suporte: 4562704 RL_Global_v061621 ORACL&= Destaque em Servicos de Suporte e Ofertas Especiais © Suporte Estendido oferece manutengao e atualizagées adicionais para a Oracle Database, Oracle Fusion Middleware e Oracle Applications por uma taxa adicional, 0 que permite controlar sua Database, Middleware e estratégia de atualizagao de Aplicativos. Acesse https://www.oracle.com/support/lifetime-support/resources.html ou entre em contato com a Oracle para saber mais sobre 0 Suporte Estendido. Deseja reduzir seus custos de gerenciamento de aplicativos, melhorando 0 desempenho e a seguranga dos Oracle Applications no local de trabalho? Com o Oracle Managed Applications Unlimited, vocé pode perceber esses beneficios sem custos iniciais, além de fazer uma transi¢do suave para o Oracle Cloud de todos Oracle Applications importantes para seu trabalho. Saiba mais sobre Oracle Advanced Customer Services Treinamento Gratuito por Tempo Limitado do Oracle University Anunciando o treinamento gratuito do Oracle Cloud Infrastructure (OCI). A Oracle est4 comprometida em melhorar as qualificagées profissionais de funciondrios, clientes e comunidades oferecendo treinamentos relevantes e praticos de treinamento de computacao em nuvem. Para expandir esse compromisso, agora estamos oferecendo acesso gratuito ¢ ilimitado a todo 0 nosso catalogo de treinamentos digitais do OCI criados por especialistas. Avance em sua carreira mantendo-se competitivo na mais recente tecnologia em nuvem; melhore a formagao profissional da fora de trabalho corporativa com habilidades relevantes de computagao em nuvem, que ajudam a impulsionar a inovagéo e o crescimento. Visite https/education.oracle.com/pt_BR/learn/oracle-cloud-infrastructure/pPillar 640 para mais detalhes e para comegar hoje sua jornada de treinamentos gratuitos. Saiba mais sobre a Oracle University Pagina 8 de 8 Numero de Servigo de Suporte: 4562704 RL_Global_v061621').
source_page('doc_ocs_278_2023',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCO 44').
source_page('doc_ocs_278_2023',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III MATRIZ DE RISCOS Categoria do Risco Descrição Consequência Medidas Alocação Mitigadoras do Risco Atraso na execução Funcionamento Diligência da Contratada do objeto contratual inadequado ou Contratada na por culpa da indisponibilidade execução Contratada do Oracle, contratual podendo impactar o uso correto dos sistemas que dele dependam Atraso na execução Funcionamento Priorização da BNDES do objeto contratual inadequado ou demanda de por culpa do BNDES indisponibilidade contratação do Oracle, podendo impactar o uso correto dos sistemas que dele dependam Fatos retardadores Resolução Planejamento Contratada ou impeditivos da extemporânea empresarial. Risco Atinente Ao execução do dos chamados Tempo da Execução Contrato próprios do de suporte risco ordinário da técnico. atividade empresarial ou da execução. Fatos retardadores Aumento do Revisão de BNDES ou impeditivos da custo do preço. execução do produto e/ou do Contrato que não serviço. estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado. Elaborado por: Revisado por: 45 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
source_page('doc_ocs_278_2023',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Alteração de Aumento ou Planejamento Contratada enquadramento diminuição do tributário tributário, em razão lucro da do resultado ou de Contratada mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária Elevação dos custos Aumento do Cláusula de BNDES operacionais para o custo do reajuste de desenvolvimento da produto e/ou do preços prevista atividade serviço. no Contrato. empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de Risco da Atividade serviço e mão-de- Empresarial obra Elevação dos custos Aumento do Planejamento Contratada operacionais custo do empresarial. definidos na linha produto e/ou do anterior, quando serviço. superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato. Variação da taxa de Aumento ou Instrumentos Contratada câmbio. diminuição do financeiros de custo do proteção cambial produto e/ou (hedge). do serviço. Elaborado por: Revisado por: 46 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
source_page('doc_ocs_278_2023',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Responsabilização Débito ou Ressarcimento, Contratada do BNDES por crédito tributário pela Contratada, recolhimento ou fiscal (não ou retenção de indevido em valor tributário) pagamento e Risco Tributário e menor ou maior que compensação Fiscal (não o necessário, ou com valores a tributário). ainda de ausência esta devidos, da de recolhimento, quantia quando devido, sem despendida pelo que haja culpa do BNDES BNDES Responsabilização Geração de Ressarcimento, Contratada do BNDES por custos pela Contratada, verbas trabalhistas e trabalhistas e/ou ou retenção de previdenciárias dos previdenciários pagamento e Riscos Trabalhista e profissionais da para o BNDES, compensação Previdenciário Contratada alocados além de com valores a na execução do eventuais esta devidos, da objeto contratual. honorários quantia advocatícios, despendida pelo multas e verbas BNDES. sucumbenciais. Elaborado por: Revisado por: 47 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
source_page('doc_ocs_278_2023',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL 48').
source_page('doc_ocs_278_2023',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ORACLE DO BRASIL SISTEMAS LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: Cláusula Primeira O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 278/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente, desde que identificadas como tal no momento de sua divulgação, e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. Cláusula Segunda As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 49').
source_page('doc_ocs_278_2023',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 278/2023. CLáusula Terceira O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 278/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. Cláusula Quarta O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 278/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 278/2023, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 50').
source_page('doc_ocs_278_2023',51,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Cláusula Quinta O RESPONSÁVEL obriga-se a informar em menor prazo possível às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. Cláusula Sexta O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento se fundamentar em uma das situações previstas no art. 7º ou 11 da LGPD, , bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, em prazo não superior a 24 horas, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. Cláusula SéTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. 51').
source_page('doc_ocs_278_2023',52,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Cláusula OITAVA As obrigações a que alude este instrumento perdurarão por um período de até 10 anos entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes De Acordo, RESPONSÁVEL 52').
source_page('doc_ocs_278_2023',53,'Lista de Assinaturas Sistema SMD / Trâmite: 117017').
instance_of('contrato_ocs_278_2023','legal_service_agreement').
instance_of('c278_2023_provider','agent').
instance_of('c278_2023_customer','agent').
contract('contrato_ocs_278_2023').
plays_role('c278_2023_provider','hired_service_provider_role','contrato_ocs_278_2023').
plays_role('c278_2023_customer','service_customer_role','contrato_ocs_278_2023').
contract_metadata('contrato_ocs_278_2023','numero_ocs','278/2023').
contract_metadata_source('contrato_ocs_278_2023','numero_ocs','doc_ocs_278_2023',1).
contract_metadata('contrato_ocs_278_2023','numero_sap','4400005628').
contract_metadata_source('contrato_ocs_278_2023','numero_sap','doc_ocs_278_2023',1).
contract_metadata('contrato_ocs_278_2023','contratado','ORACLE DO BRASIL SISTEMAS LTDA.').
contract_metadata_source('contrato_ocs_278_2023','contratado','doc_ocs_278_2023',1).
contract_metadata('contrato_ocs_278_2023','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_278_2023','contratante','doc_ocs_278_2023',1).
et_document('et_ocs_278_2023','Contrato_OCS_278_2023.pdf','4f18143daa85706037aa622bbfd9e00801a2d76747a85ec3b86e27439087a52f').
et_document_for_contract('et_ocs_278_2023','contrato_ocs_278_2023').
et_document_pdf_pages('et_ocs_278_2023',[23,24,25,26,27,28,29,30,31,32,33,34]).
contract_source_unit('doc_ocs_278_2023',1,'preamble','CONTRATO OCS Nº 278/2023 CONTRATO SAP Nº 4400005628').
contract_source_location('doc_ocs_278_2023',1,[1]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0001','preamble','CONTRATO OCS Nº 278/2023 CONTRATO SAP Nº 4400005628').
clause_of('c278_2023_main_0001','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0001','doc_ocs_278_2023',paragraphs([1])).
contract_provenance_page('c278_2023_main_0001','doc_ocs_278_2023',pages([1])).
contract_source_unit('doc_ocs_278_2023',2,'preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ORACLE DO BRASIL SISTEMAS LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_278_2023',2,[1]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0002','preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ORACLE DO BRASIL SISTEMAS LTDA, NA FORMA ABAIXO:').
clause_of('c278_2023_main_0002','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0002','doc_ocs_278_2023',paragraphs([2])).
contract_provenance_page('c278_2023_main_0002','doc_ocs_278_2023',pages([1])).
contract_source_unit('doc_ocs_278_2023',3,'preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ORACLE DO BRASIL SISTEMAS LTDA, com sede em São Paulo – SP, na Rua Doutor José Áureo Bustamante, nº 455, CEP 04710-090, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 59.456.277/0001-76 e filial na Rua Hélios Seelinger, nº 155, salas 03- 131, Barra da Tijuca, Rio de Janeiro-RJ, CEP 22640-040, inscrita no CNPJ sob nº 59.456.277/0002-57, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento de inexigibilidade de licitação, autorizado em 23/10/2023, por intermédio da IP ATI/DEGAT nº 11/2023, de 11/10/2023, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN000040000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_278_2023',3,[1]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0003','preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ORACLE DO BRASIL SISTEMAS LTDA, com sede em São Paulo – SP, na Rua Doutor José Áureo Bustamante, nº 455, CEP 04710-090, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 59.456.277/0001-76 e filial na Rua Hélios Seelinger, nº 155, salas 03- 131, Barra da Tijuca, Rio de Janeiro-RJ, CEP 22640-040, inscrita no CNPJ sob nº 59.456.277/0002-57, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento de inexigibilidade de licitação, autorizado em 23/10/2023, por intermédio da IP ATI/DEGAT nº 11/2023, de 11/10/2023, conforme previsão orçamentária sob rubrica n° 3101700021, centro de custo nº BN000040000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c278_2023_main_0003','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0003','doc_ocs_278_2023',paragraphs([3])).
contract_provenance_page('c278_2023_main_0003','doc_ocs_278_2023',pages([1])).
contract_source_unit('doc_ocs_278_2023',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de suporte técnico com direito de atualização de versão de software para o Sistema Gerenciador de Banco de Dados (SGBD) composto pelos programas Oracle Database Enterprise Edition, Oracle Diagnostics Pack, Oracle Partitioning, Oracle Real Application Cluster e Oracle Tuning Pack na modalidade Premier Support, incluindo os serviços do Oracle Priority Support, conforme especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_278_2023',4,[1]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de suporte técnico com direito de atualização de versão de software para o Sistema Gerenciador de Banco de Dados (SGBD) composto pelos programas Oracle Database Enterprise Edition, Oracle Diagnostics Pack, Oracle Partitioning, Oracle Real Application Cluster e Oracle Tuning Pack na modalidade Premier Support, incluindo os serviços do Oracle Priority Support, conforme especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c278_2023_main_0004','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0004','doc_ocs_278_2023',paragraphs([4])).
contract_provenance_page('c278_2023_main_0004','doc_ocs_278_2023',pages([1])).
contract_source_unit('doc_ocs_278_2023',5,'CLÁUSULA PRIMEIRA – OBJETO / Parágrafo Primeiro','Em caso de divergência entre os termos deste Contrato e do Termo de Referência, as disposições do Contrato prevalecerão sobre as disposições do Termo de Referência.').
contract_source_location('doc_ocs_278_2023',5,[1]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0005','CLÁUSULA PRIMEIRA – OBJETO / Parágrafo Primeiro','Em caso de divergência entre os termos deste Contrato e do Termo de Referência, as disposições do Contrato prevalecerão sobre as disposições do Termo de Referência.').
clause_of('c278_2023_main_0005','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0005','doc_ocs_278_2023',paragraphs([5])).
contract_provenance_page('c278_2023_main_0005','doc_ocs_278_2023',pages([1])).
contract_source_unit('doc_ocs_278_2023',6,'CLÁUSULA PRIMEIRA – OBJETO / Parágrafo Primeiro','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',6,[1]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0006','CLÁUSULA PRIMEIRA – OBJETO / Parágrafo Primeiro','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0006','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0006','doc_ocs_278_2023',paragraphs([6])).
contract_provenance_page('c278_2023_main_0006','doc_ocs_278_2023',pages([1])).
contract_source_unit('doc_ocs_278_2023',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura ou de 26/10/2023, o que ocorrer por último, podendo ser prorrogado, mediante aditivo até o limite total de 60 (sessenta) meses.').
contract_source_location('doc_ocs_278_2023',7,[2]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0007','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura ou de 26/10/2023, o que ocorrer por último, podendo ser prorrogado, mediante aditivo até o limite total de 60 (sessenta) meses.').
clause_of('c278_2023_main_0007','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0007','doc_ocs_278_2023',paragraphs([7])).
contract_provenance_page('c278_2023_main_0007','doc_ocs_278_2023',pages([2])).
contract_source_unit('doc_ocs_278_2023',8,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Primeiro','O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_278_2023',8,[2]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0008','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Primeiro','O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c278_2023_main_0008','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0008','doc_ocs_278_2023',paragraphs([8])).
contract_provenance_page('c278_2023_main_0008','doc_ocs_278_2023',pages([2])).
contract_source_unit('doc_ocs_278_2023',9,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Segundo','Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_278_2023',9,[2]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0009','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Segundo','Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c278_2023_main_0009','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0009','doc_ocs_278_2023',paragraphs([9])).
contract_provenance_page('c278_2023_main_0009','doc_ocs_278_2023',pages([2])).
contract_source_unit('doc_ocs_278_2023',10,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Terceiro','A formalização da prorrogação será efetuada por meio de aditivo epistolar.').
contract_source_location('doc_ocs_278_2023',10,[2]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0010','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Terceiro','A formalização da prorrogação será efetuada por meio de aditivo epistolar.').
clause_of('c278_2023_main_0010','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0010','doc_ocs_278_2023',paragraphs([10])).
contract_provenance_page('c278_2023_main_0010','doc_ocs_278_2023',pages([2])).
contract_source_unit('doc_ocs_278_2023',11,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Quarto','Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_278_2023',11,[2]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0011','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Quarto','Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c278_2023_main_0011','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0011','doc_ocs_278_2023',paragraphs([11])).
contract_provenance_page('c278_2023_main_0011','doc_ocs_278_2023',pages([2])).
contract_source_unit('doc_ocs_278_2023',12,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_278_2023',12,[2]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0012','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c278_2023_main_0012','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0012','doc_ocs_278_2023',paragraphs([12])).
contract_provenance_page('c278_2023_main_0012','doc_ocs_278_2023',pages([2])).
contract_source_unit('doc_ocs_278_2023',13,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com a Política de Suporte do CONTRATADO e com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_278_2023',13,[2]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0013','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com a Política de Suporte do CONTRATADO e com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c278_2023_main_0013','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0013','doc_ocs_278_2023',paragraphs([13])).
contract_provenance_page('c278_2023_main_0013','doc_ocs_278_2023',pages([2])).
contract_source_unit('doc_ocs_278_2023',14,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará na aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_278_2023',14,[2]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0014','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará na aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c278_2023_main_0014','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0014','doc_ocs_278_2023',paragraphs([14])).
contract_provenance_page('c278_2023_main_0014','doc_ocs_278_2023',pages([2])).
contract_source_unit('doc_ocs_278_2023',15,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',15,[2]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0015','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0015','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0015','doc_ocs_278_2023',paragraphs([15])).
contract_provenance_page('c278_2023_main_0015','doc_ocs_278_2023',pages([2])).
contract_source_unit('doc_ocs_278_2023',16,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 11.562.493,02 (onze milhões, quinhentos e sessenta e dois mil, quatrocentos e noventa e três reais e dois centavos, conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_278_2023',16,[3]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0016','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 11.562.493,02 (onze milhões, quinhentos e sessenta e dois mil, quatrocentos e noventa e três reais e dois centavos, conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c278_2023_main_0016','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0016','doc_ocs_278_2023',paragraphs([16])).
contract_provenance_page('c278_2023_main_0016','doc_ocs_278_2023',pages([3])).
contract_source_unit('doc_ocs_278_2023',17,'CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_278_2023',17,[3]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0017','CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c278_2023_main_0017','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0017','doc_ocs_278_2023',paragraphs([17])).
contract_provenance_page('c278_2023_main_0017','doc_ocs_278_2023',pages([3])).
contract_source_unit('doc_ocs_278_2023',18,'CLÁUSULA SEXTA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_278_2023',18,[3]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0018','CLÁUSULA SEXTA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c278_2023_main_0018','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0018','doc_ocs_278_2023',paragraphs([18])).
contract_provenance_page('c278_2023_main_0018','doc_ocs_278_2023',pages([3])).
contract_source_unit('doc_ocs_278_2023',19,'CLÁUSULA SEXTA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_278_2023',19,[3]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0019','CLÁUSULA SEXTA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c278_2023_main_0019','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0019','doc_ocs_278_2023',paragraphs([19])).
contract_provenance_page('c278_2023_main_0019','doc_ocs_278_2023',pages([3])).
contract_source_unit('doc_ocs_278_2023',20,'CLÁUSULA SEXTA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_278_2023',20,[3]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0020','CLÁUSULA SEXTA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c278_2023_main_0020','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0020','doc_ocs_278_2023',paragraphs([20])).
contract_provenance_page('c278_2023_main_0020','doc_ocs_278_2023',pages([3])).
contract_source_unit('doc_ocs_278_2023',21,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_278_2023',21,[3]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0021','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c278_2023_main_0021','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0021','doc_ocs_278_2023',paragraphs([21])).
contract_provenance_page('c278_2023_main_0021','doc_ocs_278_2023',pages([3])).
contract_source_unit('doc_ocs_278_2023',22,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_278_2023',22,[3]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0022','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c278_2023_main_0022','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0022','doc_ocs_278_2023',paragraphs([22])).
contract_provenance_page('c278_2023_main_0022','doc_ocs_278_2023',pages([3])).
contract_source_unit('doc_ocs_278_2023',23,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',23,[3]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0023','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0023','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0023','doc_ocs_278_2023',paragraphs([23])).
contract_provenance_page('c278_2023_main_0023','doc_ocs_278_2023',pages([3])).
contract_source_unit('doc_ocs_278_2023',24,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Segundo','A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_278_2023',24,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0024','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Segundo','A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c278_2023_main_0024','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0024','doc_ocs_278_2023',paragraphs([24])).
contract_provenance_page('c278_2023_main_0024','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',25,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_278_2023',25,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0025','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c278_2023_main_0025','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0025','doc_ocs_278_2023',paragraphs([25])).
contract_provenance_page('c278_2023_main_0025','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',26,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_278_2023',26,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0026','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c278_2023_main_0026','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0026','doc_ocs_278_2023',paragraphs([26])).
contract_provenance_page('c278_2023_main_0026','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',27,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_278_2023',27,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0027','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c278_2023_main_0027','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0027','doc_ocs_278_2023',paragraphs([27])).
contract_provenance_page('c278_2023_main_0027','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',28,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / I.','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_278_2023',28,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0028','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / I.','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c278_2023_main_0028','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0028','doc_ocs_278_2023',paragraphs([28])).
contract_provenance_page('c278_2023_main_0028','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',29,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / II.','II. número SAP do Contrato;').
contract_source_location('doc_ocs_278_2023',29,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0029','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / II.','II. número SAP do Contrato;').
clause_of('c278_2023_main_0029','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0029','doc_ocs_278_2023',paragraphs([29])).
contract_provenance_page('c278_2023_main_0029','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',30,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_278_2023',30,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0030','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c278_2023_main_0030','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0030','doc_ocs_278_2023',paragraphs([30])).
contract_provenance_page('c278_2023_main_0030','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',31,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_278_2023',31,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0031','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c278_2023_main_0031','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0031','doc_ocs_278_2023',paragraphs([31])).
contract_provenance_page('c278_2023_main_0031','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',32,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_278_2023',32,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0032','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c278_2023_main_0032','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0032','doc_ocs_278_2023',paragraphs([32])).
contract_provenance_page('c278_2023_main_0032','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',33,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VI.','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_278_2023',33,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0033','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VI.','VI. período de referência da execução do objeto;').
clause_of('c278_2023_main_0033','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0033','doc_ocs_278_2023',paragraphs([33])).
contract_provenance_page('c278_2023_main_0033','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',34,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_278_2023',34,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0034','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c278_2023_main_0034','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0034','doc_ocs_278_2023',paragraphs([34])).
contract_provenance_page('c278_2023_main_0034','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',35,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_278_2023',35,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0035','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c278_2023_main_0035','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0035','doc_ocs_278_2023',paragraphs([35])).
contract_provenance_page('c278_2023_main_0035','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',36,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_278_2023',36,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0036','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c278_2023_main_0036','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0036','doc_ocs_278_2023',paragraphs([36])).
contract_provenance_page('c278_2023_main_0036','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',37,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_278_2023',37,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0037','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c278_2023_main_0037','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0037','doc_ocs_278_2023',paragraphs([37])).
contract_provenance_page('c278_2023_main_0037','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',38,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_278_2023',38,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0038','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c278_2023_main_0038','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0038','doc_ocs_278_2023',paragraphs([38])).
contract_provenance_page('c278_2023_main_0038','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',39,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',39,[4]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0039','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0039','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0039','doc_ocs_278_2023',paragraphs([39])).
contract_provenance_page('c278_2023_main_0039','doc_ocs_278_2023',pages([4])).
contract_source_unit('doc_ocs_278_2023',40,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e').
contract_source_location('doc_ocs_278_2023',40,[5]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0040','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e').
clause_of('c278_2023_main_0040','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0040','doc_ocs_278_2023',paragraphs([40])).
contract_provenance_page('c278_2023_main_0040','doc_ocs_278_2023',pages([5])).
contract_source_unit('doc_ocs_278_2023',41,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIV.','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_278_2023',41,[5]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0041','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIV.','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c278_2023_main_0041','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0041','doc_ocs_278_2023',paragraphs([41])).
contract_provenance_page('c278_2023_main_0041','doc_ocs_278_2023',pages([5])).
contract_source_unit('doc_ocs_278_2023',42,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_278_2023',42,[5]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0042','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c278_2023_main_0042','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0042','doc_ocs_278_2023',paragraphs([42])).
contract_provenance_page('c278_2023_main_0042','doc_ocs_278_2023',pages([5])).
contract_source_unit('doc_ocs_278_2023',43,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_278_2023',43,[5]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0043','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c278_2023_main_0043','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0043','doc_ocs_278_2023',paragraphs([43])).
contract_provenance_page('c278_2023_main_0043','doc_ocs_278_2023',pages([5])).
contract_source_unit('doc_ocs_278_2023',44,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Oitavo','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_278_2023',44,[5]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0044','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Oitavo','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c278_2023_main_0044','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0044','doc_ocs_278_2023',paragraphs([44])).
contract_provenance_page('c278_2023_main_0044','doc_ocs_278_2023',pages([5])).
contract_source_unit('doc_ocs_278_2023',45,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_278_2023',45,[5]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0045','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c278_2023_main_0045','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0045','doc_ocs_278_2023',paragraphs([45])).
contract_provenance_page('c278_2023_main_0045','doc_ocs_278_2023',pages([5])).
contract_source_unit('doc_ocs_278_2023',46,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_278_2023',46,[5]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0046','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c278_2023_main_0046','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0046','doc_ocs_278_2023',paragraphs([46])).
contract_provenance_page('c278_2023_main_0046','doc_ocs_278_2023',pages([5])).
contract_source_unit('doc_ocs_278_2023',47,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_278_2023',47,[5]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0047','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c278_2023_main_0047','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0047','doc_ocs_278_2023',paragraphs([47])).
contract_provenance_page('c278_2023_main_0047','doc_ocs_278_2023',pages([5])).
contract_source_unit('doc_ocs_278_2023',48,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_278_2023',48,[5]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0048','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c278_2023_main_0048','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0048','doc_ocs_278_2023',paragraphs([48])).
contract_provenance_page('c278_2023_main_0048','doc_ocs_278_2023',pages([5])).
contract_source_unit('doc_ocs_278_2023',49,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_278_2023',49,[5]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0049','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c278_2023_main_0049','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0049','doc_ocs_278_2023',paragraphs([49])).
contract_provenance_page('c278_2023_main_0049','doc_ocs_278_2023',pages([5])).
contract_source_unit('doc_ocs_278_2023',50,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção,').
contract_source_location('doc_ocs_278_2023',50,[5]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0050','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção,').
clause_of('c278_2023_main_0050','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0050','doc_ocs_278_2023',paragraphs([50])).
contract_provenance_page('c278_2023_main_0050','doc_ocs_278_2023',pages([5])).
contract_source_unit('doc_ocs_278_2023',51,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_278_2023',51,[5,6]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0051','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c278_2023_main_0051','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0051','doc_ocs_278_2023',paragraphs([51])).
contract_provenance_page('c278_2023_main_0051','doc_ocs_278_2023',pages([5,6])).
contract_source_unit('doc_ocs_278_2023',52,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_278_2023',52,[6]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0052','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c278_2023_main_0052','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0052','doc_ocs_278_2023',paragraphs([52])).
contract_provenance_page('c278_2023_main_0052','doc_ocs_278_2023',pages([6])).
contract_source_unit('doc_ocs_278_2023',53,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_278_2023',53,[6]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0053','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c278_2023_main_0053','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0053','doc_ocs_278_2023',paragraphs([53])).
contract_provenance_page('c278_2023_main_0053','doc_ocs_278_2023',pages([6])).
contract_source_unit('doc_ocs_278_2023',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_278_2023',54,[6]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c278_2023_main_0054','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0054','doc_ocs_278_2023',paragraphs([54])).
contract_provenance_page('c278_2023_main_0054','doc_ocs_278_2023',pages([6])).
contract_source_unit('doc_ocs_278_2023',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado da data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do ICTI acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_278_2023',55,[6]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado da data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do ICTI acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c278_2023_main_0055','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0055','doc_ocs_278_2023',paragraphs([55])).
contract_provenance_page('c278_2023_main_0055','doc_ocs_278_2023',pages([6])).
contract_source_unit('doc_ocs_278_2023',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_278_2023',56,[6]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c278_2023_main_0056','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0056','doc_ocs_278_2023',paragraphs([56])).
contract_provenance_page('c278_2023_main_0056','doc_ocs_278_2023',pages([6])).
contract_source_unit('doc_ocs_278_2023',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_278_2023',57,[6]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c278_2023_main_0057','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0057','doc_ocs_278_2023',paragraphs([57])).
contract_provenance_page('c278_2023_main_0057','doc_ocs_278_2023',pages([6])).
contract_source_unit('doc_ocs_278_2023',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_278_2023',58,[6]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c278_2023_main_0058','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0058','doc_ocs_278_2023',paragraphs([58])).
contract_provenance_page('c278_2023_main_0058','doc_ocs_278_2023',pages([6])).
contract_source_unit('doc_ocs_278_2023',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e').
contract_source_location('doc_ocs_278_2023',59,[6]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e').
clause_of('c278_2023_main_0059','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0059','doc_ocs_278_2023',paragraphs([59])).
contract_provenance_page('c278_2023_main_0059','doc_ocs_278_2023',pages([6])).
contract_source_unit('doc_ocs_278_2023',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_278_2023',60,[6,7]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c278_2023_main_0060','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0060','doc_ocs_278_2023',paragraphs([60])).
contract_provenance_page('c278_2023_main_0060','doc_ocs_278_2023',pages([6,7])).
contract_source_unit('doc_ocs_278_2023',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_278_2023',61,[7]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c278_2023_main_0061','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0061','doc_ocs_278_2023',paragraphs([61])).
contract_provenance_page('c278_2023_main_0061','doc_ocs_278_2023',pages([7])).
contract_source_unit('doc_ocs_278_2023',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_278_2023',62,[7]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c278_2023_main_0062','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0062','doc_ocs_278_2023',paragraphs([62])).
contract_provenance_page('c278_2023_main_0062','doc_ocs_278_2023',pages([7])).
contract_source_unit('doc_ocs_278_2023',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_278_2023',63,[7]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c278_2023_main_0063','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0063','doc_ocs_278_2023',paragraphs([63])).
contract_provenance_page('c278_2023_main_0063','doc_ocs_278_2023',pages([7])).
contract_source_unit('doc_ocs_278_2023',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / II.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_278_2023',64,[7]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / II.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c278_2023_main_0064','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0064','doc_ocs_278_2023',paragraphs([64])).
contract_provenance_page('c278_2023_main_0064','doc_ocs_278_2023',pages([7])).
contract_source_unit('doc_ocs_278_2023',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_278_2023',65,[7]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c278_2023_main_0065','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0065','doc_ocs_278_2023',paragraphs([65])).
contract_provenance_page('c278_2023_main_0065','doc_ocs_278_2023',pages([7])).
contract_source_unit('doc_ocs_278_2023',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_278_2023',66,[7]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c278_2023_main_0066','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0066','doc_ocs_278_2023',paragraphs([66])).
contract_provenance_page('c278_2023_main_0066','doc_ocs_278_2023',pages([7])).
contract_source_unit('doc_ocs_278_2023',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_278_2023',67,[7]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c278_2023_main_0067','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0067','doc_ocs_278_2023',paragraphs([67])).
contract_provenance_page('c278_2023_main_0067','doc_ocs_278_2023',pages([7])).
contract_source_unit('doc_ocs_278_2023',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_278_2023',68,[7]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c278_2023_main_0068','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0068','doc_ocs_278_2023',paragraphs([68])).
contract_provenance_page('c278_2023_main_0068','doc_ocs_278_2023',pages([7])).
contract_source_unit('doc_ocs_278_2023',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_278_2023',69,[7]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c278_2023_main_0069','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0069','doc_ocs_278_2023',paragraphs([69])).
contract_provenance_page('c278_2023_main_0069','doc_ocs_278_2023',pages([7])).
contract_source_unit('doc_ocs_278_2023',70,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',70,[7]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0070','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0070','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0070','doc_ocs_278_2023',paragraphs([70])).
contract_provenance_page('c278_2023_main_0070','doc_ocs_278_2023',pages([7])).
contract_source_unit('doc_ocs_278_2023',71,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Sexto','Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_278_2023',71,[8]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0071','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Sexto','Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c278_2023_main_0071','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0071','doc_ocs_278_2023',paragraphs([71])).
contract_provenance_page('c278_2023_main_0071','doc_ocs_278_2023',pages([8])).
contract_source_unit('doc_ocs_278_2023',72,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_278_2023',72,[8]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0072','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c278_2023_main_0072','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0072','doc_ocs_278_2023',paragraphs([72])).
contract_provenance_page('c278_2023_main_0072','doc_ocs_278_2023',pages([8])).
contract_source_unit('doc_ocs_278_2023',73,'CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_278_2023',73,[8]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0073','CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c278_2023_main_0073','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0073','doc_ocs_278_2023',paragraphs([73])).
contract_provenance_page('c278_2023_main_0073','doc_ocs_278_2023',pages([8])).
contract_source_unit('doc_ocs_278_2023',74,'CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_278_2023',74,[8]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0074','CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c278_2023_main_0074','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0074','doc_ocs_278_2023',paragraphs([74])).
contract_provenance_page('c278_2023_main_0074','doc_ocs_278_2023',pages([8])).
contract_source_unit('doc_ocs_278_2023',75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 578.124,65 (quinhentos e setenta e oito mil, cento e vinte e quatro reais e sessenta e cinco centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_278_2023',75,[8]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 578.124,65 (quinhentos e setenta e oito mil, cento e vinte e quatro reais e sessenta e cinco centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c278_2023_main_0075','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0075','doc_ocs_278_2023',paragraphs([75])).
contract_provenance_page('c278_2023_main_0075','doc_ocs_278_2023',pages([8])).
contract_source_unit('doc_ocs_278_2023',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_278_2023',76,[8]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c278_2023_main_0076','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0076','doc_ocs_278_2023',paragraphs([76])).
contract_provenance_page('c278_2023_main_0076','doc_ocs_278_2023',pages([8])).
contract_source_unit('doc_ocs_278_2023',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
contract_source_location('doc_ocs_278_2023',77,[8]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
clause_of('c278_2023_main_0077','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0077','doc_ocs_278_2023',paragraphs([77])).
contract_provenance_page('c278_2023_main_0077','doc_ocs_278_2023',pages([8])).
contract_source_unit('doc_ocs_278_2023',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',78,[8]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0078','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0078','doc_ocs_278_2023',paragraphs([78])).
contract_provenance_page('c278_2023_main_0078','doc_ocs_278_2023',pages([8])).
contract_source_unit('doc_ocs_278_2023',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
contract_source_location('doc_ocs_278_2023',79,[9]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
clause_of('c278_2023_main_0079','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0079','doc_ocs_278_2023',paragraphs([79])).
contract_provenance_page('c278_2023_main_0079','doc_ocs_278_2023',pages([9])).
contract_source_unit('doc_ocs_278_2023',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_278_2023',80,[9]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c278_2023_main_0080','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0080','doc_ocs_278_2023',paragraphs([80])).
contract_provenance_page('c278_2023_main_0080','doc_ocs_278_2023',pages([9])).
contract_source_unit('doc_ocs_278_2023',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Primeiro','O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_278_2023',81,[9]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Primeiro','O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c278_2023_main_0081','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0081','doc_ocs_278_2023',paragraphs([81])).
contract_provenance_page('c278_2023_main_0081','doc_ocs_278_2023',pages([9])).
contract_source_unit('doc_ocs_278_2023',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Segundo','Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_278_2023',82,[9]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Segundo','Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c278_2023_main_0082','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0082','doc_ocs_278_2023',paragraphs([82])).
contract_provenance_page('c278_2023_main_0082','doc_ocs_278_2023',pages([9])).
contract_source_unit('doc_ocs_278_2023',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Terceiro','Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_278_2023',83,[9]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Terceiro','Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c278_2023_main_0083','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0083','doc_ocs_278_2023',paragraphs([83])).
contract_provenance_page('c278_2023_main_0083','doc_ocs_278_2023',pages([9])).
contract_source_unit('doc_ocs_278_2023',84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quarto','Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_278_2023',84,[9]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quarto','Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c278_2023_main_0084','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0084','doc_ocs_278_2023',paragraphs([84])).
contract_provenance_page('c278_2023_main_0084','doc_ocs_278_2023',pages([9])).
contract_source_unit('doc_ocs_278_2023',85,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto','A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_278_2023',85,[9]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0085','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto','A garantia contratual deverá cobrir:').
clause_of('c278_2023_main_0085','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0085','doc_ocs_278_2023',paragraphs([85])).
contract_provenance_page('c278_2023_main_0085','doc_ocs_278_2023',pages([9])).
contract_source_unit('doc_ocs_278_2023',86,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_278_2023',86,[9]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0086','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c278_2023_main_0086','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0086','doc_ocs_278_2023',paragraphs([86])).
contract_provenance_page('c278_2023_main_0086','doc_ocs_278_2023',pages([9])).
contract_source_unit('doc_ocs_278_2023',87,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',87,[9]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0087','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0087','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0087','doc_ocs_278_2023',paragraphs([87])).
contract_provenance_page('c278_2023_main_0087','doc_ocs_278_2023',pages([9])).
contract_source_unit('doc_ocs_278_2023',88,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_278_2023',88,[10]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0088','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c278_2023_main_0088','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0088','doc_ocs_278_2023',paragraphs([88])).
contract_provenance_page('c278_2023_main_0088','doc_ocs_278_2023',pages([10])).
contract_source_unit('doc_ocs_278_2023',89,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_278_2023',89,[10]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0089','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c278_2023_main_0089','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0089','doc_ocs_278_2023',paragraphs([89])).
contract_provenance_page('c278_2023_main_0089','doc_ocs_278_2023',pages([10])).
contract_source_unit('doc_ocs_278_2023',90,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_278_2023',90,[10]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0090','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c278_2023_main_0090','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0090','doc_ocs_278_2023',paragraphs([90])).
contract_provenance_page('c278_2023_main_0090','doc_ocs_278_2023',pages([10])).
contract_source_unit('doc_ocs_278_2023',91,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_278_2023',91,[10]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0091','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c278_2023_main_0091','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0091','doc_ocs_278_2023',paragraphs([91])).
contract_provenance_page('c278_2023_main_0091','doc_ocs_278_2023',pages([10])).
contract_source_unit('doc_ocs_278_2023',92,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_278_2023',92,[10]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0092','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c278_2023_main_0092','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0092','doc_ocs_278_2023',paragraphs([92])).
contract_provenance_page('c278_2023_main_0092','doc_ocs_278_2023',pages([10])).
contract_source_unit('doc_ocs_278_2023',93,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sexto','Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_278_2023',93,[10]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0093','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sexto','Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c278_2023_main_0093','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0093','doc_ocs_278_2023',paragraphs([93])).
contract_provenance_page('c278_2023_main_0093','doc_ocs_278_2023',pages([10])).
contract_source_unit('doc_ocs_278_2023',94,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_278_2023',94,[10]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0094','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c278_2023_main_0094','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0094','doc_ocs_278_2023',paragraphs([94])).
contract_provenance_page('c278_2023_main_0094','doc_ocs_278_2023',pages([10])).
contract_source_unit('doc_ocs_278_2023',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_278_2023',95,[10]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c278_2023_main_0095','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0095','doc_ocs_278_2023',paragraphs([95])).
contract_provenance_page('c278_2023_main_0095','doc_ocs_278_2023',pages([10])).
contract_source_unit('doc_ocs_278_2023',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_278_2023',96,[10]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c278_2023_main_0096','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0096','doc_ocs_278_2023',paragraphs([96])).
contract_provenance_page('c278_2023_main_0096','doc_ocs_278_2023',pages([10])).
contract_source_unit('doc_ocs_278_2023',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_278_2023',97,[10]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c278_2023_main_0097','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0097','doc_ocs_278_2023',paragraphs([97])).
contract_provenance_page('c278_2023_main_0097','doc_ocs_278_2023',pages([10])).
contract_source_unit('doc_ocs_278_2023',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados, nos termos da proposta comercial do CONTRATADO;').
contract_source_location('doc_ocs_278_2023',98,[10]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados, nos termos da proposta comercial do CONTRATADO;').
clause_of('c278_2023_main_0098','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0098','doc_ocs_278_2023',paragraphs([98])).
contract_provenance_page('c278_2023_main_0098','doc_ocs_278_2023',pages([10])).
contract_source_unit('doc_ocs_278_2023',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos causados diretamente ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_278_2023',99,[10]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos causados diretamente ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c278_2023_main_0099','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0099','doc_ocs_278_2023',paragraphs([99])).
contract_provenance_page('c278_2023_main_0099','doc_ocs_278_2023',pages([10])).
contract_source_unit('doc_ocs_278_2023',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_278_2023',100,[10]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c278_2023_main_0100','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0100','doc_ocs_278_2023',paragraphs([100])).
contract_provenance_page('c278_2023_main_0100','doc_ocs_278_2023',pages([10])).
contract_source_unit('doc_ocs_278_2023',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',101,[10]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0101','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0101','doc_ocs_278_2023',paragraphs([101])).
contract_provenance_page('c278_2023_main_0101','doc_ocs_278_2023',pages([10])).
contract_source_unit('doc_ocs_278_2023',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_278_2023',102,[11]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c278_2023_main_0102','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0102','doc_ocs_278_2023',paragraphs([102])).
contract_provenance_page('c278_2023_main_0102','doc_ocs_278_2023',pages([11])).
contract_source_unit('doc_ocs_278_2023',103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_278_2023',103,[11]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c278_2023_main_0103','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0103','doc_ocs_278_2023',paragraphs([103])).
contract_provenance_page('c278_2023_main_0103','doc_ocs_278_2023',pages([11])).
contract_source_unit('doc_ocs_278_2023',104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location('doc_ocs_278_2023',104,[11]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of('c278_2023_main_0104','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0104','doc_ocs_278_2023',paragraphs([104])).
contract_provenance_page('c278_2023_main_0104','doc_ocs_278_2023',pages([11])).
contract_source_unit('doc_ocs_278_2023',105,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_278_2023',105,[11]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0105','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c278_2023_main_0105','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0105','doc_ocs_278_2023',paragraphs([105])).
contract_provenance_page('c278_2023_main_0105','doc_ocs_278_2023',pages([11])).
contract_source_unit('doc_ocs_278_2023',106,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir fiscalizações e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_278_2023',106,[11]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0106','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir fiscalizações e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c278_2023_main_0106','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0106','doc_ocs_278_2023',paragraphs([106])).
contract_provenance_page('c278_2023_main_0106','doc_ocs_278_2023',pages([11])).
contract_source_unit('doc_ocs_278_2023',107,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. Para fins de fiscalização, seguir as instruções e aos procedimentos de fiscalização estabelecidos pelo BNDES, para a adequada execução do objeto contratado de acordo com as especificações do Contrato e da proposta comercial;').
contract_source_location('doc_ocs_278_2023',107,[11]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0107','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. Para fins de fiscalização, seguir as instruções e aos procedimentos de fiscalização estabelecidos pelo BNDES, para a adequada execução do objeto contratado de acordo com as especificações do Contrato e da proposta comercial;').
clause_of('c278_2023_main_0107','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0107','doc_ocs_278_2023',paragraphs([107])).
contract_provenance_page('c278_2023_main_0107','doc_ocs_278_2023',pages([11])).
contract_source_unit('doc_ocs_278_2023',108,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento, exceto para assuntos de caráter técnico;').
contract_source_location('doc_ocs_278_2023',108,[11]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0108','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento, exceto para assuntos de caráter técnico;').
clause_of('c278_2023_main_0108','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0108','doc_ocs_278_2023',paragraphs([108])).
contract_provenance_page('c278_2023_main_0108','doc_ocs_278_2023',pages([11])).
contract_source_unit('doc_ocs_278_2023',109,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados sob este contrato, bem como acesso ao local da prestação de serviço, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017').
contract_source_location('doc_ocs_278_2023',109,[11]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0109','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados sob este contrato, bem como acesso ao local da prestação de serviço, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017').
clause_of('c278_2023_main_0109','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0109','doc_ocs_278_2023',paragraphs([109])).
contract_provenance_page('c278_2023_main_0109','doc_ocs_278_2023',pages([11])).
contract_source_unit('doc_ocs_278_2023',110,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_278_2023',110,[11]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0110','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c278_2023_main_0110','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0110','doc_ocs_278_2023',paragraphs([110])).
contract_provenance_page('c278_2023_main_0110','doc_ocs_278_2023',pages([11])).
contract_source_unit('doc_ocs_278_2023',111,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_278_2023',111,[11]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0111','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c278_2023_main_0111','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0111','doc_ocs_278_2023',paragraphs([111])).
contract_provenance_page('c278_2023_main_0111','doc_ocs_278_2023',pages([11])).
contract_source_unit('doc_ocs_278_2023',112,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo, observados os termos da proposta da CONTRATADA;').
contract_source_location('doc_ocs_278_2023',112,[11]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0112','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo, observados os termos da proposta da CONTRATADA;').
clause_of('c278_2023_main_0112','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0112','doc_ocs_278_2023',paragraphs([112])).
contract_provenance_page('c278_2023_main_0112','doc_ocs_278_2023',pages([11])).
contract_source_unit('doc_ocs_278_2023',113,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. responsabilizar-se pelo cumprimento dos aspectos de segurança no acesso às dependências do BNDES por parte dos profissionais alocados na execução dos serviços, no que concerne ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_278_2023',113,[11]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0113','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. responsabilizar-se pelo cumprimento dos aspectos de segurança no acesso às dependências do BNDES por parte dos profissionais alocados na execução dos serviços, no que concerne ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c278_2023_main_0113','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0113','doc_ocs_278_2023',paragraphs([113])).
contract_provenance_page('c278_2023_main_0113','doc_ocs_278_2023',pages([11])).
contract_source_unit('doc_ocs_278_2023',114,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil término da vigência deste Contrato;').
contract_source_location('doc_ocs_278_2023',114,[11,12]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0114','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil término da vigência deste Contrato;').
clause_of('c278_2023_main_0114','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0114','doc_ocs_278_2023',paragraphs([114])).
contract_provenance_page('c278_2023_main_0114','doc_ocs_278_2023',pages([11,12])).
contract_source_unit('doc_ocs_278_2023',115,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_278_2023',115,[12]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0115','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c278_2023_main_0115','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0115','doc_ocs_278_2023',paragraphs([115])).
contract_provenance_page('c278_2023_main_0115','doc_ocs_278_2023',pages([12])).
contract_source_unit('doc_ocs_278_2023',116,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_278_2023',116,[12]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0116','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c278_2023_main_0116','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0116','doc_ocs_278_2023',paragraphs([116])).
contract_provenance_page('c278_2023_main_0116','doc_ocs_278_2023',pages([12])).
contract_source_unit('doc_ocs_278_2023',117,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_278_2023',117,[12]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0117','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c278_2023_main_0117','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0117','doc_ocs_278_2023',paragraphs([117])).
contract_provenance_page('c278_2023_main_0117','doc_ocs_278_2023',pages([12])).
contract_source_unit('doc_ocs_278_2023',118,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_278_2023',118,[12]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0118','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c278_2023_main_0118','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0118','doc_ocs_278_2023',paragraphs([118])).
contract_provenance_page('c278_2023_main_0118','doc_ocs_278_2023',pages([12])).
contract_source_unit('doc_ocs_278_2023',119,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_278_2023',119,[12]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0119','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c278_2023_main_0119','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0119','doc_ocs_278_2023',paragraphs([119])).
contract_provenance_page('c278_2023_main_0119','doc_ocs_278_2023',pages([12])).
contract_source_unit('doc_ocs_278_2023',120,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. conhecer a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, sendo que a CONTRATADA se vincula ao seu próprio Código de Ética;').
contract_source_location('doc_ocs_278_2023',120,[12]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0120','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. conhecer a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, sendo que a CONTRATADA se vincula ao seu próprio Código de Ética;').
clause_of('c278_2023_main_0120','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0120','doc_ocs_278_2023',paragraphs([120])).
contract_provenance_page('c278_2023_main_0120','doc_ocs_278_2023',pages([12])).
contract_source_unit('doc_ocs_278_2023',121,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_278_2023',121,[12]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0121','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c278_2023_main_0121','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0121','doc_ocs_278_2023',paragraphs([121])).
contract_provenance_page('c278_2023_main_0121','doc_ocs_278_2023',pages([12])).
contract_source_unit('doc_ocs_278_2023',122,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VI.','VI. informar sempre que solicitado pelo BNDES a ocorrência de potencial situação de conflito de interesses entre os colaboradores do CONTRATADO diretamente relacionados à prestação de serviços objeto do presente instrumento e o BNDES, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_278_2023',122,[12]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0122','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VI.','VI. informar sempre que solicitado pelo BNDES a ocorrência de potencial situação de conflito de interesses entre os colaboradores do CONTRATADO diretamente relacionados à prestação de serviços objeto do presente instrumento e o BNDES, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c278_2023_main_0122','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0122','doc_ocs_278_2023',paragraphs([122])).
contract_provenance_page('c278_2023_main_0122','doc_ocs_278_2023',pages([12])).
contract_source_unit('doc_ocs_278_2023',123,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VII.','VII. notificar em tempo razoável o BNDES sobre justificada investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, , referentes a este Contrato.').
contract_source_location('doc_ocs_278_2023',123,[12]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0123','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VII.','VII. notificar em tempo razoável o BNDES sobre justificada investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, , referentes a este Contrato.').
clause_of('c278_2023_main_0123','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0123','doc_ocs_278_2023',paragraphs([123])).
contract_provenance_page('c278_2023_main_0123','doc_ocs_278_2023',pages([12])).
contract_source_unit('doc_ocs_278_2023',124,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',124,[12]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0124','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0124','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0124','doc_ocs_278_2023',paragraphs([124])).
contract_provenance_page('c278_2023_main_0124','doc_ocs_278_2023',pages([12])).
contract_source_unit('doc_ocs_278_2023',125,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_278_2023',125,[13]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0125','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c278_2023_main_0125','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0125','doc_ocs_278_2023',paragraphs([125])).
contract_provenance_page('c278_2023_main_0125','doc_ocs_278_2023',pages([13])).
contract_source_unit('doc_ocs_278_2023',126,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_278_2023',126,[13]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0126','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c278_2023_main_0126','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0126','doc_ocs_278_2023',paragraphs([126])).
contract_provenance_page('c278_2023_main_0126','doc_ocs_278_2023',pages([13])).
contract_source_unit('doc_ocs_278_2023',127,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_278_2023',127,[13]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0127','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c278_2023_main_0127','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0127','doc_ocs_278_2023',paragraphs([127])).
contract_provenance_page('c278_2023_main_0127','doc_ocs_278_2023',pages([13])).
contract_source_unit('doc_ocs_278_2023',128,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). As irregularidades ou descumprimentos da legislação vigente aplicável também poderá ser reportada para o canal de denúncias do CONTRATADO, conforme o disposto em seu Código de Ética e Conduta Profissional disponibilizado no seguinte link https://www.oracle.com/webfolder/assets/ebook/employee-code-of-conduct-and- ethics/pdf/PT.pdf , bem como por email no seguinte endereço: lad-compliance- appr_ww@oracle.com.').
contract_source_location('doc_ocs_278_2023',128,[13]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0128','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). As irregularidades ou descumprimentos da legislação vigente aplicável também poderá ser reportada para o canal de denúncias do CONTRATADO, conforme o disposto em seu Código de Ética e Conduta Profissional disponibilizado no seguinte link https://www.oracle.com/webfolder/assets/ebook/employee-code-of-conduct-and- ethics/pdf/PT.pdf , bem como por email no seguinte endereço: lad-compliance- appr_ww@oracle.com.').
clause_of('c278_2023_main_0128','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0128','doc_ocs_278_2023',paragraphs([128])).
contract_provenance_page('c278_2023_main_0128','doc_ocs_278_2023',pages([13])).
contract_source_unit('doc_ocs_278_2023',129,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão pelo prazo de 10 (dez) anos após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_278_2023',129,[13]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0129','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão pelo prazo de 10 (dez) anos após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c278_2023_main_0129','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0129','doc_ocs_278_2023',paragraphs([129])).
contract_provenance_page('c278_2023_main_0129','doc_ocs_278_2023',pages([13])).
contract_source_unit('doc_ocs_278_2023',130,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / I.','I. conhecer as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações, observando a CONTRATADA as suas próprias políticas de segurança de informação;').
contract_source_location('doc_ocs_278_2023',130,[13]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0130','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / I.','I. conhecer as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações, observando a CONTRATADA as suas próprias políticas de segurança de informação;').
clause_of('c278_2023_main_0130','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0130','doc_ocs_278_2023',paragraphs([130])).
contract_provenance_page('c278_2023_main_0130','doc_ocs_278_2023',pages([13])).
contract_source_unit('doc_ocs_278_2023',131,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_278_2023',131,[13]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0131','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c278_2023_main_0131','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0131','doc_ocs_278_2023',paragraphs([131])).
contract_provenance_page('c278_2023_main_0131','doc_ocs_278_2023',pages([13])).
contract_source_unit('doc_ocs_278_2023',132,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_278_2023',132,[13]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0132','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c278_2023_main_0132','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0132','doc_ocs_278_2023',paragraphs([132])).
contract_provenance_page('c278_2023_main_0132','doc_ocs_278_2023',pages([13])).
contract_source_unit('doc_ocs_278_2023',133,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, desde que identificadas como tal no momento de sua divulgaçaãp, não podendo copiá-las, reproduzi-las, retê-las ou').
contract_source_location('doc_ocs_278_2023',133,[13]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0133','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, desde que identificadas como tal no momento de sua divulgaçaãp, não podendo copiá-las, reproduzi-las, retê-las ou').
clause_of('c278_2023_main_0133','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0133','doc_ocs_278_2023',paragraphs([133])).
contract_provenance_page('c278_2023_main_0133','doc_ocs_278_2023',pages([13])).
contract_source_unit('doc_ocs_278_2023',134,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location('doc_ocs_278_2023',134,[13,14]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0134','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c278_2023_main_0134','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0134','doc_ocs_278_2023',paragraphs([134])).
contract_provenance_page('c278_2023_main_0134','doc_ocs_278_2023',pages([13,14])).
contract_source_unit('doc_ocs_278_2023',135,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e informar em menor prazo possível ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_278_2023',135,[14]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0135','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e informar em menor prazo possível ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c278_2023_main_0135','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0135','doc_ocs_278_2023',paragraphs([135])).
contract_provenance_page('c278_2023_main_0135','doc_ocs_278_2023',pages([14])).
contract_source_unit('doc_ocs_278_2023',136,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_278_2023',136,[14]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0136','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c278_2023_main_0136','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0136','doc_ocs_278_2023',paragraphs([136])).
contract_provenance_page('c278_2023_main_0136','doc_ocs_278_2023',pages([14])).
contract_source_unit('doc_ocs_278_2023',137,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / V.','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_278_2023',137,[14]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0137','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / V.','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c278_2023_main_0137','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0137','doc_ocs_278_2023',paragraphs([137])).
contract_provenance_page('c278_2023_main_0137','doc_ocs_278_2023',pages([14])).
contract_source_unit('doc_ocs_278_2023',138,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes, sendo o Contratante eventual contratolador e o Contratado eventual operador de dados pessoais, assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
contract_source_location('doc_ocs_278_2023',138,[14]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0138','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes, sendo o Contratante eventual contratolador e o Contratado eventual operador de dados pessoais, assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
clause_of('c278_2023_main_0138','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0138','doc_ocs_278_2023',paragraphs([138])).
contract_provenance_page('c278_2023_main_0138','doc_ocs_278_2023',pages([14])).
contract_source_unit('doc_ocs_278_2023',139,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_278_2023',139,[14]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0139','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c278_2023_main_0139','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0139','doc_ocs_278_2023',paragraphs([139])).
contract_provenance_page('c278_2023_main_0139','doc_ocs_278_2023',pages([14])).
contract_source_unit('doc_ocs_278_2023',140,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_278_2023',140,[14]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0140','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c278_2023_main_0140','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0140','doc_ocs_278_2023',paragraphs([140])).
contract_provenance_page('c278_2023_main_0140','doc_ocs_278_2023',pages([14])).
contract_source_unit('doc_ocs_278_2023',141,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_278_2023',141,[14]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0141','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c278_2023_main_0141','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0141','doc_ocs_278_2023',paragraphs([141])).
contract_provenance_page('c278_2023_main_0141','doc_ocs_278_2023',pages([14])).
contract_source_unit('doc_ocs_278_2023',142,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias').
contract_source_location('doc_ocs_278_2023',142,[14]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0142','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias').
clause_of('c278_2023_main_0142','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0142','doc_ocs_278_2023',paragraphs([142])).
contract_provenance_page('c278_2023_main_0142','doc_ocs_278_2023',pages([14])).
contract_source_unit('doc_ocs_278_2023',143,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
contract_source_location('doc_ocs_278_2023',143,[14,15]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0143','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
clause_of('c278_2023_main_0143','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0143','doc_ocs_278_2023',paragraphs([143])).
contract_provenance_page('c278_2023_main_0143','doc_ocs_278_2023',pages([14,15])).
contract_source_unit('doc_ocs_278_2023',144,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_278_2023',144,[15]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0144','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c278_2023_main_0144','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0144','doc_ocs_278_2023',paragraphs([144])).
contract_provenance_page('c278_2023_main_0144','doc_ocs_278_2023',pages([15])).
contract_source_unit('doc_ocs_278_2023',145,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_278_2023',145,[15]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0145','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c278_2023_main_0145','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0145','doc_ocs_278_2023',paragraphs([145])).
contract_provenance_page('c278_2023_main_0145','doc_ocs_278_2023',pages([15])).
contract_source_unit('doc_ocs_278_2023',146,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_278_2023',146,[15]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0146','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c278_2023_main_0146','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0146','doc_ocs_278_2023',paragraphs([146])).
contract_provenance_page('c278_2023_main_0146','doc_ocs_278_2023',pages([15])).
contract_source_unit('doc_ocs_278_2023',147,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_278_2023',147,[15]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0147','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c278_2023_main_0147','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0147','doc_ocs_278_2023',paragraphs([147])).
contract_provenance_page('c278_2023_main_0147','doc_ocs_278_2023',pages([15])).
contract_source_unit('doc_ocs_278_2023',148,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_278_2023',148,[15]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0148','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c278_2023_main_0148','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0148','doc_ocs_278_2023',paragraphs([148])).
contract_provenance_page('c278_2023_main_0148','doc_ocs_278_2023',pages([15])).
contract_source_unit('doc_ocs_278_2023',149,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_278_2023',149,[15]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0149','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c278_2023_main_0149','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0149','doc_ocs_278_2023',paragraphs([149])).
contract_provenance_page('c278_2023_main_0149','doc_ocs_278_2023',pages([15])).
contract_source_unit('doc_ocs_278_2023',150,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_278_2023',150,[15]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0150','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c278_2023_main_0150','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0150','doc_ocs_278_2023',paragraphs([150])).
contract_provenance_page('c278_2023_main_0150','doc_ocs_278_2023',pages([15])).
contract_source_unit('doc_ocs_278_2023',151,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_278_2023',151,[15]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0151','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c278_2023_main_0151','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0151','doc_ocs_278_2023',paragraphs([151])).
contract_provenance_page('c278_2023_main_0151','doc_ocs_278_2023',pages([15])).
contract_source_unit('doc_ocs_278_2023',152,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',152,[15]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0152','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0152','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0152','doc_ocs_278_2023',paragraphs([152])).
contract_provenance_page('c278_2023_main_0152','doc_ocs_278_2023',pages([15])).
contract_source_unit('doc_ocs_278_2023',153,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou vazamento de dados pessoais deverá ser comunicado em prazo não superior a 24 horas ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_278_2023',153,[16]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0153','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou vazamento de dados pessoais deverá ser comunicado em prazo não superior a 24 horas ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c278_2023_main_0153','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0153','doc_ocs_278_2023',paragraphs([153])).
contract_provenance_page('c278_2023_main_0153','doc_ocs_278_2023',pages([16])).
contract_source_unit('doc_ocs_278_2023',154,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_278_2023',154,[16]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0154','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c278_2023_main_0154','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0154','doc_ocs_278_2023',paragraphs([154])).
contract_provenance_page('c278_2023_main_0154','doc_ocs_278_2023',pages([16])).
contract_source_unit('doc_ocs_278_2023',155,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_278_2023',155,[16]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0155','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c278_2023_main_0155','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0155','doc_ocs_278_2023',paragraphs([155])).
contract_provenance_page('c278_2023_main_0155','doc_ocs_278_2023',pages([16])).
contract_source_unit('doc_ocs_278_2023',156,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_278_2023',156,[16]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0156','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c278_2023_main_0156','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0156','doc_ocs_278_2023',paragraphs([156])).
contract_provenance_page('c278_2023_main_0156','doc_ocs_278_2023',pages([16])).
contract_source_unit('doc_ocs_278_2023',157,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_278_2023',157,[16]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0157','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c278_2023_main_0157','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0157','doc_ocs_278_2023',paragraphs([157])).
contract_provenance_page('c278_2023_main_0157','doc_ocs_278_2023',pages([16])).
contract_source_unit('doc_ocs_278_2023',158,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',158,[16]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0158','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0158','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0158','doc_ocs_278_2023',paragraphs([158])).
contract_provenance_page('c278_2023_main_0158','doc_ocs_278_2023',pages([16])).
contract_source_unit('doc_ocs_278_2023',159,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_278_2023',159,[17]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0159','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c278_2023_main_0159','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0159','doc_ocs_278_2023',paragraphs([159])).
contract_provenance_page('c278_2023_main_0159','doc_ocs_278_2023',pages([17])).
contract_source_unit('doc_ocs_278_2023',160,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_278_2023',160,[17]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0160','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c278_2023_main_0160','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0160','doc_ocs_278_2023',paragraphs([160])).
contract_provenance_page('c278_2023_main_0160','doc_ocs_278_2023',pages([17])).
contract_source_unit('doc_ocs_278_2023',161,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sétimo','A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e se dará exclusicamente para fins de execução do objeto contrato e entre empresas do mesmo grupo.').
contract_source_location('doc_ocs_278_2023',161,[17]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0161','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sétimo','A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e se dará exclusicamente para fins de execução do objeto contrato e entre empresas do mesmo grupo.').
clause_of('c278_2023_main_0161','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0161','doc_ocs_278_2023',paragraphs([161])).
contract_provenance_page('c278_2023_main_0161','doc_ocs_278_2023',pages([17])).
contract_source_unit('doc_ocs_278_2023',162,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_278_2023',162,[17]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0162','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c278_2023_main_0162','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0162','doc_ocs_278_2023',paragraphs([162])).
contract_provenance_page('c278_2023_main_0162','doc_ocs_278_2023',pages([17])).
contract_source_unit('doc_ocs_278_2023',163,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_278_2023',163,[17]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0163','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c278_2023_main_0163','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0163','doc_ocs_278_2023',paragraphs([163])).
contract_provenance_page('c278_2023_main_0163','doc_ocs_278_2023',pages([17])).
contract_source_unit('doc_ocs_278_2023',164,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Alexandre Goes Zattar, que atualmente exerce a função de coordenador de serviços a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_278_2023',164,[17]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0164','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Alexandre Goes Zattar, que atualmente exerce a função de coordenador de serviços a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c278_2023_main_0164','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0164','doc_ocs_278_2023',paragraphs([164])).
contract_provenance_page('c278_2023_main_0164','doc_ocs_278_2023',pages([17])).
contract_source_unit('doc_ocs_278_2023',165,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / III.','III. designar, como substituto do Gestor do Contrato, Antony Seabra de Medeiros, para atuar em sua eventual ausência;').
contract_source_location('doc_ocs_278_2023',165,[17]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0165','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / III.','III. designar, como substituto do Gestor do Contrato, Antony Seabra de Medeiros, para atuar em sua eventual ausência;').
clause_of('c278_2023_main_0165','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0165','doc_ocs_278_2023',paragraphs([165])).
contract_provenance_page('c278_2023_main_0165','doc_ocs_278_2023',pages([17])).
contract_source_unit('doc_ocs_278_2023',166,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_278_2023',166,[17]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0166','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c278_2023_main_0166','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0166','doc_ocs_278_2023',paragraphs([166])).
contract_provenance_page('c278_2023_main_0166','doc_ocs_278_2023',pages([17])).
contract_source_unit('doc_ocs_278_2023',167,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / V.','V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_278_2023',167,[17]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0167','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / V.','V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c278_2023_main_0167','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0167','doc_ocs_278_2023',paragraphs([167])).
contract_provenance_page('c278_2023_main_0167','doc_ocs_278_2023',pages([17])).
contract_source_unit('doc_ocs_278_2023',168,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VI.','VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_278_2023',168,[17]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0168','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VI.','VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c278_2023_main_0168','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0168','doc_ocs_278_2023',paragraphs([168])).
contract_provenance_page('c278_2023_main_0168','doc_ocs_278_2023',pages([17])).
contract_source_unit('doc_ocs_278_2023',169,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VII.','VII. comunicar ao CONTRATADO, por escrito:').
contract_source_location('doc_ocs_278_2023',169,[17]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0169','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VII.','VII. comunicar ao CONTRATADO, por escrito:').
clause_of('c278_2023_main_0169','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0169','doc_ocs_278_2023',paragraphs([169])).
contract_provenance_page('c278_2023_main_0169','doc_ocs_278_2023',pages([17])).
contract_source_unit('doc_ocs_278_2023',170,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_278_2023',170,[17]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0170','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c278_2023_main_0170','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0170','doc_ocs_278_2023',paragraphs([170])).
contract_provenance_page('c278_2023_main_0170','doc_ocs_278_2023',pages([17])).
contract_source_unit('doc_ocs_278_2023',171,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',171,[17]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0171','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0171','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0171','doc_ocs_278_2023',paragraphs([171])).
contract_provenance_page('c278_2023_main_0171','doc_ocs_278_2023',pages([17])).
contract_source_unit('doc_ocs_278_2023',172,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_278_2023',172,[18]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0172','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of('c278_2023_main_0172','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0172','doc_ocs_278_2023',paragraphs([172])).
contract_provenance_page('c278_2023_main_0172','doc_ocs_278_2023',pages([18])).
contract_source_unit('doc_ocs_278_2023',173,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_278_2023',173,[18]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0173','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c278_2023_main_0173','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0173','doc_ocs_278_2023',paragraphs([173])).
contract_provenance_page('c278_2023_main_0173','doc_ocs_278_2023',pages([18])).
contract_source_unit('doc_ocs_278_2023',174,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_278_2023',174,[18]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0174','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c278_2023_main_0174','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0174','doc_ocs_278_2023',paragraphs([174])).
contract_provenance_page('c278_2023_main_0174','doc_ocs_278_2023',pages([18])).
contract_source_unit('doc_ocs_278_2023',175,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_278_2023',175,[18]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0175','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c278_2023_main_0175','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0175','doc_ocs_278_2023',paragraphs([175])).
contract_provenance_page('c278_2023_main_0175','doc_ocs_278_2023',pages([18])).
contract_source_unit('doc_ocs_278_2023',176,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_278_2023',176,[18]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0176','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c278_2023_main_0176','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0176','doc_ocs_278_2023',paragraphs([176])).
contract_provenance_page('c278_2023_main_0176','doc_ocs_278_2023',pages([18])).
contract_source_unit('doc_ocs_278_2023',177,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_278_2023',177,[18]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0177','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c278_2023_main_0177','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0177','doc_ocs_278_2023',paragraphs([177])).
contract_provenance_page('c278_2023_main_0177','doc_ocs_278_2023',pages([18])).
contract_source_unit('doc_ocs_278_2023',178,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_278_2023',178,[18]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0178','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c278_2023_main_0178','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0178','doc_ocs_278_2023',paragraphs([178])).
contract_provenance_page('c278_2023_main_0178','doc_ocs_278_2023',pages([18])).
contract_source_unit('doc_ocs_278_2023',179,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES quanto à continuidade deste contrato, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_278_2023',179,[18]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0179','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES quanto à continuidade deste contrato, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c278_2023_main_0179','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0179','doc_ocs_278_2023',paragraphs([179])).
contract_provenance_page('c278_2023_main_0179','doc_ocs_278_2023',pages([18])).
contract_source_unit('doc_ocs_278_2023',180,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',180,[18]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0180','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0180','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0180','doc_ocs_278_2023',paragraphs([180])).
contract_provenance_page('c278_2023_main_0180','doc_ocs_278_2023',pages([18])).
contract_source_unit('doc_ocs_278_2023',181,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais, previstos no Termo de Referência.').
contract_source_location('doc_ocs_278_2023',181,[19]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0181','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais, previstos no Termo de Referência.').
clause_of('c278_2023_main_0181','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0181','doc_ocs_278_2023',paragraphs([181])).
contract_provenance_page('c278_2023_main_0181','doc_ocs_278_2023',pages([19])).
contract_source_unit('doc_ocs_278_2023',182,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_278_2023',182,[19]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0182','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c278_2023_main_0182','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0182','doc_ocs_278_2023',paragraphs([182])).
contract_provenance_page('c278_2023_main_0182','doc_ocs_278_2023',pages([19])).
contract_source_unit('doc_ocs_278_2023',183,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_278_2023',183,[19]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0183','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c278_2023_main_0183','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0183','doc_ocs_278_2023',paragraphs([183])).
contract_provenance_page('c278_2023_main_0183','doc_ocs_278_2023',pages([19])).
contract_source_unit('doc_ocs_278_2023',184,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_278_2023',184,[19]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0184','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c278_2023_main_0184','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0184','doc_ocs_278_2023',paragraphs([184])).
contract_provenance_page('c278_2023_main_0184','doc_ocs_278_2023',pages([19])).
contract_source_unit('doc_ocs_278_2023',185,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / I.','I. advertência;').
contract_source_location('doc_ocs_278_2023',185,[19]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0185','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / I.','I. advertência;').
clause_of('c278_2023_main_0185','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0185','doc_ocs_278_2023',paragraphs([185])).
contract_provenance_page('c278_2023_main_0185','doc_ocs_278_2023',pages([19])).
contract_source_unit('doc_ocs_278_2023',186,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_278_2023',186,[19]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0186','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c278_2023_main_0186','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0186','doc_ocs_278_2023',paragraphs([186])).
contract_provenance_page('c278_2023_main_0186','doc_ocs_278_2023',pages([19])).
contract_source_unit('doc_ocs_278_2023',187,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_278_2023',187,[19]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0187','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c278_2023_main_0187','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0187','doc_ocs_278_2023',paragraphs([187])).
contract_provenance_page('c278_2023_main_0187','doc_ocs_278_2023',pages([19])).
contract_source_unit('doc_ocs_278_2023',188,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_278_2023',188,[19]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0188','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c278_2023_main_0188','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0188','doc_ocs_278_2023',paragraphs([188])).
contract_provenance_page('c278_2023_main_0188','doc_ocs_278_2023',pages([19])).
contract_source_unit('doc_ocs_278_2023',189,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_278_2023',189,[19]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0189','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c278_2023_main_0189','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0189','doc_ocs_278_2023',paragraphs([189])).
contract_provenance_page('c278_2023_main_0189','doc_ocs_278_2023',pages([19])).
contract_source_unit('doc_ocs_278_2023',190,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_278_2023',190,[19]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0190','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c278_2023_main_0190','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0190','doc_ocs_278_2023',paragraphs([190])).
contract_provenance_page('c278_2023_main_0190','doc_ocs_278_2023',pages([19])).
contract_source_unit('doc_ocs_278_2023',191,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_278_2023',191,[19]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0191','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c278_2023_main_0191','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0191','doc_ocs_278_2023',paragraphs([191])).
contract_provenance_page('c278_2023_main_0191','doc_ocs_278_2023',pages([19])).
contract_source_unit('doc_ocs_278_2023',192,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e danos diretos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, sob esta contratação, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',192,[19]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0192','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e danos diretos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, sob esta contratação, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0192','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0192','doc_ocs_278_2023',paragraphs([192])).
contract_provenance_page('c278_2023_main_0192','doc_ocs_278_2023',pages([19])).
contract_source_unit('doc_ocs_278_2023',193,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_278_2023',193,[20]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0193','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c278_2023_main_0193','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0193','doc_ocs_278_2023',paragraphs([193])).
contract_provenance_page('c278_2023_main_0193','doc_ocs_278_2023',pages([20])).
contract_source_unit('doc_ocs_278_2023',194,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_278_2023',194,[20]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0194','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c278_2023_main_0194','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0194','doc_ocs_278_2023',paragraphs([194])).
contract_provenance_page('c278_2023_main_0194','doc_ocs_278_2023',pages([20])).
contract_source_unit('doc_ocs_278_2023',195,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_278_2023',195,[20]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0195','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c278_2023_main_0195','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0195','doc_ocs_278_2023',paragraphs([195])).
contract_provenance_page('c278_2023_main_0195','doc_ocs_278_2023',pages([20])).
contract_source_unit('doc_ocs_278_2023',196,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_278_2023',196,[20]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0196','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c278_2023_main_0196','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0196','doc_ocs_278_2023',paragraphs([196])).
contract_provenance_page('c278_2023_main_0196','doc_ocs_278_2023',pages([20])).
contract_source_unit('doc_ocs_278_2023',197,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_278_2023',197,[20]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0197','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c278_2023_main_0197','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0197','doc_ocs_278_2023',paragraphs([197])).
contract_provenance_page('c278_2023_main_0197','doc_ocs_278_2023',pages([20])).
contract_source_unit('doc_ocs_278_2023',198,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_278_2023',198,[20]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0198','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c278_2023_main_0198','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0198','doc_ocs_278_2023',paragraphs([198])).
contract_provenance_page('c278_2023_main_0198','doc_ocs_278_2023',pages([20])).
contract_source_unit('doc_ocs_278_2023',199,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Nono','As multas e demais penalidades previstas neste Contrato são independentes entre si, podendo ser aplicadas isoladamente ou cumulativamente, sendo que não deverão ultrapassar em sua totalidade o limite máximo de 20% (vinte por cento) do valor global do Contrato.').
contract_source_location('doc_ocs_278_2023',199,[20]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0199','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Nono','As multas e demais penalidades previstas neste Contrato são independentes entre si, podendo ser aplicadas isoladamente ou cumulativamente, sendo que não deverão ultrapassar em sua totalidade o limite máximo de 20% (vinte por cento) do valor global do Contrato.').
clause_of('c278_2023_main_0199','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0199','doc_ocs_278_2023',paragraphs([199])).
contract_provenance_page('c278_2023_main_0199','doc_ocs_278_2023',pages([20])).
contract_source_unit('doc_ocs_278_2023',200,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_278_2023',200,[20]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0200','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c278_2023_main_0200','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0200','doc_ocs_278_2023',paragraphs([200])).
contract_provenance_page('c278_2023_main_0200','doc_ocs_278_2023',pages([20])).
contract_source_unit('doc_ocs_278_2023',201,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_278_2023',201,[20]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0201','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c278_2023_main_0201','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0201','doc_ocs_278_2023',paragraphs([201])).
contract_provenance_page('c278_2023_main_0201','doc_ocs_278_2023',pages([20])).
contract_source_unit('doc_ocs_278_2023',202,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_278_2023',202,[20]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0202','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c278_2023_main_0202','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0202','doc_ocs_278_2023',paragraphs([202])).
contract_provenance_page('c278_2023_main_0202','doc_ocs_278_2023',pages([20])).
contract_source_unit('doc_ocs_278_2023',203,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_278_2023',203,[20]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0203','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c278_2023_main_0203','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0203','doc_ocs_278_2023',paragraphs([203])).
contract_provenance_page('c278_2023_main_0203','doc_ocs_278_2023',pages([20])).
contract_source_unit('doc_ocs_278_2023',204,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_278_2023',204,[20]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0204','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c278_2023_main_0204','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0204','doc_ocs_278_2023',paragraphs([204])).
contract_provenance_page('c278_2023_main_0204','doc_ocs_278_2023',pages([20])).
contract_source_unit('doc_ocs_278_2023',205,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',205,[20]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0205','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0205','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0205','doc_ocs_278_2023',paragraphs([205])).
contract_provenance_page('c278_2023_main_0205','doc_ocs_278_2023',pages([20])).
contract_source_unit('doc_ocs_278_2023',206,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_278_2023',206,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0206','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c278_2023_main_0206','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0206','doc_ocs_278_2023',paragraphs([206])).
contract_provenance_page('c278_2023_main_0206','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',207,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_278_2023',207,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0207','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c278_2023_main_0207','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0207','doc_ocs_278_2023',paragraphs([207])).
contract_provenance_page('c278_2023_main_0207','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',208,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / I.','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_278_2023',208,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0208','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / I.','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c278_2023_main_0208','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0208','doc_ocs_278_2023',paragraphs([208])).
contract_provenance_page('c278_2023_main_0208','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',209,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_278_2023',209,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0209','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c278_2023_main_0209','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0209','doc_ocs_278_2023',paragraphs([209])).
contract_provenance_page('c278_2023_main_0209','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',210,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_278_2023',210,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0210','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c278_2023_main_0210','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0210','doc_ocs_278_2023',paragraphs([210])).
contract_provenance_page('c278_2023_main_0210','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',211,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IV.','IV. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_278_2023',211,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0211','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IV.','IV. quando for decretada a falência do CONTRATADO;').
clause_of('c278_2023_main_0211','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0211','doc_ocs_278_2023',paragraphs([211])).
contract_provenance_page('c278_2023_main_0211','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',212,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / V.','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_278_2023',212,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0212','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / V.','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c278_2023_main_0212','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0212','doc_ocs_278_2023',paragraphs([212])).
contract_provenance_page('c278_2023_main_0212','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',213,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VI.','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_278_2023',213,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0213','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VI.','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c278_2023_main_0213','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0213','doc_ocs_278_2023',paragraphs([213])).
contract_provenance_page('c278_2023_main_0213','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',214,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VII.','VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_278_2023',214,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0214','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VII.','VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c278_2023_main_0214','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0214','doc_ocs_278_2023',paragraphs([214])).
contract_provenance_page('c278_2023_main_0214','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',215,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VIII.','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_278_2023',215,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0215','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VIII.','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c278_2023_main_0215','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0215','doc_ocs_278_2023',paragraphs([215])).
contract_provenance_page('c278_2023_main_0215','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',216,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IX.','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_278_2023',216,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0216','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IX.','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c278_2023_main_0216','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0216','doc_ocs_278_2023',paragraphs([216])).
contract_provenance_page('c278_2023_main_0216','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',217,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / X.','X. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_278_2023',217,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0217','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / X.','X. em razão da dissolução do CONTRATADO;').
clause_of('c278_2023_main_0217','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0217','doc_ocs_278_2023',paragraphs([217])).
contract_provenance_page('c278_2023_main_0217','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',218,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_278_2023',218,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0218','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c278_2023_main_0218','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0218','doc_ocs_278_2023',paragraphs([218])).
contract_provenance_page('c278_2023_main_0218','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',219,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_278_2023',219,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0219','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c278_2023_main_0219','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0219','doc_ocs_278_2023',paragraphs([219])).
contract_provenance_page('c278_2023_main_0219','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',220,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',220,[21]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0220','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0220','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0220','doc_ocs_278_2023',paragraphs([220])).
contract_provenance_page('c278_2023_main_0220','doc_ocs_278_2023',pages([21])).
contract_source_unit('doc_ocs_278_2023',221,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_278_2023',221,[22]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0221','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c278_2023_main_0221','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0221','doc_ocs_278_2023',paragraphs([221])).
contract_provenance_page('c278_2023_main_0221','doc_ocs_278_2023',pages([22])).
contract_source_unit('doc_ocs_278_2023',222,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_278_2023',222,[22]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0222','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c278_2023_main_0222','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0222','doc_ocs_278_2023',paragraphs([222])).
contract_provenance_page('c278_2023_main_0222','doc_ocs_278_2023',pages([22])).
contract_source_unit('doc_ocs_278_2023',223,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
contract_source_location('doc_ocs_278_2023',223,[22]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0223','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
clause_of('c278_2023_main_0223','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0223','doc_ocs_278_2023',paragraphs([223])).
contract_provenance_page('c278_2023_main_0223','doc_ocs_278_2023',pages([22])).
contract_source_unit('doc_ocs_278_2023',224,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_278_2023',224,[22]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0224','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c278_2023_main_0224','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0224','doc_ocs_278_2023',paragraphs([224])).
contract_provenance_page('c278_2023_main_0224','doc_ocs_278_2023',pages([22])).
contract_source_unit('doc_ocs_278_2023',225,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_278_2023',225,[22]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0225','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c278_2023_main_0225','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0225','doc_ocs_278_2023',paragraphs([225])).
contract_provenance_page('c278_2023_main_0225','doc_ocs_278_2023',pages([22])).
contract_source_unit('doc_ocs_278_2023',226,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_278_2023',226,[22]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0226','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c278_2023_main_0226','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0226','doc_ocs_278_2023',paragraphs([226])).
contract_provenance_page('c278_2023_main_0226','doc_ocs_278_2023',pages([22])).
contract_source_unit('doc_ocs_278_2023',227,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ ORACLE DO BRASIL SISTEMAS LTDA').
contract_source_location('doc_ocs_278_2023',227,[22]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0227','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ ORACLE DO BRASIL SISTEMAS LTDA').
clause_of('c278_2023_main_0227','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0227','doc_ocs_278_2023',paragraphs([227])).
contract_provenance_page('c278_2023_main_0227','doc_ocs_278_2023',pages([22])).
contract_source_unit('doc_ocs_278_2023',228,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas __________________________________ __________________________________ Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
contract_source_location('doc_ocs_278_2023',228,[22]).
contract_clause('contrato_ocs_278_2023','c278_2023_main_0228','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas __________________________________ __________________________________ Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil').
clause_of('c278_2023_main_0228','contrato_ocs_278_2023').
contract_provenance('c278_2023_main_0228','doc_ocs_278_2023',paragraphs([228])).
contract_provenance_page('c278_2023_main_0228','doc_ocs_278_2023',pages([22])).
et_source_paragraph('et_ocs_278_2023',1,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_278_2023',1,'preamble').
et_source_location('et_ocs_278_2023',1,pages([23])).
et_specification('et_ocs_278_2023',1,'oracle_database_software_support','documented_item','ANEXO I – TERMO DE REFERÊNCIA').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0001','preamble','ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c278_2023_et_0001','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0001','et_ocs_278_2023',paragraphs([1])).
et_provenance_page('c278_2023_et_0001','et_ocs_278_2023',pages([23])).
et_source_paragraph('et_ocs_278_2023',2,'1. OBJETO').
et_source_item('et_ocs_278_2023',2,'1').
et_source_location('et_ocs_278_2023',2,pages([24])).
et_specification('et_ocs_278_2023',2,'oracle_database_software_support','documented_item','1. OBJETO').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0002','1','1. OBJETO').
clause_of('c278_2023_et_0002','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0002','et_ocs_278_2023',paragraphs([2])).
et_provenance_page('c278_2023_et_0002','et_ocs_278_2023',pages([24])).
et_source_paragraph('et_ocs_278_2023',3,'1.1. Contratação direta, por inexigibilidade de licitação, da Oracle do Brasil Sistemas Ltda. Para prestação de serviços de suporte técnico com direito de atualização de versão de software para o Sistema Gerenciador de Banco de Dados (SGBD) composto pelos programas Oracle Database Enterprise Edition, Oracle Diagnostics Pack, Oracle Partitioning, Oracle Real Application Cluster e Oracle Tuning Pack na modalidade Premier Support, incluindo os serviços do Oracle Priority Support.').
et_source_item('et_ocs_278_2023',3,'1.1').
et_source_location('et_ocs_278_2023',3,pages([24])).
et_specification('et_ocs_278_2023',3,'oracle_database_software_support','documented_item','1.1. Contratação direta, por inexigibilidade de licitação, da Oracle do Brasil Sistemas Ltda. Para prestação de serviços de suporte técnico com direito de atualização de versão de software para o Sistema Gerenciador de Banco de Dados (SGBD) composto pelos programas Oracle Database Enterprise Edition, Oracle Diagnostics Pack, Oracle Partitioning, Oracle Real Application Cluster e Oracle Tuning Pack na modalidade Premier Support, incluindo os serviços do Oracle Priority Support.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0003','1.1','1.1. Contratação direta, por inexigibilidade de licitação, da Oracle do Brasil Sistemas Ltda. Para prestação de serviços de suporte técnico com direito de atualização de versão de software para o Sistema Gerenciador de Banco de Dados (SGBD) composto pelos programas Oracle Database Enterprise Edition, Oracle Diagnostics Pack, Oracle Partitioning, Oracle Real Application Cluster e Oracle Tuning Pack na modalidade Premier Support, incluindo os serviços do Oracle Priority Support.').
clause_of('c278_2023_et_0003','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0003','et_ocs_278_2023',paragraphs([3])).
et_provenance_page('c278_2023_et_0003','et_ocs_278_2023',pages([24])).
et_source_paragraph('et_ocs_278_2023',4,'2. DETALHAMENTO DO OBJETO').
et_source_item('et_ocs_278_2023',4,'2').
et_source_location('et_ocs_278_2023',4,pages([24])).
et_specification('et_ocs_278_2023',4,'oracle_database_software_support','documented_item','2. DETALHAMENTO DO OBJETO').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0004','2','2. DETALHAMENTO DO OBJETO').
clause_of('c278_2023_et_0004','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0004','et_ocs_278_2023',paragraphs([4])).
et_provenance_page('c278_2023_et_0004','et_ocs_278_2023',pages([24])).
et_source_paragraph('et_ocs_278_2023',5,'2.1. Os serviços acima relacionados deverão ser prestados considerando-se a seguinte quantidade de licenças dos softwares: Quantidade de Programa CSI Núcleos licenças Oracle Database Enterprise Edition 17634956 1032 516 Oracle Real Application Clusters 17634956 656 328 Oracle Partitioning 17634956 1032 516 Diagnostics Pack 17634956 1032 516 Oracle Tuning Pack 17634956 1032 516').
et_source_item('et_ocs_278_2023',5,'2.1').
et_source_location('et_ocs_278_2023',5,pages([24])).
et_specification('et_ocs_278_2023',5,'oracle_database_software_support','documented_item','2.1. Os serviços acima relacionados deverão ser prestados considerando-se a seguinte quantidade de licenças dos softwares: Quantidade de Programa CSI Núcleos licenças Oracle Database Enterprise Edition 17634956 1032 516 Oracle Real Application Clusters 17634956 656 328 Oracle Partitioning 17634956 1032 516 Diagnostics Pack 17634956 1032 516 Oracle Tuning Pack 17634956 1032 516').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0005','2.1','2.1. Os serviços acima relacionados deverão ser prestados considerando-se a seguinte quantidade de licenças dos softwares: Quantidade de Programa CSI Núcleos licenças Oracle Database Enterprise Edition 17634956 1032 516 Oracle Real Application Clusters 17634956 656 328 Oracle Partitioning 17634956 1032 516 Diagnostics Pack 17634956 1032 516 Oracle Tuning Pack 17634956 1032 516').
clause_of('c278_2023_et_0005','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0005','et_ocs_278_2023',paragraphs([5])).
et_provenance_page('c278_2023_et_0005','et_ocs_278_2023',pages([24])).
et_source_paragraph('et_ocs_278_2023',6,'2.2. As licenças adquiridas pelo BNDES no âmbito do Contrato OCS nº 212/2010 previam o uso ilimitado durante a vigência do respectivo Contrato (ULA – Unlimited License Agreement). A tabela acima considera o quantitativo de licenças após o término da vigência do Contrato OCS nº 212/2010, quando as licenças do BNDES foram certificadas e passaram a ser limitadas, e os quantitativos foram somados ao total de licenças atendidas pelo Contrato OCS nº 248/2010.').
et_source_item('et_ocs_278_2023',6,'2.2').
et_source_location('et_ocs_278_2023',6,pages([24])).
et_specification('et_ocs_278_2023',6,'oracle_database_software_support','documented_item','2.2. As licenças adquiridas pelo BNDES no âmbito do Contrato OCS nº 212/2010 previam o uso ilimitado durante a vigência do respectivo Contrato (ULA – Unlimited License Agreement). A tabela acima considera o quantitativo de licenças após o término da vigência do Contrato OCS nº 212/2010, quando as licenças do BNDES foram certificadas e passaram a ser limitadas, e os quantitativos foram somados ao total de licenças atendidas pelo Contrato OCS nº 248/2010.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0006','2.2','2.2. As licenças adquiridas pelo BNDES no âmbito do Contrato OCS nº 212/2010 previam o uso ilimitado durante a vigência do respectivo Contrato (ULA – Unlimited License Agreement). A tabela acima considera o quantitativo de licenças após o término da vigência do Contrato OCS nº 212/2010, quando as licenças do BNDES foram certificadas e passaram a ser limitadas, e os quantitativos foram somados ao total de licenças atendidas pelo Contrato OCS nº 248/2010.').
clause_of('c278_2023_et_0006','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0006','et_ocs_278_2023',paragraphs([6])).
et_provenance_page('c278_2023_et_0006','et_ocs_278_2023',pages([24])).
et_source_paragraph('et_ocs_278_2023',7,'2.3. O BNDES se reserva o direito de efetuar conexão dos produtos listados no item 2.1 com produtos de outros fornecedores, seja hardware ou software, Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT desde que tal iniciativa não implique incompatibilidade entre os produtos. A efetivação de tal medida não poderá, sob qualquer hipótese, servir de pretexto para a Contratada desobrigar-se da prestação do serviço de suporte técnico e de demais compromissos previstos no Contrato.').
et_source_item('et_ocs_278_2023',7,'2.3').
et_source_location('et_ocs_278_2023',7,pages([24,25])).
et_specification('et_ocs_278_2023',7,'oracle_database_software_support','documented_item','2.3. O BNDES se reserva o direito de efetuar conexão dos produtos listados no item 2.1 com produtos de outros fornecedores, seja hardware ou software, Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT desde que tal iniciativa não implique incompatibilidade entre os produtos. A efetivação de tal medida não poderá, sob qualquer hipótese, servir de pretexto para a Contratada desobrigar-se da prestação do serviço de suporte técnico e de demais compromissos previstos no Contrato.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0007','2.3','2.3. O BNDES se reserva o direito de efetuar conexão dos produtos listados no item 2.1 com produtos de outros fornecedores, seja hardware ou software, Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT desde que tal iniciativa não implique incompatibilidade entre os produtos. A efetivação de tal medida não poderá, sob qualquer hipótese, servir de pretexto para a Contratada desobrigar-se da prestação do serviço de suporte técnico e de demais compromissos previstos no Contrato.').
clause_of('c278_2023_et_0007','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0007','et_ocs_278_2023',paragraphs([7])).
et_provenance_page('c278_2023_et_0007','et_ocs_278_2023',pages([24,25])).
et_source_paragraph('et_ocs_278_2023',8,'2.4. O SERVIÇO DE SUPORTE TÉCNICO CONSISTE:').
et_source_item('et_ocs_278_2023',8,'2.4').
et_source_location('et_ocs_278_2023',8,pages([25])).
et_specification('et_ocs_278_2023',8,'oracle_database_software_support','documented_item','2.4. O SERVIÇO DE SUPORTE TÉCNICO CONSISTE:').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0008','2.4','2.4. O SERVIÇO DE SUPORTE TÉCNICO CONSISTE:').
clause_of('c278_2023_et_0008','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0008','et_ocs_278_2023',paragraphs([8])).
et_provenance_page('c278_2023_et_0008','et_ocs_278_2023',pages([25])).
et_source_paragraph('et_ocs_278_2023',9,'2.4.1. Todas as atividades necessárias para garantir a operação contínua dos softwares componentes da solução.').
et_source_item('et_ocs_278_2023',9,'2.4.1').
et_source_location('et_ocs_278_2023',9,pages([25])).
et_specification('et_ocs_278_2023',9,'oracle_database_software_support','documented_item','2.4.1. Todas as atividades necessárias para garantir a operação contínua dos softwares componentes da solução.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0009','2.4.1','2.4.1. Todas as atividades necessárias para garantir a operação contínua dos softwares componentes da solução.').
clause_of('c278_2023_et_0009','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0009','et_ocs_278_2023',paragraphs([9])).
et_provenance_page('c278_2023_et_0009','et_ocs_278_2023',pages([25])).
et_source_paragraph('et_ocs_278_2023',10,'2.4.2. Oracle Premier Support com Oracle Priority Support com o seguinte descritivo:').
et_source_item('et_ocs_278_2023',10,'2.4.2').
et_source_location('et_ocs_278_2023',10,pages([25])).
et_specification('et_ocs_278_2023',10,'oracle_database_software_support','documented_item','2.4.2. Oracle Premier Support com Oracle Priority Support com o seguinte descritivo:').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0010','2.4.2','2.4.2. Oracle Premier Support com Oracle Priority Support com o seguinte descritivo:').
clause_of('c278_2023_et_0010','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0010','et_ocs_278_2023',paragraphs([10])).
et_provenance_page('c278_2023_et_0010','et_ocs_278_2023',pages([25])).
et_source_paragraph('et_ocs_278_2023',11,'2.4.2.1. Deverá ser fornecido pela CONTRATADA m ponto de contato principal para garantir que todas as necessidades de suporte sejam atendidas de forma eficaz;').
et_source_item('et_ocs_278_2023',11,'2.4.2.1').
et_source_location('et_ocs_278_2023',11,pages([25])).
et_specification('et_ocs_278_2023',11,'oracle_database_software_support','documented_item','2.4.2.1. Deverá ser fornecido pela CONTRATADA m ponto de contato principal para garantir que todas as necessidades de suporte sejam atendidas de forma eficaz;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0011','2.4.2.1','2.4.2.1. Deverá ser fornecido pela CONTRATADA m ponto de contato principal para garantir que todas as necessidades de suporte sejam atendidas de forma eficaz;').
clause_of('c278_2023_et_0011','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0011','et_ocs_278_2023',paragraphs([11])).
et_provenance_page('c278_2023_et_0011','et_ocs_278_2023',pages([25])).
et_source_paragraph('et_ocs_278_2023',12,'2.4.2.2. Deverão ser providos os seguintes serviços:').
et_source_item('et_ocs_278_2023',12,'2.4.2.2').
et_source_location('et_ocs_278_2023',12,pages([25])).
et_specification('et_ocs_278_2023',12,'oracle_database_software_support','documented_item','2.4.2.2. Deverão ser providos os seguintes serviços:').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0012','2.4.2.2','2.4.2.2. Deverão ser providos os seguintes serviços:').
clause_of('c278_2023_et_0012','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0012','et_ocs_278_2023',paragraphs([12])).
et_provenance_page('c278_2023_et_0012','et_ocs_278_2023',pages([25])).
et_source_paragraph('et_ocs_278_2023',13,'2.4.2.2.1. Documentar os detalhes de contato dos principais contatos da Oracle, os seus contatos técnicos para o Suporte Premier Support da Oracle, a equipe de escalação para a gestão;').
et_source_item('et_ocs_278_2023',13,'2.4.2.2.1').
et_source_location('et_ocs_278_2023',13,pages([25])).
et_specification('et_ocs_278_2023',13,'oracle_database_software_support','documented_item','2.4.2.2.1. Documentar os detalhes de contato dos principais contatos da Oracle, os seus contatos técnicos para o Suporte Premier Support da Oracle, a equipe de escalação para a gestão;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0013','2.4.2.2.1','2.4.2.2.1. Documentar os detalhes de contato dos principais contatos da Oracle, os seus contatos técnicos para o Suporte Premier Support da Oracle, a equipe de escalação para a gestão;').
clause_of('c278_2023_et_0013','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0013','et_ocs_278_2023',paragraphs([13])).
et_provenance_page('c278_2023_et_0013','et_ocs_278_2023',pages([25])).
et_source_paragraph('et_ocs_278_2023',14,'2.4.2.2.2. Oferecer acesso a um portal da web específico para clientes a partir da assinatura do contrato.').
et_source_item('et_ocs_278_2023',14,'2.4.2.2.2').
et_source_location('et_ocs_278_2023',14,pages([25])).
et_specification('et_ocs_278_2023',14,'oracle_database_software_support','documented_item','2.4.2.2.2. Oferecer acesso a um portal da web específico para clientes a partir da assinatura do contrato.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0014','2.4.2.2.2','2.4.2.2.2. Oferecer acesso a um portal da web específico para clientes a partir da assinatura do contrato.').
clause_of('c278_2023_et_0014','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0014','et_ocs_278_2023',paragraphs([14])).
et_provenance_page('c278_2023_et_0014','et_ocs_278_2023',pages([25])).
et_source_paragraph('et_ocs_278_2023',15,'2.4.2.2.3. Rever todas as atividades dos Serviços de Suporte da Oracle, incluindo as atividades de solicitação de serviços (“SR’s”) referentes às solicitações de serviços individuais registradas por seus contatos de clientes. A revisão pode consistir em relatórios de status, próximos passos, se houver, e na revisão de suas prioridades da solicitação;').
et_source_item('et_ocs_278_2023',15,'2.4.2.2.3').
et_source_location('et_ocs_278_2023',15,pages([25])).
et_specification('et_ocs_278_2023',15,'oracle_database_software_support','documented_item','2.4.2.2.3. Rever todas as atividades dos Serviços de Suporte da Oracle, incluindo as atividades de solicitação de serviços (“SR’s”) referentes às solicitações de serviços individuais registradas por seus contatos de clientes. A revisão pode consistir em relatórios de status, próximos passos, se houver, e na revisão de suas prioridades da solicitação;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0015','2.4.2.2.3','2.4.2.2.3. Rever todas as atividades dos Serviços de Suporte da Oracle, incluindo as atividades de solicitação de serviços (“SR’s”) referentes às solicitações de serviços individuais registradas por seus contatos de clientes. A revisão pode consistir em relatórios de status, próximos passos, se houver, e na revisão de suas prioridades da solicitação;').
clause_of('c278_2023_et_0015','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0015','et_ocs_278_2023',paragraphs([15])).
et_provenance_page('c278_2023_et_0015','et_ocs_278_2023',pages([25])).
et_source_paragraph('et_ocs_278_2023',16,'2.4.2.2.4. Gestão, priorização e escalação da SR;').
et_source_item('et_ocs_278_2023',16,'2.4.2.2.4').
et_source_location('et_ocs_278_2023',16,pages([25])).
et_specification('et_ocs_278_2023',16,'oracle_database_software_support','documented_item','2.4.2.2.4. Gestão, priorização e escalação da SR;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0016','2.4.2.2.4','2.4.2.2.4. Gestão, priorização e escalação da SR;').
clause_of('c278_2023_et_0016','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0016','et_ocs_278_2023',paragraphs([16])).
et_provenance_page('c278_2023_et_0016','et_ocs_278_2023',pages([25])).
et_source_paragraph('et_ocs_278_2023',17,'2.4.2.2.5. Informar o status de suas SR’s, conforme solicitado;').
et_source_item('et_ocs_278_2023',17,'2.4.2.2.5').
et_source_location('et_ocs_278_2023',17,pages([25])).
et_specification('et_ocs_278_2023',17,'oracle_database_software_support','documented_item','2.4.2.2.5. Informar o status de suas SR’s, conforme solicitado;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0017','2.4.2.2.5','2.4.2.2.5. Informar o status de suas SR’s, conforme solicitado;').
clause_of('c278_2023_et_0017','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0017','et_ocs_278_2023',paragraphs([17])).
et_provenance_page('c278_2023_et_0017','et_ocs_278_2023',pages([25])).
et_source_paragraph('et_ocs_278_2023',18,'2.4.2.2.6. Facilitar a comunicação entre a Oracle e corpo técnico do BNDES;').
et_source_item('et_ocs_278_2023',18,'2.4.2.2.6').
et_source_location('et_ocs_278_2023',18,pages([25])).
et_specification('et_ocs_278_2023',18,'oracle_database_software_support','documented_item','2.4.2.2.6. Facilitar a comunicação entre a Oracle e corpo técnico do BNDES;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0018','2.4.2.2.6','2.4.2.2.6. Facilitar a comunicação entre a Oracle e corpo técnico do BNDES;').
clause_of('c278_2023_et_0018','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0018','et_ocs_278_2023',paragraphs([18])).
et_provenance_page('c278_2023_et_0018','et_ocs_278_2023',pages([25])).
et_source_paragraph('et_ocs_278_2023',19,'2.4.2.2.7. Informar, no que se refere aos serviços do suporte técnico, sobre alertas, lançamentos, atualizações de firmware e correções da Oracle relacionados com os produtos da Oracle, incluindo atualizações de correções críticas dentro do portal do fabricante.').
et_source_item('et_ocs_278_2023',19,'2.4.2.2.7').
et_source_location('et_ocs_278_2023',19,pages([25])).
et_specification('et_ocs_278_2023',19,'oracle_database_software_support','documented_item','2.4.2.2.7. Informar, no que se refere aos serviços do suporte técnico, sobre alertas, lançamentos, atualizações de firmware e correções da Oracle relacionados com os produtos da Oracle, incluindo atualizações de correções críticas dentro do portal do fabricante.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0019','2.4.2.2.7','2.4.2.2.7. Informar, no que se refere aos serviços do suporte técnico, sobre alertas, lançamentos, atualizações de firmware e correções da Oracle relacionados com os produtos da Oracle, incluindo atualizações de correções críticas dentro do portal do fabricante.').
clause_of('c278_2023_et_0019','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0019','et_ocs_278_2023',paragraphs([19])).
et_provenance_page('c278_2023_et_0019','et_ocs_278_2023',pages([25])).
et_source_paragraph('et_ocs_278_2023',20,'2.4.2.3. Resolução de dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades relacionadas a cada software Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT componentes da solução;').
et_source_item('et_ocs_278_2023',20,'2.4.2.3').
et_source_location('et_ocs_278_2023',20,pages([25,26])).
et_specification('et_ocs_278_2023',20,'oracle_database_software_support','documented_item','2.4.2.3. Resolução de dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades relacionadas a cada software Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT componentes da solução;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0020','2.4.2.3','2.4.2.3. Resolução de dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades relacionadas a cada software Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT componentes da solução;').
clause_of('c278_2023_et_0020','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0020','et_ocs_278_2023',paragraphs([20])).
et_provenance_page('c278_2023_et_0020','et_ocs_278_2023',pages([25,26])).
et_source_paragraph('et_ocs_278_2023',21,'2.4.2.4. Resolução de problemas de desempenho do ambiente; e').
et_source_item('et_ocs_278_2023',21,'2.4.2.4').
et_source_location('et_ocs_278_2023',21,pages([26])).
et_specification('et_ocs_278_2023',21,'oracle_database_software_support','documented_item','2.4.2.4. Resolução de problemas de desempenho do ambiente; e').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0021','2.4.2.4','2.4.2.4. Resolução de problemas de desempenho do ambiente; e').
clause_of('c278_2023_et_0021','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0021','et_ocs_278_2023',paragraphs([21])).
et_provenance_page('c278_2023_et_0021','et_ocs_278_2023',pages([26])).
et_source_paragraph('et_ocs_278_2023',22,'2.4.2.5. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades dos softwares que compõem a solução.').
et_source_item('et_ocs_278_2023',22,'2.4.2.5').
et_source_location('et_ocs_278_2023',22,pages([26])).
et_specification('et_ocs_278_2023',22,'oracle_database_software_support','documented_item','2.4.2.5. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades dos softwares que compõem a solução.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0022','2.4.2.5','2.4.2.5. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades dos softwares que compõem a solução.').
clause_of('c278_2023_et_0022','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0022','et_ocs_278_2023',paragraphs([22])).
et_provenance_page('c278_2023_et_0022','et_ocs_278_2023',pages([26])).
et_source_paragraph('et_ocs_278_2023',23,'2.4.3. O serviço de suporte técnico será prestado nas modalidades via Web e telefônica.').
et_source_item('et_ocs_278_2023',23,'2.4.3').
et_source_location('et_ocs_278_2023',23,pages([26])).
et_specification('et_ocs_278_2023',23,'oracle_database_software_support','documented_item','2.4.3. O serviço de suporte técnico será prestado nas modalidades via Web e telefônica.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0023','2.4.3','2.4.3. O serviço de suporte técnico será prestado nas modalidades via Web e telefônica.').
clause_of('c278_2023_et_0023','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0023','et_ocs_278_2023',paragraphs([23])).
et_provenance_page('c278_2023_et_0023','et_ocs_278_2023',pages([26])).
et_source_paragraph('et_ocs_278_2023',24,'2.4.4. O serviço de suporte técnico telefônico será prestado em idioma português do Brasil.').
et_source_item('et_ocs_278_2023',24,'2.4.4').
et_source_location('et_ocs_278_2023',24,pages([26])).
et_specification('et_ocs_278_2023',24,'oracle_database_software_support','documented_item','2.4.4. O serviço de suporte técnico telefônico será prestado em idioma português do Brasil.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0024','2.4.4','2.4.4. O serviço de suporte técnico telefônico será prestado em idioma português do Brasil.').
clause_of('c278_2023_et_0024','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0024','et_ocs_278_2023',paragraphs([24])).
et_provenance_page('c278_2023_et_0024','et_ocs_278_2023',pages([26])).
et_source_paragraph('et_ocs_278_2023',25,'2.4.5. O serviço de suporte técnico deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados), em ambas as modalidades.').
et_source_item('et_ocs_278_2023',25,'2.4.5').
et_source_location('et_ocs_278_2023',25,pages([26])).
et_specification('et_ocs_278_2023',25,'oracle_database_software_support','documented_item','2.4.5. O serviço de suporte técnico deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados), em ambas as modalidades.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0025','2.4.5','2.4.5. O serviço de suporte técnico deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados), em ambas as modalidades.').
clause_of('c278_2023_et_0025','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0025','et_ocs_278_2023',paragraphs([25])).
et_provenance_page('c278_2023_et_0025','et_ocs_278_2023',pages([26])).
et_source_paragraph('et_ocs_278_2023',26,'2.4.6. O BNDES deverá ser informado pela Contratada sobre a descoberta de erros no Sistema Gerenciador de Banco de Dados Oracle durante toda a vigência do Contrato. A descrição destes erros e seus possíveis impactos devem ser devidamente comunicados ao BNDES.').
et_source_item('et_ocs_278_2023',26,'2.4.6').
et_source_location('et_ocs_278_2023',26,pages([26])).
et_specification('et_ocs_278_2023',26,'oracle_database_software_support','documented_item','2.4.6. O BNDES deverá ser informado pela Contratada sobre a descoberta de erros no Sistema Gerenciador de Banco de Dados Oracle durante toda a vigência do Contrato. A descrição destes erros e seus possíveis impactos devem ser devidamente comunicados ao BNDES.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0026','2.4.6','2.4.6. O BNDES deverá ser informado pela Contratada sobre a descoberta de erros no Sistema Gerenciador de Banco de Dados Oracle durante toda a vigência do Contrato. A descrição destes erros e seus possíveis impactos devem ser devidamente comunicados ao BNDES.').
clause_of('c278_2023_et_0026','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0026','et_ocs_278_2023',paragraphs([26])).
et_provenance_page('c278_2023_et_0026','et_ocs_278_2023',pages([26])).
et_source_paragraph('et_ocs_278_2023',27,'2.4.7. A Contratada deverá garantir o funcionamento dos softwares componentes da solução e o fornecimento de novas versões pelo prazo de vigência do Contrato.').
et_source_item('et_ocs_278_2023',27,'2.4.7').
et_source_location('et_ocs_278_2023',27,pages([26])).
et_specification('et_ocs_278_2023',27,'oracle_database_software_support','documented_item','2.4.7. A Contratada deverá garantir o funcionamento dos softwares componentes da solução e o fornecimento de novas versões pelo prazo de vigência do Contrato.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0027','2.4.7','2.4.7. A Contratada deverá garantir o funcionamento dos softwares componentes da solução e o fornecimento de novas versões pelo prazo de vigência do Contrato.').
clause_of('c278_2023_et_0027','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0027','et_ocs_278_2023',paragraphs([27])).
et_provenance_page('c278_2023_et_0027','et_ocs_278_2023',pages([26])).
et_source_paragraph('et_ocs_278_2023',28,'2.4.8. Durante o prazo de vigência contratual todas as ocorrências verificadas no objeto contratado deverão ser atendidas pela Contratada sem ônus adicional para o BNDES.').
et_source_item('et_ocs_278_2023',28,'2.4.8').
et_source_location('et_ocs_278_2023',28,pages([26])).
et_specification('et_ocs_278_2023',28,'oracle_database_software_support','documented_item','2.4.8. Durante o prazo de vigência contratual todas as ocorrências verificadas no objeto contratado deverão ser atendidas pela Contratada sem ônus adicional para o BNDES.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0028','2.4.8','2.4.8. Durante o prazo de vigência contratual todas as ocorrências verificadas no objeto contratado deverão ser atendidas pela Contratada sem ônus adicional para o BNDES.').
clause_of('c278_2023_et_0028','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0028','et_ocs_278_2023',paragraphs([28])).
et_provenance_page('c278_2023_et_0028','et_ocs_278_2023',pages([26])).
et_source_paragraph('et_ocs_278_2023',29,'2.4.9. A Contratada deverá disponibilizar, através de um sistema de suporte técnico via Internet, as informações sobre patches de correção, com as respectivas plataformas suportadas, para todos os programas da Oracle listados no item 2.1. As correções lançadas (patches) deverão estar disponíveis para download no referido sistema de suporte via Internet.').
et_source_item('et_ocs_278_2023',29,'2.4.9').
et_source_location('et_ocs_278_2023',29,pages([26])).
et_specification('et_ocs_278_2023',29,'oracle_database_software_support','documented_item','2.4.9. A Contratada deverá disponibilizar, através de um sistema de suporte técnico via Internet, as informações sobre patches de correção, com as respectivas plataformas suportadas, para todos os programas da Oracle listados no item 2.1. As correções lançadas (patches) deverão estar disponíveis para download no referido sistema de suporte via Internet.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0029','2.4.9','2.4.9. A Contratada deverá disponibilizar, através de um sistema de suporte técnico via Internet, as informações sobre patches de correção, com as respectivas plataformas suportadas, para todos os programas da Oracle listados no item 2.1. As correções lançadas (patches) deverão estar disponíveis para download no referido sistema de suporte via Internet.').
clause_of('c278_2023_et_0029','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0029','et_ocs_278_2023',paragraphs([29])).
et_provenance_page('c278_2023_et_0029','et_ocs_278_2023',pages([26])).
et_source_paragraph('et_ocs_278_2023',30,'2.4.10. A Contratada também deverá comunicar e disponibilizar, através do sistema de suporte técnico via Internet mencionado no item anterior, o lançamento de versões de produtos, com as respectivas plataformas suportadas, para todos os programas da Oracle listados no item 2.1. As versões lançadas deverão estar disponíveis para download no referido sistema de suporte via Internet.').
et_source_item('et_ocs_278_2023',30,'2.4.10').
et_source_location('et_ocs_278_2023',30,pages([26])).
et_specification('et_ocs_278_2023',30,'oracle_database_software_support','documented_item','2.4.10. A Contratada também deverá comunicar e disponibilizar, através do sistema de suporte técnico via Internet mencionado no item anterior, o lançamento de versões de produtos, com as respectivas plataformas suportadas, para todos os programas da Oracle listados no item 2.1. As versões lançadas deverão estar disponíveis para download no referido sistema de suporte via Internet.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0030','2.4.10','2.4.10. A Contratada também deverá comunicar e disponibilizar, através do sistema de suporte técnico via Internet mencionado no item anterior, o lançamento de versões de produtos, com as respectivas plataformas suportadas, para todos os programas da Oracle listados no item 2.1. As versões lançadas deverão estar disponíveis para download no referido sistema de suporte via Internet.').
clause_of('c278_2023_et_0030','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0030','et_ocs_278_2023',paragraphs([30])).
et_provenance_page('c278_2023_et_0030','et_ocs_278_2023',pages([26])).
et_source_paragraph('et_ocs_278_2023',31,'2.4.11. O BNDES deverá ter como opção executar ou não as atualizações de softwares disponibilizadas. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
et_source_item('et_ocs_278_2023',31,'2.4.11').
et_source_location('et_ocs_278_2023',31,pages([26])).
et_specification('et_ocs_278_2023',31,'oracle_database_software_support','documented_item','2.4.11. O BNDES deverá ter como opção executar ou não as atualizações de softwares disponibilizadas. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0031','2.4.11','2.4.11. O BNDES deverá ter como opção executar ou não as atualizações de softwares disponibilizadas. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
clause_of('c278_2023_et_0031','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0031','et_ocs_278_2023',paragraphs([31])).
et_provenance_page('c278_2023_et_0031','et_ocs_278_2023',pages([26])).
et_source_paragraph('et_ocs_278_2023',32,'2.4.12. Ao final do prazo de vigência contratual, o BNDES terá as licenças de uso dos softwares componentes da solução por tempo indeterminado, na última versão disponível quando do término do Contrato.').
et_source_item('et_ocs_278_2023',32,'2.4.12').
et_source_location('et_ocs_278_2023',32,pages([27])).
et_specification('et_ocs_278_2023',32,'oracle_database_software_support','documented_item','2.4.12. Ao final do prazo de vigência contratual, o BNDES terá as licenças de uso dos softwares componentes da solução por tempo indeterminado, na última versão disponível quando do término do Contrato.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0032','2.4.12','2.4.12. Ao final do prazo de vigência contratual, o BNDES terá as licenças de uso dos softwares componentes da solução por tempo indeterminado, na última versão disponível quando do término do Contrato.').
clause_of('c278_2023_et_0032','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0032','et_ocs_278_2023',paragraphs([32])).
et_provenance_page('c278_2023_et_0032','et_ocs_278_2023',pages([27])).
et_source_paragraph('et_ocs_278_2023',33,'2.4.13. A Contratada deverá disponibilizar ao BNDES estrutura de pesquisa em base de conhecimento de solução de problemas e documentos técnicos.').
et_source_item('et_ocs_278_2023',33,'2.4.13').
et_source_location('et_ocs_278_2023',33,pages([27])).
et_specification('et_ocs_278_2023',33,'oracle_database_software_support','documented_item','2.4.13. A Contratada deverá disponibilizar ao BNDES estrutura de pesquisa em base de conhecimento de solução de problemas e documentos técnicos.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0033','2.4.13','2.4.13. A Contratada deverá disponibilizar ao BNDES estrutura de pesquisa em base de conhecimento de solução de problemas e documentos técnicos.').
clause_of('c278_2023_et_0033','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0033','et_ocs_278_2023',paragraphs([33])).
et_provenance_page('c278_2023_et_0033','et_ocs_278_2023',pages([27])).
et_source_paragraph('et_ocs_278_2023',34,'2.4.14. O BNDES poderá efetuar um número ilimitado de chamados de suporte técnico durante a vigência do contrato para suprir suas necessidades de utilização do Sistema Gerenciador do Banco de Dados.').
et_source_item('et_ocs_278_2023',34,'2.4.14').
et_source_location('et_ocs_278_2023',34,pages([27])).
et_specification('et_ocs_278_2023',34,'oracle_database_software_support','documented_item','2.4.14. O BNDES poderá efetuar um número ilimitado de chamados de suporte técnico durante a vigência do contrato para suprir suas necessidades de utilização do Sistema Gerenciador do Banco de Dados.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0034','2.4.14','2.4.14. O BNDES poderá efetuar um número ilimitado de chamados de suporte técnico durante a vigência do contrato para suprir suas necessidades de utilização do Sistema Gerenciador do Banco de Dados.').
clause_of('c278_2023_et_0034','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0034','et_ocs_278_2023',paragraphs([34])).
et_provenance_page('c278_2023_et_0034','et_ocs_278_2023',pages([27])).
et_source_paragraph('et_ocs_278_2023',35,'2.4.15. A Contratada deverá fornecer ao BNDES um número de telefone que possibilite ligações gratuitas para sua central de suporte técnico (tipo 0800), para fins de abertura e acompanhamento de chamados.').
et_source_item('et_ocs_278_2023',35,'2.4.15').
et_source_location('et_ocs_278_2023',35,pages([27])).
et_specification('et_ocs_278_2023',35,'oracle_database_software_support','documented_item','2.4.15. A Contratada deverá fornecer ao BNDES um número de telefone que possibilite ligações gratuitas para sua central de suporte técnico (tipo 0800), para fins de abertura e acompanhamento de chamados.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0035','2.4.15','2.4.15. A Contratada deverá fornecer ao BNDES um número de telefone que possibilite ligações gratuitas para sua central de suporte técnico (tipo 0800), para fins de abertura e acompanhamento de chamados.').
clause_of('c278_2023_et_0035','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0035','et_ocs_278_2023',paragraphs([35])).
et_provenance_page('c278_2023_et_0035','et_ocs_278_2023',pages([27])).
et_source_paragraph('et_ocs_278_2023',36,'2.4.16. A Contratada deverá fornecer um conjunto mínimo de 12 identificadores e respectivas senhas de acesso para pessoas autorizadas a abrir e acompanhar os chamados de suporte.').
et_source_item('et_ocs_278_2023',36,'2.4.16').
et_source_location('et_ocs_278_2023',36,pages([27])).
et_specification('et_ocs_278_2023',36,'oracle_database_software_support','documented_item','2.4.16. A Contratada deverá fornecer um conjunto mínimo de 12 identificadores e respectivas senhas de acesso para pessoas autorizadas a abrir e acompanhar os chamados de suporte.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0036','2.4.16','2.4.16. A Contratada deverá fornecer um conjunto mínimo de 12 identificadores e respectivas senhas de acesso para pessoas autorizadas a abrir e acompanhar os chamados de suporte.').
clause_of('c278_2023_et_0036','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0036','et_ocs_278_2023',paragraphs([36])).
et_provenance_page('c278_2023_et_0036','et_ocs_278_2023',pages([27])).
et_source_paragraph('et_ocs_278_2023',37,'2.4.17. Ao final da abertura de cada atendimento, a Contratada deverá emitir um registro do chamado técnico contendo no mínimo:').
et_source_item('et_ocs_278_2023',37,'2.4.17').
et_source_location('et_ocs_278_2023',37,pages([27])).
et_specification('et_ocs_278_2023',37,'oracle_database_software_support','documented_item','2.4.17. Ao final da abertura de cada atendimento, a Contratada deverá emitir um registro do chamado técnico contendo no mínimo:').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0037','2.4.17','2.4.17. Ao final da abertura de cada atendimento, a Contratada deverá emitir um registro do chamado técnico contendo no mínimo:').
clause_of('c278_2023_et_0037','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0037','et_ocs_278_2023',paragraphs([37])).
et_provenance_page('c278_2023_et_0037','et_ocs_278_2023',pages([27])).
et_source_paragraph('et_ocs_278_2023',38,'2.4.17.1. Número do chamado;').
et_source_item('et_ocs_278_2023',38,'2.4.17.1').
et_source_location('et_ocs_278_2023',38,pages([27])).
et_specification('et_ocs_278_2023',38,'oracle_database_software_support','documented_item','2.4.17.1. Número do chamado;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0038','2.4.17.1','2.4.17.1. Número do chamado;').
clause_of('c278_2023_et_0038','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0038','et_ocs_278_2023',paragraphs([38])).
et_provenance_page('c278_2023_et_0038','et_ocs_278_2023',pages([27])).
et_source_paragraph('et_ocs_278_2023',39,'2.4.17.2. Data e hora do chamado;').
et_source_item('et_ocs_278_2023',39,'2.4.17.2').
et_source_location('et_ocs_278_2023',39,pages([27])).
et_specification('et_ocs_278_2023',39,'oracle_database_software_support','documented_item','2.4.17.2. Data e hora do chamado;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0039','2.4.17.2','2.4.17.2. Data e hora do chamado;').
clause_of('c278_2023_et_0039','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0039','et_ocs_278_2023',paragraphs([39])).
et_provenance_page('c278_2023_et_0039','et_ocs_278_2023',pages([27])).
et_source_paragraph('et_ocs_278_2023',40,'2.4.17.3. Severidade do erro.').
et_source_item('et_ocs_278_2023',40,'2.4.17.3').
et_source_location('et_ocs_278_2023',40,pages([27])).
et_specification('et_ocs_278_2023',40,'oracle_database_software_support','documented_item','2.4.17.3. Severidade do erro.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0040','2.4.17.3','2.4.17.3. Severidade do erro.').
clause_of('c278_2023_et_0040','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0040','et_ocs_278_2023',paragraphs([40])).
et_provenance_page('c278_2023_et_0040','et_ocs_278_2023',pages([27])).
et_source_paragraph('et_ocs_278_2023',41,'2.4.18. Ao abrir um chamado, o BNDES poderá classificá-lo em 4 (quatro) níveis de severidade:').
et_source_item('et_ocs_278_2023',41,'2.4.18').
et_source_location('et_ocs_278_2023',41,pages([27])).
et_specification('et_ocs_278_2023',41,'oracle_database_software_support','documented_item','2.4.18. Ao abrir um chamado, o BNDES poderá classificá-lo em 4 (quatro) níveis de severidade:').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0041','2.4.18','2.4.18. Ao abrir um chamado, o BNDES poderá classificá-lo em 4 (quatro) níveis de severidade:').
clause_of('c278_2023_et_0041','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0041','et_ocs_278_2023',paragraphs([41])).
et_provenance_page('c278_2023_et_0041','et_ocs_278_2023',pages([27])).
et_source_paragraph('et_ocs_278_2023',42,'2.4.18.1. Severidade 1 – Interrupção Crítica - O uso em produção do SGBD é paralisado ou está severamente impactado de tal forma que é impossível continuar trabalhando de forma razoável. A operação passa a ser crítica para o negócio e a situação constitui uma emergência. Um problema com severidade 1 pode possuir uma ou mais das seguintes características: informação corrompida; uma função crítica documentada não está disponível; o SGBD se desliga, causando demoras inaceitáveis ou indefinidas para recursos ou respostas; o SGBD falha repetidamente, após tentativas de reinicialização.').
et_source_item('et_ocs_278_2023',42,'2.4.18.1').
et_source_location('et_ocs_278_2023',42,pages([27])).
et_specification('et_ocs_278_2023',42,'oracle_database_software_support','documented_item','2.4.18.1. Severidade 1 – Interrupção Crítica - O uso em produção do SGBD é paralisado ou está severamente impactado de tal forma que é impossível continuar trabalhando de forma razoável. A operação passa a ser crítica para o negócio e a situação constitui uma emergência. Um problema com severidade 1 pode possuir uma ou mais das seguintes características: informação corrompida; uma função crítica documentada não está disponível; o SGBD se desliga, causando demoras inaceitáveis ou indefinidas para recursos ou respostas; o SGBD falha repetidamente, após tentativas de reinicialização.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0042','2.4.18.1','2.4.18.1. Severidade 1 – Interrupção Crítica - O uso em produção do SGBD é paralisado ou está severamente impactado de tal forma que é impossível continuar trabalhando de forma razoável. A operação passa a ser crítica para o negócio e a situação constitui uma emergência. Um problema com severidade 1 pode possuir uma ou mais das seguintes características: informação corrompida; uma função crítica documentada não está disponível; o SGBD se desliga, causando demoras inaceitáveis ou indefinidas para recursos ou respostas; o SGBD falha repetidamente, após tentativas de reinicialização.').
clause_of('c278_2023_et_0042','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0042','et_ocs_278_2023',paragraphs([42])).
et_provenance_page('c278_2023_et_0042','et_ocs_278_2023',pages([27])).
et_source_paragraph('et_ocs_278_2023',43,'2.4.18.2. Severidade 2 – Redução Significativa - O problema causa uma grave perda de funcionalidade. Não está disponível nenhuma alternativa ou workaround (solução de contorno), no entanto, a operação pode continuar de modo restrito.').
et_source_item('et_ocs_278_2023',43,'2.4.18.2').
et_source_location('et_ocs_278_2023',43,pages([27])).
et_specification('et_ocs_278_2023',43,'oracle_database_software_support','documented_item','2.4.18.2. Severidade 2 – Redução Significativa - O problema causa uma grave perda de funcionalidade. Não está disponível nenhuma alternativa ou workaround (solução de contorno), no entanto, a operação pode continuar de modo restrito.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0043','2.4.18.2','2.4.18.2. Severidade 2 – Redução Significativa - O problema causa uma grave perda de funcionalidade. Não está disponível nenhuma alternativa ou workaround (solução de contorno), no entanto, a operação pode continuar de modo restrito.').
clause_of('c278_2023_et_0043','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0043','et_ocs_278_2023',paragraphs([43])).
et_provenance_page('c278_2023_et_0043','et_ocs_278_2023',pages([27])).
et_source_paragraph('et_ocs_278_2023',44,'2.4.18.3. Severidade 3 – Problema Técnico - O problema causa uma Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT pequena perda do serviço. O impacto é uma inconveniência, a qual pode exigir uma alternativa ou um workaround para restaurar as funcionalidades.').
et_source_item('et_ocs_278_2023',44,'2.4.18.3').
et_source_location('et_ocs_278_2023',44,pages([27,28])).
et_specification('et_ocs_278_2023',44,'oracle_database_software_support','documented_item','2.4.18.3. Severidade 3 – Problema Técnico - O problema causa uma Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT pequena perda do serviço. O impacto é uma inconveniência, a qual pode exigir uma alternativa ou um workaround para restaurar as funcionalidades.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0044','2.4.18.3','2.4.18.3. Severidade 3 – Problema Técnico - O problema causa uma Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT pequena perda do serviço. O impacto é uma inconveniência, a qual pode exigir uma alternativa ou um workaround para restaurar as funcionalidades.').
clause_of('c278_2023_et_0044','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0044','et_ocs_278_2023',paragraphs([44])).
et_provenance_page('c278_2023_et_0044','et_ocs_278_2023',pages([27,28])).
et_source_paragraph('et_ocs_278_2023',45,'2.4.18.4. Severidade 4 – Orientação Geral - O problema não causa nenhuma perda de funcionalidade, nem impede a operação dos sistemas. Os chamados podem tratar de requisição de informações, melhorias ou esclarecimentos relativos à documentação sem impacto na operação do SGBD.').
et_source_item('et_ocs_278_2023',45,'2.4.18.4').
et_source_location('et_ocs_278_2023',45,pages([28])).
et_specification('et_ocs_278_2023',45,'oracle_database_software_support','documented_item','2.4.18.4. Severidade 4 – Orientação Geral - O problema não causa nenhuma perda de funcionalidade, nem impede a operação dos sistemas. Os chamados podem tratar de requisição de informações, melhorias ou esclarecimentos relativos à documentação sem impacto na operação do SGBD.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0045','2.4.18.4','2.4.18.4. Severidade 4 – Orientação Geral - O problema não causa nenhuma perda de funcionalidade, nem impede a operação dos sistemas. Os chamados podem tratar de requisição de informações, melhorias ou esclarecimentos relativos à documentação sem impacto na operação do SGBD.').
clause_of('c278_2023_et_0045','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0045','et_ocs_278_2023',paragraphs([45])).
et_provenance_page('c278_2023_et_0045','et_ocs_278_2023',pages([28])).
et_source_paragraph('et_ocs_278_2023',46,'2.4.19. O direito de atualização de versão de software consiste em fornecer: a) Atualizações de programas, correções, alertas de segurança e atualizações críticas de patches; b) Atualizações fiscais, legais e reguladoras; c) Scripts de atualização; e d) Versões principais de produtos e tecnologias, o que inclui: versões de manutenção geral, versões de funcionalidade escolhidas e atualizações de documentação.').
et_source_item('et_ocs_278_2023',46,'2.4.19').
et_source_location('et_ocs_278_2023',46,pages([28])).
et_specification('et_ocs_278_2023',46,'oracle_database_software_support','documented_item','2.4.19. O direito de atualização de versão de software consiste em fornecer: a) Atualizações de programas, correções, alertas de segurança e atualizações críticas de patches; b) Atualizações fiscais, legais e reguladoras; c) Scripts de atualização; e d) Versões principais de produtos e tecnologias, o que inclui: versões de manutenção geral, versões de funcionalidade escolhidas e atualizações de documentação.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0046','2.4.19','2.4.19. O direito de atualização de versão de software consiste em fornecer: a) Atualizações de programas, correções, alertas de segurança e atualizações críticas de patches; b) Atualizações fiscais, legais e reguladoras; c) Scripts de atualização; e d) Versões principais de produtos e tecnologias, o que inclui: versões de manutenção geral, versões de funcionalidade escolhidas e atualizações de documentação.').
clause_of('c278_2023_et_0046','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0046','et_ocs_278_2023',paragraphs([46])).
et_provenance_page('c278_2023_et_0046','et_ocs_278_2023',pages([28])).
et_source_paragraph('et_ocs_278_2023',47,'3. GARANTIA DO SERVIÇO').
et_source_item('et_ocs_278_2023',47,'3').
et_source_location('et_ocs_278_2023',47,pages([28])).
et_specification('et_ocs_278_2023',47,'oracle_database_software_support','documented_item','3. GARANTIA DO SERVIÇO').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0047','3','3. GARANTIA DO SERVIÇO').
clause_of('c278_2023_et_0047','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0047','et_ocs_278_2023',paragraphs([47])).
et_provenance_page('c278_2023_et_0047','et_ocs_278_2023',pages([28])).
et_source_paragraph('et_ocs_278_2023',48,'3.1. A Contratada dará garantia de 90 (noventa) dias, nos termos do contrato e seus anexos.').
et_source_item('et_ocs_278_2023',48,'3.1').
et_source_location('et_ocs_278_2023',48,pages([28])).
et_specification('et_ocs_278_2023',48,'oracle_database_software_support','documented_item','3.1. A Contratada dará garantia de 90 (noventa) dias, nos termos do contrato e seus anexos.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0048','3.1','3.1. A Contratada dará garantia de 90 (noventa) dias, nos termos do contrato e seus anexos.').
clause_of('c278_2023_et_0048','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0048','et_ocs_278_2023',paragraphs([48])).
et_provenance_page('c278_2023_et_0048','et_ocs_278_2023',pages([28])).
et_source_paragraph('et_ocs_278_2023',49,'4. NÍVEIS DE SERVIÇO').
et_source_item('et_ocs_278_2023',49,'4').
et_source_location('et_ocs_278_2023',49,pages([28])).
et_specification('et_ocs_278_2023',49,'oracle_database_software_support','documented_item','4. NÍVEIS DE SERVIÇO').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0049','4','4. NÍVEIS DE SERVIÇO').
clause_of('c278_2023_et_0049','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0049','et_ocs_278_2023',paragraphs([49])).
et_provenance_page('c278_2023_et_0049','et_ocs_278_2023',pages([28])).
et_source_paragraph('et_ocs_278_2023',50,'4.1. A Contratada deverá respeitar os seguintes níveis mínimos de serviço para o suporte técnico (item 1.1): Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT Severidade Nível de Serviço 1 90% das solicitações de serviços deverão ser respondidas dentro de 1 hora, com disponibilidade 24x7. 2 90% das solicitações de serviços deverão ser respondidas dentro de 2 horas e 30 minutos. 3 90% das solicitações de serviços deverão ser respondidas até no próximo dia útil. 4 90% das solicitações de serviços deverão ser respondidas até no próximo dia útil.').
et_source_item('et_ocs_278_2023',50,'4.1').
et_source_location('et_ocs_278_2023',50,pages([28,29])).
et_specification('et_ocs_278_2023',50,'oracle_database_software_support','documented_item','4.1. A Contratada deverá respeitar os seguintes níveis mínimos de serviço para o suporte técnico (item 1.1): Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT Severidade Nível de Serviço 1 90% das solicitações de serviços deverão ser respondidas dentro de 1 hora, com disponibilidade 24x7. 2 90% das solicitações de serviços deverão ser respondidas dentro de 2 horas e 30 minutos. 3 90% das solicitações de serviços deverão ser respondidas até no próximo dia útil. 4 90% das solicitações de serviços deverão ser respondidas até no próximo dia útil.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0050','4.1','4.1. A Contratada deverá respeitar os seguintes níveis mínimos de serviço para o suporte técnico (item 1.1): Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT Severidade Nível de Serviço 1 90% das solicitações de serviços deverão ser respondidas dentro de 1 hora, com disponibilidade 24x7. 2 90% das solicitações de serviços deverão ser respondidas dentro de 2 horas e 30 minutos. 3 90% das solicitações de serviços deverão ser respondidas até no próximo dia útil. 4 90% das solicitações de serviços deverão ser respondidas até no próximo dia útil.').
clause_of('c278_2023_et_0050','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0050','et_ocs_278_2023',paragraphs([50])).
et_provenance_page('c278_2023_et_0050','et_ocs_278_2023',pages([28,29])).
et_source_paragraph('et_ocs_278_2023',51,'5. AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_278_2023',51,'5').
et_source_location('et_ocs_278_2023',51,pages([29])).
et_specification('et_ocs_278_2023',51,'oracle_database_software_support','documented_item','5. AJUSTES DE PAGAMENTO').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0051','5','5. AJUSTES DE PAGAMENTO').
clause_of('c278_2023_et_0051','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0051','et_ocs_278_2023',paragraphs([51])).
et_provenance_page('c278_2023_et_0051','et_ocs_278_2023',pages([29])).
et_source_paragraph('et_ocs_278_2023',52,'5.1. O Contratado deverá garantir os Níveis Mínimos de Serviço definidos, providenciando a apuração mensal desses níveis e sua apresentação detalhada, em um relatório, apresentado até o 10º (décimo) dia útil do mês seguinte para análise e validação do BNDES durante a prestação do serviço, definidos no item 4.').
et_source_item('et_ocs_278_2023',52,'5.1').
et_source_location('et_ocs_278_2023',52,pages([29])).
et_specification('et_ocs_278_2023',52,'oracle_database_software_support','documented_item','5.1. O Contratado deverá garantir os Níveis Mínimos de Serviço definidos, providenciando a apuração mensal desses níveis e sua apresentação detalhada, em um relatório, apresentado até o 10º (décimo) dia útil do mês seguinte para análise e validação do BNDES durante a prestação do serviço, definidos no item 4.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0052','5.1','5.1. O Contratado deverá garantir os Níveis Mínimos de Serviço definidos, providenciando a apuração mensal desses níveis e sua apresentação detalhada, em um relatório, apresentado até o 10º (décimo) dia útil do mês seguinte para análise e validação do BNDES durante a prestação do serviço, definidos no item 4.').
clause_of('c278_2023_et_0052','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0052','et_ocs_278_2023',paragraphs([52])).
et_provenance_page('c278_2023_et_0052','et_ocs_278_2023',pages([29])).
et_source_paragraph('et_ocs_278_2023',53,'5.2. Na hipótese de a Contratada deixar de garantir os níveis de serviço previstos no item acima, por problemas alheios ao BNDES, ficará sujeita à aplicação de ajuste na fatura mensal, calculado sobre o valor da mesma.').
et_source_item('et_ocs_278_2023',53,'5.2').
et_source_location('et_ocs_278_2023',53,pages([29])).
et_specification('et_ocs_278_2023',53,'oracle_database_software_support','documented_item','5.2. Na hipótese de a Contratada deixar de garantir os níveis de serviço previstos no item acima, por problemas alheios ao BNDES, ficará sujeita à aplicação de ajuste na fatura mensal, calculado sobre o valor da mesma.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0053','5.2','5.2. Na hipótese de a Contratada deixar de garantir os níveis de serviço previstos no item acima, por problemas alheios ao BNDES, ficará sujeita à aplicação de ajuste na fatura mensal, calculado sobre o valor da mesma.').
clause_of('c278_2023_et_0053','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0053','et_ocs_278_2023',paragraphs([53])).
et_provenance_page('c278_2023_et_0053','et_ocs_278_2023',pages([29])).
et_source_paragraph('et_ocs_278_2023',54,'5.3. Tal ajuste será calculado através da aplicação de desconto de 0,25% (vinte e cinco décimos por cento) sobre a fatura mensal para cada meia hora de atraso.').
et_source_item('et_ocs_278_2023',54,'5.3').
et_source_location('et_ocs_278_2023',54,pages([29])).
et_specification('et_ocs_278_2023',54,'oracle_database_software_support','documented_item','5.3. Tal ajuste será calculado através da aplicação de desconto de 0,25% (vinte e cinco décimos por cento) sobre a fatura mensal para cada meia hora de atraso.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0054','5.3','5.3. Tal ajuste será calculado através da aplicação de desconto de 0,25% (vinte e cinco décimos por cento) sobre a fatura mensal para cada meia hora de atraso.').
clause_of('c278_2023_et_0054','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0054','et_ocs_278_2023',paragraphs([54])).
et_provenance_page('c278_2023_et_0054','et_ocs_278_2023',pages([29])).
et_source_paragraph('et_ocs_278_2023',55,'5.4. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_source_item('et_ocs_278_2023',55,'5.4').
et_source_location('et_ocs_278_2023',55,pages([29])).
et_specification('et_ocs_278_2023',55,'oracle_database_software_support','documented_item','5.4. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0055','5.4','5.4. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
clause_of('c278_2023_et_0055','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0055','et_ocs_278_2023',paragraphs([55])).
et_provenance_page('c278_2023_et_0055','et_ocs_278_2023',pages([29])).
et_source_paragraph('et_ocs_278_2023',56,'5.5. Os descontos serão efetuados na fatura mensal correspondente à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço.').
et_source_item('et_ocs_278_2023',56,'5.5').
et_source_location('et_ocs_278_2023',56,pages([29])).
et_specification('et_ocs_278_2023',56,'oracle_database_software_support','documented_item','5.5. Os descontos serão efetuados na fatura mensal correspondente à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0056','5.5','5.5. Os descontos serão efetuados na fatura mensal correspondente à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço.').
clause_of('c278_2023_et_0056','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0056','et_ocs_278_2023',paragraphs([56])).
et_provenance_page('c278_2023_et_0056','et_ocs_278_2023',pages([29])).
et_source_paragraph('et_ocs_278_2023',57,'5.6. Os descontos mensais serão limitados a 10% (dez por cento) do valor da fatura mensal. Na hipótese em que a soma dos ajustes de pagamento exceda esse limite no período de um mês, além da aplicação do ajuste nesse percentual, a Contratada estará sujeita à aplicação das penalidades previstas no item 10. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
et_source_item('et_ocs_278_2023',57,'5.6').
et_source_location('et_ocs_278_2023',57,pages([29])).
et_specification('et_ocs_278_2023',57,'oracle_database_software_support','documented_item','5.6. Os descontos mensais serão limitados a 10% (dez por cento) do valor da fatura mensal. Na hipótese em que a soma dos ajustes de pagamento exceda esse limite no período de um mês, além da aplicação do ajuste nesse percentual, a Contratada estará sujeita à aplicação das penalidades previstas no item 10. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0057','5.6','5.6. Os descontos mensais serão limitados a 10% (dez por cento) do valor da fatura mensal. Na hipótese em que a soma dos ajustes de pagamento exceda esse limite no período de um mês, além da aplicação do ajuste nesse percentual, a Contratada estará sujeita à aplicação das penalidades previstas no item 10. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
clause_of('c278_2023_et_0057','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0057','et_ocs_278_2023',paragraphs([57])).
et_provenance_page('c278_2023_et_0057','et_ocs_278_2023',pages([29])).
et_source_paragraph('et_ocs_278_2023',58,'6. GARANTIA CONTRATUAL').
et_source_item('et_ocs_278_2023',58,'6').
et_source_location('et_ocs_278_2023',58,pages([30])).
et_specification('et_ocs_278_2023',58,'oracle_database_software_support','documented_item','6. GARANTIA CONTRATUAL').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0058','6','6. GARANTIA CONTRATUAL').
clause_of('c278_2023_et_0058','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0058','et_ocs_278_2023',paragraphs([58])).
et_provenance_page('c278_2023_et_0058','et_ocs_278_2023',pages([30])).
et_source_paragraph('et_ocs_278_2023',59,'6.1. A Contratada deverá prestar garantia contratual no montante de 5% (cinco por cento) do valor global do Contrato, na modalidade que vier a escolher, dentre as previstas no art. 70, § 1º da Lei nº 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da assinatura do Contrato, prorrogável a critério do BNDES, sob pena de aplicação de multa nos termos do Contrato.').
et_source_item('et_ocs_278_2023',59,'6.1').
et_source_location('et_ocs_278_2023',59,pages([30])).
et_specification('et_ocs_278_2023',59,'oracle_database_software_support','documented_item','6.1. A Contratada deverá prestar garantia contratual no montante de 5% (cinco por cento) do valor global do Contrato, na modalidade que vier a escolher, dentre as previstas no art. 70, § 1º da Lei nº 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da assinatura do Contrato, prorrogável a critério do BNDES, sob pena de aplicação de multa nos termos do Contrato.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0059','6.1','6.1. A Contratada deverá prestar garantia contratual no montante de 5% (cinco por cento) do valor global do Contrato, na modalidade que vier a escolher, dentre as previstas no art. 70, § 1º da Lei nº 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da assinatura do Contrato, prorrogável a critério do BNDES, sob pena de aplicação de multa nos termos do Contrato.').
clause_of('c278_2023_et_0059','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0059','et_ocs_278_2023',paragraphs([59])).
et_provenance_page('c278_2023_et_0059','et_ocs_278_2023',pages([30])).
et_source_paragraph('et_ocs_278_2023',60,'7. VIGÊNCIA CONTRATUAL').
et_source_item('et_ocs_278_2023',60,'7').
et_source_location('et_ocs_278_2023',60,pages([30])).
et_specification('et_ocs_278_2023',60,'oracle_database_software_support','documented_item','7. VIGÊNCIA CONTRATUAL').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0060','7','7. VIGÊNCIA CONTRATUAL').
clause_of('c278_2023_et_0060','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0060','et_ocs_278_2023',paragraphs([60])).
et_provenance_page('c278_2023_et_0060','et_ocs_278_2023',pages([30])).
et_source_paragraph('et_ocs_278_2023',61,'7.1. O Contrato terá vigência de 24 (vinte e quatro) meses contados da data de assinatura do Contrato ou da data de término da vigência do Contrato OCS nº 423/2018 (26/10/2023), o que ocorrer por último, para o serviço de suporte técnico com direito de atualização, podendo ser prorrogado até o limite legal de 60 (sessenta) meses.').
et_source_item('et_ocs_278_2023',61,'7.1').
et_source_location('et_ocs_278_2023',61,pages([30])).
et_specification('et_ocs_278_2023',61,'oracle_database_software_support','documented_item','7.1. O Contrato terá vigência de 24 (vinte e quatro) meses contados da data de assinatura do Contrato ou da data de término da vigência do Contrato OCS nº 423/2018 (26/10/2023), o que ocorrer por último, para o serviço de suporte técnico com direito de atualização, podendo ser prorrogado até o limite legal de 60 (sessenta) meses.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0061','7.1','7.1. O Contrato terá vigência de 24 (vinte e quatro) meses contados da data de assinatura do Contrato ou da data de término da vigência do Contrato OCS nº 423/2018 (26/10/2023), o que ocorrer por último, para o serviço de suporte técnico com direito de atualização, podendo ser prorrogado até o limite legal de 60 (sessenta) meses.').
clause_of('c278_2023_et_0061','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0061','et_ocs_278_2023',paragraphs([61])).
et_provenance_page('c278_2023_et_0061','et_ocs_278_2023',pages([30])).
et_source_paragraph('et_ocs_278_2023',62,'8. OBRIGAÇÕES DA CONTRATADA').
et_source_item('et_ocs_278_2023',62,'8').
et_source_location('et_ocs_278_2023',62,pages([30])).
et_specification('et_ocs_278_2023',62,'oracle_database_software_support','documented_item','8. OBRIGAÇÕES DA CONTRATADA').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0062','8','8. OBRIGAÇÕES DA CONTRATADA').
clause_of('c278_2023_et_0062','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0062','et_ocs_278_2023',paragraphs([62])).
et_provenance_page('c278_2023_et_0062','et_ocs_278_2023',pages([30])).
et_source_paragraph('et_ocs_278_2023',63,'8.1. Não efetuar a contratação nem a alocação, na execução dos serviços, de familiares de dirigente, empregado do sistema BNDES ou autoridade do ente público a que o sistema BNDES estiver subordinado, nos termos do art. 38, parágrafo único, inciso II, da Lei nº 13.303/2016 e do Decreto nº 7.203/2010.').
et_source_item('et_ocs_278_2023',63,'8.1').
et_source_location('et_ocs_278_2023',63,pages([30])).
et_specification('et_ocs_278_2023',63,'oracle_database_software_support','documented_item','8.1. Não efetuar a contratação nem a alocação, na execução dos serviços, de familiares de dirigente, empregado do sistema BNDES ou autoridade do ente público a que o sistema BNDES estiver subordinado, nos termos do art. 38, parágrafo único, inciso II, da Lei nº 13.303/2016 e do Decreto nº 7.203/2010.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0063','8.1','8.1. Não efetuar a contratação nem a alocação, na execução dos serviços, de familiares de dirigente, empregado do sistema BNDES ou autoridade do ente público a que o sistema BNDES estiver subordinado, nos termos do art. 38, parágrafo único, inciso II, da Lei nº 13.303/2016 e do Decreto nº 7.203/2010.').
clause_of('c278_2023_et_0063','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0063','et_ocs_278_2023',paragraphs([63])).
et_provenance_page('c278_2023_et_0063','et_ocs_278_2023',pages([30])).
et_source_paragraph('et_ocs_278_2023',64,'8.2. Observar, na execução do objeto do Contrato, todas as condições estabelecidas na sua proposta e nestas Especificações Técnicas.').
et_source_item('et_ocs_278_2023',64,'8.2').
et_source_location('et_ocs_278_2023',64,pages([30])).
et_specification('et_ocs_278_2023',64,'oracle_database_software_support','documented_item','8.2. Observar, na execução do objeto do Contrato, todas as condições estabelecidas na sua proposta e nestas Especificações Técnicas.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0064','8.2','8.2. Observar, na execução do objeto do Contrato, todas as condições estabelecidas na sua proposta e nestas Especificações Técnicas.').
clause_of('c278_2023_et_0064','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0064','et_ocs_278_2023',paragraphs([64])).
et_provenance_page('c278_2023_et_0064','et_ocs_278_2023',pages([30])).
et_source_paragraph('et_ocs_278_2023',65,'8.3. Conhecer as Diretrizes de Política de Segurança estabelecidas pelo BNDES, necessárias para assegurar a integridade e o sigilo das informações, observando a CONTRATADA as suas próprias políticas de segurança de informação.').
et_source_item('et_ocs_278_2023',65,'8.3').
et_source_location('et_ocs_278_2023',65,pages([30])).
et_specification('et_ocs_278_2023',65,'oracle_database_software_support','documented_item','8.3. Conhecer as Diretrizes de Política de Segurança estabelecidas pelo BNDES, necessárias para assegurar a integridade e o sigilo das informações, observando a CONTRATADA as suas próprias políticas de segurança de informação.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0065','8.3','8.3. Conhecer as Diretrizes de Política de Segurança estabelecidas pelo BNDES, necessárias para assegurar a integridade e o sigilo das informações, observando a CONTRATADA as suas próprias políticas de segurança de informação.').
clause_of('c278_2023_et_0065','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0065','et_ocs_278_2023',paragraphs([65])).
et_provenance_page('c278_2023_et_0065','et_ocs_278_2023',pages([30])).
et_source_paragraph('et_ocs_278_2023',66,'8.4. Notificar ao BNDES, por escrito, quaisquer fatos que possam por em risco a execução do presente objeto.').
et_source_item('et_ocs_278_2023',66,'8.4').
et_source_location('et_ocs_278_2023',66,pages([30])).
et_specification('et_ocs_278_2023',66,'oracle_database_software_support','documented_item','8.4. Notificar ao BNDES, por escrito, quaisquer fatos que possam por em risco a execução do presente objeto.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0066','8.4','8.4. Notificar ao BNDES, por escrito, quaisquer fatos que possam por em risco a execução do presente objeto.').
clause_of('c278_2023_et_0066','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0066','et_ocs_278_2023',paragraphs([66])).
et_provenance_page('c278_2023_et_0066','et_ocs_278_2023',pages([30])).
et_source_paragraph('et_ocs_278_2023',67,'8.5. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
et_source_item('et_ocs_278_2023',67,'8.5').
et_source_location('et_ocs_278_2023',67,pages([30])).
et_specification('et_ocs_278_2023',67,'oracle_database_software_support','documented_item','8.5. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0067','8.5','8.5. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
clause_of('c278_2023_et_0067','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0067','et_ocs_278_2023',paragraphs([67])).
et_provenance_page('c278_2023_et_0067','et_ocs_278_2023',pages([30])).
et_source_paragraph('et_ocs_278_2023',68,'8.6. Notificar ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
et_source_item('et_ocs_278_2023',68,'8.6').
et_source_location('et_ocs_278_2023',68,pages([30])).
et_specification('et_ocs_278_2023',68,'oracle_database_software_support','documented_item','8.6. Notificar ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0068','8.6','8.6. Notificar ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
clause_of('c278_2023_et_0068','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0068','et_ocs_278_2023',paragraphs([68])).
et_provenance_page('c278_2023_et_0068','et_ocs_278_2023',pages([30])).
et_source_paragraph('et_ocs_278_2023',69,'8.7. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
et_source_item('et_ocs_278_2023',69,'8.7').
et_source_location('et_ocs_278_2023',69,pages([30])).
et_specification('et_ocs_278_2023',69,'oracle_database_software_support','documented_item','8.7. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0069','8.7','8.7. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
clause_of('c278_2023_et_0069','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0069','et_ocs_278_2023',paragraphs([69])).
et_provenance_page('c278_2023_et_0069','et_ocs_278_2023',pages([30])).
et_source_paragraph('et_ocs_278_2023',70,'8.8. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato.').
et_source_item('et_ocs_278_2023',70,'8.8').
et_source_location('et_ocs_278_2023',70,pages([31])).
et_specification('et_ocs_278_2023',70,'oracle_database_software_support','documented_item','8.8. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0070','8.8','8.8. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato.').
clause_of('c278_2023_et_0070','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0070','et_ocs_278_2023',paragraphs([70])).
et_provenance_page('c278_2023_et_0070','et_ocs_278_2023',pages([31])).
et_source_paragraph('et_ocs_278_2023',71,'8.9. Exigir que seus empregados utilizem as informações decorrentes do Contrato como informações classificadas como confidenciais.').
et_source_item('et_ocs_278_2023',71,'8.9').
et_source_location('et_ocs_278_2023',71,pages([31])).
et_specification('et_ocs_278_2023',71,'oracle_database_software_support','documented_item','8.9. Exigir que seus empregados utilizem as informações decorrentes do Contrato como informações classificadas como confidenciais.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0071','8.9','8.9. Exigir que seus empregados utilizem as informações decorrentes do Contrato como informações classificadas como confidenciais.').
clause_of('c278_2023_et_0071','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0071','et_ocs_278_2023',paragraphs([71])).
et_provenance_page('c278_2023_et_0071','et_ocs_278_2023',pages([31])).
et_source_paragraph('et_ocs_278_2023',72,'8.10. Entregar, impreterivelmente, ao término do Contrato - ou a qualquer tempo, a pedido do BNDES - todas as documentações que o BNDES tenha lhe fornecido.').
et_source_item('et_ocs_278_2023',72,'8.10').
et_source_location('et_ocs_278_2023',72,pages([31])).
et_specification('et_ocs_278_2023',72,'oracle_database_software_support','documented_item','8.10. Entregar, impreterivelmente, ao término do Contrato - ou a qualquer tempo, a pedido do BNDES - todas as documentações que o BNDES tenha lhe fornecido.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0072','8.10','8.10. Entregar, impreterivelmente, ao término do Contrato - ou a qualquer tempo, a pedido do BNDES - todas as documentações que o BNDES tenha lhe fornecido.').
clause_of('c278_2023_et_0072','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0072','et_ocs_278_2023',paragraphs([72])).
et_provenance_page('c278_2023_et_0072','et_ocs_278_2023',pages([31])).
et_source_paragraph('et_ocs_278_2023',73,'8.11. Observar as demais normas relativas ao sigilo e à confidencialidade de informações e dados disponibilizados, conforme determinado no Termo de Confidencialidade a ser assinado pelo representante legal da Contratada.').
et_source_item('et_ocs_278_2023',73,'8.11').
et_source_location('et_ocs_278_2023',73,pages([31])).
et_specification('et_ocs_278_2023',73,'oracle_database_software_support','documented_item','8.11. Observar as demais normas relativas ao sigilo e à confidencialidade de informações e dados disponibilizados, conforme determinado no Termo de Confidencialidade a ser assinado pelo representante legal da Contratada.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0073','8.11','8.11. Observar as demais normas relativas ao sigilo e à confidencialidade de informações e dados disponibilizados, conforme determinado no Termo de Confidencialidade a ser assinado pelo representante legal da Contratada.').
clause_of('c278_2023_et_0073','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0073','et_ocs_278_2023',paragraphs([73])).
et_provenance_page('c278_2023_et_0073','et_ocs_278_2023',pages([31])).
et_source_paragraph('et_ocs_278_2023',74,'8.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no item 8.11.').
et_source_item('et_ocs_278_2023',74,'8.12').
et_source_location('et_ocs_278_2023',74,pages([31])).
et_specification('et_ocs_278_2023',74,'oracle_database_software_support','documented_item','8.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no item 8.11.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0074','8.12','8.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no item 8.11.').
clause_of('c278_2023_et_0074','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0074','et_ocs_278_2023',paragraphs([74])).
et_provenance_page('c278_2023_et_0074','et_ocs_278_2023',pages([31])).
et_source_paragraph('et_ocs_278_2023',75,'8.13. Observar as normas de segurança no acesso às dependências do BNDES.').
et_source_item('et_ocs_278_2023',75,'8.13').
et_source_location('et_ocs_278_2023',75,pages([31])).
et_specification('et_ocs_278_2023',75,'oracle_database_software_support','documented_item','8.13. Observar as normas de segurança no acesso às dependências do BNDES.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0075','8.13','8.13. Observar as normas de segurança no acesso às dependências do BNDES.').
clause_of('c278_2023_et_0075','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0075','et_ocs_278_2023',paragraphs([75])).
et_provenance_page('c278_2023_et_0075','et_ocs_278_2023',pages([31])).
et_source_paragraph('et_ocs_278_2023',76,'8.14. Observar, durante a execução dos serviços contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a única responsável pelas infrações que venham a ser cometidas.').
et_source_item('et_ocs_278_2023',76,'8.14').
et_source_location('et_ocs_278_2023',76,pages([31])).
et_specification('et_ocs_278_2023',76,'oracle_database_software_support','documented_item','8.14. Observar, durante a execução dos serviços contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a única responsável pelas infrações que venham a ser cometidas.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0076','8.14','8.14. Observar, durante a execução dos serviços contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a única responsável pelas infrações que venham a ser cometidas.').
clause_of('c278_2023_et_0076','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0076','et_ocs_278_2023',paragraphs([76])).
et_provenance_page('c278_2023_et_0076','et_ocs_278_2023',pages([31])).
et_source_paragraph('et_ocs_278_2023',77,'8.15. Substituir, sem ônus adicional para o BNDES, a mídia que porventura for danificada acidentalmente mediante comprovação de técnico da Contratada.').
et_source_item('et_ocs_278_2023',77,'8.15').
et_source_location('et_ocs_278_2023',77,pages([31])).
et_specification('et_ocs_278_2023',77,'oracle_database_software_support','documented_item','8.15. Substituir, sem ônus adicional para o BNDES, a mídia que porventura for danificada acidentalmente mediante comprovação de técnico da Contratada.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0077','8.15','8.15. Substituir, sem ônus adicional para o BNDES, a mídia que porventura for danificada acidentalmente mediante comprovação de técnico da Contratada.').
clause_of('c278_2023_et_0077','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0077','et_ocs_278_2023',paragraphs([77])).
et_provenance_page('c278_2023_et_0077','et_ocs_278_2023',pages([31])).
et_source_paragraph('et_ocs_278_2023',78,'8.16. Ser responsável por quaisquer encargos, de natureza civil, fiscal, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES tão somente o pagamento do preço na forma ajustada.').
et_source_item('et_ocs_278_2023',78,'8.16').
et_source_location('et_ocs_278_2023',78,pages([31])).
et_specification('et_ocs_278_2023',78,'oracle_database_software_support','documented_item','8.16. Ser responsável por quaisquer encargos, de natureza civil, fiscal, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES tão somente o pagamento do preço na forma ajustada.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0078','8.16','8.16. Ser responsável por quaisquer encargos, de natureza civil, fiscal, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES tão somente o pagamento do preço na forma ajustada.').
clause_of('c278_2023_et_0078','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0078','et_ocs_278_2023',paragraphs([78])).
et_provenance_page('c278_2023_et_0078','et_ocs_278_2023',pages([31])).
et_source_paragraph('et_ocs_278_2023',79,'8.17. Ser responsável pela reparação de danos diretos causados ao BNDES ou a terceiros por culpa ou dolo de seus representantes legais, prepostos ou empregados, em decorrência da relação contratual, não excluindo ou reduzindo essa responsabilidade a fiscalização ou o acompanhamento da execução das atividades previstas pelo BNDES.').
et_source_item('et_ocs_278_2023',79,'8.17').
et_source_location('et_ocs_278_2023',79,pages([31])).
et_specification('et_ocs_278_2023',79,'oracle_database_software_support','documented_item','8.17. Ser responsável pela reparação de danos diretos causados ao BNDES ou a terceiros por culpa ou dolo de seus representantes legais, prepostos ou empregados, em decorrência da relação contratual, não excluindo ou reduzindo essa responsabilidade a fiscalização ou o acompanhamento da execução das atividades previstas pelo BNDES.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0079','8.17','8.17. Ser responsável pela reparação de danos diretos causados ao BNDES ou a terceiros por culpa ou dolo de seus representantes legais, prepostos ou empregados, em decorrência da relação contratual, não excluindo ou reduzindo essa responsabilidade a fiscalização ou o acompanhamento da execução das atividades previstas pelo BNDES.').
clause_of('c278_2023_et_0079','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0079','et_ocs_278_2023',paragraphs([79])).
et_provenance_page('c278_2023_et_0079','et_ocs_278_2023',pages([31])).
et_source_paragraph('et_ocs_278_2023',80,'8.18. Aceitar, em todos os aspectos, a fiscalização, por parte do BNDES, nos serviços executados.').
et_source_item('et_ocs_278_2023',80,'8.18').
et_source_location('et_ocs_278_2023',80,pages([31])).
et_specification('et_ocs_278_2023',80,'oracle_database_software_support','documented_item','8.18. Aceitar, em todos os aspectos, a fiscalização, por parte do BNDES, nos serviços executados.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0080','8.18','8.18. Aceitar, em todos os aspectos, a fiscalização, por parte do BNDES, nos serviços executados.').
clause_of('c278_2023_et_0080','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0080','et_ocs_278_2023',paragraphs([80])).
et_provenance_page('c278_2023_et_0080','et_ocs_278_2023',pages([31])).
et_source_paragraph('et_ocs_278_2023',81,'8.19. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
et_source_item('et_ocs_278_2023',81,'8.19').
et_source_location('et_ocs_278_2023',81,pages([31])).
et_specification('et_ocs_278_2023',81,'oracle_database_software_support','documented_item','8.19. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0081','8.19','8.19. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
clause_of('c278_2023_et_0081','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0081','et_ocs_278_2023',paragraphs([81])).
et_provenance_page('c278_2023_et_0081','et_ocs_278_2023',pages([31])).
et_source_paragraph('et_ocs_278_2023',82,'8.20. Informar o nome do Responsável pelos serviços contratados, bem como telefone, e-mail e fax para contato a fim de atender as solicitações do BNDES.').
et_source_item('et_ocs_278_2023',82,'8.20').
et_source_location('et_ocs_278_2023',82,pages([31])).
et_specification('et_ocs_278_2023',82,'oracle_database_software_support','documented_item','8.20. Informar o nome do Responsável pelos serviços contratados, bem como telefone, e-mail e fax para contato a fim de atender as solicitações do BNDES.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0082','8.20','8.20. Informar o nome do Responsável pelos serviços contratados, bem como telefone, e-mail e fax para contato a fim de atender as solicitações do BNDES.').
clause_of('c278_2023_et_0082','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0082','et_ocs_278_2023',paragraphs([82])).
et_provenance_page('c278_2023_et_0082','et_ocs_278_2023',pages([31])).
et_source_paragraph('et_ocs_278_2023',83,'8.21. Manter, durante o período de vigência do Contrato, compatibilidade com as obrigações assumidas, bem como todas as condições de habilitação e qualificação exigidas na contratação. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
et_source_item('et_ocs_278_2023',83,'8.21').
et_source_location('et_ocs_278_2023',83,pages([31])).
et_specification('et_ocs_278_2023',83,'oracle_database_software_support','documented_item','8.21. Manter, durante o período de vigência do Contrato, compatibilidade com as obrigações assumidas, bem como todas as condições de habilitação e qualificação exigidas na contratação. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0083','8.21','8.21. Manter, durante o período de vigência do Contrato, compatibilidade com as obrigações assumidas, bem como todas as condições de habilitação e qualificação exigidas na contratação. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
clause_of('c278_2023_et_0083','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0083','et_ocs_278_2023',paragraphs([83])).
et_provenance_page('c278_2023_et_0083','et_ocs_278_2023',pages([31])).
et_source_paragraph('et_ocs_278_2023',84,'8.22. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados sob este contrato, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
et_source_item('et_ocs_278_2023',84,'8.22').
et_source_location('et_ocs_278_2023',84,pages([32])).
et_specification('et_ocs_278_2023',84,'oracle_database_software_support','documented_item','8.22. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados sob este contrato, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0084','8.22','8.22. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados sob este contrato, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
clause_of('c278_2023_et_0084','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0084','et_ocs_278_2023',paragraphs([84])).
et_provenance_page('c278_2023_et_0084','et_ocs_278_2023',pages([32])).
et_source_paragraph('et_ocs_278_2023',85,'9. CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_278_2023',85,'9').
et_source_location('et_ocs_278_2023',85,pages([32])).
et_specification('et_ocs_278_2023',85,'oracle_database_software_support','documented_item','9. CONDIÇÕES DE PAGAMENTO').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0085','9','9. CONDIÇÕES DE PAGAMENTO').
clause_of('c278_2023_et_0085','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0085','et_ocs_278_2023',paragraphs([85])).
et_provenance_page('c278_2023_et_0085','et_ocs_278_2023',pages([32])).
et_source_paragraph('et_ocs_278_2023',86,'9.1. O valor correspondente ao serviço de suporte técnico considerando os possíveis descontos previstos no item 5.3, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço.').
et_source_item('et_ocs_278_2023',86,'9.1').
et_source_location('et_ocs_278_2023',86,pages([32])).
et_specification('et_ocs_278_2023',86,'oracle_database_software_support','documented_item','9.1. O valor correspondente ao serviço de suporte técnico considerando os possíveis descontos previstos no item 5.3, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0086','9.1','9.1. O valor correspondente ao serviço de suporte técnico considerando os possíveis descontos previstos no item 5.3, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço.').
clause_of('c278_2023_et_0086','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0086','et_ocs_278_2023',paragraphs([86])).
et_provenance_page('c278_2023_et_0086','et_ocs_278_2023',pages([32])).
et_source_paragraph('et_ocs_278_2023',87,'9.2. A data base para o pagamento das faturas será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
et_source_item('et_ocs_278_2023',87,'9.2').
et_source_location('et_ocs_278_2023',87,pages([32])).
et_specification('et_ocs_278_2023',87,'oracle_database_software_support','documented_item','9.2. A data base para o pagamento das faturas será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0087','9.2','9.2. A data base para o pagamento das faturas será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
clause_of('c278_2023_et_0087','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0087','et_ocs_278_2023',paragraphs([87])).
et_provenance_page('c278_2023_et_0087','et_ocs_278_2023',pages([32])).
et_source_paragraph('et_ocs_278_2023',88,'10. PENALIDADES').
et_source_item('et_ocs_278_2023',88,'10').
et_source_location('et_ocs_278_2023',88,pages([32])).
et_specification('et_ocs_278_2023',88,'oracle_database_software_support','documented_item','10. PENALIDADES').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0088','10','10. PENALIDADES').
clause_of('c278_2023_et_0088','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0088','et_ocs_278_2023',paragraphs([88])).
et_provenance_page('c278_2023_et_0088','et_ocs_278_2023',pages([32])).
et_source_paragraph('et_ocs_278_2023',89,'10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_278_2023',89,'10.1').
et_source_location('et_ocs_278_2023',89,pages([32])).
et_specification('et_ocs_278_2023',89,'oracle_database_software_support','documented_item','10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades:').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0089','10.1','10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades:').
clause_of('c278_2023_et_0089','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0089','et_ocs_278_2023',paragraphs([89])).
et_provenance_page('c278_2023_et_0089','et_ocs_278_2023',pages([32])).
et_source_paragraph('et_ocs_278_2023',90,'10.1.1. Advertência;').
et_source_item('et_ocs_278_2023',90,'10.1.1').
et_source_location('et_ocs_278_2023',90,pages([32])).
et_specification('et_ocs_278_2023',90,'oracle_database_software_support','documented_item','10.1.1. Advertência;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0090','10.1.1','10.1.1. Advertência;').
clause_of('c278_2023_et_0090','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0090','et_ocs_278_2023',paragraphs([90])).
et_provenance_page('c278_2023_et_0090','et_ocs_278_2023',pages([32])).
et_source_paragraph('et_ocs_278_2023',91,'10.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, caso a soma dos ajustes de pagamento exceda o limite estabelecido no item 5.6 no período de um mês;').
et_source_item('et_ocs_278_2023',91,'10.1.2').
et_source_location('et_ocs_278_2023',91,pages([32])).
et_specification('et_ocs_278_2023',91,'oracle_database_software_support','documented_item','10.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, caso a soma dos ajustes de pagamento exceda o limite estabelecido no item 5.6 no período de um mês;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0091','10.1.2','10.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, caso a soma dos ajustes de pagamento exceda o limite estabelecido no item 5.6 no período de um mês;').
clause_of('c278_2023_et_0091','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0091','et_ocs_278_2023',paragraphs([91])).
et_provenance_page('c278_2023_et_0091','et_ocs_278_2023',pages([32])).
et_source_paragraph('et_ocs_278_2023',92,'10.1.3. Multa de até 0,003%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão do descumprimento do item 2.4.2.2.2;').
et_source_item('et_ocs_278_2023',92,'10.1.3').
et_source_location('et_ocs_278_2023',92,pages([32])).
et_specification('et_ocs_278_2023',92,'oracle_database_software_support','documented_item','10.1.3. Multa de até 0,003%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão do descumprimento do item 2.4.2.2.2;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0092','10.1.3','10.1.3. Multa de até 0,003%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão do descumprimento do item 2.4.2.2.2;').
clause_of('c278_2023_et_0092','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0092','et_ocs_278_2023',paragraphs([92])).
et_provenance_page('c278_2023_et_0092','et_ocs_278_2023',pages([32])).
et_source_paragraph('et_ocs_278_2023',93,'10.1.4. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão de qualquer descumprimento de obrigações contratuais; e').
et_source_item('et_ocs_278_2023',93,'10.1.4').
et_source_location('et_ocs_278_2023',93,pages([32])).
et_specification('et_ocs_278_2023',93,'oracle_database_software_support','documented_item','10.1.4. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão de qualquer descumprimento de obrigações contratuais; e').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0093','10.1.4','10.1.4. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão de qualquer descumprimento de obrigações contratuais; e').
clause_of('c278_2023_et_0093','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0093','et_ocs_278_2023',paragraphs([93])).
et_provenance_page('c278_2023_et_0093','et_ocs_278_2023',pages([32])).
et_source_paragraph('et_ocs_278_2023',94,'10.1.5. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo legalmente previsto, apurado em razão da natureza e gravidade da infração cometida.').
et_source_item('et_ocs_278_2023',94,'10.1.5').
et_source_location('et_ocs_278_2023',94,pages([32])).
et_specification('et_ocs_278_2023',94,'oracle_database_software_support','documented_item','10.1.5. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo legalmente previsto, apurado em razão da natureza e gravidade da infração cometida.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0094','10.1.5','10.1.5. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo legalmente previsto, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c278_2023_et_0094','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0094','et_ocs_278_2023',paragraphs([94])).
et_provenance_page('c278_2023_et_0094','et_ocs_278_2023',pages([32])).
et_source_paragraph('et_ocs_278_2023',95,'10.2. O valor da multa poderá ser descontado da Nota Fiscal ou de crédito existente em favor do BNDES em relação à Contratada decorrente da presente relação contratual. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
et_source_item('et_ocs_278_2023',95,'10.2').
et_source_location('et_ocs_278_2023',95,pages([32])).
et_specification('et_ocs_278_2023',95,'oracle_database_software_support','documented_item','10.2. O valor da multa poderá ser descontado da Nota Fiscal ou de crédito existente em favor do BNDES em relação à Contratada decorrente da presente relação contratual. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0095','10.2','10.2. O valor da multa poderá ser descontado da Nota Fiscal ou de crédito existente em favor do BNDES em relação à Contratada decorrente da presente relação contratual. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
clause_of('c278_2023_et_0095','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0095','et_ocs_278_2023',paragraphs([95])).
et_provenance_page('c278_2023_et_0095','et_ocs_278_2023',pages([32])).
et_source_paragraph('et_ocs_278_2023',96,'10.3. Em qualquer hipótese de aplicação de sanções serão assegurados à Contratada o contraditório e a ampla defesa.').
et_source_item('et_ocs_278_2023',96,'10.3').
et_source_location('et_ocs_278_2023',96,pages([33])).
et_specification('et_ocs_278_2023',96,'oracle_database_software_support','documented_item','10.3. Em qualquer hipótese de aplicação de sanções serão assegurados à Contratada o contraditório e a ampla defesa.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0096','10.3','10.3. Em qualquer hipótese de aplicação de sanções serão assegurados à Contratada o contraditório e a ampla defesa.').
clause_of('c278_2023_et_0096','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0096','et_ocs_278_2023',paragraphs([96])).
et_provenance_page('c278_2023_et_0096','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',97,'10.4. A penalidade de multa poderá ser aplicada juntamente com as previstas nos subitens 10.1.1 e 10.1.5.').
et_source_item('et_ocs_278_2023',97,'10.4').
et_source_location('et_ocs_278_2023',97,pages([33])).
et_specification('et_ocs_278_2023',97,'oracle_database_software_support','documented_item','10.4. A penalidade de multa poderá ser aplicada juntamente com as previstas nos subitens 10.1.1 e 10.1.5.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0097','10.4','10.4. A penalidade de multa poderá ser aplicada juntamente com as previstas nos subitens 10.1.1 e 10.1.5.').
clause_of('c278_2023_et_0097','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0097','et_ocs_278_2023',paragraphs([97])).
et_provenance_page('c278_2023_et_0097','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',98,'10.5. O somatório de todas as penalidades aplicadas sob o contrato estará limitado a 20% (vinte por cento) do valor global do Contrato.').
et_source_item('et_ocs_278_2023',98,'10.5').
et_source_location('et_ocs_278_2023',98,pages([33])).
et_specification('et_ocs_278_2023',98,'oracle_database_software_support','documented_item','10.5. O somatório de todas as penalidades aplicadas sob o contrato estará limitado a 20% (vinte por cento) do valor global do Contrato.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0098','10.5','10.5. O somatório de todas as penalidades aplicadas sob o contrato estará limitado a 20% (vinte por cento) do valor global do Contrato.').
clause_of('c278_2023_et_0098','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0098','et_ocs_278_2023',paragraphs([98])).
et_provenance_page('c278_2023_et_0098','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',99,'11. EXTINÇÃO DO CONTRATO').
et_source_item('et_ocs_278_2023',99,'11').
et_source_location('et_ocs_278_2023',99,pages([33])).
et_specification('et_ocs_278_2023',99,'oracle_database_software_support','documented_item','11. EXTINÇÃO DO CONTRATO').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0099','11','11. EXTINÇÃO DO CONTRATO').
clause_of('c278_2023_et_0099','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0099','et_ocs_278_2023',paragraphs([99])).
et_provenance_page('c278_2023_et_0099','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',100,'11.1. O contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
et_source_item('et_ocs_278_2023',100,'11.1').
et_source_location('et_ocs_278_2023',100,pages([33])).
et_specification('et_ocs_278_2023',100,'oracle_database_software_support','documented_item','11.1. O contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0100','11.1','11.1. O contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução:').
clause_of('c278_2023_et_0100','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0100','et_ocs_278_2023',paragraphs([100])).
et_provenance_page('c278_2023_et_0100','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',101,'11.1.1. Em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
et_source_item('et_ocs_278_2023',101,'11.1.1').
et_source_location('et_ocs_278_2023',101,pages([33])).
et_specification('et_ocs_278_2023',101,'oracle_database_software_support','documented_item','11.1.1. Em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0101','11.1.1','11.1.1. Em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c278_2023_et_0101','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0101','et_ocs_278_2023',paragraphs([101])).
et_provenance_page('c278_2023_et_0101','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',102,'11.1.2. Na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
et_source_item('et_ocs_278_2023',102,'11.1.2').
et_source_location('et_ocs_278_2023',102,pages([33])).
et_specification('et_ocs_278_2023',102,'oracle_database_software_support','documented_item','11.1.2. Na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0102','11.1.2','11.1.2. Na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c278_2023_et_0102','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0102','et_ocs_278_2023',paragraphs([102])).
et_provenance_page('c278_2023_et_0102','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',103,'11.1.3. Quando for decretada a falência da contratada;').
et_source_item('et_ocs_278_2023',103,'11.1.3').
et_source_location('et_ocs_278_2023',103,pages([33])).
et_specification('et_ocs_278_2023',103,'oracle_database_software_support','documented_item','11.1.3. Quando for decretada a falência da contratada;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0103','11.1.3','11.1.3. Quando for decretada a falência da contratada;').
clause_of('c278_2023_et_0103','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0103','et_ocs_278_2023',paragraphs([103])).
et_provenance_page('c278_2023_et_0103','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',104,'11.1.4. Na hipótese de descumprimento do previsto na cláusula de cessão de créditos, sucessão contratual e subcontratação;').
et_source_item('et_ocs_278_2023',104,'11.1.4').
et_source_location('et_ocs_278_2023',104,pages([33])).
et_specification('et_ocs_278_2023',104,'oracle_database_software_support','documented_item','11.1.4. Na hipótese de descumprimento do previsto na cláusula de cessão de créditos, sucessão contratual e subcontratação;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0104','11.1.4','11.1.4. Na hipótese de descumprimento do previsto na cláusula de cessão de créditos, sucessão contratual e subcontratação;').
clause_of('c278_2023_et_0104','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0104','et_ocs_278_2023',paragraphs([104])).
et_provenance_page('c278_2023_et_0104','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',105,'11.1.5. Caso a contratada seja declarada inidônea pela união, por estado ou pelo distrito federal;').
et_source_item('et_ocs_278_2023',105,'11.1.5').
et_source_location('et_ocs_278_2023',105,pages([33])).
et_specification('et_ocs_278_2023',105,'oracle_database_software_support','documented_item','11.1.5. Caso a contratada seja declarada inidônea pela união, por estado ou pelo distrito federal;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0105','11.1.5','11.1.5. Caso a contratada seja declarada inidônea pela união, por estado ou pelo distrito federal;').
clause_of('c278_2023_et_0105','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0105','et_ocs_278_2023',paragraphs([105])).
et_provenance_page('c278_2023_et_0105','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',106,'11.1.6. Em função da suspensão do direito de a contratada licitar ou contratar com o BNDES;').
et_source_item('et_ocs_278_2023',106,'11.1.6').
et_source_location('et_ocs_278_2023',106,pages([33])).
et_specification('et_ocs_278_2023',106,'oracle_database_software_support','documented_item','11.1.6. Em função da suspensão do direito de a contratada licitar ou contratar com o BNDES;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0106','11.1.6','11.1.6. Em função da suspensão do direito de a contratada licitar ou contratar com o BNDES;').
clause_of('c278_2023_et_0106','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0106','et_ocs_278_2023',paragraphs([106])).
et_provenance_page('c278_2023_et_0106','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',107,'11.1.7. Na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei N.º 12.846/2013, cometido pela Contratada no processo de contratação ou por ocasião da execução contratual;').
et_source_item('et_ocs_278_2023',107,'11.1.7').
et_source_location('et_ocs_278_2023',107,pages([33])).
et_specification('et_ocs_278_2023',107,'oracle_database_software_support','documented_item','11.1.7. Na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei N.º 12.846/2013, cometido pela Contratada no processo de contratação ou por ocasião da execução contratual;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0107','11.1.7','11.1.7. Na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei N.º 12.846/2013, cometido pela Contratada no processo de contratação ou por ocasião da execução contratual;').
clause_of('c278_2023_et_0107','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0107','et_ocs_278_2023',paragraphs([107])).
et_provenance_page('c278_2023_et_0107','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',108,'11.1.8. Em razão da dissolução da contratada;').
et_source_item('et_ocs_278_2023',108,'11.1.8').
et_source_location('et_ocs_278_2023',108,pages([33])).
et_specification('et_ocs_278_2023',108,'oracle_database_software_support','documented_item','11.1.8. Em razão da dissolução da contratada;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0108','11.1.8','11.1.8. Em razão da dissolução da contratada;').
clause_of('c278_2023_et_0108','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0108','et_ocs_278_2023',paragraphs([108])).
et_provenance_page('c278_2023_et_0108','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',109,'11.1.9. Quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do contrato;').
et_source_item('et_ocs_278_2023',109,'11.1.9').
et_source_location('et_ocs_278_2023',109,pages([33])).
et_specification('et_ocs_278_2023',109,'oracle_database_software_support','documented_item','11.1.9. Quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do contrato;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0109','11.1.9','11.1.9. Quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do contrato;').
clause_of('c278_2023_et_0109','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0109','et_ocs_278_2023',paragraphs([109])).
et_provenance_page('c278_2023_et_0109','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',110,'11.1.10. Em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do contrato, que caracterize a impossibilidade de sua conclusão no prazo pactuado;').
et_source_item('et_ocs_278_2023',110,'11.1.10').
et_source_location('et_ocs_278_2023',110,pages([33])).
et_specification('et_ocs_278_2023',110,'oracle_database_software_support','documented_item','11.1.10. Em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do contrato, que caracterize a impossibilidade de sua conclusão no prazo pactuado;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0110','11.1.10','11.1.10. Em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do contrato, que caracterize a impossibilidade de sua conclusão no prazo pactuado;').
clause_of('c278_2023_et_0110','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0110','et_ocs_278_2023',paragraphs([110])).
et_provenance_page('c278_2023_et_0110','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',111,'11.1.11. Caracteriza inadimplemento das obrigações de pagamento pecuniário do contrato a mora superior a 90 (noventa) dias; Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
et_source_item('et_ocs_278_2023',111,'11.1.11').
et_source_location('et_ocs_278_2023',111,pages([33])).
et_specification('et_ocs_278_2023',111,'oracle_database_software_support','documented_item','11.1.11. Caracteriza inadimplemento das obrigações de pagamento pecuniário do contrato a mora superior a 90 (noventa) dias; Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0111','11.1.11','11.1.11. Caracteriza inadimplemento das obrigações de pagamento pecuniário do contrato a mora superior a 90 (noventa) dias; Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
clause_of('c278_2023_et_0111','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0111','et_ocs_278_2023',paragraphs([111])).
et_provenance_page('c278_2023_et_0111','et_ocs_278_2023',pages([33])).
et_source_paragraph('et_ocs_278_2023',112,'11.1.12. Os casos de extinção contratual convencionadas no subitem 11.1 acima deverão ser precedidos de notificação escrita à outra parte do contrato e oportunidade de defesa, dispensada a necessidade de interpelação judicial;').
et_source_item('et_ocs_278_2023',112,'11.1.12').
et_source_location('et_ocs_278_2023',112,pages([34])).
et_specification('et_ocs_278_2023',112,'oracle_database_software_support','documented_item','11.1.12. Os casos de extinção contratual convencionadas no subitem 11.1 acima deverão ser precedidos de notificação escrita à outra parte do contrato e oportunidade de defesa, dispensada a necessidade de interpelação judicial;').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0112','11.1.12','11.1.12. Os casos de extinção contratual convencionadas no subitem 11.1 acima deverão ser precedidos de notificação escrita à outra parte do contrato e oportunidade de defesa, dispensada a necessidade de interpelação judicial;').
clause_of('c278_2023_et_0112','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0112','et_ocs_278_2023',paragraphs([112])).
et_provenance_page('c278_2023_et_0112','et_ocs_278_2023',pages([34])).
et_source_paragraph('et_ocs_278_2023',113,'11.1.13. O contrato será extinto antes do término de sua vigência caso a Contratada deixe de comercializar, em condições de exclusividade, os serviços que compõem seu objeto; e').
et_source_item('et_ocs_278_2023',113,'11.1.13').
et_source_location('et_ocs_278_2023',113,pages([34])).
et_specification('et_ocs_278_2023',113,'oracle_database_software_support','documented_item','11.1.13. O contrato será extinto antes do término de sua vigência caso a Contratada deixe de comercializar, em condições de exclusividade, os serviços que compõem seu objeto; e').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0113','11.1.13','11.1.13. O contrato será extinto antes do término de sua vigência caso a Contratada deixe de comercializar, em condições de exclusividade, os serviços que compõem seu objeto; e').
clause_of('c278_2023_et_0113','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0113','et_ocs_278_2023',paragraphs([113])).
et_provenance_page('c278_2023_et_0113','et_ocs_278_2023',pages([34])).
et_source_paragraph('et_ocs_278_2023',114,'11.1.14. O pagamento será devido de forma proporcional, até a data do efetivo encerramento do contrato, obrigando-se a contratada a realizar as atividades demandadas pelo banco até o respectivo termo final.').
et_source_item('et_ocs_278_2023',114,'11.1.14').
et_source_location('et_ocs_278_2023',114,pages([34])).
et_specification('et_ocs_278_2023',114,'oracle_database_software_support','documented_item','11.1.14. O pagamento será devido de forma proporcional, até a data do efetivo encerramento do contrato, obrigando-se a contratada a realizar as atividades demandadas pelo banco até o respectivo termo final.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0114','11.1.14','11.1.14. O pagamento será devido de forma proporcional, até a data do efetivo encerramento do contrato, obrigando-se a contratada a realizar as atividades demandadas pelo banco até o respectivo termo final.').
clause_of('c278_2023_et_0114','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0114','et_ocs_278_2023',paragraphs([114])).
et_provenance_page('c278_2023_et_0114','et_ocs_278_2023',pages([34])).
et_source_paragraph('et_ocs_278_2023',115,'12. REAJUSTE').
et_source_item('et_ocs_278_2023',115,'12').
et_source_location('et_ocs_278_2023',115,pages([34])).
et_specification('et_ocs_278_2023',115,'oracle_database_software_support','documented_item','12. REAJUSTE').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0115','12','12. REAJUSTE').
clause_of('c278_2023_et_0115','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0115','et_ocs_278_2023',paragraphs([115])).
et_provenance_page('c278_2023_et_0115','et_ocs_278_2023',pages([34])).
et_source_paragraph('et_ocs_278_2023',116,'12.1. O Contrato poderá ser reajustado, anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
et_source_item('et_ocs_278_2023',116,'12.1').
et_source_location('et_ocs_278_2023',116,pages([34])).
et_specification('et_ocs_278_2023',116,'oracle_database_software_support','documented_item','12.1. O Contrato poderá ser reajustado, anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0116','12.1','12.1. O Contrato poderá ser reajustado, anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
clause_of('c278_2023_et_0116','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0116','et_ocs_278_2023',paragraphs([116])).
et_provenance_page('c278_2023_et_0116','et_ocs_278_2023',pages([34])).
et_source_paragraph('et_ocs_278_2023',117,'12.2. O reajuste do preço decorrerá da aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato.').
et_source_item('et_ocs_278_2023',117,'12.2').
et_source_location('et_ocs_278_2023',117,pages([34])).
et_specification('et_ocs_278_2023',117,'oracle_database_software_support','documented_item','12.2. O reajuste do preço decorrerá da aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato.').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0117','12.2','12.2. O reajuste do preço decorrerá da aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato.').
clause_of('c278_2023_et_0117','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0117','et_ocs_278_2023',paragraphs([117])).
et_provenance_page('c278_2023_et_0117','et_ocs_278_2023',pages([34])).
et_source_paragraph('et_ocs_278_2023',118,'12.3. A disciplina do reajuste observará o disposto nos instrumentos contratuais padrão do BNDES. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
et_source_item('et_ocs_278_2023',118,'12.3').
et_source_location('et_ocs_278_2023',118,pages([34])).
et_specification('et_ocs_278_2023',118,'oracle_database_software_support','documented_item','12.3. A disciplina do reajuste observará o disposto nos instrumentos contratuais padrão do BNDES. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
contract_clause('contrato_ocs_278_2023','c278_2023_et_0118','12.3','12.3. A disciplina do reajuste observará o disposto nos instrumentos contratuais padrão do BNDES. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
clause_of('c278_2023_et_0118','contrato_ocs_278_2023').
et_provenance('c278_2023_et_0118','et_ocs_278_2023',paragraphs([118])).
et_provenance_page('c278_2023_et_0118','et_ocs_278_2023',pages([34])).
et_document_link('et_ocs_278_2023','contrato_ocs_278_2023','c278_2023_main_0202').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de suporte técnico com direito de atualização de versão de software para o Sistema Gerenciador de Banco de Dados (SGBD) composto pelos programas Oracle Database Enterprise Edition, Oracle Diagnostics Pack, Oracle Partitioning, Oracle Real Application Cluster e Oracle Tuning Pack na modalidade Premier Support, incluindo os serviços do Oracle Priority Support, conforme especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c278_2023_norm_0001','contrato_ocs_278_2023').
contract_provenance('c278_2023_norm_0001','doc_ocs_278_2023',paragraphs([4])).
contract_provenance_page('c278_2023_norm_0001','doc_ocs_278_2023',pages([1])).
document_unit_parent('c278_2023_norm_0001','c278_2023_main_0004').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
contract_legal_relation('c278_2023_norm_0001','duty_to_act','c278_2023_provider','perform_contracted_service','none','general').
contract_action_target('c278_2023_norm_0001','perform_contracted_service','contracted_scope').
legal_relation_instance('c278_2023_norm_0001','duty_to_act','c278_2023_provider','perform_contracted_service').
instance_of('c278_2023_lm_0001','duty_to_act').
instance_of('c278_2023_lm_0001','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0001','c278_2023_norm_0001').
legal_moment_bearer('c278_2023_lm_0001','c278_2023_provider').
legal_moment_action('c278_2023_lm_0001','perform_contracted_service').
legal_moment_condition('c278_2023_lm_0001','none').
legal_moment_part_of_agreement('c278_2023_lm_0001','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0002','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 11.562.493,02 (onze milhões, quinhentos e sessenta e dois mil, quatrocentos e noventa e três reais e dois centavos, conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c278_2023_norm_0002','contrato_ocs_278_2023').
contract_provenance('c278_2023_norm_0002','doc_ocs_278_2023',paragraphs([16])).
contract_provenance_page('c278_2023_norm_0002','doc_ocs_278_2023',pages([3])).
document_unit_parent('c278_2023_norm_0002','c278_2023_main_0016').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c278_2023_norm_0002','duty_to_act','c278_2023_customer','pay_contract_price','according_to_contract_payment_conditions','general').
contract_action_target('c278_2023_norm_0002','pay_contract_price','contract_price').
instance_of('c278_2023_lm_0002','duty_to_act').
instance_of('c278_2023_lm_0002','sc_burden_or_lack').
legal_moment_source('c278_2023_lm_0002','c278_2023_norm_0002').
legal_moment_bearer('c278_2023_lm_0002','c278_2023_customer').
legal_moment_action('c278_2023_lm_0002','pay_contract_price').
legal_moment_condition('c278_2023_lm_0002','according_to_contract_payment_conditions').
legal_moment_part_of_agreement('c278_2023_lm_0002','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / V.','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c278_2023_norm_0003','contrato_ocs_278_2023').
contract_provenance('c278_2023_norm_0003','doc_ocs_278_2023',paragraphs([137])).
contract_provenance_page('c278_2023_norm_0003','doc_ocs_278_2023',pages([14])).
document_unit_parent('c278_2023_norm_0003','c278_2023_main_0137').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
contract_legal_relation('c278_2023_norm_0003','duty_to_act','c278_2023_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c278_2023_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
legal_relation_instance('c278_2023_norm_0003','duty_to_act','c278_2023_provider','comply_with_signed_confidentiality_term').
instance_of('c278_2023_lm_0003','duty_to_act').
instance_of('c278_2023_lm_0003','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0003','c278_2023_norm_0003').
legal_moment_bearer('c278_2023_lm_0003','c278_2023_provider').
legal_moment_action('c278_2023_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c278_2023_lm_0003','none').
legal_moment_part_of_agreement('c278_2023_lm_0003','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0004','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Alexandre Goes Zattar, que atualmente exerce a função de coordenador de serviços a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c278_2023_norm_0004','contrato_ocs_278_2023').
contract_provenance('c278_2023_norm_0004','doc_ocs_278_2023',paragraphs([164])).
contract_provenance_page('c278_2023_norm_0004','doc_ocs_278_2023',pages([17])).
document_unit_parent('c278_2023_norm_0004','c278_2023_main_0164').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c278_2023_norm_0004','right_to_action','c278_2023_customer','audit_contract_execution','none','general').
contract_action_target('c278_2023_norm_0004','audit_contract_execution','contract_execution').
legal_relation_instance('c278_2023_norm_0004','right_to_action','c278_2023_customer','audit_contract_execution').
instance_of('c278_2023_lm_0004','right_to_action').
instance_of('c278_2023_lm_0004','sc_entitlement').
legal_moment_source('c278_2023_lm_0004','c278_2023_norm_0004').
legal_moment_bearer('c278_2023_lm_0004','c278_2023_customer').
legal_moment_action('c278_2023_lm_0004','audit_contract_execution').
legal_moment_condition('c278_2023_lm_0004','none').
legal_moment_part_of_agreement('c278_2023_lm_0004','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil término da vigência deste Contrato;').
clause_of('c278_2023_norm_0005','contrato_ocs_278_2023').
contract_provenance('c278_2023_norm_0005','doc_ocs_278_2023',paragraphs([114])).
contract_provenance_page('c278_2023_norm_0005','doc_ocs_278_2023',pages([11,12])).
document_unit_parent('c278_2023_norm_0005','c278_2023_main_0114').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
contract_legal_relation('c278_2023_norm_0005','duty_to_act','c278_2023_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c278_2023_norm_0005','return_customer_resources','customer_resources').
instance_of('c278_2023_lm_0005','duty_to_act').
instance_of('c278_2023_lm_0005','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0005','c278_2023_norm_0005').
legal_moment_bearer('c278_2023_lm_0005','c278_2023_provider').
legal_moment_action('c278_2023_lm_0005','return_customer_resources').
legal_moment_condition('c278_2023_lm_0005','at_contract_end_if_provided').
legal_moment_part_of_agreement('c278_2023_lm_0005','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil término da vigência deste Contrato;').
clause_of('c278_2023_norm_0006','contrato_ocs_278_2023').
contract_provenance('c278_2023_norm_0006','doc_ocs_278_2023',paragraphs([114])).
contract_provenance_page('c278_2023_norm_0006','doc_ocs_278_2023',pages([11,12])).
document_unit_parent('c278_2023_norm_0006','c278_2023_main_0114').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
contract_legal_relation('c278_2023_norm_0006','duty_to_act','c278_2023_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c278_2023_norm_0006','revoke_professional_access_profiles','provider_staff_access_profiles').
instance_of('c278_2023_lm_0006','duty_to_act').
instance_of('c278_2023_lm_0006','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0006','c278_2023_norm_0006').
legal_moment_bearer('c278_2023_lm_0006','c278_2023_provider').
legal_moment_action('c278_2023_lm_0006','revoke_professional_access_profiles').
legal_moment_condition('c278_2023_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c278_2023_lm_0006','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0007','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao Contrato OCS nº 278/2023 Contratante: BNDES Contratado: Oracle do Brasil término da vigência deste Contrato;').
clause_of('c278_2023_norm_0007','contrato_ocs_278_2023').
contract_provenance('c278_2023_norm_0007','doc_ocs_278_2023',paragraphs([114])).
contract_provenance_page('c278_2023_norm_0007','doc_ocs_278_2023',pages([11,12])).
document_unit_parent('c278_2023_norm_0007','c278_2023_main_0114').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
contract_legal_relation('c278_2023_norm_0007','duty_to_act','c278_2023_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c278_2023_norm_0007','delete_professional_mailboxes','provider_staff_mailboxes').
instance_of('c278_2023_lm_0007','duty_to_act').
instance_of('c278_2023_lm_0007','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0007','c278_2023_norm_0007').
legal_moment_bearer('c278_2023_lm_0007','c278_2023_provider').
legal_moment_action('c278_2023_lm_0007','delete_professional_mailboxes').
legal_moment_condition('c278_2023_lm_0007','at_contract_end_if_existing').
legal_moment_part_of_agreement('c278_2023_lm_0007','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0008','1.1','1.1. Contratação direta, por inexigibilidade de licitação, da Oracle do Brasil Sistemas Ltda. Para prestação de serviços de suporte técnico com direito de atualização de versão de software para o Sistema Gerenciador de Banco de Dados (SGBD) composto pelos programas Oracle Database Enterprise Edition, Oracle Diagnostics Pack, Oracle Partitioning, Oracle Real Application Cluster e Oracle Tuning Pack na modalidade Premier Support, incluindo os serviços do Oracle Priority Support.').
clause_of('c278_2023_norm_0008','contrato_ocs_278_2023').
et_provenance('c278_2023_norm_0008','et_ocs_278_2023',paragraphs([3])).
et_provenance_page('c278_2023_norm_0008','et_ocs_278_2023',pages([24])).
document_unit_parent('c278_2023_norm_0008','c278_2023_et_0003').
action_type('provide_software_update_and_support').
action_label('provide_software_update_and_support','provide software update and support').
et_legal_relation('c278_2023_norm_0008','duty_to_act','c278_2023_provider','provide_software_update_and_support','none','general').
et_action_target('c278_2023_norm_0008','provide_software_update_and_support','customer_software_platform').
et_clause_scope('c278_2023_norm_0008','general').
legal_relation_instance('c278_2023_norm_0008','duty_to_act','c278_2023_provider','provide_software_update_and_support').
instance_of('c278_2023_lm_0008','duty_to_act').
instance_of('c278_2023_lm_0008','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0008','c278_2023_norm_0008').
legal_moment_bearer('c278_2023_lm_0008','c278_2023_provider').
legal_moment_action('c278_2023_lm_0008','provide_software_update_and_support').
legal_moment_condition('c278_2023_lm_0008','none').
legal_moment_part_of_agreement('c278_2023_lm_0008','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0009','2.4.3 / 2.4.5','2.4.3. O serviço de suporte técnico será prestado nas modalidades via Web e telefônica. 2.4.5. O serviço de suporte técnico deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados), em ambas as modalidades.').
clause_of('c278_2023_norm_0009','contrato_ocs_278_2023').
et_provenance('c278_2023_norm_0009','et_ocs_278_2023',paragraphs([23,25])).
et_provenance_page('c278_2023_norm_0009','et_ocs_278_2023',pages([26])).
document_unit_parent('c278_2023_norm_0009','c278_2023_et_0023').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
et_legal_relation('c278_2023_norm_0009','duty_to_act','c278_2023_provider','provide_technical_support','none','general').
et_action_target('c278_2023_norm_0009','provide_technical_support','customer_systems').
et_clause_scope('c278_2023_norm_0009','general').
legal_relation_instance('c278_2023_norm_0009','duty_to_act','c278_2023_provider','provide_technical_support').
instance_of('c278_2023_lm_0009','duty_to_act').
instance_of('c278_2023_lm_0009','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0009','c278_2023_norm_0009').
legal_moment_bearer('c278_2023_lm_0009','c278_2023_provider').
legal_moment_action('c278_2023_lm_0009','provide_technical_support').
legal_moment_condition('c278_2023_lm_0009','none').
legal_moment_part_of_agreement('c278_2023_lm_0009','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0010','2.4.6','2.4.6. O BNDES deverá ser informado pela Contratada sobre a descoberta de erros no Sistema Gerenciador de Banco de Dados Oracle durante toda a vigência do Contrato. A descrição destes erros e seus possíveis impactos devem ser devidamente comunicados ao BNDES.').
clause_of('c278_2023_norm_0010','contrato_ocs_278_2023').
et_provenance('c278_2023_norm_0010','et_ocs_278_2023',paragraphs([26])).
et_provenance_page('c278_2023_norm_0010','et_ocs_278_2023',pages([26])).
document_unit_parent('c278_2023_norm_0010','c278_2023_et_0026').
action_type('inform_customer_about_database_errors_and_impacts').
action_label('inform_customer_about_database_errors_and_impacts','inform customer about database errors and impacts').
et_legal_relation('c278_2023_norm_0010','duty_to_act','c278_2023_provider','inform_customer_about_database_errors_and_impacts','none','general').
et_action_target('c278_2023_norm_0010','inform_customer_about_database_errors_and_impacts','customer_oracle_database_software').
et_clause_scope('c278_2023_norm_0010','general').
legal_relation_instance('c278_2023_norm_0010','duty_to_act','c278_2023_provider','inform_customer_about_database_errors_and_impacts').
instance_of('c278_2023_lm_0010','duty_to_act').
instance_of('c278_2023_lm_0010','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0010','c278_2023_norm_0010').
legal_moment_bearer('c278_2023_lm_0010','c278_2023_provider').
legal_moment_action('c278_2023_lm_0010','inform_customer_about_database_errors_and_impacts').
legal_moment_condition('c278_2023_lm_0010','none').
legal_moment_part_of_agreement('c278_2023_lm_0010','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0011','2.4.7','2.4.7. A Contratada deverá garantir o funcionamento dos softwares componentes da solução e o fornecimento de novas versões pelo prazo de vigência do Contrato.').
clause_of('c278_2023_norm_0011','contrato_ocs_278_2023').
et_provenance('c278_2023_norm_0011','et_ocs_278_2023',paragraphs([27])).
et_provenance_page('c278_2023_norm_0011','et_ocs_278_2023',pages([26])).
document_unit_parent('c278_2023_norm_0011','c278_2023_et_0027').
action_type('ensure_software_functioning_and_supply_new_versions').
action_label('ensure_software_functioning_and_supply_new_versions','ensure software functioning and supply new versions').
et_legal_relation('c278_2023_norm_0011','duty_to_act','c278_2023_provider','ensure_software_functioning_and_supply_new_versions','none','general').
et_action_target('c278_2023_norm_0011','ensure_software_functioning_and_supply_new_versions','customer_oracle_database_software').
et_clause_scope('c278_2023_norm_0011','general').
legal_relation_instance('c278_2023_norm_0011','duty_to_act','c278_2023_provider','ensure_software_functioning_and_supply_new_versions').
instance_of('c278_2023_lm_0011','duty_to_act').
instance_of('c278_2023_lm_0011','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0011','c278_2023_norm_0011').
legal_moment_bearer('c278_2023_lm_0011','c278_2023_provider').
legal_moment_action('c278_2023_lm_0011','ensure_software_functioning_and_supply_new_versions').
legal_moment_condition('c278_2023_lm_0011','none').
legal_moment_part_of_agreement('c278_2023_lm_0011','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0012','2.4.9','2.4.9. A Contratada deverá disponibilizar, através de um sistema de suporte técnico via Internet, as informações sobre patches de correção, com as respectivas plataformas suportadas, para todos os programas da Oracle listados no item 2.1. As correções lançadas (patches) deverão estar disponíveis para download no referido sistema de suporte via Internet.').
clause_of('c278_2023_norm_0012','contrato_ocs_278_2023').
et_provenance('c278_2023_norm_0012','et_ocs_278_2023',paragraphs([29])).
et_provenance_page('c278_2023_norm_0012','et_ocs_278_2023',pages([26])).
document_unit_parent('c278_2023_norm_0012','c278_2023_et_0029').
action_type('make_patches_available_for_download').
action_label('make_patches_available_for_download','make patches available for download').
et_legal_relation('c278_2023_norm_0012','duty_to_act','c278_2023_provider','make_patches_available_for_download','none','general').
et_action_target('c278_2023_norm_0012','make_patches_available_for_download','customer_oracle_database_software').
et_clause_scope('c278_2023_norm_0012','general').
legal_relation_instance('c278_2023_norm_0012','duty_to_act','c278_2023_provider','make_patches_available_for_download').
instance_of('c278_2023_lm_0012','duty_to_act').
instance_of('c278_2023_lm_0012','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0012','c278_2023_norm_0012').
legal_moment_bearer('c278_2023_lm_0012','c278_2023_provider').
legal_moment_action('c278_2023_lm_0012','make_patches_available_for_download').
legal_moment_condition('c278_2023_lm_0012','none').
legal_moment_part_of_agreement('c278_2023_lm_0012','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0013','2.4.11','2.4.11. O BNDES deverá ter como opção executar ou não as atualizações de softwares disponibilizadas. Marco Antonio Bhering da Silva Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
clause_of('c278_2023_norm_0013','contrato_ocs_278_2023').
et_provenance('c278_2023_norm_0013','et_ocs_278_2023',paragraphs([31])).
et_provenance_page('c278_2023_norm_0013','et_ocs_278_2023',pages([26])).
document_unit_parent('c278_2023_norm_0013','c278_2023_et_0031').
action_type('choose_whether_to_install_updates').
action_label('choose_whether_to_install_updates','choose whether to install updates').
et_legal_relation('c278_2023_norm_0013','right_to_action','c278_2023_customer','choose_whether_to_install_updates','none','general').
et_action_target('c278_2023_norm_0013','choose_whether_to_install_updates','customer_oracle_database_software').
et_clause_scope('c278_2023_norm_0013','general').
legal_relation_instance('c278_2023_norm_0013','right_to_action','c278_2023_customer','choose_whether_to_install_updates').
instance_of('c278_2023_lm_0013','right_to_action').
instance_of('c278_2023_lm_0013','sc_entitlement').
legal_moment_source('c278_2023_lm_0013','c278_2023_norm_0013').
legal_moment_bearer('c278_2023_lm_0013','c278_2023_customer').
legal_moment_action('c278_2023_lm_0013','choose_whether_to_install_updates').
legal_moment_condition('c278_2023_lm_0013','none').
legal_moment_part_of_agreement('c278_2023_lm_0013','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0014','2.4.12','2.4.12. Ao final do prazo de vigência contratual, o BNDES terá as licenças de uso dos softwares componentes da solução por tempo indeterminado, na última versão disponível quando do término do Contrato.').
clause_of('c278_2023_norm_0014','contrato_ocs_278_2023').
et_provenance('c278_2023_norm_0014','et_ocs_278_2023',paragraphs([32])).
et_provenance_page('c278_2023_norm_0014','et_ocs_278_2023',pages([27])).
document_unit_parent('c278_2023_norm_0014','c278_2023_et_0032').
action_type('retain_perpetual_software_licenses').
action_label('retain_perpetual_software_licenses','retain perpetual software licenses').
et_legal_relation('c278_2023_norm_0014','right_to_action','c278_2023_customer','retain_perpetual_software_licenses','at_contract_end','general').
et_action_target('c278_2023_norm_0014','retain_perpetual_software_licenses','customer_oracle_database_software').
et_clause_scope('c278_2023_norm_0014','general').
instance_of('c278_2023_lm_0014','right_to_action').
instance_of('c278_2023_lm_0014','sc_entitlement').
legal_moment_source('c278_2023_lm_0014','c278_2023_norm_0014').
legal_moment_bearer('c278_2023_lm_0014','c278_2023_customer').
legal_moment_action('c278_2023_lm_0014','retain_perpetual_software_licenses').
legal_moment_condition('c278_2023_lm_0014','at_contract_end').
legal_moment_part_of_agreement('c278_2023_lm_0014','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0015','2.4.13','2.4.13. A Contratada deverá disponibilizar ao BNDES estrutura de pesquisa em base de conhecimento de solução de problemas e documentos técnicos.').
clause_of('c278_2023_norm_0015','contrato_ocs_278_2023').
et_provenance('c278_2023_norm_0015','et_ocs_278_2023',paragraphs([33])).
et_provenance_page('c278_2023_norm_0015','et_ocs_278_2023',pages([27])).
document_unit_parent('c278_2023_norm_0015','c278_2023_et_0033').
action_type('supply_knowledge_base_access').
action_label('supply_knowledge_base_access','supply knowledge base access').
et_legal_relation('c278_2023_norm_0015','duty_to_act','c278_2023_provider','supply_knowledge_base_access','none','general').
et_action_target('c278_2023_norm_0015','supply_knowledge_base_access','customer_oracle_support_portal').
et_clause_scope('c278_2023_norm_0015','general').
legal_relation_instance('c278_2023_norm_0015','duty_to_act','c278_2023_provider','supply_knowledge_base_access').
instance_of('c278_2023_lm_0015','duty_to_act').
instance_of('c278_2023_lm_0015','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0015','c278_2023_norm_0015').
legal_moment_bearer('c278_2023_lm_0015','c278_2023_provider').
legal_moment_action('c278_2023_lm_0015','supply_knowledge_base_access').
legal_moment_condition('c278_2023_lm_0015','none').
legal_moment_part_of_agreement('c278_2023_lm_0015','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0016','2.4.14','2.4.14. O BNDES poderá efetuar um número ilimitado de chamados de suporte técnico durante a vigência do contrato para suprir suas necessidades de utilização do Sistema Gerenciador do Banco de Dados.').
clause_of('c278_2023_norm_0016','contrato_ocs_278_2023').
et_provenance('c278_2023_norm_0016','et_ocs_278_2023',paragraphs([34])).
et_provenance_page('c278_2023_norm_0016','et_ocs_278_2023',pages([27])).
document_unit_parent('c278_2023_norm_0016','c278_2023_et_0034').
action_type('open_unlimited_support_requests').
action_label('open_unlimited_support_requests','open unlimited support requests').
et_legal_relation('c278_2023_norm_0016','right_to_action','c278_2023_customer','open_unlimited_support_requests','none','general').
et_action_target('c278_2023_norm_0016','open_unlimited_support_requests','customer_oracle_database_software').
et_clause_scope('c278_2023_norm_0016','general').
legal_relation_instance('c278_2023_norm_0016','right_to_action','c278_2023_customer','open_unlimited_support_requests').
instance_of('c278_2023_lm_0016','right_to_action').
instance_of('c278_2023_lm_0016','sc_entitlement').
legal_moment_source('c278_2023_lm_0016','c278_2023_norm_0016').
legal_moment_bearer('c278_2023_lm_0016','c278_2023_customer').
legal_moment_action('c278_2023_lm_0016','open_unlimited_support_requests').
legal_moment_condition('c278_2023_lm_0016','none').
legal_moment_part_of_agreement('c278_2023_lm_0016','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0017','2.4.16','2.4.16. A Contratada deverá fornecer um conjunto mínimo de 12 identificadores e respectivas senhas de acesso para pessoas autorizadas a abrir e acompanhar os chamados de suporte.').
clause_of('c278_2023_norm_0017','contrato_ocs_278_2023').
et_provenance('c278_2023_norm_0017','et_ocs_278_2023',paragraphs([36])).
et_provenance_page('c278_2023_norm_0017','et_ocs_278_2023',pages([27])).
document_unit_parent('c278_2023_norm_0017','c278_2023_et_0036').
action_type('supply_support_portal_credentials_to_customer').
action_label('supply_support_portal_credentials_to_customer','supply support portal credentials to customer').
et_legal_relation('c278_2023_norm_0017','duty_to_act','c278_2023_provider','supply_support_portal_credentials_to_customer','none','general').
et_action_target('c278_2023_norm_0017','supply_support_portal_credentials_to_customer','customer_oracle_support_portal').
et_clause_scope('c278_2023_norm_0017','general').
legal_relation_instance('c278_2023_norm_0017','duty_to_act','c278_2023_provider','supply_support_portal_credentials_to_customer').
instance_of('c278_2023_lm_0017','duty_to_act').
instance_of('c278_2023_lm_0017','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0017','c278_2023_norm_0017').
legal_moment_bearer('c278_2023_lm_0017','c278_2023_provider').
legal_moment_action('c278_2023_lm_0017','supply_support_portal_credentials_to_customer').
legal_moment_condition('c278_2023_lm_0017','none').
legal_moment_part_of_agreement('c278_2023_lm_0017','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0018','2.4.17','2.4.17. Ao final da abertura de cada atendimento, a Contratada deverá emitir um registro do chamado técnico contendo no mínimo:').
clause_of('c278_2023_norm_0018','contrato_ocs_278_2023').
et_provenance('c278_2023_norm_0018','et_ocs_278_2023',paragraphs([37])).
et_provenance_page('c278_2023_norm_0018','et_ocs_278_2023',pages([27])).
document_unit_parent('c278_2023_norm_0018','c278_2023_et_0037').
action_type('issue_support_ticket_record').
action_label('issue_support_ticket_record','issue support ticket record').
et_legal_relation('c278_2023_norm_0018','duty_to_act','c278_2023_provider','issue_support_ticket_record','none','general').
et_action_target('c278_2023_norm_0018','issue_support_ticket_record','customer_support_requests').
et_clause_scope('c278_2023_norm_0018','general').
legal_relation_instance('c278_2023_norm_0018','duty_to_act','c278_2023_provider','issue_support_ticket_record').
instance_of('c278_2023_lm_0018','duty_to_act').
instance_of('c278_2023_lm_0018','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0018','c278_2023_norm_0018').
legal_moment_bearer('c278_2023_lm_0018','c278_2023_provider').
legal_moment_action('c278_2023_lm_0018','issue_support_ticket_record').
legal_moment_condition('c278_2023_lm_0018','none').
legal_moment_part_of_agreement('c278_2023_lm_0018','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0019','2.4.19','2.4.19. O direito de atualização de versão de software consiste em fornecer: a) Atualizações de programas, correções, alertas de segurança e atualizações críticas de patches; b) Atualizações fiscais, legais e reguladoras; c) Scripts de atualização; e d) Versões principais de produtos e tecnologias, o que inclui: versões de manutenção geral, versões de funcionalidade escolhidas e atualizações de documentação.').
clause_of('c278_2023_norm_0019','contrato_ocs_278_2023').
et_provenance('c278_2023_norm_0019','et_ocs_278_2023',paragraphs([46])).
et_provenance_page('c278_2023_norm_0019','et_ocs_278_2023',pages([28])).
document_unit_parent('c278_2023_norm_0019','c278_2023_et_0046').
action_type('supply_updates_fixes_security_alerts_and_new_releases').
action_label('supply_updates_fixes_security_alerts_and_new_releases','supply updates fixes security alerts and new releases').
et_legal_relation('c278_2023_norm_0019','duty_to_act','c278_2023_provider','supply_updates_fixes_security_alerts_and_new_releases','none','general').
et_action_target('c278_2023_norm_0019','supply_updates_fixes_security_alerts_and_new_releases','customer_oracle_database_software').
et_clause_scope('c278_2023_norm_0019','general').
legal_relation_instance('c278_2023_norm_0019','duty_to_act','c278_2023_provider','supply_updates_fixes_security_alerts_and_new_releases').
instance_of('c278_2023_lm_0019','duty_to_act').
instance_of('c278_2023_lm_0019','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0019','c278_2023_norm_0019').
legal_moment_bearer('c278_2023_lm_0019','c278_2023_provider').
legal_moment_action('c278_2023_lm_0019','supply_updates_fixes_security_alerts_and_new_releases').
legal_moment_condition('c278_2023_lm_0019','none').
legal_moment_part_of_agreement('c278_2023_lm_0019','contrato_ocs_278_2023').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0020','8.18','8.18. Aceitar, em todos os aspectos, a fiscalização, por parte do BNDES, nos serviços executados.').
clause_of('c278_2023_norm_0020','contrato_ocs_278_2023').
et_provenance('c278_2023_norm_0020','et_ocs_278_2023',paragraphs([80])).
et_provenance_page('c278_2023_norm_0020','et_ocs_278_2023',pages([31])).
document_unit_parent('c278_2023_norm_0020','c278_2023_et_0080').
et_legal_relation('c278_2023_norm_0020','right_to_action','c278_2023_customer','audit_contract_execution','none','general').
et_action_target('c278_2023_norm_0020','audit_contract_execution','contract_execution').
et_clause_scope('c278_2023_norm_0020','general').
legal_relation_instance('c278_2023_norm_0020','right_to_action','c278_2023_customer','audit_contract_execution').
instance_of('c278_2023_lm_0020','right_to_action').
instance_of('c278_2023_lm_0020','sc_entitlement').
legal_moment_source('c278_2023_lm_0020','c278_2023_norm_0020').
legal_moment_bearer('c278_2023_lm_0020','c278_2023_customer').
legal_moment_action('c278_2023_lm_0020','audit_contract_execution').
legal_moment_condition('c278_2023_lm_0020','none').
legal_moment_part_of_agreement('c278_2023_lm_0020','contrato_ocs_278_2023').
annex_document_status('contrato_ocs_278_2023',1,'executed_contract_annex').
annex_source_unit('doc_ocs_278_2023',1,'page_23',[23],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 23').
annex_source_unit('doc_ocs_278_2023',1,'page_24',[24],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 1. OBJETO 1.1. Contratação direta, por inexigibilidade de licitação, da Oracle do Brasil Sistemas Ltda. Para prestação de serviços de suporte técnico com direito de atualização de versão de software para o Sistema Gerenciador de Banco de Dados (SGBD) composto pelos programas Oracle Database Enterprise Edition, Oracle Diagnostics Pack, Oracle Partitioning, Oracle Real Application Cluster e Oracle Tuning Pack na modalidade Premier Support, incluindo os serviços do Oracle Priority Support. 2. DETALHAMENTO DO OBJETO 2.1. Os serviços acima relacionados deverão ser prestados considerando-se a seguinte quantidade de licenças dos softwares: Quantidade de Programa CSI Núcleos licenças Oracle Database Enterprise Edition 17634956 1032 516 Oracle Real Application Clusters 17634956 656 328 Oracle Partitioning 17634956 1032 516 Diagnostics Pack 17634956 1032 516 Oracle Tuning Pack 17634956 1032 516 2.2. As licenças adquiridas pelo BNDES no âmbito do Contrato OCS nº 212/2010 previam o uso ilimitado durante a vigência do respectivo Contrato (ULA – Unlimited License Agreement). A tabela acima considera o quantitativo de licenças após o término da vigência do Contrato OCS nº 212/2010, quando as licenças do BNDES foram certificadas e passaram a ser limitadas, e os quantitativos foram somados ao total de licenças atendidas pelo Contrato OCS nº 248/2010. 2.3. O BNDES se reserva o direito de efetuar conexão dos produtos listados no item 2.1 com produtos de outros fornecedores, seja hardware ou software, Elaborado por: Revisado por: 24 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_278_2023',1,'page_25',[25],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 desde que tal iniciativa não implique incompatibilidade entre os produtos. A efetivação de tal medida não poderá, sob qualquer hipótese, servir de pretexto para a Contratada desobrigar-se da prestação do serviço de suporte técnico e de demais compromissos previstos no Contrato. 2.4. O SERVIÇO DE SUPORTE TÉCNICO CONSISTE: 2.4.1. Todas as atividades necessárias para garantir a operação contínua dos softwares componentes da solução. 2.4.2. Oracle Premier Support com Oracle Priority Support com o seguinte descritivo: 2.4.2.1. Deverá ser fornecido pela CONTRATADA m ponto de contato principal para garantir que todas as necessidades de suporte sejam atendidas de forma eficaz; 2.4.2.2. Deverão ser providos os seguintes serviços: 2.4.2.2.1. Documentar os detalhes de contato dos principais contatos da Oracle, os seus contatos técnicos para o Suporte Premier Support da Oracle, a equipe de escalação para a gestão; 2.4.2.2.2. Oferecer acesso a um portal da web específico para clientes a partir da assinatura do contrato. 2.4.2.2.3. Rever todas as atividades dos Serviços de Suporte da Oracle, incluindo as atividades de solicitação de serviços (“SR’s”) referentes às solicitações de serviços individuais registradas por seus contatos de clientes. A revisão pode consistir em relatórios de status, próximos passos, se houver, e na revisão de suas prioridades da solicitação; 2.4.2.2.4. Gestão, priorização e escalação da SR; 2.4.2.2.5. Informar o status de suas SR’s, conforme solicitado; 2.4.2.2.6. Facilitar a comunicação entre a Oracle e corpo técnico do BNDES; 2.4.2.2.7. Informar, no que se refere aos serviços do suporte técnico, sobre alertas, lançamentos, atualizações de firmware e correções da Oracle relacionados com os produtos da Oracle, incluindo atualizações de correções críticas dentro do portal do fabricante. 2.4.2.3. Resolução de dúvidas e esclarecimentos relativos à utilização e configuração das funcionalidades relacionadas a cada software Elaborado por: Revisado por: 25 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_278_2023',1,'page_26',[26],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 componentes da solução; 2.4.2.4. Resolução de problemas de desempenho do ambiente; e 2.4.2.5. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades dos softwares que compõem a solução. 2.4.3. O serviço de suporte técnico será prestado nas modalidades via Web e telefônica. 2.4.4. O serviço de suporte técnico telefônico será prestado em idioma português do Brasil. 2.4.5. O serviço de suporte técnico deverá estar disponível para abertura e acompanhamento de chamados em tempo integral (24 horas por dia, sete dias por semana, todos os dias do ano, inclusive sábados, domingos e feriados), em ambas as modalidades. 2.4.6. O BNDES deverá ser informado pela Contratada sobre a descoberta de erros no Sistema Gerenciador de Banco de Dados Oracle durante toda a vigência do Contrato. A descrição destes erros e seus possíveis impactos devem ser devidamente comunicados ao BNDES. 2.4.7. A Contratada deverá garantir o funcionamento dos softwares componentes da solução e o fornecimento de novas versões pelo prazo de vigência do Contrato. 2.4.8. Durante o prazo de vigência contratual todas as ocorrências verificadas no objeto contratado deverão ser atendidas pela Contratada sem ônus adicional para o BNDES. 2.4.9. A Contratada deverá disponibilizar, através de um sistema de suporte técnico via Internet, as informações sobre patches de correção, com as respectivas plataformas suportadas, para todos os programas da Oracle listados no item 2.1. As correções lançadas (patches) deverão estar disponíveis para download no referido sistema de suporte via Internet. 2.4.10. A Contratada também deverá comunicar e disponibilizar, através do sistema de suporte técnico via Internet mencionado no item anterior, o lançamento de versões de produtos, com as respectivas plataformas suportadas, para todos os programas da Oracle listados no item 2.1. As versões lançadas deverão estar disponíveis para download no referido sistema de suporte via Internet. 2.4.11. O BNDES deverá ter como opção executar ou não as atualizações de softwares disponibilizadas. Elaborado por: Revisado por: 26 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_278_2023',1,'page_27',[27],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 2.4.12. Ao final do prazo de vigência contratual, o BNDES terá as licenças de uso dos softwares componentes da solução por tempo indeterminado, na última versão disponível quando do término do Contrato. 2.4.13. A Contratada deverá disponibilizar ao BNDES estrutura de pesquisa em base de conhecimento de solução de problemas e documentos técnicos. 2.4.14. O BNDES poderá efetuar um número ilimitado de chamados de suporte técnico durante a vigência do contrato para suprir suas necessidades de utilização do Sistema Gerenciador do Banco de Dados. 2.4.15. A Contratada deverá fornecer ao BNDES um número de telefone que possibilite ligações gratuitas para sua central de suporte técnico (tipo 0800), para fins de abertura e acompanhamento de chamados. 2.4.16. A Contratada deverá fornecer um conjunto mínimo de 12 identificadores e respectivas senhas de acesso para pessoas autorizadas a abrir e acompanhar os chamados de suporte. 2.4.17. Ao final da abertura de cada atendimento, a Contratada deverá emitir um registro do chamado técnico contendo no mínimo: 2.4.17.1. Número do chamado; 2.4.17.2. Data e hora do chamado; 2.4.17.3. Severidade do erro. 2.4.18. Ao abrir um chamado, o BNDES poderá classificá-lo em 4 (quatro) níveis de severidade: 2.4.18.1. Severidade 1 – Interrupção Crítica - O uso em produção do SGBD é paralisado ou está severamente impactado de tal forma que é impossível continuar trabalhando de forma razoável. A operação passa a ser crítica para o negócio e a situação constitui uma emergência. Um problema com severidade 1 pode possuir uma ou mais das seguintes características: informação corrompida; uma função crítica documentada não está disponível; o SGBD se desliga, causando demoras inaceitáveis ou indefinidas para recursos ou respostas; o SGBD falha repetidamente, após tentativas de reinicialização. 2.4.18.2. Severidade 2 – Redução Significativa - O problema causa uma grave perda de funcionalidade. Não está disponível nenhuma alternativa ou workaround (solução de contorno), no entanto, a operação pode continuar de modo restrito. 2.4.18.3. Severidade 3 – Problema Técnico - O problema causa uma Elaborado por: Revisado por: 27 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_278_2023',1,'page_28',[28],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 pequena perda do serviço. O impacto é uma inconveniência, a qual pode exigir uma alternativa ou um workaround para restaurar as funcionalidades. 2.4.18.4. Severidade 4 – Orientação Geral - O problema não causa nenhuma perda de funcionalidade, nem impede a operação dos sistemas. Os chamados podem tratar de requisição de informações, melhorias ou esclarecimentos relativos à documentação sem impacto na operação do SGBD. 2.4.19. O direito de atualização de versão de software consiste em fornecer: a) Atualizações de programas, correções, alertas de segurança e atualizações críticas de patches; b) Atualizações fiscais, legais e reguladoras; c) Scripts de atualização; e d) Versões principais de produtos e tecnologias, o que inclui: versões de manutenção geral, versões de funcionalidade escolhidas e atualizações de documentação. 3. GARANTIA DO SERVIÇO 3.1. A Contratada dará garantia de 90 (noventa) dias, nos termos do contrato e seus anexos. 4. NÍVEIS DE SERVIÇO 4.1. A Contratada deverá respeitar os seguintes níveis mínimos de serviço para o suporte técnico (item 1.1): Elaborado por: Revisado por: 28 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_278_2023',1,'page_29',[29],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Severidade Nível de Serviço 1 90% das solicitações de serviços deverão ser respondidas dentro de 1 hora, com disponibilidade 24x7. 2 90% das solicitações de serviços deverão ser respondidas dentro de 2 horas e 30 minutos. 3 90% das solicitações de serviços deverão ser respondidas até no próximo dia útil. 4 90% das solicitações de serviços deverão ser respondidas até no próximo dia útil. 5. AJUSTES DE PAGAMENTO 5.1. O Contratado deverá garantir os Níveis Mínimos de Serviço definidos, providenciando a apuração mensal desses níveis e sua apresentação detalhada, em um relatório, apresentado até o 10º (décimo) dia útil do mês seguinte para análise e validação do BNDES durante a prestação do serviço, definidos no item 4. 5.2. Na hipótese de a Contratada deixar de garantir os níveis de serviço previstos no item acima, por problemas alheios ao BNDES, ficará sujeita à aplicação de ajuste na fatura mensal, calculado sobre o valor da mesma. 5.3. Tal ajuste será calculado através da aplicação de desconto de 0,25% (vinte e cinco décimos por cento) sobre a fatura mensal para cada meia hora de atraso. 5.4. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. 5.5. Os descontos serão efetuados na fatura mensal correspondente à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço. 5.6. Os descontos mensais serão limitados a 10% (dez por cento) do valor da fatura mensal. Na hipótese em que a soma dos ajustes de pagamento exceda esse limite no período de um mês, além da aplicação do ajuste nesse percentual, a Contratada estará sujeita à aplicação das penalidades previstas no item 10. Elaborado por: Revisado por: 29 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_278_2023',1,'page_30',[30],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 6. GARANTIA CONTRATUAL 6.1. A Contratada deverá prestar garantia contratual no montante de 5% (cinco por cento) do valor global do Contrato, na modalidade que vier a escolher, dentre as previstas no art. 70, § 1º da Lei nº 13.303/2016, no prazo de até 10 (dez) dias úteis a contar da assinatura do Contrato, prorrogável a critério do BNDES, sob pena de aplicação de multa nos termos do Contrato. 7. VIGÊNCIA CONTRATUAL 7.1. O Contrato terá vigência de 24 (vinte e quatro) meses contados da data de assinatura do Contrato ou da data de término da vigência do Contrato OCS nº 423/2018 (26/10/2023), o que ocorrer por último, para o serviço de suporte técnico com direito de atualização, podendo ser prorrogado até o limite legal de 60 (sessenta) meses. 8. OBRIGAÇÕES DA CONTRATADA 8.1. Não efetuar a contratação nem a alocação, na execução dos serviços, de familiares de dirigente, empregado do sistema BNDES ou autoridade do ente público a que o sistema BNDES estiver subordinado, nos termos do art. 38, parágrafo único, inciso II, da Lei nº 13.303/2016 e do Decreto nº 7.203/2010. 8.2. Observar, na execução do objeto do Contrato, todas as condições estabelecidas na sua proposta e nestas Especificações Técnicas. 8.3. Conhecer as Diretrizes de Política de Segurança estabelecidas pelo BNDES, necessárias para assegurar a integridade e o sigilo das informações, observando a CONTRATADA as suas próprias políticas de segurança de informação. 8.4. Notificar ao BNDES, por escrito, quaisquer fatos que possam por em risco a execução do presente objeto. 8.5. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato. 8.6. Notificar ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso. 8.7. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Elaborado por: Revisado por: 30 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_278_2023',1,'page_31',[31],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 8.8. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato. 8.9. Exigir que seus empregados utilizem as informações decorrentes do Contrato como informações classificadas como confidenciais. 8.10. Entregar, impreterivelmente, ao término do Contrato - ou a qualquer tempo, a pedido do BNDES - todas as documentações que o BNDES tenha lhe fornecido. 8.11. Observar as demais normas relativas ao sigilo e à confidencialidade de informações e dados disponibilizados, conforme determinado no Termo de Confidencialidade a ser assinado pelo representante legal da Contratada. 8.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no item 8.11. 8.13. Observar as normas de segurança no acesso às dependências do BNDES. 8.14. Observar, durante a execução dos serviços contratados, o fiel cumprimento das leis federais, estaduais e municipais vigentes ou que venham a viger, sendo a única responsável pelas infrações que venham a ser cometidas. 8.15. Substituir, sem ônus adicional para o BNDES, a mídia que porventura for danificada acidentalmente mediante comprovação de técnico da Contratada. 8.16. Ser responsável por quaisquer encargos, de natureza civil, fiscal, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES tão somente o pagamento do preço na forma ajustada. 8.17. Ser responsável pela reparação de danos diretos causados ao BNDES ou a terceiros por culpa ou dolo de seus representantes legais, prepostos ou empregados, em decorrência da relação contratual, não excluindo ou reduzindo essa responsabilidade a fiscalização ou o acompanhamento da execução das atividades previstas pelo BNDES. 8.18. Aceitar, em todos os aspectos, a fiscalização, por parte do BNDES, nos serviços executados. 8.19. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES. 8.20. Informar o nome do Responsável pelos serviços contratados, bem como telefone, e-mail e fax para contato a fim de atender as solicitações do BNDES. 8.21. Manter, durante o período de vigência do Contrato, compatibilidade com as obrigações assumidas, bem como todas as condições de habilitação e qualificação exigidas na contratação. Elaborado por: Revisado por: 31 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_278_2023',1,'page_32',[32],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 8.22. Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados sob este contrato, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. 9. CONDIÇÕES DE PAGAMENTO 9.1. O valor correspondente ao serviço de suporte técnico considerando os possíveis descontos previstos no item 5.3, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço. 9.2. A data base para o pagamento das faturas será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço. 10. PENALIDADES 10.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades: 10.1.1. Advertência; 10.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, caso a soma dos ajustes de pagamento exceda o limite estabelecido no item 5.6 no período de um mês; 10.1.3. Multa de até 0,003%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão do descumprimento do item 2.4.2.2.2; 10.1.4. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, em razão de qualquer descumprimento de obrigações contratuais; e 10.1.5. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo legalmente previsto, apurado em razão da natureza e gravidade da infração cometida. 10.2. O valor da multa poderá ser descontado da Nota Fiscal ou de crédito existente em favor do BNDES em relação à Contratada decorrente da presente relação contratual. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. Elaborado por: Revisado por: 32 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_278_2023',1,'page_33',[33],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 10.3. Em qualquer hipótese de aplicação de sanções serão assegurados à Contratada o contraditório e a ampla defesa. 10.4. A penalidade de multa poderá ser aplicada juntamente com as previstas nos subitens 10.1.1 e 10.1.5. 10.5. O somatório de todas as penalidades aplicadas sob o contrato estará limitado a 20% (vinte por cento) do valor global do Contrato. 11. EXTINÇÃO DO CONTRATO 11.1. O contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, convencionando-se, ainda, que é cabível a sua resolução: 11.1.1. Em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; 11.1.2. Na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; 11.1.3. Quando for decretada a falência da contratada; 11.1.4. Na hipótese de descumprimento do previsto na cláusula de cessão de créditos, sucessão contratual e subcontratação; 11.1.5. Caso a contratada seja declarada inidônea pela união, por estado ou pelo distrito federal; 11.1.6. Em função da suspensão do direito de a contratada licitar ou contratar com o BNDES; 11.1.7. Na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei N.º 12.846/2013, cometido pela Contratada no processo de contratação ou por ocasião da execução contratual; 11.1.8. Em razão da dissolução da contratada; 11.1.9. Quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do contrato; 11.1.10. Em decorrência de atraso, lentidão ou paralisação injustificáveis da execução do objeto do contrato, que caracterize a impossibilidade de sua conclusão no prazo pactuado; 11.1.11. Caracteriza inadimplemento das obrigações de pagamento pecuniário do contrato a mora superior a 90 (noventa) dias; Elaborado por: Revisado por: 33 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_278_2023',1,'page_34',[34],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 11.1.12. Os casos de extinção contratual convencionadas no subitem 11.1 acima deverão ser precedidos de notificação escrita à outra parte do contrato e oportunidade de defesa, dispensada a necessidade de interpelação judicial; 11.1.13. O contrato será extinto antes do término de sua vigência caso a Contratada deixe de comercializar, em condições de exclusividade, os serviços que compõem seu objeto; e 11.1.14. O pagamento será devido de forma proporcional, até a data do efetivo encerramento do contrato, obrigando-se a contratada a realizar as atividades demandadas pelo banco até o respectivo termo final. 12. REAJUSTE 12.1. O Contrato poderá ser reajustado, anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior. 12.2. O reajuste do preço decorrerá da aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato. 12.3. A disciplina do reajuste observará o disposto nos instrumentos contratuais padrão do BNDES. Elaborado por: Revisado por: 34 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
annex_document_status('contrato_ocs_278_2023',2,'executed_contract_annex').
annex_source_unit('doc_ocs_278_2023',2,'page_35',[35],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II – PROPOSTA 35').
annex_source_unit('doc_ocs_278_2023',2,'page_36',[36],'11-Mai-23 Prezado(a) Terreo Protocolo Geral do BNDES, Uma renovação de serviço de suporte expirou ou está prestes a expirar. Os serviços de suporte técnico sob o número de serviço de suporte 4562704 vencerão, ou venceram, em 26-Out-23. É fácil renovar esses serviços. Basta clicar no botão Quick checkout abaixo e concluir sua renovação online. Quando sua renovação for concluída, o novo Período de Suporte desses serviços começará na data de início determinada para esta renovação na sua conta da My Support Renewals e será prestado até a data de término, conforme mostrado para esta renovação na sua conta da My Support Renewals. Um pedido de renovação contendo todas as informações sobre sua renovação também está anexado para referência. Para que não ocorra interrupção dos serviços, conclua sua renovação antes ou até 27-Set-22. Você pode ver e gerenciar todas as suas renovações dos serviços de suporte a qualquer momento na My Support Renewals, clicando no botão Gerenciar suas renovações abaixo. Quick Checkout Gerenciar suas renovações Para acessar My Support Renewals, Você precisará do seu nome de usuário e senha: Seu nome de usuário da Oracle.com é: Novo cliente? Esqueceu sua senha? Redefinição. Se Você não puder concluir sua renovação na My Support Renewals, poderá fazê-lo seguindo as instruções no pedido de renovação em anexo. Para que não ocorra interrupção dos serviços, conclua sua renovação antes ou até 27-Set-22. Se aplicável, o pedido de renovação anexo poderá incluir serviços adicionais, solicitados e somados aos serviços de suporte técnico renovados. Tem dúvidas sobre sua renovação? Ligue para ou envie um email para a Oracle em @oracle.com. Página 1 de 8 Número de Serviço de Suporte: 4562704 RL_Global_v061621 ORACLE 41-Mai-23 Prezado(a) Terreo Protocolo Geral do BNDES, Uma renovagao de servigo de suporte expirou ou esta prestes a expirar. Os servigos de suporte técnico sob o nlimero de servigo de suporte 4562704 vencerdo, ou venceram, em 26-Out-23. E facil renovar esses servicos. Basta clicar no bot&o Quick checkout abaixo e concluir sua renovagao online. Quando sua renovacao for concluida, 0 novo Periodo de Suporte desses servigos comegara na data de inicio determinada para esta renovacao na sua conta da My Support Renewals e sera prestado até a data de término, conforme mostrado para esta renovacao na sua conta da My Support Renewals. Um pedido de renovacao contendo todas as informacées sobre sua renovacdo também esta anexado para referéncia. Para que nao ocorra interrupgao dos servigos, conclua sua renovacdo antes ou até 27-Set-22. Vocé pode ver e gerenciar todas as suas renovagées dos servigos de suporte a qualquer momento na My Support Renewals, clicando no botéo Gerenciar suas renovagdes abaixo. Quick Check Gerenciar suas renovacdes Para acessar My Support Renewals, Vocé precisard do seu nome de usuario e senha: Seu nome de usuario da Oracle.com é: Novo cliente? Esqueceu sua senha? Redefinicao. Se Vocé nao puder concluir sua renovagéo na My Support Renewals, poderd fazé-lo seguindo as instrugdes no pedido de renovacao em anexo. Para que nao ocorra interrupcdo dos servicos, conclua sua renovagao antes ou até 27-Set-22. Se aplicavel, 0 pedido de renovagao anexo podera incluir servicos adicionais, solicitados e somados aos servigos de suporte técnico renovados. Tem duvidas sobre sua renovacéo? Ligue para ou envie um email para a Oracle em Pagina 1 de 8 Numero de Servigo de Suporte: 4562704 RL_Global_v061621').
annex_source_unit('doc_ocs_278_2023',2,'page_37',[37],'ORACL&= PEDIDO DE RENOVACAO DOS SERVICOS DE SUPORTE TECNICO INFORMACOES GERAIS Vencimento da Oferta: 26-Out-23 VALIDADE DA OFERTA ‘ORACLE: Oracle do Brasil Sistemas Lida. Numero do Servigo informagdes de contato da Oracle: de Suporte: 4562704 Guilherme Araujo Telefone: E-mail: MEE @012c1c com CLIENTE: Banco Nacional De Desenvolvimento Economico E Social CLIENTE A ORCAR . Terreo Protocolo Geral Contato: do BNDES Banco Nacional De Nome do Cliente: Desenvolvimento Economico E Social Av Republica do Chile 100 CRB-NC 33657248000189 Rio De Janeiro RJ 20031-917 Brasil 21217 Enderego: Telefone: degesp-gecon@bndes.go E-mail: vibr ‘CLIENTE AFATURAR . Terreo Protocolo Geral do Contato: BNDES Banco Nacional De Desenvolvimento Economico E Social Av Republica do Chile 100 CRB-NC 33657248000189 Rio De Janeiro RJ 20031-917, Brasil 212172 Nome do Cliente: Endereco: Telefone: E-mail: degesp-gcon@bndes.gov.br "Vocé" e "Seu", conforme usado neste pedido de renovacao, referem-se ao Cliente listado acima. Tome um momento para garantir que as informagdes de email inseridas acima est&o corretas. Seu enderego de email é especialmente importante porque a Oracle pode enviar determinadas notificagdes por email sobre os servigos de suporte técnico. Se Vocé precisar fazer alteragées as informacées do Cliente acima, podera fazer login na sua conta da My Support Renewals e selecionar “Atualizar informagdes de contato" para editar suas informagées de "Contato"; Vocé podera editar suas informagées de "Cobranca” ao finalizar a compra. Como alternativa, estas informagées podem ser atualizadas, fornecendo Suas informagées atuais com o seu nimero de servico de suporte 4562704 a Oracle de acordo com a secdo de Informagées Gerais acima. Pagina 2 de 8 RL_Global_vo61621 Numero de Servico de Suporte: 4562704').
annex_source_unit('doc_ocs_278_2023',2,'page_38',[38],'DETALHES DO SERVICO Servicgos de Suporte Técnico de Software Nivel de Software Updates Servigo: Descri¢ao do Produto Num.csi Oracle Database Enterprise 17634956 Edition - Processor Perpetual Oracle Diagnostics Pack - 17634956 Processor Perpetual Oracle Partitioning - Processor 17634956 Perpetual Oracle Real Application Clusters 17634956 - Processor Perpetual Oracle Tuning Pack - Processor 17634956 Perpetual Qtd. 516 516 516 328 516 Licenga Tipo! Nivel de Licenga FULL USE FULL USE FULL USE FULL USE FULL USE 27-Out-23 27-Out-23 27-Out-23 27-Out-23 Subtotal: R$ Prego 3.990.265,20 386.812,00 1966.058,52 4.129.986,22 257.759,02 6,730,881.86 ‘Servigos de Suporte Técnico de Software Nivel de Product Support Servico: Descrigéo do Produto Nam.csi Oracle Database Enterprise 17634956 Edition - Processor Perpetual Oracle Diagnostics Pack - 17634956 Processor Perpetual Oracle Partitioning - Processor 17634956 Perpetual Oracle Real Application Clusters 17634956 ~ Processor Perpetual Oracle Tuning Pack - Processor 17634956 Perpetual Pagina 3 de 8 RL_Global_vo61621 Qtd. 516 516 516 328 516 Metrica Licenca Tipo! Nivel de Licenca FULL USE. FULL USE FULL USE FULL USE FULL USE Data de Inicio 27-Out-23 21-Out-23 27-Out-23 27-Out-23 27-Out-23 ‘Subtotal: Data de Termino 26-Out-25 26-Out-25 26-Out-25 26-Out-25 26-Out-25 RS Prego 1.762.659,36 170.870,70 426.746,60 113,862.46 R$ 2,973,299.16 Numero de Servico de Suporte: 4562704').
annex_source_unit('doc_ocs_278_2023',2,'page_39',[39],'Servicos de Suporte Técnico de Software Oracle Priority Support Descrigao do Produto Num.cs! td. Métrica Tipo! Datade Datade Prego da Nivel de Inicio Termino Licenga —_Licenca Oracle Database Enterprise 17634956516 FULLUSE 27-Out2326-Out.25 1.101.662,12 Edition - Processor Perpetual Oracle Diagnostics Pack - 17634956 516 FULLUSE 27-Out-23.26-Out.25 106,794.18 Processor Perpetual Oracle Partitioning - Processor 17634956 516 FULLUSE 27-Out-23. 26-Out.25 266,716.64 Perpetual Oracle Real Application Clusters 17634956 328 FULLUSE 27-Out23 26-Out25 311,975.02 - Processor Perpetual Oracle Tuning Pack -Processor 17634956. 516 FULLUSE 27-Out-23.26-Out.25 71,164.04 Perpetual Subtotal: R$ 1,858,312.00 *Prego Total: R$ 11,562,493.02 *Estdo acrescidos aos valores supra citados, as contribuigdes e impostos decorrentes da opera¢do contratada (ISS, PIS e Cofins). ATENGAO: Pagina 4 de 8 Se a Oracle aceitar seu pedido de renovacdo, a data determinada na tabela “Detalhes do Servigo” acima sera a data de inicio dos servigos de suporte técnico, e os servigos de suporte técnico solicitados neste pedido de renovagao serao realizados até a data de término especificada na tabela para softwares e/ou hardwares aplicaveis ("Periodo de Suporte"). Se algum dos campos listados na tabela de Detalhes do Servico acima estiver em branco, significa que eles ndo so aplicaveis a Sua renovacdo. Se durante 0 prazo de vigéncia do Contrato ocorrer a cria¢do de novos tributos, a alteracao de aliquotas e/ou alteragdo de base de calculo, ou ainda, a extingdo de tributos existentes, que, de forma direta, venham a majorar ou reduzir, comprovadamente, o énus da CONTRATADA, o prego sera revisto proporcionalmente a majoracdo ou redugdo ocorrida, compensando-se, na primeira oportunidade, a diferenga decorrente das respectivas alteragdes. Numero de Servico de Suporte: 4562704 RL_Global_vo61621').
annex_source_unit('doc_ocs_278_2023',2,'page_40',[40],'TERMOS DOS SERVIÇO DE SUPORTE TÉCNICO Se o Cliente e o nome do Contato do Cliente identificados na tabela Informações Gerais acima não forem iguais, Banco Nacional De Desenvolvimento Economico E Social declara que o Cliente autorizou a Banco Nacional De Desenvolvimento Economico E Social a executar esse pedido de renovação em nome do Cliente e a vincular o Cliente aos termos descritos neste pedido de renovação. Os serviços de Banco Nacional De Desenvolvimento Economico E Social solicitados destinam-se ao uso exclusivo do Cliente e apenas serão utilizados pelo Cliente. Banco Nacional De Desenvolvimento Economico E Social concorda em notificar o Cliente sobre os termos deste pedido de renovação, além de qualquer comunicação recebida da Oracle relacionada aos serviços. Se o nome do "Cliente" e "Cliente a Faturar" identificados na tabela Informações Gerais acima não forem os mesmos, o Cliente concorda que: a) o Cliente será o responsável final pelos pagamentos deste pedido de renovação; e b) a falha de Banco Nacional De Desenvolvimento Economico E Social em fazer pontualmente os pagamentos, de acordo com os termos deste pedido de renovação, será considerado uma violação do Cliente e, além de outros recursos disponíveis à Oracle, a Oracle poderá rescindir o serviço de suporte técnico do Cliente sob este pedido de renovação. O suporte técnico é prestado de acordo com as Políticas de Suporte Técnico da Oracle vigentes no momento da prestação dos serviços. As Políticas de Suporte Técnico estão sujeitas à alteração a critério da Oracle; no entanto, a Oracle não reduzirá substancialmente o nível dos serviços prestados para os softwares e/ou hardwares suportados durante o período pelo qual as remunerações de suporte técnico foram pagas. Você deve rever as políticas de suporte técnico antes de preencher este pedido de renovação. A versão atual das Políticas de Suporte Técnico podem ser acessadas em https://www.oracle.com/support/policies.html. Os serviços de suporte técnico adquiridos neste pedido de renovação seguem os termos e condições do acordo aplicável identificado abaixo ("acordo"): • O acordo relativo a serviços de suporte técnico para programas e/ou hardware listados na seção de Detalhes do Serviço acima é celebrado com a Oracle ou um fornecedor adquirido pela Oracle. Qualquer utilização dos programas e/ou hardware, que inclui atualizações e outros materiais fornecidos ou disponibilizados pela Oracle como parte dos serviços de suporte técnico, está sujeita aos direitos concedidos para os programas e/ou hardware indicados no pedido em que os programas e/ou hardware foram adquiridos; ou • Caso não possua um acordo com a Oracle para serviços de suporte técnico, concorda que os termos do Contrato Online Transactional Oracle Master, disponível em https://www.oracle.com/corporate/contracts/contract-documents/master-agreement.html e em vigor no momento em que você aceita o pedido de renovação, regem a prestação de serviços de suporte técnico encomendados ao abrigo deste pedido de renovação, bem como seus direitos de utilização de atualizações e outros materiais fornecidos ou disponibilizados pela Oracle em serviços de suporte técnico. Caso se aplique, deverá rever o Contrato Online Transactional Oracle Master antes de enviar este pedido de renovação. Este pedido de renovação incorpora o contrato para referência. Em caso de inconsistências entre os termos contidos neste pedido de renovação e no contrato, este pedido de renovação deve prevalecer. Página 5 de 8 Número de Serviço de Suporte: 4562704 RL_Global_v061621 TERMOS DOS SERVICO DE SUPORTE TECNICO Se 0 Cliente e o nome do Contato do Cliente identificados na tabela Informagdes Gerais acima nao forem iguais, Banco Nacional De Desenvolvimento Economico E Social declara que o Cliente autorizou a Banco Nacional De Desenvolvimento Economico E Social a executar esse pedido de renovagéo em nome do Cliente e a vincular o Cliente aos termos descritos neste pedido de renovagao. Os servigos de Banco Nacional De Desenvolvimento Economico E Social solicitados destinam-se ao uso exclusivo do Cliente e apenas sero utilizados pelo Cliente. Banco Nacional De Desenvolvimento Economico E Social concorda em notificar o Cliente sobre os termos deste pedido de renovacdo, além de qualquer comunicagao recebida da Oracle relacionada aos servicos. Se 0 nome do "Cliente" e "Cliente a Faturar" identificados na tabela Informagées Gerais acima nao forem 0s mesmos, 0 Cliente concorda que: a) 0 Cliente ser o responsdvel final pelos pagamentos deste pedido de renovagao; e b) a falha de Banco Nacional De Desenvolvimento Economico E Social em fazer pontualmente os pagamentos, de acordo com os termos deste pedido de renovacao, sera considerado uma violacdo do Cliente e, além de outros recursos disponiveis A Oracle, a Oracle poder rescindir 0 servico de suporte técnico do Cliente sob este pedido de renovacao. © suporte técnico é prestado de acordo com as Politicas de Suporte Técnico da Oracle vigentes no momento da prestacao dos servigos. As Politicas de Suporte Técnico esto sujeitas a alteragdo a critério da Oracle; no entanto, a Oracle nao reduzird substancialmente 0 nivel dos servigos prestados para os softwares e/ou hardwares suportados durante o periodo pelo qual as remuneragdes de suporte técnico foram pagas. Vocé deve rever as politicas de suporte técnico antes de preencher este pedido de renovacao. A versao atual das Politicas de Suporte Técnico podem ser acessadas em https://www.oracle.com/support/policies. html. Os servigos de suporte técnico adquiridos neste pedido de renovagao seguem os termos e condigdes do acordo aplicavel identificado abaixo ("acordo"): * Oacordo relativo a servicos de suporte técnico para programas e/ou hardware listados na segao de Detalhes do Servic acima é celebrado com a Oracle ou um fornecedor adquirido pela Oracle. Qualquer utilizagao dos programas e/ou hardware, que inclui atualizagdes e outros materiais fornecidos ou disponibilizados pela Oracle como parte dos servicos de suporte técnico, esta sujeita aos direitos concedidos para os programas e/ou hardware indicados no pedido em que os programas e/ou hardware foram adquiridos; ou * Caso nao possua um acordo com a Oracle para servigos de suporte técnico, concorda que os termos do Contrato. += Online_-~— Transactional. ~=»«Oracle. = Master, —disponivel em https:/www.oracle.com/corporate/contracts/contract-documents/master-agreement.html e em vigor no momento em que vocé aceita o pedido de renovacao, regem a prestacdo de servicos de suporte técnico encomendados ao abrigo deste pedido de renovagao, bem como seus direitos de utilizagéo de atualizagées e outros materiais fornecidos ou disponibilizados pela Oracle em servigos de suporte técnico. Caso se aplique, deverd rever o Contrato Online Transactional Oracle Master antes de enviar este pedido de renovacao. Este pedido de renovagao incorpora 0 contrat para referéncia. Em caso de inconsisténcias entre os termos contidos neste pedido de renovacao e no contrato, este pedido de renovagao deve prevalecer. Pagina 5 de 8 Numero de Servigo de Suporte: 4562704 RL_Global_v061621').
annex_source_unit('doc_ocs_278_2023',2,'page_41',[41],'DETALHES DO PROCESSAMENTO DA RENOVACAO Renove seus servicos de suporte técnico sob este pedido de renovagao na My Support Renewals. ‘Se ndo puder renovar através da My Support Renewals, podera renovar usando as op¢ées abaixo. Este pedido de renovagdo esta sujeito ao aceite da Oracle. Sua renovagao sera considerada completa quando Vocé fornecer a Oracle os detalhes de pagamento da renova¢ao, conforme especificado abaixo ou em um contrato de Financiamento celebrado com a Oracle. Uma vez concluida, Sua renovagao nao podera ser cancelada e Seu pagamento nao sera reembolsavel, exceto conforme especificado no contrato. A Oracle emitira uma fatura mediante o recebimento de um pedido de compra ou um formulario de pagamento aceitavel a Oracle. Por favor, note que se o valor sem impostos deste pedido de compra é de R$ 7.500,00 ou menor, os servicos de suporte técnico deverdio ser pagos através de carto de crédito; ou Vocé devera renovar Seu suporte na My Support Renewals. Os valores referentes aos Servigos de Suporte Técnico sao faturados no seu total e antes da prestacdo dos servigos. Os valores devem ser pagos até BR_30 NET apés a emissdo da fatura. A Oracle emitira uma fatura mediante o recebimento de uma ordem de compra ou uma forma de pagamento aceitavel 4 Oracle. As contribuigdes e impostos decorrentes da operagao contratada serao incluidas no valor final da nota fiscal. DETALHES DE PAGAMENTO Pedido de Compra Se Vocé estiver enviando um pedido de compra para o pagamento da renovagdo dos servigos de suporte técnico sob este pedido de renovagao, a ordem de compra deve ser no formato nao editavel (p.ex., PDF) e deve incluir as seguintes informacées: - Numero do servigo de suporte: 4562704 - Prego Total: * RS 11.562.493,02 “Esto acrescidos aos valores supra citados, as contribuigdes e impostos decorrentes da operac¢ao contratada Ao emitir um pedido de compra, Banco Nacional De Desenvolvimento Economico E Social concorda que os termos deste pedido de renovagdo e o acordo prevalecem sobre os termos no pedido de compra ou outro documento que nao seja da Oracle, e os termos no pedido de compra ou em outro documento que nao seja da Oracle nao se aplicarao aos servigos de suporte técnico renovados neste pedido de renovagao. A assinatura abaixo afirma o compromisso de Banco Nacional De Desenvolvimento Economico E Social de pagar pelos servicos solicitados de acordo com os termos do presente pedido de compra. Oracle do Brasil Sistemas Ltda Banco Nacional De Desenvolvimento Economico E Social Assinatura Assinatura Nome Nome Pagina 6 de 8 Numero de Servico de Suporte: 4562704 RL_Global_vo61621').
annex_source_unit('doc_ocs_278_2023',2,'page_42',[42],'Cargo do Signatário Cargo do Signatário __________________________________ __________________________________ Data Data Entre em contato com a Oracle de acordo com a seção de Informações Gerais acima para emitir seu pedido de compra. Informação do Cartão de Crédito Se Você quiser usar o cartão de crédito para pagar pela renovação dos serviços de suporte técnico sob este pedido de renovação, entre em contato com a Oracle de acordo com a seção de Informações Gerais acima. Observe que a Oracle não é capaz de processar transações de cartão de crédito iguais ou superiores a US$ 100.000 (cem mil dólares norte-americanos, ou transações que não estão em R$ (reais). Confirmação de Pagamento Se Você não puder efetuar o pagamento por qualquer uma das formas de pagamento descritas acima, conclua esta confirmação de pagamento e envie-a para a Oracle. Rubrique a declaração a seguir que melhor se aplica a Você. ____ Banco Nacional De Desenvolvimento Economico E Social não emite pedidos de compra. ____ Banco Nacional De Desenvolvimento Economico E Social não requer um pedido de compra para os serviços encomendados aqui. Banco Nacional De Desenvolvimento Economico E Social certifica que as informações fornecidas acima são precisas e estão em conformidade com as práticas comerciais da Banco Nacional De Desenvolvimento Economico E Social''s ao firmar este pedido de renovação, incluindo a obtenção de todas as aprovações necessárias para liberar os recursos para esta renovação. Ao emitir esta confirmação de pagamento, Banco Nacional De Desenvolvimento Economico E Social concorda que os termos deste pedido de renovação e o contrato se aplicarão aos serviços de suporte técnico solicitados sob este pedido de renovação. Os termos anexados ou enviados com a confirmação de pagamento não serão aplicáveis. A assinatura abaixo ratifica o compromisso de Banco Nacional De Desenvolvimento Economico E Social'' s em pagar pelos serviços solicitados de acordo com os termos deste pedido de renovação. Banco Nacional De Desenvolvimento Economico E Social __________________________________ Assinatura __________________________________ Nome __________________________________ Cargo do Signatário __________________________________ Data Página 7 de 8 Número de Serviço de Suporte: 4562704 RL_Global_v061621 Cargo do Signatario Cargo do Signatario Data Data Entre em contato com a Oracle de acordo com a segdo de Informagées Gerais acima para emitir seu pedido de compra. Informagaio do Cartao de Crédito Se Vocé quiser usar 0 cartao de crédito para pagar pela renovago dos servigos de suporte técnico sob este pedido de renovacdo, entre em contato com a Oracle de acordo com a segdo de Informagées Gerais acima. Observe que a Oracle nao 6 capaz de processar transagées de cartdo de crédito iguais ou superiores a US$ 100.000 (cem mil délares norte-americanos, ou transagdes que no estao em R$ (reais). Confirmagao de Pagamento Se Vocé nao puder efetuar o pagamento por qualquer uma das formas de pagamento descritas acima, conclua esta confirmagao de pagamento e envie-a para a Oracle. Rubrique a declaracdo a seguir que melhor se aplica a Vocé. Banco Nacional De Desenvolvimento Economico E Social nao emite pedidos de compra. Banco Nacional De Desenvolvimento Economico E Social no requer um pedido de compra para 08 servigos encomendados aqui. Banco Nacional De Desenvolvimento Economico E Social certifica que as informagées fornecidas acima s&o precisas e estéo em conformidade com as praticas comerciais da Banco Nacional De Desenvolvimento Economico E Social''s ao firmar este pedido de renovacao, incluindo a obtengao de todas as aprovacées necessdrias para liberar os recursos para esta renovacao. Ao emitir esta confirmagao de pagamento, Banco Nacional De Desenvolvimento Economico E Social concorda que os termos deste pedido de renovagao e o contrato se aplicarao aos servigos de suporte técnico solicitados sob este pedido de renovacao. Os termos anexados ou enviados com a confirmagao de pagamento nao sero aplicaveis. Aassinatura abaixo ratifica 0 compromisso de Banco Nacional De Desenvolvimento Economico E Social’ s em pagar pelos servicos solicitados de acordo com os termos deste pedido de renovagao. Banco Nacional De Desenvolvimento Economico E Social Assinatura Nome Cargo do Signatario Data Pagina 7 de 8 Numero de Servigo de Suporte: 4562704 RL_Global_v061621').
annex_source_unit('doc_ocs_278_2023',2,'page_43',[43],'Destaque em Serviços de Suporte e Ofertas Especiais O Suporte Estendido oferece manutenção e atualizações adicionais para a Oracle Database, Oracle Fusion Middleware e Oracle Applications por uma taxa adicional, o que permite controlar sua Database, Middleware e estratégia de atualização de Aplicativos. Acesse https://www.oracle.com/support/lifetime-support/resources.html ou entre em contato com a Oracle para saber mais sobre o Suporte Estendido. Saiba mais sobre a Suporte Estendido Deseja reduzir seus custos de gerenciamento de aplicativos, melhorando o desempenho e a segurança dos Oracle Applications no local de trabalho? Com o Oracle Managed Applications Unlimited, você pode perceber esses benefícios sem custos iniciais, além de fazer uma transição suave para o Oracle Cloud de todos Oracle Applications importantes para seu trabalho. Saiba mais sobre Oracle Advanced Customer Services Treinamento Gratuito por Tempo Limitado do Oracle University Anunciando o treinamento gratuito do Oracle Cloud Infrastructure (OCI). A Oracle está comprometida em melhorar as qualificações profissionais de funcionários, clientes e comunidades oferecendo treinamentos relevantes e práticos de treinamento de computação em nuvem. Para expandir esse compromisso, agora estamos oferecendo acesso gratuito e ilimitado a todo o nosso catálogo de treinamentos digitais do OCI criados por especialistas. Avance em sua carreira mantendo-se competitivo na mais recente tecnologia em nuvem; melhore a formação profissional da força de trabalho corporativa com habilidades relevantes de computação em nuvem, que ajudam a impulsionar a inovação e o crescimento. Visite https://education.oracle.com/pt_BR/learn/oracle-cloud-infrastructure/pPillar_640 para mais detalhes e para começar hoje sua jornada de treinamentos gratuitos. Saiba mais sobre a Oracle University Página 8 de 8 Número de Serviço de Suporte: 4562704 RL_Global_v061621 ORACL&= Destaque em Servicos de Suporte e Ofertas Especiais © Suporte Estendido oferece manutengao e atualizagées adicionais para a Oracle Database, Oracle Fusion Middleware e Oracle Applications por uma taxa adicional, 0 que permite controlar sua Database, Middleware e estratégia de atualizagao de Aplicativos. Acesse https://www.oracle.com/support/lifetime-support/resources.html ou entre em contato com a Oracle para saber mais sobre 0 Suporte Estendido. Deseja reduzir seus custos de gerenciamento de aplicativos, melhorando 0 desempenho e a seguranga dos Oracle Applications no local de trabalho? Com o Oracle Managed Applications Unlimited, vocé pode perceber esses beneficios sem custos iniciais, além de fazer uma transi¢do suave para o Oracle Cloud de todos Oracle Applications importantes para seu trabalho. Saiba mais sobre Oracle Advanced Customer Services Treinamento Gratuito por Tempo Limitado do Oracle University Anunciando o treinamento gratuito do Oracle Cloud Infrastructure (OCI). A Oracle est4 comprometida em melhorar as qualificagées profissionais de funciondrios, clientes e comunidades oferecendo treinamentos relevantes e praticos de treinamento de computacao em nuvem. Para expandir esse compromisso, agora estamos oferecendo acesso gratuito ¢ ilimitado a todo 0 nosso catalogo de treinamentos digitais do OCI criados por especialistas. Avance em sua carreira mantendo-se competitivo na mais recente tecnologia em nuvem; melhore a formagao profissional da fora de trabalho corporativa com habilidades relevantes de computagao em nuvem, que ajudam a impulsionar a inovagéo e o crescimento. Visite https/education.oracle.com/pt_BR/learn/oracle-cloud-infrastructure/pPillar 640 para mais detalhes e para comegar hoje sua jornada de treinamentos gratuitos. Saiba mais sobre a Oracle University Pagina 8 de 8 Numero de Servigo de Suporte: 4562704 RL_Global_v061621').
annex_document_status('contrato_ocs_278_2023',3,'executed_contract_annex').
annex_source_unit('doc_ocs_278_2023',3,'page_44',[44],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCO 44').
annex_source_unit('doc_ocs_278_2023',3,'page_45',[45],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III MATRIZ DE RISCOS Categoria do Risco Descrição Consequência Medidas Alocação Mitigadoras do Risco Atraso na execução Funcionamento Diligência da Contratada do objeto contratual inadequado ou Contratada na por culpa da indisponibilidade execução Contratada do Oracle, contratual podendo impactar o uso correto dos sistemas que dele dependam Atraso na execução Funcionamento Priorização da BNDES do objeto contratual inadequado ou demanda de por culpa do BNDES indisponibilidade contratação do Oracle, podendo impactar o uso correto dos sistemas que dele dependam Fatos retardadores Resolução Planejamento Contratada ou impeditivos da extemporânea empresarial. Risco Atinente Ao execução do dos chamados Tempo da Execução Contrato próprios do de suporte risco ordinário da técnico. atividade empresarial ou da execução. Fatos retardadores Aumento do Revisão de BNDES ou impeditivos da custo do preço. execução do produto e/ou do Contrato que não serviço. estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado. Elaborado por: Revisado por: 45 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_278_2023',3,'page_46',[46],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Alteração de Aumento ou Planejamento Contratada enquadramento diminuição do tributário tributário, em razão lucro da do resultado ou de Contratada mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária Elevação dos custos Aumento do Cláusula de BNDES operacionais para o custo do reajuste de desenvolvimento da produto e/ou do preços prevista atividade serviço. no Contrato. empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de Risco da Atividade serviço e mão-de- Empresarial obra Elevação dos custos Aumento do Planejamento Contratada operacionais custo do empresarial. definidos na linha produto e/ou do anterior, quando serviço. superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato. Variação da taxa de Aumento ou Instrumentos Contratada câmbio. diminuição do financeiros de custo do proteção cambial produto e/ou (hedge). do serviço. Elaborado por: Revisado por: 46 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
annex_source_unit('doc_ocs_278_2023',3,'page_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Responsabilização Débito ou Ressarcimento, Contratada do BNDES por crédito tributário pela Contratada, recolhimento ou fiscal (não ou retenção de indevido em valor tributário) pagamento e Risco Tributário e menor ou maior que compensação Fiscal (não o necessário, ou com valores a tributário). ainda de ausência esta devidos, da de recolhimento, quantia quando devido, sem despendida pelo que haja culpa do BNDES BNDES Responsabilização Geração de Ressarcimento, Contratada do BNDES por custos pela Contratada, verbas trabalhistas e trabalhistas e/ou ou retenção de previdenciárias dos previdenciários pagamento e Riscos Trabalhista e profissionais da para o BNDES, compensação Previdenciário Contratada alocados além de com valores a na execução do eventuais esta devidos, da objeto contratual. honorários quantia advocatícios, despendida pelo multas e verbas BNDES. sucumbenciais. Elaborado por: Revisado por: 47 Marco Antonio Bhering da Silva Analista de Sistemas ATI/DEGAT/GPLAT Alexandre Goes Zattar Coordenador ATI/DEGAT/GPLAT').
annex_document_status('contrato_ocs_278_2023',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_278_2023',4,'page_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL 48').
annex_source_unit('doc_ocs_278_2023',4,'page_49',[49],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ORACLE DO BRASIL SISTEMAS LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: Cláusula Primeira O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 278/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente, desde que identificadas como tal no momento de sua divulgação, e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. Cláusula Segunda As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 49').
annex_source_unit('doc_ocs_278_2023',4,'page_50',[50],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 278/2023. CLáusula Terceira O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 278/2023, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. Cláusula Quarta O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 278/2023, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 278/2023, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 50').
annex_source_unit('doc_ocs_278_2023',4,'page_51',[51],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Cláusula Quinta O RESPONSÁVEL obriga-se a informar em menor prazo possível às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. Cláusula Sexta O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento se fundamentar em uma das situações previstas no art. 7º ou 11 da LGPD, , bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, em prazo não superior a 24 horas, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. Cláusula SéTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. 51').
annex_source_unit('doc_ocs_278_2023',4,'page_52',[52],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Cláusula OITAVA As obrigações a que alude este instrumento perdurarão por um período de até 10 anos entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes De Acordo, RESPONSÁVEL 52').
annex_source_unit('doc_ocs_278_2023',4,'clausula_primeira',[49],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 278/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente, desde que identificadas como tal no momento de sua divulgação, e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_278_2023',4,'clausula_primeira','c278_2023_provider','acknowledges_contact_with_bndes_system_private_information').
contract_clause('contrato_ocs_278_2023','c278_2023_norm_0021','ANEXO IV / CLÁUSULA PRIMEIRA','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 278/2023, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente, desde que identificadas como tal no momento de sua divulgação, e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c278_2023_norm_0021','contrato_ocs_278_2023').
annex_provenance('c278_2023_norm_0021','doc_ocs_278_2023',4,'clausula_primeira',[49]).
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
annex_legal_relation('c278_2023_norm_0021','duty_to_act','c278_2023_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c278_2023_norm_0021','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
legal_relation_instance('c278_2023_norm_0021','duty_to_act','c278_2023_provider','maintain_confidentiality_of_private_bndes_system_information').
instance_of('c278_2023_lm_0021','duty_to_act').
instance_of('c278_2023_lm_0021','hsp_burden_or_lack').
legal_moment_source('c278_2023_lm_0021','c278_2023_norm_0021').
legal_moment_bearer('c278_2023_lm_0021','c278_2023_provider').
legal_moment_action('c278_2023_lm_0021','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c278_2023_lm_0021','none').
legal_moment_part_of_agreement('c278_2023_lm_0021','contrato_ocs_278_2023').
contract_risk_allocation('contrato_ocs_278_2023','c278_2023_risk_45_101','Risco Atinente Ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada','Funcionamento inadequado ou indisponibilidade do Oracle, podendo impactar o uso correto dos sistemas que dele dependam','Diligência da Contratada na execução contratual','Contratada').
contract_risk_allocation_source('c278_2023_risk_45_101','doc_ocs_278_2023',45,101).
contract_risk_allocation('contrato_ocs_278_2023','c278_2023_risk_45_102','Risco Atinente Ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Funcionamento inadequado ou indisponibilidade do Oracle, podendo impactar o uso correto dos sistemas que dele dependam','Priorização da demanda de contratação','BNDES').
contract_risk_allocation_source('c278_2023_risk_45_102','doc_ocs_278_2023',45,102).
contract_risk_allocation('contrato_ocs_278_2023','c278_2023_risk_45_103','Risco Atinente Ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Resolução extemporânea dos chamados de suporte técnico.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('c278_2023_risk_45_103','doc_ocs_278_2023',45,103).
contract_risk_allocation('contrato_ocs_278_2023','c278_2023_risk_45_104','Risco Atinente Ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('c278_2023_risk_45_104','doc_ocs_278_2023',45,104).
contract_risk_allocation('contrato_ocs_278_2023','c278_2023_risk_46_101','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária','Aumento ou diminuição do lucro da Contratada','Planejamento tributário','Contratada').
contract_risk_allocation_source('c278_2023_risk_46_101','doc_ocs_278_2023',46,101).
contract_risk_allocation('contrato_ocs_278_2023','c278_2023_risk_46_102','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão-de- obra','Aumento do custo do produto e/ou do serviço.','Cláusula de reajuste de preços prevista no Contrato.','BNDES').
contract_risk_allocation_source('c278_2023_risk_46_102','doc_ocs_278_2023',46,102).
contract_risk_allocation('contrato_ocs_278_2023','c278_2023_risk_46_103','Risco da Atividade Empresarial','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('c278_2023_risk_46_103','doc_ocs_278_2023',46,103).
contract_risk_allocation('contrato_ocs_278_2023','c278_2023_risk_46_104','Risco da Atividade Empresarial','Variação da taxa de câmbio.','Aumento ou diminuição do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada').
contract_risk_allocation_source('c278_2023_risk_46_104','doc_ocs_278_2023',46,104).
contract_risk_allocation('contrato_ocs_278_2023','c278_2023_risk_47_101','Risco Tributário e Fiscal (não tributário).','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES','Débito ou crédito tributário ou fiscal (não tributário)','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES','Contratada').
contract_risk_allocation_source('c278_2023_risk_47_101','doc_ocs_278_2023',47,101).
contract_risk_allocation('contrato_ocs_278_2023','c278_2023_risk_47_102','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c278_2023_risk_47_102','doc_ocs_278_2023',47,102).
