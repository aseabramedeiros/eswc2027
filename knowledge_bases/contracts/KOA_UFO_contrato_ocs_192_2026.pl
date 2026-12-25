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

% === ABox: OCS 192/2026 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_192_2026','Contrato_OCS_192_2026.pdf','f162d47d44701524a6da6eb5ed2862693ffad7764ee1e3938d0653a2e53418f4',68).
fkm_document_for_contract('doc_ocs_192_2026','contrato_ocs_192_2026').
source_page('doc_ocs_192_2026',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 192/2026 CONTRATO SAP Nº 4400007016 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E SOLO NETWORK BRASIL S/A, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e SOLO NETWORK BRASIL S/A, com sede na Rodovia João Leopoldo Jacomel, nº 12162, Sala 27 a 48, 1º Andar, Bairro Centro, em Pinhais, Estado do Paraná, CEP 83.323-410, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 00.258.246/0001-68, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 014/2026 - BNDES, autorizado em 22/04/2026, por intermédio da IP ATI/DESET nº 012/2026, de 15/04/2026, conforme previsão orçamentária sob as rubricas n° 3101700021, 1800100021 e 3101700040, centro de custos nº BN00004000 – CCTI1 e BN30005000 - ATI/DESET, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1').
source_page('doc_ocs_192_2026',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a contratação de Software Assurance e licenças para Windows Server e de créditos Azure para serviços de segurança contemplando treinamento, instalação e configuração e suporte técnico da solução, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 014/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 36 (trinta e seis) meses, contados da assinatura do contrato ou de 27/05/2026, prevalecendo a data que ocorrer por último, podendo ser prorrogado, mediante aditivo, por igual período. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. 2').
source_page('doc_ocs_192_2026',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor do contrato, com apoio da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 13.902.398,24 (treze milhões, novecentos e dois mil, trezentos e noventa e oito reais e vinte e quatro centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. 3').
source_page('doc_ocs_192_2026',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, na forma prevista nas Especificações Técnicas, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa desta: fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento dos tributos, se a legislação tributária assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. 4').
source_page('doc_ocs_192_2026',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato. Parágrafo Sexto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s), salvo nas hipóteses legalmente previstas. Parágrafo Sétimo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato; II. número do pedido SAP, a ser informado pelo Gestor do Contrato; 5').
source_page('doc_ocs_192_2026',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; IV. descrição detalhada do objeto executado e dos respectivos valores; V. período de referência da execução do objeto; VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; IX. CNPJ do tomador do serviço: 33.657.248/0001-89; X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XI. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XIII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Oitavo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. 6').
source_page('doc_ocs_192_2026',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso; II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quarto No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento). 7').
source_page('doc_ocs_192_2026',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 19/05/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e 8').
source_page('doc_ocs_192_2026',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- 9').
source_page('doc_ocs_192_2026',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 695.119,91 (seiscentos e noventa e cinco mil, cento e dezenove reais e 10').
source_page('doc_ocs_192_2026',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 noventa e um centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. 11').
source_page('doc_ocs_192_2026',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. 12').
source_page('doc_ocs_192_2026',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: 13').
source_page('doc_ocs_192_2026',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; É responsabilidade do preposto: Acompanhar o processo do serviço de Instalação e Configuração; Acompanhar o agendamento e execução dos treinamentos; Agir como interlocutor ou designar técnico responsável para acompanhar os serviços contratados; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato; XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is). XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES. CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade 14').
source_page('doc_ocs_192_2026',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. 15').
source_page('doc_ocs_192_2026',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: 16').
source_page('doc_ocs_192_2026',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou 17').
source_page('doc_ocs_192_2026',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; 18').
source_page('doc_ocs_192_2026',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias 19').
source_page('doc_ocs_192_2026',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. 20').
source_page('doc_ocs_192_2026',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, David Silva Boechat, que atualmente exerce a função de Gerente da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Alexandre Britto Goulart e Gedir Fabiano de Moraes Gonçalves, ambos lotados na ATI/DESET/GPRO; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, 21').
source_page('doc_ocs_192_2026',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. 22').
source_page('doc_ocs_192_2026',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato referente ao serviço de treinamento, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios. Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES. Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada. Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados. 23').
source_page('doc_ocs_192_2026',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. 24').
source_page('doc_ocs_192_2026',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. 25').
source_page('doc_ocs_192_2026',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; e 26').
source_page('doc_ocs_192_2026',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. 27').
source_page('doc_ocs_192_2026',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ SOLO NETWORK BRASIL S/A Testemunhas: __________________________________ __________________________________ 28').
source_page('doc_ocs_192_2026',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 1. OBJETO 1.1. Contratação de Software Assurance e licenças para Windows Server e de créditos Azure para serviços de segurança contemplando treinamento, instalação e configuração e suporte técnico da solução. 1.2. A tabela abaixo resume os SKUs, descrição do produto, modo de aquisição, quantidades do objeto e informação adicional do produto. Tabela 1 - Lista de Produtos da contratação Item SKU Descrição do Produto Aquisição Qtd. Informação 9GS- CIS Suite Datacenter Core ALng LSA 2L w/o Licença + 36 meses de 1 Imediata 440 00735 Windows Server (Added at Signing) Software Assurance Step-Up Licença + 36 9GS- CIS Suite Datacenter Core ALng SASU 2L – 2 Imediata 68 meses de Software 00136 CIS Standard Core (Added at Signing) Assurance 9GA- CIS Suite Standard Core ALng LSA 2L w/o Licença + 36 meses de 3 Imediata 200 00611 Windows Server (Added at Signing) Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L Licença + 36 meses de 4 Eventual 112 00495 (Added at Signing) Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L (Added Licença + 36 meses de 5 Eventual 116 00006 at Signing) Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L – Licença + 30 meses de 6 Eventual 112 00495 True-Up Ano 1 Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L – True- Licença + 30 meses de 7 Eventual 116 00006 Up Ano 1 Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L – Licença + 18 meses de 8 Eventual 112 00495 True-Up Ano 2 Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L – True- Licença + 18 meses de 9 Eventual 116 00006 Up Ano 2 Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L – Licença + 6 meses de 10 Eventual 112 00495 True-Up Ano 3 Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L – True- Licença + 6 meses de 11 Eventual 116 00006 Up Ano 3 Software Assurance 9GS- 12 meses de Software 12 CIS Suite Datacenter Core ALng SA 2L Eventual 620 00135 Assurance 9GA- 12 meses de Software 13 CIS Suite Standard Core ALng SA 2L Eventual 248 00313 Assurance 6QK- Azure Prepayment – Crédito Azure para uso Conforme o Até 106 14 36 meses 00001 em serviços de segurança (PAYG) Consumo (anuais) 15 N/A Instalação e configuração Imediata 550 Servidores 16 N/A Treinamento Imediata 2 30 horas cada turma 17 N/A Suporte Técnico Imediata 1 12 meses 1.3. Quanto à aquisição dos softwares, entende-se por “Imediata” a contratação a ser realizada logo após a assinatura do contrato; por “Eventual”, a possibilidade de aquisição, a critério do Banco, sem obrigação de demanda durante a vigência contratual; e por “Conforme o Consumo”, o modelo de pagamento variável, no qual serão devidos 29').
source_page('doc_ocs_192_2026',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 apenas os valores correspondentes aos recursos efetivamente utilizados. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 2- Unidades Funcionais Unidades Funcionais A. Rio de Janeiro DC1 EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: TIVIT RIO Estrada dos Bandeirantes, 10.916 Vargem Pequena – Jacarepaguá - CEP: 22783-111 Rio de Janeiro - RJ 2.2. Durante a vigência do CONTRATO, o BNDES poderá trocar o endereço de suas Unidades Funcionais dentro do mesmo município, sem prejuízo ao serviço de suporte técnico, instalação ou garantia prestados pela CONTRATADA. 3. ESPECIFICAÇÕES DO OBJETO 3.1. O objeto é composto pela aquisição de licenças de CIS Suite (Core Infrastructure Suite), de créditos para utilização da plataforma Microsoft Azure, além de instalação, configuração, treinamento e suporte técnico. 3.2. O serviço de suporte técnico a ser prestado restringe-se exclusivamente às soluções Microsoft Defender for Cloud e ao System Center, não abrangendo outros produtos, serviços, plataformas ou componentes do ecossistema Microsoft ou de terceiros que eventualmente integrem o ambiente. 3.3. As licenças do CIS Suite são destinadas à cobertura e proteção do ambiente de servidores, permitindo a gestão, atualização e conformidade de licenciamento da infraestrutura computacional do BNDES. 3.4. A contratação das licenças CIS Suite ocorrerá de forma: 3.4.1. Imediata, para atender às necessidades iniciais do ambiente no início da vigência contratual; e 3.4.2. Eventual, por meio de aquisições adicionais ao longo da execução do contrato, 30').
source_page('doc_ocs_192_2026',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 incluindo expansões decorrentes da evolução do parque tecnológico. 3.5. As licenças CIS Suite contemplam o serviço de garantia de atualização (Software Assurance) e a contratação de licenciamento perpétuo. 3.6. Os serviços de garantia de atualização devem contemplar: 3.6.1. Atualização para novas versões do Windows Server suportadas pela Microsoft, inclusive aquelas lançadas após o início da vigência do contrato; 3.6.2. Atualização para correções de software, correções de segurança, aprimoramentos funcionais ou qualquer outra atualização disponível pela Microsoft; 3.6.3. Utilização das licenças em servidores de contingência, os quais são reservados para uso apenas em caso de desastre e não possuem licenças previamente associadas (benefício do Disaster Recovery Rights); e 3.6.4. Acesso à documentação oficial por meio da Internet. 3.7. O licenciamento proposto do CIS Suite é baseado no número de núcleos (cores) dos servidores físicos em que o sistema operacional é executado, sendo que cada licença de CIS Suite Windows Server apresentada na tabela da Seção 1 corresponde a dois cores e o correto licenciamento requer, pelo menos, 8 cores para cada processador físico e 16 cores para cada servidor físico. 3.8. O serviço de garantia de atualização permite o uso de servidores virtuais nos servidores físicos licenciados, sendo que os servidores com: 3.8.1. Windows Server Datacenter podem executar número ilimitado de servidores virtuais; 3.8.2. Windows Server Standard podem executar até dois servidores virtuais. Caso sejam necessários mais servidores virtuais, o servidor físico deve ser licenciado novamente para cada 2 novos servidores virtuais. 3.9. O serviço de garantia de atualização deve permitir a execução de qualquer versão de Windows Server, incluindo: as versões antigas (ex: Windows Server 2003, 2008 e 2012), as versões atualmente suportadas (ex: Windows Server 2016, 2019, 2022 e 2025) e versões que venham a ser lançadas no futuro. 3.10. As novas licenças perpétuas devem garantir a plena utilização do Windows Server em sua versão mais recente, incluindo o Software Assurance com os mesmos benefícios descritos anteriormente. 3.11. O serviço Azure Prepayment, créditos na plataforma Microsoft Azure, são destinados à contratação de serviços de segurança em nuvem, no formato Pay As You Go (PAYG), incluindo a proteção de servidores, cargas de trabalho e componentes da infraestrutura, conforme as necessidades técnicas do ambiente. 31').
source_page('doc_ocs_192_2026',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.12. A CONTRATADA deve fornecer o Azure Prepayment – Crédito Azure, na modalidade Pay-As-You-Go (PAYG), destinado ao consumo de serviços de segurança da plataforma Microsoft Azure, conforme necessidades do BNDES. O quantitativo previsto é de até 106 (cento e seis) créditos anuais, pelo período de 36 (trinta e seis) meses, totalizando até 318 (trezentos e dezoito) créditos ao longo da vigência contratual. 3.13. Os créditos deverão ser disponibilizados de forma anual, vinculados à(s) assinatura(s) Azure do BNDES, permitindo a utilização flexível e sob demanda, conforme o consumo efetivo dos serviços de segurança habilitados. A cobrança deverá ocorrer estritamente com base no uso real dos serviços (modelo PAYG), sem exigência de consumo mínimo mensal, respeitando os valores e regras vigentes da Microsoft para o Azure Prepayment. 3.14. Os créditos contratados deverão ser elegíveis para utilização em serviços de segurança nativos do Azure, incluindo, mas não se limitando a, Microsoft Defender for Cloud e seus registros (logs), e demais serviços correlatos disponibilizados no catálogo oficial da Microsoft Azure, desde que classificados como serviços de segurança. 3.15. Parte dos créditos contratados serão utilizados na solução de segurança Microsoft Defender for Cloud que deve ter capacidade de gerar logs, filtrar e enviar eventos de alertas e incidentes para o SIEM IBM QRadar e para SYSLOG, suportando, pelo menos, o formato padrão CEF (Common Event Format) de mensagens. Os alertas enviados devem conter as informações de nome do alerta, severidade, status, entidade comprometida, táticas e técnicas MITRE ATT&CK®1 associadas, horário de início e fim do alerta e origem do alerta. 3.16. O fornecimento deverá contemplar o correto provisionamento, ativação e manutenção dos créditos durante toda a vigência contratual, assegurando sua disponibilidade contínua, bem como a compatibilidade com contratos e modelos de licenciamento Microsoft já existentes no BNDES. Não deverá haver limitação técnica ou contratual que impeça a expansão, redução ou redistribuição do consumo entre os serviços de segurança, observadas as políticas da fabricante. 3.17. A CONTRATADA deverá garantir que os créditos não possuam restrições de uso além das impostas pela própria Microsoft, não podendo expirar antes do término do respectivo período anual contratado, exceto se integralmente consumidos. Deverá, ainda, assegurar que a utilização dos créditos esteja em conformidade com as políticas de segurança, conformidade e governança da plataforma Azure. 3.18. Com o objetivo de garantir o pleno aproveitamento dos produtos e benefícios contratados, a CONTRATADA deverá prestar assistência contratual completa durante 1 A estrutura MITRE ATT&CK® é uma base de conhecimento de táticas e técnicas projetadas para caçadores de ameaças, defensores e Red Teams para ajudar a classificar ataques, identificar a atribuição e os objetivos do ataque e avaliar o risco de uma organização. As organizações podem usar a estrutura para identificar as lacunas de segurança e priorizar as ações com base no risco. 32').
source_page('doc_ocs_192_2026',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a vigência do contrato, incluindo: 3.18.1. Planejamento, capacitação, orientação e apoio ao BNDES na ativação e utilização dos benefícios previstos, com realização de reuniões sempre que necessário; 3.18.2. Comunicação imediata em caso de quaisquer alterações nas regras de licenciamento ou na concessão de benefícios relacionados ao contrato. 4. SERVIÇO DE INSTALAÇÃO E CONFIGURAÇÃO 4.1. O serviço de instalação e configuração do Microsoft Defender for Cloud e da suíte Microsoft System Center deverá ser iniciado no prazo máximo de 5 (cinco) dias úteis, contados a partir da solicitação do BNDES, e deverá ser concluído em até 120 (cento e vinte) dias corridos, igualmente contados da data da referida solicitação. 4.2. A CONTRATADA deve realizar a instalação e configuração do Windows Defender for Cloud para até 550 (quinhentos e cinquenta) servidores físicos ou virtuais, Windows Server ou Red Hat Enterprise Linux, nas dependências das Unidades Funcionais do BNDES em que forem solicitadas, com apoio de equipe destacada pelo BNDES. Esse quantitativo corresponde a aproximadamente 50% dos servidores do BNDES, as demais instalações serão realizadas pela equipe técnica do BNDES. 4.2.1. A critério do BNDES, o quantitativo de servidores inicialmente previsto poderá ser revisto para menor, caso seja constatado que as atividades de instalação e configuração já contemplaram todos os tipos de servidores existentes, de modo que as instalações remanescentes sigam os mesmos procedimentos técnicos e operacionais já executados. 4.3. O serviço de instalação e configuração constitui-se na execução de todas as atividades necessárias à colocação do Windows Defender for Cloud em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES. Englobam esta operação, no mínimo, as seguintes atividades: 4.3.1. O planejamento da instalação e configuração, através da elaboração de uma lista de atividades e configurações a serem realizadas e o devido sequenciamento delas; 4.3.2. A análise e mitigação de riscos operacionais envolvidos na instalação e configuração; 4.3.3. A realização de simulações e testes da instalação e configuração. 4.4. A instalação e a configuração do Microsoft Defender for Cloud deverão ser executadas em até 10 (dez) fases, as quais deverão ser devidamente planejadas, orientadas e acompanhadas pela CONTRATADA. Inicialmente, a solução deverá operar em modo de monitoração, limitado à observação, geração de alertas e registro de eventos, sem 33').
source_page('doc_ocs_192_2026',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a realização de bloqueios ou ações corretivas automáticas. 4.5. Após período a ser previamente acordado com o BNDES, e em conformidade com as melhores práticas recomendadas pelo fabricante, a solução deverá ser gradativamente migrada para o modo de prevenção, no qual estarão habilitadas as funcionalidades de bloqueio e remoção de comportamentos maliciosos identificados. 4.6. Do total de fases previstas, 5 (cinco) deverão ser executadas em modo de monitoração e 5 (cinco) em modo de prevenção. A CONTRATADA será responsável por identificar, tratar e solucionar todos os problemas, alertas, incidentes ou inconformidades detectadas ao longo de todas as fases, em ambos os modos de operação. 4.7. A instalação da suíte Microsoft System Center deverá ser realizada em máquinas virtuais disponibilizadas no ambiente VMware on-premises do BNDES. A implantação deverá observar as melhores práticas recomendadas pelo fabricante, contemplando as configurações adequadas e o dimensionamento do número de máquinas virtuais necessárias para atender, de forma eficiente e segura, à demanda dos servidores cobertos pelas licenças adquiridas. 4.8. A critério do BNDES, algumas atividades do serviço de instalação deverão ocorrer em finais de semana, feriados ou em dias úteis fora do horário compreendido entre 9:00 e 20:00 horas, com vistas a minimizar o impacto à disponibilidade dos sistemas e do ambiente de Tecnologia da Informação do BNDES. 4.9. As fases dos modos de monitoração e de prevenção poderão ser executadas de forma paralela, desde que devidamente planejadas, justificadas tecnicamente e previamente acordadas com o BNDES, sem prejuízo à segurança, à estabilidade do ambiente ou aos objetivos estabelecidos neste Termo de Referência. 4.10. Concluídos os serviços de instalação e configuração, a CONTRATADA deverá apresentar documentação completa da solução implantada. A documentação apresentará, no mínimo, as seguintes informações: 4.10.1. Todo o processo de instalação e configuração dos equipamentos; 4.10.2. Todo o processo de instalação e configuração dos softwares da solução; 4.10.3. Processos não documentados pelo fabricante, que dizem respeito à instalação e configuração dos produtos; 4.10.4. Todas as informações sobre correções (patches) aplicadas nos softwares; 5. SERVIÇO DE TREINAMENTO 5.1. O serviço de treinamento deverá começar em até 5 (cinco) dias úteis a partir da solicitação do BNDES. 5.2. A CONTRATADA deverá prestar treinamento para 2 turmas, de forma presencial, 34').
source_page('doc_ocs_192_2026',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 contemplando em cada turma até 8 (oito) pessoas, referente à instalação, configuração e operação do Windows Defender for Cloud e da suíte Microsoft System Center. 5.3. Uma turma será no período da manhã, das 9:00 às 13:00 horas, e outra no período da tarde, das 14:00 às 18:00 horas. 5.4. O treinamento de ambas as turmas será em paralelo e se iniciará, preferencialmente, em uma segunda-feira de uma semana sem feriados. 5.5. A carga horária mínima do treinamento é de 30 (trinta) horas para cada turma, devendo ser realizado nas dependências do BNDES no município do Rio de Janeiro ou, a critério do BNDES, realizado por videoconferência. 5.6. O instrutor da CONTRATADA deverá realizar a preparação do ambiente a ser utilizado durante o treinamento. 5.7. Deverá ser fornecido material didático oficial do fabricante ou, a critério do BNDES, material didático não oficial previamente aprovado pelos técnicos do BNDES, em português ou inglês, para todos os profissionais do BNDES que participarão do treinamento. 5.8. O treinamento deverá abranger, de forma teórica e prática, as funcionalidades, configurações e boas práticas de uso do Microsoft Defender for Cloud e da suíte Microsoft System Center, contemplando seus principais componentes e cenários de utilização em ambientes corporativos. 5.9. A carga horária do treinamento deverá ser distribuída em 10 (dez) horas destinadas ao Microsoft Defender for Cloud e 20 (vinte) horas destinadas à suíte Microsoft System Center, podendo essa distribuição ser ajustada, mediante comum acordo com o BNDES, conforme as necessidades institucionais. 5.10. O conteúdo do treinamento deverá, no mínimo, abordar as etapas: Microsoft Defender for Cloud 5.10.1. Introdução ao Microsoft Defender for Cloud 1.1.1.1. Conceito de plataforma unificada de segurança em nuvem. 1.1.1.2. Papel do Defender for Cloud na proteção de ambientes Azure e híbridos. 1.1.1.3. Componentes principais. 5.10.2. Arquitetura e Componentes Essenciais 1.1.1.4. Funcionamento geral da plataforma de segurança. 1.1.1.5. Conceito de Secure Score e recomendações automáticas. 1.1.1.6. Visão geral das cargas protegidas. 5.10.3. Configuração Inicial e Conexão de Ambientes 1.1.1.7. Acesso ao portal do Defender for Cloud. 35').
source_page('doc_ocs_192_2026',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 1.1.1.8. Environment Settings: assinatura, grupos de gerenciamento, escopo e tipos de recursos. 1.1.1.9. Conexão com ambientes on-premises. 1.1.1.10. Atividades pertinentes ao serviço de instalação e configuração. 5.10.4. Gestão de Segurança 1.1.1.11. Aplicação de políticas de segurança e padrões: Azure Security Benchmark, NIST, CIS etc. 1.1.1.12. Interpretação e ação sobre recomendações de melhoria. 1.1.1.13. Monitoramento de conformidade regulatória. 5.10.5. Monitoramento e Resposta a Ameaças 1.1.1.14. Visão geral dos alertas, incidentes e painéis de investigação. 1.1.1.15. Ações de resposta recomendadas. 1.1.1.16. Integração com o Defender for Endpoint e análise comportamental. 5.10.6. Configurações Avançadas de Proteção 1.1.1.17. Auto provisionamento de agentes e extensões. 1.1.1.18. Notificações de segurança e governança de alertas. 1.1.1.19. Regras de acesso JustinTime (JIT) para VMs. Microsoft System Center 5.10.7. Visão Geral do Microsoft System Center 1.1.1.20. Conceitos e objetivos da suíte System Center 1.1.1.21. Componentes do System Center e seus papéis 1.1.1.22. Integração com o Windows Server, Active Directory e Azure 5.10.8. Arquitetura e Planejamento 1.1.1.23. Requisitos de hardware e software 1.1.1.24. Modelos de implantação (on-premises e híbrido) 1.1.1.25. Boas práticas de dimensionamento e alta disponibilidade 5.10.9. System Center Configuration Manager (SCCM / MECM) 1.1.1.26. Gerenciamento de dispositivos e coleções 1.1.1.27. Distribuição e atualização de software 1.1.1.28. Gerenciamento de patches e compliance 1.1.1.29. Inventário de hardware e software 5.10.10. System Center Operations Manager (SCOM) 36').
source_page('doc_ocs_192_2026',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 1.1.1.30. Monitoramento de infraestrutura e aplicações 1.1.1.31. Management Packs 1.1.1.32. Alertas, relatórios e dashboards 1.1.1.33. Monitoramento de desempenho e disponibilidade 5.10.11. System Center Data Protection Manager (DPM) 1.1.1.34. Conceitos de backup e recuperação 1.1.1.35. Proteção de workloads (servidores, VMs e aplicações) 1.1.1.36. Estratégias de retenção e recuperação de desastres 5.10.12. Automação e Orquestração 1.1.1.37. Introdução ao System Center Orchestrator 1.1.1.38. Runbooks e automação de tarefas operacionais 1.1.1.39. Integração com PowerShell 5.10.13. Segurança, Governança e Conformidade 1.1.1.40. Controle de acesso e delegação de permissões 1.1.1.41. Auditoria e relatórios operacionais 1.1.1.42. Boas práticas de segurança 5.10.14. Integração e Cenários Híbridos 1.1.1.43. Integração com Azure e serviços em nuvem 1.1.1.44. Monitoramento e gerenciamento híbrido 5.10.15. Boas Práticas Operacionais e Troubleshooting 1.1.1.45. Manutenção do ambiente 1.1.1.46. Atualizações e lifecycle management 1.1.1.47. Resolução de problemas comuns 5.11. O treinamento deverá ser eminentemente prático, com exercícios realizados em um ambiente de treinamento análogo ao ambiente de produção, de forma a ser possível realizar os mesmos procedimentos que serão realizados durante a instalação e configuração do software. 5.12. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA. 5.13. Poderá, excepcionalmente, o BNDES permitir à Contratada subcontratar o serviço de treinamento. Em caso de subcontratação do serviço de treinamento, a CONTRATADA deverá informar o nome da Subcontratada que o executará e o valor total da subcontratação, com antecedência mínima de 5 (cinco) dias úteis em relação a data de 37').
source_page('doc_ocs_192_2026',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 início do treinamento. 5.14. Será de exclusiva responsabilidade da CONTRATADA o pagamento do serviço de treinamento prestado pela Subcontratada. 6. SERVIÇO DE SUPORTE TÉCNICO 6.1. O serviço de suporte técnico da CONTRATADA abrangerá o software Windows Defender for Cloud e a suíte Microsoft System Center e seu ecossistema. O serviço de suporte técnico não contempla o suporte técnico do fabricante. 6.2. O serviço de suporte técnico deverá iniciar-se a partir da data de emissão do “Termo de Recebimento da Instalação”, devendo ser prestado por um período de até 12 (doze) meses corridos. 6.3. A prestação do serviço de suporte técnico poderá ser interrompida a qualquer momento durante a vigência do contrato, por meio de solicitação enviada pelo gestor do contrato ou pelo fiscal do contrato com o prazo mínimo de 30 dias de antecedência, sem qualquer ônus ao BNDES. 6.4. Como requisito para o início do suporte técnico, a CONTRATADA deverá disponibilizar número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, para o esclarecimento de dúvidas de configuração da equipe técnica do BNDES. 6.5. O serviço de suporte técnico, sempre que necessário, deverá ser prestado nas instalações do BNDES (on-site), em todas as Unidades Funcionais especificadas no item 2 destas especificações técnicas, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana. 6.6. Na eventualidade de não ser possível a execução remota, a CONTRATADA deverá prestar o serviço presencialmente nas instalações do BNDES. 6.7. O serviço de suporte técnico englobará as seguintes atividades, complementares à garantia, cuja classificação e prazos de Service Level Agreement (SLA) serão definidos dentre os abaixo, a critério do BNDES, no momento da abertura dos chamados, sem ônus adicionais para o BNDES: 6.7.1. Manutenção corretiva urgente, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 8 (oito) horas corridas após a comunicação formal do BNDES por meio de telefone ou e-mail; 6.7.2. Manutenção corretiva normal, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 24 (vinte e quatro) horas corridas após a comunicação formal do BNDES, por meio de telefone ou e-mail; 38').
source_page('doc_ocs_192_2026',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 6.7.3. Atendimento, para a resolução de problemas de operação e configuração, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 48 (quarenta e oito) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail; 6.7.4. Dúvidas e esclarecimentos menores, tempo de início de atendimento de até 5 (cinco) dias úteis e tempo de resolução de até 20 (vinte) dias úteis, após a requisição formal do BNDES, por meio de telefone ou e-mail; 6.8. A Tabela 3- Tempos de atendimento acordados (SLA) sumariza os tempos de atendimento acordados. Tabela 3- Tempos de atendimento acordados (SLA) Início de atendimento Manutenção Corretiva urgente Até 4 (quatro) horas corridas Manutenção Corretiva normal Até 4 (quatro) horas corridas Problemas de operação e configuração Até 4 (quatro) horas corridas Dúvidas e esclarecimentos menores Até 5 (cinco) dias úteis 6.9. Considerar-se-á como tempo de início de atendimento o período compreendido entre a abertura do chamado, por meio de telefone ou e-mail, e a chegada do técnico da CONTRATADA na unidade funcional do BNDES a que se refere o chamado ou, em casos de problema que não precise da visita presencial, o contato do técnico da Contratada com a equipe técnica do BNDES. 6.10. Considerar-se-á como tempo de resolução o período compreendido entre o início do atendimento e a resolução final dele. 6.10.1. O prazo para resolução dos chamados técnicos poderá ser suspenso quando a CONTRATADA comprovar, de forma objetiva e documentada, que a causa do incidente ou problema identificado depende exclusivamente de análise, correção ou intervenção da fabricante, não sendo passível de solução direta pela própria Contratada. Nessa hipótese, o prazo de atendimento permanecerá suspenso até que a fabricante apresente a solução ou orientação técnica necessária para a resolução do chamado, momento a partir do qual o prazo voltará a ser contabilizado. 6.11. Ao final de cada mês, a CONTRATADA deverá emitir um relatório contendo, no mínimo: 6.11.1. Número do chamado; 6.11.2. Data e hora do chamado; 6.11.3. Data e hora do início e do término do atendimento; 6.11.4. Identificação do defeito; 6.11.5. Identificação unívoca do equipamento (componente que apresentou problema); 6.11.6. Providências adotadas. 39').
source_page('doc_ocs_192_2026',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 6.12. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento das solicitações de suporte técnico abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico e garantia. 6.13. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES. 7. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇOS Declaração da própria LICITANTE de que possui a condição de Government Partner junto à Microsoft; Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados: 7.1.1. Descrição clara do OBJETO a que se refere. 7.1.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. 7.1.3. Identificação do responsável, com seu CPF e e-mail. 7.1.4. Data e assinatura do responsável. 7.1.5. Prazo de validade da proposta. 7.1.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. A LICITANTE, quando convocada, deverá apresentar planilha de preços que indique os valores unitários, totais e global, conforme modelo disponibilizado. 7.2. As descrições constantes na planilha de preços disponibilizada estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta. 7.3. Deverão ser anexados à proposta, para fins de aceitação da proposta, os seguintes documentos: 7.3.1. Declaração da própria LICITANTE de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade); 7.3.2. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; 40').
source_page('doc_ocs_192_2026',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7.3.3. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital. 7.4. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 7.5. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em reais (R$). 7.6. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. 7.7. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel. 8. REQUISITOS PARA HABILITAÇÃO 8.1. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, a LICITANTE deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor global da contratação. 9. CONDIÇÕES DE ENTREGA 9.1. Realizar uma Reunião de Abertura do Projeto com a equipe do BNDES em que serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto. 9.2. Informar o telefone direto e e-mail para comunicação com o preposto. 9.3. Apresentar os Termos de Confidencialidade assinados pelos profissionais envolvidos na execução dos serviços ao BNDES, bem como pelos representantes legais da empresa, conforme itens 17.1.5 e 17.1.6 destas especificações técnicas. 9.4. Após a conclusão dos Serviços de Instalação e Configuração constantes no item 4, a Comissão de Recebimento do BNDES realizará testes para averiguar o correto funcionamento dos softwares, em um prazo de até 15 (quinze) dias corridos. Uma vez aprovadas a instalação e configuração dos softwares pela Comissão de Recebimento do BNDES, será emitido o “Termo de Recebimento da Instalação”. 41').
source_page('doc_ocs_192_2026',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 9.5. Após a conclusão do Serviço de Treinamento, constantes no item 5, a Comissão de Recebimento do BNDES verificará a conclusão integral do Serviço de Treinamento, em conformidade com as condições, escopo e requisitos estabelecidos, em um prazo de até 15 (quinze) dias corridos. Uma vez aprovado o treinamento pela Comissão de Recebimento do BNDES, será emitido o “Termo de Recebimento de Treinamento”. 9.6. A CONTRATADA deverá solucionar, obrigatoriamente, em até 5 (cinco) dias corridos, contados a partir da notificação à Equipe Técnica de Instalação da CONTRATADA, quaisquer problemas detectados pela Comissão de Recebimento BNDES, referentes ao funcionamento dos softwares, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos ou alteração dos compromissos assumidos junto ao BNDES. 9.7. A prestação do serviço de garantia de atualização e a vigência do licenciamento perpétuo deverão ter início a partir da data de assinatura do contrato ou em 27/05/2026, prevalecendo a data que ocorrer por último, considerando que: 9.7.1. Para o licenciamento mínimo, a contratada deve fornecer os produtos no início do contrato, com validade para os 36 meses de vigência; 9.7.2. Caso haja necessidade de licenciamento do quantitativo adicional (eventual), em todo ou em parte, este poderá ser solicitado no início do contrato, no segundo ou no terceiro ano de vigência; 1.5.1.1. Também poderão ser adquiridas licenças adicionais ao longo da execução do contrato, por meio de True-Ups, conforme itens 6 a 11 da Tabela 1 - Lista de Produtos da contratação. 9.7.3. A CONTRATADA deve ativar os licenciamentos junto à Microsoft em até 10 dias corridos, contados da solicitação do BNDES; 9.7.4. Após a ativação do serviço, no início do contrato ou nos anos subsequentes, caso haja necessidade de licenciamento adicional (eventual), a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar à CONTRATADA as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente às quantidades ativadas. 9.8. O BNDES reserva-se à prerrogativa, a seu exclusivo critério, de proceder à validação diretamente junto à Microsoft de quaisquer informações apresentadas pela CONTRATADA, para fins de comprovação do fornecimento dos itens objeto deste contrato cujo atendimento dependa da fabricante. 42').
source_page('doc_ocs_192_2026',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 9.8.1. Caso o BNDES julgue que as consultas na interface da conta de cliente do sistema online de licenciamento da fabricante não sejam suficientes para comprovar, inequivocamente, a propriedade, natureza, quantidade, vigência ou a efetiva ativação dos itens contratados junto à fabricante, poderá exigir, e a CONTRATADA deverá providenciar, Declaração Formal da fabricante ratificando as informações necessárias. Tal comprovação é exigível a cada período anual de vigência em que houver licenciamento, ou a qualquer momento que o BNDES julgar necessário. 9.9. O quantitativo adicional (eventual) a ser contratado no todo ou em parte no modelo de licenciamento perpétuo deve ser definido e informado pelo BNDES, se couber, no início de cada período anual. 9.10. O BNDES pode optar por não licenciar o quantitativo adicional (eventual) ou parte dele durante a vigência contratual. 9.11. A CONTRATADA deve comprovar a condição de Government Partner da Microsoft ao longo de toda a execução do contrato, ficando a critério do BNDES a comprovação junto à Microsoft. 10. VIGÊNCIA 10.1. O CONTRATO a ser celebrado com a vencedora do certame terá a vigência de 36 (trinta e seis) meses, contados da assinatura do contrato ou de 27/05/2026, prevalecendo a data que ocorrer por último. 10.1.1. Após esse período, caso seja configurada a hipótese prevista no inciso II do art. 71 da Lei nº 13.303/2016, sem prejuízo de eventuais alterações legislativas posteriores, ou conforme a legislação vigente à época da prorrogação que venha a disciplinar a matéria, o BNDES poderá, de forma devidamente justificada, prorrogar o contrato por até mais 36 (trinta e seis) meses, mediante a concordância da CONTRATADA. 11. CONDIÇÕES DE PAGAMENTO 11.1. O BNDES efetuará o pagamento referente aos licenciamentos CIS Suite e de Software Assurance contratados em três parcelas anuais, conforme abaixo: 11.1.1. Primeiro ano: Mediante comprovação de que a CONTRATADA firmou o licenciamento mínimo junto à fabricante em favor do BNDES para prestação dos 36 meses de contrato, após emissão de Termo de Recebimento – Primeiro Período emitido pelo BNDES; 11.1.2. Segundo ano: Mediante comprovação de que a CONTRATADA firmou o licenciamento junto à fabricante em favor do BNDES, caso haja solicitação de 43').
source_page('doc_ocs_192_2026',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 licenças adicionais, após emissão de Termo de Recebimento – Segundo Período emitido pelo BNDES; 11.1.3. Terceiro ano: Mediante comprovação de que a CONTRATADA firmou o licenciamento junto à fabricante em favor do BNDES, caso haja solicitação de licenças adicionais, após emissão de Termo de Recebimento – Terceiro Período emitido pelo BNDES. 11.2. As licenças adicionais adquiridas por meio de True-Ups, fora do pagamento anual, serão faturadas de forma à vista, em parcela única, mediante comprovação de que a CONTRATADA firmou o licenciamento junto à fabricante em favor do BNDES. 11.3. O valor correspondente ao Azure Prepayment – Crédito Azure será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor de prestação do serviço cobrados proporcionalmente ao utilizado (PAYG); 11.4. Após a emissão do “Termo de Recebimento da Instalação” pela Comissão de Recebimento do BNDES, nos termos do item 9.4, será pago o valor referente aos Serviços de Instalação e configuração que tenham sido realizados, constantes do referido termo, em até 10 (dez) dias úteis, após a apresentação da Nota Fiscal/Fatura do serviço. 11.5. Após a emissão do “Termo de Recebimento do Treinamento” pela Comissão de Recebimento do BNDES, nos termos do item 9.5, será pago o valor global referente ao serviço de treinamento em até 10 (dez) dias úteis, após a apresentação da Nota Fiscal/Fatura do serviço. 11.6. Serão observados os seguintes procedimentos e prazos relativos ao pagamento dos serviços de suporte técnico contratados: 11.6.1. O valor correspondente ao serviço de suporte técnico será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do Contrato na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e último meses de prestação do serviço cobrados proporcionalmente ao tempo utilizado; 11.7. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico, este deverá ser encaminhado ao protocolo do BNDES para o devido registro de recebimento; 11.8. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, a CONTRATADA deverá emitir novo documento de 44').
source_page('doc_ocs_192_2026',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 11.9. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão. 11.10. Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA. 11.11. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA. 12. ACORDO DE NÍVEIS DE SERVIÇOS E AJUSTES DE PAGAMENTO 12.1. Os ajustes de pagamento estabelecidos neste item serão comunicados pelo BNDES à CONTRATADA juntamente com o(s) respectivo(s) Termo(s) de Recebimento. 12.2. Na hipótese de atraso no fornecimento das licenças para o primeiro ano de contrato, conforme estabelecidos no item 9.7.3, e por dia de atraso no fornecimento de licenças adicionais, se houver, para os anos subsequentes, será aplicado ajuste nos pagamentos de 0,2% (dois décimos por cento) do valor anual por dia corrido de atraso. Este desconto estará limitado a 10% do valor anual. Ultrapassado este limite a CONTRATADA estará sujeita às penalidades descritas na seção 13. 12.3. Os ajustes de pagamento estabelecidos dessa seção poderão ser efetuados na fatura que corresponde à competência imediatamente posterior àquela da ocorrência de violação ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último ano de vigência do Contrato de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro (pagamento de boleto bancário, transferência para conta ou outra forma que o BNDES informar). 12.4. Na hipótese de atraso na conclusão dos serviços de instalação e configuração ou de início do treinamento, conforme estabelecidos nos itens 4.1 e 5.1, será aplicado ajuste no pagamento de 1% (um por cento) do valor do serviço por dia corrido de atraso. Este desconto estará limitado a 20% do valor do serviço. 12.5. O descumprimento dos prazos de SLA do serviço de suporte, item 6.8, sujeitará à CONTRATADA à redução de 1% do valor da fatura mensal do serviço de Suporte Técnico por cada unidade de tempo que exceda os prazos especificados naquele item, 45').
source_page('doc_ocs_192_2026',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 conforme tabela a seguir. Início de Tipo de chamado Ajuste de pagamento atendimento Manutenção Corretiva urgente Redução de 1% do valor da fatura Até 4 (quatro) Manutenção Corretiva normal mensal do serviço de Suporte horas corridas Problemas de operação e configuração Técnico por hora corrida de atraso Redução de 1% do valor da fatura Até 5 (cinco) Dúvidas e esclarecimentos menores mensal do serviço de Suporte dias úteis Técnico por dia útil de atraso Tabela 4 - Acordo de nível de serviço para início do atendimento 12.6. Os ajustes estabelecidos nessa seção serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura. 12.7. Os prazos máximos estipulados no item 6.8 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato. 12.8. A contagem do tempo de atendimento/Resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 12.9. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 12.10. O Gestor do Contrato também poderá alterar o tipo de chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. 12.11. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 13.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: 12.11.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; 12.11.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado. 12.12. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em 46').
source_page('doc_ocs_192_2026',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 13. PENALIDADES 13.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades: 13.1.1. Advertência; 13.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos previstos enseje ajustes de pagamento superiores aos limites previstos para descontos; 13.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e 13.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. 13.2. O valor da multa poderá ser descontado da nota fiscal, da garantia contratual ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 13.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa. 13.4. O somatório de todas as penalidades aplicadas em razão do item 13.1 estará limitado a 30% (trinta por cento) do valor global do CONTRATO durante toda a vigência contratual. 13.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. 14. REAJUSTE 14.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 47').
source_page('doc_ocs_192_2026',48,'BY BNDES _ cizsstcesz:2::unare zene tle a.20xz010 B Unidade Gestora: AJIJULICIGLIC3 15. VALOR ESTIMADO DA LICITACAO 15.1.0 valor global maximo estimado para a contratagaéo é de até R$14.853.608,22 (quatorze milhGes, oitocentos e cinquenta e trés mil, seiscentos e oito reais e vinte e dois centavos), conforme detalhado no Anexo III — Pesquisa de Pregos. 15.2. Cabe ressaltar que o valor global estimado para 0 item constitui o maximo aceitavel pelo BNDES no procedimento licitatorio. 15.3. Os subtotais expressos na tabela abaixo serao os valores maximos estimados por SUBGRUPO no certame. ip) Patt Descrigdio ata]. Valor Subtotal Number Unitério 1)965-00735 |CissteDCCore ALNG LicSAPk MVL 2Lic woWinSvrlic CoreLic 440/MIEReeee2.564.129,60 2[965-00136 [Microsoft Cisstedccore Aing Sasu MVL 2Lic CisSTDcore Corelic 68M) 474,733,384 39GA-00611 |cisstestdCore ALNG LicSAPk MVL 2Lic woWinSvrLic CoreLic 200/ERSyXug _ 338.414,00 SUBTOTAL PARA AQUISICAO IMEDIATA 3,477.277,44 4]9Gs-00495 |Cisstedccore Alng Licsapk MVL 2lic Corelic 112 MRR ey 892.049,76 5[9GA-00006 |Cis Suite STD Core Aing Lsa 2L iy 2.00818 MP 6[965-00495 |Cisstedccore Alng Licsapk MVL 2Lic Corelic TUP 1 112/NENeeey| 1.080.925,44 7[9GA-00006 [Cis Suite STD Core Alng Lsa 2L TUP 1 116 [| 287.912,00 8[9G5-00495 |Cisstedccore Alng Licsapk MVL 2Lic Corelic TUP 2 112/ERGey) 914.613,28 9[9GA-00006 [cis Suite STD Core Aing Lsa 2L TUP 2 116 [ERO 243.651,04 10|9G5-00495 |Cisstedccore Aing Licsapk MVL 2Lic Corelic TUP 3 112/NEER Ey) 676.863,04 11|9GA-00006 |Cis Suite STD Core Alng Lsa 2L TUP 3 iy 155517 BG 12|9GS-00135 [Microsoft Cisstedccore Alng Sa MVL 2Lic Corelic 620/NEERU) 3.077.122,00 13|9GA-00313 [Microsoft CissteSTDcore Aing Sa MVL 2Lic Corelic 248|EEEEE) — 293.954,40 SUBTOTAL PARA AQUISIGAO OPCIONAL 7.885.079,56 [24]6cx-00001 [azure Prepayment [106 /RRERGFRE 2.975.587,48 SUBTOTAL PARA AZURE OPCIONAL| 2.975.587,48 15|Servicos de Instalagao e Configuracdo 550 servidores Fl) 306.554,62 [IEWaeet 6 Sais de Treinamento no Microsoft defender for Cloud e System Center (30 horas cada a) aaamas| raaesn SUBTOTAL PARA INSTALAGAO E TREINAMENTO] 380,049,904 [17]Suporte Técnico (calculado como 0,325% do SUBTOTAL PARA AQUISIGAO IMEDIATA) | 12EREY 135.613,20 SUBTOTAL PARA SUPORTE TECNICO| 135.613,80 VALOR GLOBAL ESTIMADO| RS 14.853.608,22 16. GARANTIA CONTRATUAL 16.1. ACONTRATADA devera prestar garantia contratual, no prazo de até 10 dias Uteis apds a convocagao pelo Gestor do Contrato, prorrogaveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1° da Lei n° 13.303/2016. 17. OBRIGACOES ESPECIAIS DA CONTRATADA 17.1. Além das demais obrigagdes estipuladas no CONTRATO ou estabelecidas em lei, 48').
source_page('doc_ocs_192_2026',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 constituem, ainda, obrigações da CONTRATADA: 17.1.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço; 17.1.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES; 17.1.3. É responsabilidade do preposto: 17.1.3.1. Acompanhar o processo do serviço de Instalação e Configuração; 17.1.3.2. Acompanhar o agendamento e execução dos treinamentos; 17.1.3.3. Agir como interlocutor ou designar técnico responsável para acompanhar os serviços contratados; 17.1.3.4. Garantir que os prazos estabelecidos no item 6 sejam cumpridos. 17.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 17.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais; 17.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais; 17.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; 17.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 17.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado; 17.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA. 49').
source_page('doc_ocs_192_2026',50,'ANEXO II - PROPOSTA < S solo NETWORK ‘Ao Banco Nacional De Desenvolvimento Econémico E Social — BNDES A/C Comiss&o de Licitagao Pregao Eletrénico n° 14/2026 PROPOSTA COMERCIAL AJUSTADA A empresa Solo Network Brasil S.A., pessoa juridica com sede na Rod. Jodo Leopoldo Jacomel, n° 12.162, Sala 27, Centro, Pinhais-PR, CEP: 83.323-410, inscrita no CNPJ n? 00.258.246/0001-68 e inscricdo estadual n° 90586791- 16, neste ato representada por seu representante legal o Sr. Rafael Félix Hahn Lehmkuhl, Brasileiro, Gerente De Contas portador da Carteira de Identidade n°, e inscrito no CPF/MF com o n°, telefone ME. © ail: zoverno@solonetwork.com.br , em atendimento ao disposto no Edital do Pregao Eletrénico N° 90014/2026, apés andlise do referido instrumento convocatério e tendo pleno conhecimento do seu contetido, se propée a fornecer/prestar os servicos, objeto desta licitagao, sob sua inteira responsabilidade, nas condig6es e precos a seguir: Licitante: Razao Social: Solo Network Brasil S.A. CPI: 00.258.246/0001-68 Endereco: Rod. Joo Leopoldo Jacomel, n° 12.162, Sala 27, Centro, Pinhais-PR, CEP: 83.323-410 Telefone: 41 3051 7519 E-mail: governo@solonetwork.com.br Representante Legal: Nome: Rafael Félix Hahn Lehmkuhl! Nacionalidade: brasileiro Estado Civi Profisséo: Gerente De Contas Func3o Na Sociedade: Procurador Estabelecimentos Vinculados A Execucdo Contratual (Matriz): Razao Social: Solo Network Brasil S.A. CNPJ: 00.258.246/0001-68 Endereco: Rod. Jodo Leopoldo Jacomel, n° 12.162, Sala 27, Centro, Pinhais-PR, CEP: 83.323-410 Descricdo Do Obieto Ofertado: Contratagdo de Software Assurance e licencas para Windows Server e de créditos Azure para servicos de seguranca contemplando treinamento, instalaco e configuracdo e suporte técnico da solugdo, na modalidade Pregdo Eletrénico, por menor preco global, e modo de disputa aberto e fechado, conforme as especificacdes do Edital e de seus Anexos. Rodovia Dep. Jodo Leopoldo Jacomel, 12.162 - Sala 27 - Centro - Pinh: 83.323-410 + solonetwork.com.br | 0800 604 9596').
source_page('doc_ocs_192_2026',51,'solo vif NETWORK Naloruntano [Valortotal, 12] ‘tem | Part! Qa Descrigao jan rseseee Sag ‘Valor Total36 Meses 1__| 9658-00735 | 440 [Microsoft CSSteDCCore AING LicSAPk MUL 2Lic woWinSurLic Core Lic RS 183998] RS 809.591.20 | RS 2.428.773.60. 2 _|9G5-00136 [68 |Microsoff Cisstedccore Ang Sasu MUL 2Lic Cis STDcore Corelic RS 2ISLI4 | RS 148.317.52 | RS 444,952.56 3_| 9GA.00611 | 200 soft CISSteStdCore ALNG LicSAPk MVL 2Lic woWimSwrLic Core Lic BS 528,04 | RS__105,608.00 | RS 316.824.00 4_| 9GS-00895 | 112 [Microsoft Cisstedccore Ang Laesapk ML 2Lxc Corelic RS 265491 | RS __297349.92 | RS 892.049,76 5_| 9GA00006 | 116_|Microsoft Cis Suite STD Core Ang Isa 2L_ BS 68271 | RS 79.194.36 | RS 237 583.08 6 | 9G5-00495 | 112 [Microsoft Cisstedccore Alng Licsapk MVL2Lic Corelic TUP ANO 1 BS RS 30536464 [ RS 916.093,92 7 [9400006 [116 [Microsof Cis Suite STD Core Anz isa 2L TUP ANO1 BS RS 8133572 | RS 244 007.16 Subtotal: [RS sana = Valoruntano [Valortotal, 12] Item | Part Descrigao pan 12meses alam ‘ValorTotal24Meses 8 | 9GS-00495 | 112 [MicrosoftCisstedecore Alng Licsapk MVL2Lic Corelic TUP ANO 2 RS 3460.10 RS 387.531.20[ RS 775.06240 ‘9 | 9.00006 |"116 [MicrosoftCis Suite SID Core Ainglsa 2LTUP ANO2 RS 890.07 | RS 103248.12 | RS 206.496. 24 I ‘Subtotal: | RS 981 558,68, S Veloraniano Trem [Part] Od Descrigao para 2 meses, Valortotal para 12 meses 10_| 9G5-00495 | 112 [MicrosoftCisstedccore Alng Licsapk MVL2Lic Corelic TUP ANO 3 RS 5.66241 | RS 634.189.92 Ti_| 9Ga00006 [116 srosoftCis Suite SID Core Amgisa 2LTUP ANO3, RS 145674 [RS 168.981.84 Subtotal: [RS EEE Vlorunitano | Velortotalpara 12 Tem [Part Qa Descriga0, patyaie pins ‘Valor Total36Meses 12_| 9GS-00135 | 620 [Microsoft Cisstedccore Alng Sa M\\L 2Lic Corelic RS 1654.36 | RS _1.025.703.20 | RS. 3.077.109.60 13_[/9GA.00313 [248 [Microsoft CissteSTDcore Alng Sa MV 2Lic Corelic BS 395.06 [RS 97.974.88 [RS 293.924.64 i “Subtotal: | RS 337103424 E Vlorunitane | Valortotalpara 2) Item | Part Od Descripao pam i?ineses anes ‘Valor Total36Meses 14 _| 6QK00001 | 106 [Microsoft Azure Prepayment BS O84 TRS 916:908.48 | RS 2.750.725,44 i ‘Subtotal: | RS 2750-12544 ‘Hem [Part Number] Ota Deserigao Valoruniane Valor Total 15 oad 550_|Seracos de Instalacao e Co ico 550 seruidores BS 557.30 | RS 306.515.00 16 onl 2 __|Servicos de Tremamento no Microsoft defender for Cloude SystemCenter_| RS 36.747.64 [ RS 7349528 17 = [iF Snore Tecmo RS_1130115 | RS 735,613.80 ‘Sabtotal: [RS 315.624.08 | Le 13. O Licitante Solo Network Brasil S.A., declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregio em referéncia, bem como todas as condicdes de execucdo do objeto, propondo sua execucao pelo valor global de: RS is mil M observado os valores unitdrios cotados na planilha acima. Declara ainda, conforme disposto no Anexo | da Instrugdo Normativa SGD/ME n° 01/201 9, baseada no Acérdao. n° 2.569/201 8 do Plendrio do TCU, a nao ocorréncia de registro de oportunidade, em atencdo a garantia dos principios da isonomia e da selecdo da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuigdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, o Licitante Solo Network Brasil S.A., informa que a validade da presente proposta é de 60(sessenta) dias. Demais condicSes: Ao efetuar essa proposta, esta empresa proponente declara ter tomado pleno conhecimento do Edital, do Termo. de Referéncia e dos demais documentos integrantes da presente licitacdo estando ciente das obrigag6es das partes e das condicdes de prestacdo dos servicos; Esta empresa proponente atesta o atendimento das exigéncias técnicas previstas no Termo de Referéncia (Anexo 1) do Edital; A empresa Solo Network Brasil S.A., declara que é empresa revendedora autorizada Microsoft caracterizada como License Solution Partner (LSP), estando apta a operacionalizar por sua matriz e/ou suas filiais legalmente constituidas acordos Microsoft Select, Select Plus, Academic Select Plus, GGWA for Large Organizations, Enterprise Rodovia Dep. Jodo Leopoldo Jacomel, 12.162 - Sala 27 ~ Centro - Pinhais - PR 83.323-410 +» solonetwork.com.br | 0800 604 9596').
source_page('doc_ocs_192_2026',52,'< S solo NETWORK Agreements (EA, EAS e SCE), Government Select, Enrollment for Education Solutions (EES), Microsoft Products and (AEP), e Microsoft Cloud Solution Provider (CSP). Validacdo através do link de acesso publico: https://partner.microsoft.com/pt-br/licensing/parceiros%2OIsp . Razdo pela qual a presente proposta foi redigida de acordo com a terminologia e condi¢des da fabricante Microsoft, respeitando e acatando suas determinagdes, que poderdo ser consultadas através do link: https://solonetwork.com.br/Microsoft/Apendice-A.pdf . De acordo com legislac3o em vigor, eu Rafael Félix Hahn Lehmkuhl, portador da Carteira de Identidade n° e inscrito no CPF/MF com o n° (NNN declaro estar ciente da responsabilidade que assumo pelas informacées constantes dessa proposta. Services Agreements (MPSA) e GIA (Government Integrator Agreement). Sendo também reconhecida como integrante dos seguintes programas: Government Program Partner (GPP), Microsoft Authorized Education Partner ha RAFAEL FELIX | Assinado deforma _— : digital por RAFAEL FELIX Pinhais-PR, 19 de maio de 2026. HAHN HAHN LEHMKUHL gg LEHMKUH| Dados: 2026.05.19 ‘SOLO NETWORK BRASIL S.A. CNP: 00.258.246/0001-68 RAFAEL FELIX HAHN LEHMKUHL PROCURADOR Rodovia Dep. Jodo Leopoldo Jacomel, 12.162 - Sala 27 - Centro - Pinh: 83.323-410 + solonetwork.com.br | 0800 604 9596').
source_page('doc_ocs_192_2026',53,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura do 01. Diligência da Contratada na contratual por culpa da sistema operacional e aplicação execução contratual. Contratada. de penalidades. Atraso na 02. Os pagamentos referentes a implantação do Microsoft licenças e aos serviços só serão Defender for Cloud efetuados após a comprovação da ativação do licenciamento do fabricante e da implantação dos serviços de segurança e de gerenciamento. Fatos retardadores ou Período sem cobertura de 01. Diligência da Contratada na impeditivos da execução do licenciamentos e suporte execução contratual. Contrato próprios do risco técnico. 02. Planejamento empresarial. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura do 01. Cumprimento pelo BNDES contratual por culpa do BNDES sistema operacional e aplicação das atividades necessárias a de penalidades. Atraso na regular execução contratual. implantação do Microsoft Defender for Cloud Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. 53').
source_page('doc_ocs_192_2026',54,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras Variação da inflação Aumento do custo do produto Reajuste pelo ICTI. e/ou do serviço. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. 54').
source_page('doc_ocs_192_2026',55,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de parceira Período sem cobertura do 01. Negociação com fabricante comercial do fabricante por sistema operacional e aplicação para manter a prestação do parte da Contratada de penalidades. Atraso na serviço. implantação do Microsoft 02. A contratação estabelece Defender for Cloud. que apenas parceiros classificados como Microsoft Government Partners possam participar do certame, em conformidade com as diretrizes de comercialização do próprio fabricante Microsoft para o segmento governamental. Ressalta-se que tal requisito decorre de política oficial do fabricante e não constitui restrição indevida à competitividade. Ademais, na hipótese de eventual perda da certificação pelo parceiro contratado, a Microsoft assegura a continuidade do fornecimento e do suporte, diretamente ou por meio da designação de parceiro habilitado, garantindo a mitigação de riscos e a manutenção dos serviços. Alterações no modelo de Possível impacto financeiro e 01. Negociação com fabricante comercialização e prestação do modificação dos níveis de para se adequar ao novo serviço pela fabricante prestação do serviço. modelo. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Estimativa incorreta de cores x Problemas na operação do 01. Opção de aquisição de versão Windows software licenças (True-UPs) para acomodar eventuais necessidades. 55').
source_page('doc_ocs_192_2026',56,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras Custos subestimados (créditos Estouro de orçamento/créditos e 01. Os créditos Azure serão Azure, Log Analytics, retenção) risco de interrupção de pagos no sistema de pagamento cobertura conforme o uso e foi adicionado um percentual de 10% como margem de segurança. Falhas de onboarding (Azure Servidores sem proteção/ 01. Liberação de URLs/portas. Arc, proxy/SSL inspection) telemetria; lacunas de detecção 02. Monitoramento ativo (Health checks). 03. Azure Policy para auto- onboarding. Arquitetura subdimensionada Lentidão, filas e gargalos na 01. Revisão por especialista. para o System Center distribuição/monitoramento 02. Planejamento da capacidade. D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação com necessário, ou ainda de valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. 56').
source_page('doc_ocs_192_2026',57,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL SOLO NETWORK BRASIL S/A, com sede na Rodovia João Leopoldo Jacomel, nº 12162, Sala 27 a 48, 1º Andar, Bairro Centro, em Pinhais, Estado do Paraná, CEP 83.323-410, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 00.258.246/0001-68, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 192/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 57').
source_page('doc_ocs_192_2026',58,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 192/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 192/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 192/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer 58').
source_page('doc_ocs_192_2026',59,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 192/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter 59').
source_page('doc_ocs_192_2026',60,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 192/2026. DE ACORDO, RESPONSÁVEL 60').
source_page('doc_ocs_192_2026',61,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V – TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 192/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 61').
source_page('doc_ocs_192_2026',62,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 192/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 192/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 192/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 62').
source_page('doc_ocs_192_2026',63,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 192/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. 63').
source_page('doc_ocs_192_2026',64,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 192/2026, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 64').
source_page('doc_ocs_192_2026',65,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO VI - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL DO SUBCONTRATADO _____________________________, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade SOLO NETWORK BRASIL S/A para a prestação de parcela(s) dos serviços do Contrato OCS nº 192/2026 (SRM 4400007016) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 65').
source_page('doc_ocs_192_2026',66,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 192/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 192/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 192/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 66').
source_page('doc_ocs_192_2026',67,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 192/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade SOLO NETWORK BRASIL S/A e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Representante Legal do Subcontratado: ______________________________ 67').
source_page('doc_ocs_192_2026',68,'Lista de Assinaturas Sistema SMD / Trâmite: 218215').
source_page_extraction_method('doc_ocs_192_2026',48,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_192_2026',50,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_192_2026',51,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_192_2026',52,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_192_2026','legal_service_agreement').
instance_of('c192_2026_provider','agent').
instance_of('c192_2026_customer','agent').
contract('contrato_ocs_192_2026').
plays_role('c192_2026_provider','hired_service_provider_role','contrato_ocs_192_2026').
plays_role('c192_2026_customer','service_customer_role','contrato_ocs_192_2026').
contract_metadata('contrato_ocs_192_2026','numero_ocs','192/2026').
contract_metadata_source('contrato_ocs_192_2026','numero_ocs','doc_ocs_192_2026',1).
contract_metadata('contrato_ocs_192_2026','numero_sap','4400007016').
contract_metadata_source('contrato_ocs_192_2026','numero_sap','doc_ocs_192_2026',1).
contract_metadata('contrato_ocs_192_2026','contratado','SOLO NETWORK BRASIL S/A').
contract_metadata_source('contrato_ocs_192_2026','contratado','doc_ocs_192_2026',1).
contract_metadata('contrato_ocs_192_2026','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_192_2026','contratante','doc_ocs_192_2026',1).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00001','Preambulo','CONTRATO SAP Nº 4400007016').
clause_of('c192_2026_main_00001','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',1,'Preambulo','CONTRATO SAP Nº 4400007016').
contract_source_location('doc_ocs_192_2026',1,pages([1])).
contract_provenance('c192_2026_main_00001','doc_ocs_192_2026',paragraphs([1])).
contract_provenance_page('c192_2026_main_00001','doc_ocs_192_2026',pages([1])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E SOLO NETWORK BRASIL S/A, NA FORMA ABAIXO:').
clause_of('c192_2026_main_00002','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E SOLO NETWORK BRASIL S/A, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_192_2026',2,pages([1])).
contract_provenance('c192_2026_main_00002','doc_ocs_192_2026',paragraphs([2])).
contract_provenance_page('c192_2026_main_00002','doc_ocs_192_2026',pages([1])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e SOLO NETWORK BRASIL S/A, com sede na Rodovia João Leopoldo Jacomel, nº 12162, Sala 27 a 48, 1º Andar, Bairro Centro, em Pinhais, Estado do Paraná, CEP 83.323-410, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 00.258.246/0001-68, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 014/2026 - BNDES, autorizado em 22/04/2026, por intermédio da IP ATI/DESET nº 012/2026, de 15/04/2026, conforme previsão orçamentária sob as rubricas n° 3101700021, 1800100021 e 3101700040, centro de custos nº BN00004000 – CCTI1 e BN30005000 - ATI/DESET, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c192_2026_main_00003','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e SOLO NETWORK BRASIL S/A, com sede na Rodovia João Leopoldo Jacomel, nº 12162, Sala 27 a 48, 1º Andar, Bairro Centro, em Pinhais, Estado do Paraná, CEP 83.323-410, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 00.258.246/0001-68, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 014/2026 - BNDES, autorizado em 22/04/2026, por intermédio da IP ATI/DESET nº 012/2026, de 15/04/2026, conforme previsão orçamentária sob as rubricas n° 3101700021, 1800100021 e 3101700040, centro de custos nº BN00004000 – CCTI1 e BN30005000 - ATI/DESET, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_192_2026',3,pages([1])).
contract_provenance('c192_2026_main_00003','doc_ocs_192_2026',paragraphs([3])).
contract_provenance_page('c192_2026_main_00003','doc_ocs_192_2026',pages([1])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a contratação de Software Assurance e licenças para Windows Server e de créditos Azure para serviços de segurança contemplando treinamento, instalação e configuração e suporte técnico da solução, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 014/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c192_2026_main_00004','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a contratação de Software Assurance e licenças para Windows Server e de créditos Azure para serviços de segurança contemplando treinamento, instalação e configuração e suporte técnico da solução, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 014/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_192_2026',4,pages([2])).
contract_provenance('c192_2026_main_00004','doc_ocs_192_2026',paragraphs([4])).
contract_provenance_page('c192_2026_main_00004','doc_ocs_192_2026',pages([2])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 36 (trinta e seis) meses, contados da assinatura do contrato ou de 27/05/2026, prevalecendo a data que ocorrer por último, podendo ser prorrogado, mediante aditivo, por igual período.').
clause_of('c192_2026_main_00005','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 36 (trinta e seis) meses, contados da assinatura do contrato ou de 27/05/2026, prevalecendo a data que ocorrer por último, podendo ser prorrogado, mediante aditivo, por igual período.').
contract_source_location('doc_ocs_192_2026',5,pages([2])).
contract_provenance('c192_2026_main_00005','doc_ocs_192_2026',paragraphs([5])).
contract_provenance_page('c192_2026_main_00005','doc_ocs_192_2026',pages([2])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c192_2026_main_00006','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_192_2026',6,pages([2])).
contract_provenance('c192_2026_main_00006','doc_ocs_192_2026',paragraphs([6])).
contract_provenance_page('c192_2026_main_00006','doc_ocs_192_2026',pages([2])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c192_2026_main_00007','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_192_2026',7,pages([2])).
contract_provenance('c192_2026_main_00007','doc_ocs_192_2026',paragraphs([7])).
contract_provenance_page('c192_2026_main_00007','doc_ocs_192_2026',pages([2])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
clause_of('c192_2026_main_00008','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_192_2026',8,pages([2])).
contract_provenance('c192_2026_main_00008','doc_ocs_192_2026',paragraphs([8])).
contract_provenance_page('c192_2026_main_00008','doc_ocs_192_2026',pages([2])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c192_2026_main_00009','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_192_2026',9,pages([2])).
contract_provenance('c192_2026_main_00009','doc_ocs_192_2026',paragraphs([9])).
contract_provenance_page('c192_2026_main_00009','doc_ocs_192_2026',pages([2])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c192_2026_main_00010','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_192_2026',10,pages([3])).
contract_provenance('c192_2026_main_00010','doc_ocs_192_2026',paragraphs([10])).
contract_provenance_page('c192_2026_main_00010','doc_ocs_192_2026',pages([3])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c192_2026_main_00011','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_192_2026',11,pages([3])).
contract_provenance('c192_2026_main_00011','doc_ocs_192_2026',paragraphs([11])).
contract_provenance_page('c192_2026_main_00011','doc_ocs_192_2026',pages([3])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c192_2026_main_00012','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_192_2026',12,pages([3])).
contract_provenance('c192_2026_main_00012','doc_ocs_192_2026',paragraphs([12])).
contract_provenance_page('c192_2026_main_00012','doc_ocs_192_2026',pages([3])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00013','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor do contrato, com apoio da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c192_2026_main_00013','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',13,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor do contrato, com apoio da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_192_2026',13,pages([3])).
contract_provenance('c192_2026_main_00013','doc_ocs_192_2026',paragraphs([13])).
contract_provenance_page('c192_2026_main_00013','doc_ocs_192_2026',pages([3])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00014','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 13.902.398,24 (treze milhões, novecentos e dois mil, trezentos e noventa e oito reais e vinte e quatro centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c192_2026_main_00014','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',14,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 13.902.398,24 (treze milhões, novecentos e dois mil, trezentos e noventa e oito reais e vinte e quatro centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_192_2026',14,pages([3])).
contract_provenance('c192_2026_main_00014','doc_ocs_192_2026',paragraphs([14])).
contract_provenance_page('c192_2026_main_00014','doc_ocs_192_2026',pages([3])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00015','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c192_2026_main_00015','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',15,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_192_2026',15,pages([3])).
contract_provenance('c192_2026_main_00015','doc_ocs_192_2026',paragraphs([15])).
contract_provenance_page('c192_2026_main_00015','doc_ocs_192_2026',pages([3])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c192_2026_main_00016','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_192_2026',16,pages([4])).
contract_provenance('c192_2026_main_00016','doc_ocs_192_2026',paragraphs([16])).
contract_provenance_page('c192_2026_main_00016','doc_ocs_192_2026',pages([4])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c192_2026_main_00017','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_192_2026',17,pages([4])).
contract_provenance('c192_2026_main_00017','doc_ocs_192_2026',paragraphs([17])).
contract_provenance_page('c192_2026_main_00017','doc_ocs_192_2026',pages([4])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c192_2026_main_00018','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_192_2026',18,pages([4])).
contract_provenance('c192_2026_main_00018','doc_ocs_192_2026',paragraphs([18])).
contract_provenance_page('c192_2026_main_00018','doc_ocs_192_2026',pages([4])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, na forma prevista nas Especificações Técnicas, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa desta: fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c192_2026_main_00019','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',19,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, na forma prevista nas Especificações Técnicas, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa desta: fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_192_2026',19,pages([4])).
contract_provenance('c192_2026_main_00019','doc_ocs_192_2026',paragraphs([19])).
contract_provenance_page('c192_2026_main_00019','doc_ocs_192_2026',pages([4])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento dos tributos, se a legislação tributária assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c192_2026_main_00020','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',20,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento dos tributos, se a legislação tributária assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_192_2026',20,pages([4])).
contract_provenance('c192_2026_main_00020','doc_ocs_192_2026',paragraphs([20])).
contract_provenance_page('c192_2026_main_00020','doc_ocs_192_2026',pages([4])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c192_2026_main_00021','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_192_2026',21,pages([5])).
contract_provenance('c192_2026_main_00021','doc_ocs_192_2026',paragraphs([21])).
contract_provenance_page('c192_2026_main_00021','doc_ocs_192_2026',pages([5])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c192_2026_main_00022','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_192_2026',22,pages([5])).
contract_provenance('c192_2026_main_00022','doc_ocs_192_2026',paragraphs([22])).
contract_provenance_page('c192_2026_main_00022','doc_ocs_192_2026',pages([5])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c192_2026_main_00023','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_192_2026',23,pages([5])).
contract_provenance('c192_2026_main_00023','doc_ocs_192_2026',paragraphs([23])).
contract_provenance_page('c192_2026_main_00023','doc_ocs_192_2026',pages([5])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato.').
clause_of('c192_2026_main_00024','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato.').
contract_source_location('doc_ocs_192_2026',24,pages([5])).
contract_provenance('c192_2026_main_00024','doc_ocs_192_2026',paragraphs([24])).
contract_provenance_page('c192_2026_main_00024','doc_ocs_192_2026',pages([5])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s), salvo nas hipóteses legalmente previstas.').
clause_of('c192_2026_main_00025','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s), salvo nas hipóteses legalmente previstas.').
contract_source_location('doc_ocs_192_2026',25,pages([5])).
contract_provenance('c192_2026_main_00025','doc_ocs_192_2026',paragraphs([25])).
contract_provenance_page('c192_2026_main_00025','doc_ocs_192_2026',pages([5])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c192_2026_main_00026','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',26,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_192_2026',26,pages([5])).
contract_provenance('c192_2026_main_00026','doc_ocs_192_2026',paragraphs([26])).
contract_provenance_page('c192_2026_main_00026','doc_ocs_192_2026',pages([5])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato;').
clause_of('c192_2026_main_00027','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',27,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato;').
contract_source_location('doc_ocs_192_2026',27,pages([5])).
contract_provenance('c192_2026_main_00027','doc_ocs_192_2026',paragraphs([27])).
contract_provenance_page('c192_2026_main_00027','doc_ocs_192_2026',pages([5])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','II. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c192_2026_main_00028','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',28,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_192_2026',28,pages([5])).
contract_provenance('c192_2026_main_00028','doc_ocs_192_2026',paragraphs([28])).
contract_provenance_page('c192_2026_main_00028','doc_ocs_192_2026',pages([5])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','III. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c192_2026_main_00029','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',29,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_192_2026',29,pages([6])).
contract_provenance('c192_2026_main_00029','doc_ocs_192_2026',paragraphs([29])).
contract_provenance_page('c192_2026_main_00029','doc_ocs_192_2026',pages([6])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','IV. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c192_2026_main_00030','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',30,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_192_2026',30,pages([6])).
contract_provenance('c192_2026_main_00030','doc_ocs_192_2026',paragraphs([30])).
contract_provenance_page('c192_2026_main_00030','doc_ocs_192_2026',pages([6])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','V. período de referência da execução do objeto;').
clause_of('c192_2026_main_00031','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',31,'CLÁUSULA SÉTIMA – PAGAMENTO','V. período de referência da execução do objeto;').
contract_source_location('doc_ocs_192_2026',31,pages([6])).
contract_provenance('c192_2026_main_00031','doc_ocs_192_2026',paragraphs([31])).
contract_provenance_page('c192_2026_main_00031','doc_ocs_192_2026',pages([6])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c192_2026_main_00032','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',32,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_192_2026',32,pages([6])).
contract_provenance('c192_2026_main_00032','doc_ocs_192_2026',paragraphs([32])).
contract_provenance_page('c192_2026_main_00032','doc_ocs_192_2026',pages([6])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c192_2026_main_00033','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_192_2026',33,pages([6])).
contract_provenance('c192_2026_main_00033','doc_ocs_192_2026',paragraphs([33])).
contract_provenance_page('c192_2026_main_00033','doc_ocs_192_2026',pages([6])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c192_2026_main_00034','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',34,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_192_2026',34,pages([6])).
contract_provenance('c192_2026_main_00034','doc_ocs_192_2026',paragraphs([34])).
contract_provenance_page('c192_2026_main_00034','doc_ocs_192_2026',pages([6])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','IX. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c192_2026_main_00035','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',35,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_192_2026',35,pages([6])).
contract_provenance('c192_2026_main_00035','doc_ocs_192_2026',paragraphs([35])).
contract_provenance_page('c192_2026_main_00035','doc_ocs_192_2026',pages([6])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c192_2026_main_00036','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',36,'CLÁUSULA SÉTIMA – PAGAMENTO','X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_192_2026',36,pages([6])).
contract_provenance('c192_2026_main_00036','doc_ocs_192_2026',paragraphs([36])).
contract_provenance_page('c192_2026_main_00036','doc_ocs_192_2026',pages([6])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XI. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c192_2026_main_00037','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_192_2026',37,pages([6])).
contract_provenance('c192_2026_main_00037','doc_ocs_192_2026',paragraphs([37])).
contract_provenance_page('c192_2026_main_00037','doc_ocs_192_2026',pages([6])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c192_2026_main_00038','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_192_2026',38,pages([6])).
contract_provenance('c192_2026_main_00038','doc_ocs_192_2026',paragraphs([38])).
contract_provenance_page('c192_2026_main_00038','doc_ocs_192_2026',pages([6])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c192_2026_main_00039','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_192_2026',39,pages([6])).
contract_provenance('c192_2026_main_00039','doc_ocs_192_2026',paragraphs([39])).
contract_provenance_page('c192_2026_main_00039','doc_ocs_192_2026',pages([6])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c192_2026_main_00040','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',40,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_192_2026',40,pages([6])).
contract_provenance('c192_2026_main_00040','doc_ocs_192_2026',paragraphs([40])).
contract_provenance_page('c192_2026_main_00040','doc_ocs_192_2026',pages([6])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c192_2026_main_00041','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',41,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_192_2026',41,pages([6])).
contract_provenance('c192_2026_main_00041','doc_ocs_192_2026',paragraphs([41])).
contract_provenance_page('c192_2026_main_00041','doc_ocs_192_2026',pages([6])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c192_2026_main_00042','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_192_2026',42,pages([7])).
contract_provenance('c192_2026_main_00042','doc_ocs_192_2026',paragraphs([42])).
contract_provenance_page('c192_2026_main_00042','doc_ocs_192_2026',pages([7])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c192_2026_main_00043','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',43,'CLÁUSULA SÉTIMA – PAGAMENTO','I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_192_2026',43,pages([7])).
contract_provenance('c192_2026_main_00043','doc_ocs_192_2026',paragraphs([43])).
contract_provenance_page('c192_2026_main_00043','doc_ocs_192_2026',pages([7])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c192_2026_main_00044','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',44,'CLÁUSULA SÉTIMA – PAGAMENTO','II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_192_2026',44,pages([7])).
contract_provenance('c192_2026_main_00044','doc_ocs_192_2026',paragraphs([44])).
contract_provenance_page('c192_2026_main_00044','doc_ocs_192_2026',pages([7])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c192_2026_main_00045','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',45,'CLÁUSULA SÉTIMA – PAGAMENTO','III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_192_2026',45,pages([7])).
contract_provenance('c192_2026_main_00045','doc_ocs_192_2026',paragraphs([45])).
contract_provenance_page('c192_2026_main_00045','doc_ocs_192_2026',pages([7])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c192_2026_main_00046','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',46,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_192_2026',46,pages([7])).
contract_provenance('c192_2026_main_00046','doc_ocs_192_2026',paragraphs([46])).
contract_provenance_page('c192_2026_main_00046','doc_ocs_192_2026',pages([7])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c192_2026_main_00047','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',47,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_192_2026',47,pages([7])).
contract_provenance('c192_2026_main_00047','doc_ocs_192_2026',paragraphs([47])).
contract_provenance_page('c192_2026_main_00047','doc_ocs_192_2026',pages([7])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c192_2026_main_00048','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',48,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_192_2026',48,pages([7])).
contract_provenance('c192_2026_main_00048','doc_ocs_192_2026',paragraphs([48])).
contract_provenance_page('c192_2026_main_00048','doc_ocs_192_2026',pages([7])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
clause_of('c192_2026_main_00049','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',49,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
contract_source_location('doc_ocs_192_2026',49,pages([7])).
contract_provenance('c192_2026_main_00049','doc_ocs_192_2026',paragraphs([49])).
contract_provenance_page('c192_2026_main_00049','doc_ocs_192_2026',pages([7])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c192_2026_main_00050','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_192_2026',50,pages([8])).
contract_provenance('c192_2026_main_00050','doc_ocs_192_2026',paragraphs([50])).
contract_provenance_page('c192_2026_main_00050','doc_ocs_192_2026',pages([8])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00051','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c192_2026_main_00051','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',51,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_192_2026',51,pages([8])).
contract_provenance('c192_2026_main_00051','doc_ocs_192_2026',paragraphs([51])).
contract_provenance_page('c192_2026_main_00051','doc_ocs_192_2026',pages([8])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00052','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 19/05/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c192_2026_main_00052','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',52,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 19/05/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_192_2026',52,pages([8])).
contract_provenance('c192_2026_main_00052','doc_ocs_192_2026',paragraphs([52])).
contract_provenance_page('c192_2026_main_00052','doc_ocs_192_2026',pages([8])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c192_2026_main_00053','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_192_2026',53,pages([8])).
contract_provenance('c192_2026_main_00053','doc_ocs_192_2026',paragraphs([53])).
contract_provenance_page('c192_2026_main_00053','doc_ocs_192_2026',pages([8])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c192_2026_main_00054','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_192_2026',54,pages([8])).
contract_provenance('c192_2026_main_00054','doc_ocs_192_2026',paragraphs([54])).
contract_provenance_page('c192_2026_main_00054','doc_ocs_192_2026',pages([8])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c192_2026_main_00055','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_192_2026',55,pages([8])).
contract_provenance('c192_2026_main_00055','doc_ocs_192_2026',paragraphs([55])).
contract_provenance_page('c192_2026_main_00055','doc_ocs_192_2026',pages([8])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e').
clause_of('c192_2026_main_00056','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e').
contract_source_location('doc_ocs_192_2026',56,pages([8])).
contract_provenance('c192_2026_main_00056','doc_ocs_192_2026',paragraphs([56])).
contract_provenance_page('c192_2026_main_00056','doc_ocs_192_2026',pages([8])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c192_2026_main_00057','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_192_2026',57,pages([9])).
contract_provenance('c192_2026_main_00057','doc_ocs_192_2026',paragraphs([57])).
contract_provenance_page('c192_2026_main_00057','doc_ocs_192_2026',pages([9])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c192_2026_main_00058','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_192_2026',58,pages([9])).
contract_provenance('c192_2026_main_00058','doc_ocs_192_2026',paragraphs([58])).
contract_provenance_page('c192_2026_main_00058','doc_ocs_192_2026',pages([9])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c192_2026_main_00059','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_192_2026',59,pages([9])).
contract_provenance('c192_2026_main_00059','doc_ocs_192_2026',paragraphs([59])).
contract_provenance_page('c192_2026_main_00059','doc_ocs_192_2026',pages([9])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c192_2026_main_00060','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_192_2026',60,pages([9])).
contract_provenance('c192_2026_main_00060','doc_ocs_192_2026',paragraphs([60])).
contract_provenance_page('c192_2026_main_00060','doc_ocs_192_2026',pages([9])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c192_2026_main_00061','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_192_2026',61,pages([9])).
contract_provenance('c192_2026_main_00061','doc_ocs_192_2026',paragraphs([61])).
contract_provenance_page('c192_2026_main_00061','doc_ocs_192_2026',pages([9])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c192_2026_main_00062','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_192_2026',62,pages([9])).
contract_provenance('c192_2026_main_00062','doc_ocs_192_2026',paragraphs([62])).
contract_provenance_page('c192_2026_main_00062','doc_ocs_192_2026',pages([9])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c192_2026_main_00063','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_192_2026',63,pages([9])).
contract_provenance('c192_2026_main_00063','doc_ocs_192_2026',paragraphs([63])).
contract_provenance_page('c192_2026_main_00063','doc_ocs_192_2026',pages([9])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-').
clause_of('c192_2026_main_00064','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico-').
contract_source_location('doc_ocs_192_2026',64,pages([9])).
contract_provenance('c192_2026_main_00064','doc_ocs_192_2026',paragraphs([64])).
contract_provenance_page('c192_2026_main_00064','doc_ocs_192_2026',pages([9])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c192_2026_main_00065','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_192_2026',65,pages([10])).
contract_provenance('c192_2026_main_00065','doc_ocs_192_2026',paragraphs([65])).
contract_provenance_page('c192_2026_main_00065','doc_ocs_192_2026',pages([10])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c192_2026_main_00066','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_192_2026',66,pages([10])).
contract_provenance('c192_2026_main_00066','doc_ocs_192_2026',paragraphs([66])).
contract_provenance_page('c192_2026_main_00066','doc_ocs_192_2026',pages([10])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c192_2026_main_00067','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_192_2026',67,pages([10])).
contract_provenance('c192_2026_main_00067','doc_ocs_192_2026',paragraphs([67])).
contract_provenance_page('c192_2026_main_00067','doc_ocs_192_2026',pages([10])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c192_2026_main_00068','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_192_2026',68,pages([10])).
contract_provenance('c192_2026_main_00068','doc_ocs_192_2026',paragraphs([68])).
contract_provenance_page('c192_2026_main_00068','doc_ocs_192_2026',pages([10])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00069','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c192_2026_main_00069','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',69,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_192_2026',69,pages([10])).
contract_provenance('c192_2026_main_00069','doc_ocs_192_2026',paragraphs([69])).
contract_provenance_page('c192_2026_main_00069','doc_ocs_192_2026',pages([10])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00070','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c192_2026_main_00070','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',70,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_192_2026',70,pages([10])).
contract_provenance('c192_2026_main_00070','doc_ocs_192_2026',paragraphs([70])).
contract_provenance_page('c192_2026_main_00070','doc_ocs_192_2026',pages([10])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00071','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c192_2026_main_00071','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',71,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_192_2026',71,pages([10])).
contract_provenance('c192_2026_main_00071','doc_ocs_192_2026',paragraphs([71])).
contract_provenance_page('c192_2026_main_00071','doc_ocs_192_2026',pages([10])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00072','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 695.119,91 (seiscentos e noventa e cinco mil, cento e dezenove reais e').
clause_of('c192_2026_main_00072','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',72,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 695.119,91 (seiscentos e noventa e cinco mil, cento e dezenove reais e').
contract_source_location('doc_ocs_192_2026',72,pages([10])).
contract_provenance('c192_2026_main_00072','doc_ocs_192_2026',paragraphs([72])).
contract_provenance_page('c192_2026_main_00072','doc_ocs_192_2026',pages([10])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00073','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','noventa e um centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c192_2026_main_00073','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',73,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','noventa e um centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_192_2026',73,pages([11])).
contract_provenance('c192_2026_main_00073','doc_ocs_192_2026',paragraphs([73])).
contract_provenance_page('c192_2026_main_00073','doc_ocs_192_2026',pages([11])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c192_2026_main_00074','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_192_2026',74,pages([11])).
contract_provenance('c192_2026_main_00074','doc_ocs_192_2026',paragraphs([74])).
contract_provenance_page('c192_2026_main_00074','doc_ocs_192_2026',pages([11])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c192_2026_main_00075','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_192_2026',75,pages([11])).
contract_provenance('c192_2026_main_00075','doc_ocs_192_2026',paragraphs([75])).
contract_provenance_page('c192_2026_main_00075','doc_ocs_192_2026',pages([11])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c192_2026_main_00076','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_192_2026',76,pages([11])).
contract_provenance('c192_2026_main_00076','doc_ocs_192_2026',paragraphs([76])).
contract_provenance_page('c192_2026_main_00076','doc_ocs_192_2026',pages([11])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c192_2026_main_00077','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_192_2026',77,pages([11])).
contract_provenance('c192_2026_main_00077','doc_ocs_192_2026',paragraphs([77])).
contract_provenance_page('c192_2026_main_00077','doc_ocs_192_2026',pages([11])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c192_2026_main_00078','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_192_2026',78,pages([12])).
contract_provenance('c192_2026_main_00078','doc_ocs_192_2026',paragraphs([78])).
contract_provenance_page('c192_2026_main_00078','doc_ocs_192_2026',pages([12])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c192_2026_main_00079','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_192_2026',79,pages([12])).
contract_provenance('c192_2026_main_00079','doc_ocs_192_2026',paragraphs([79])).
contract_provenance_page('c192_2026_main_00079','doc_ocs_192_2026',pages([12])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c192_2026_main_00080','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_192_2026',80,pages([12])).
contract_provenance('c192_2026_main_00080','doc_ocs_192_2026',paragraphs([80])).
contract_provenance_page('c192_2026_main_00080','doc_ocs_192_2026',pages([12])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of('c192_2026_main_00081','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_192_2026',81,pages([12])).
contract_provenance('c192_2026_main_00081','doc_ocs_192_2026',paragraphs([81])).
contract_provenance_page('c192_2026_main_00081','doc_ocs_192_2026',pages([12])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c192_2026_main_00082','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_192_2026',82,pages([12])).
contract_provenance('c192_2026_main_00082','doc_ocs_192_2026',paragraphs([82])).
contract_provenance_page('c192_2026_main_00082','doc_ocs_192_2026',pages([12])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c192_2026_main_00083','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_192_2026',83,pages([12])).
contract_provenance('c192_2026_main_00083','doc_ocs_192_2026',paragraphs([83])).
contract_provenance_page('c192_2026_main_00083','doc_ocs_192_2026',pages([12])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c192_2026_main_00084','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_192_2026',84,pages([12])).
contract_provenance('c192_2026_main_00084','doc_ocs_192_2026',paragraphs([84])).
contract_provenance_page('c192_2026_main_00084','doc_ocs_192_2026',pages([12])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00085','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c192_2026_main_00085','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',85,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_192_2026',85,pages([12])).
contract_provenance('c192_2026_main_00085','doc_ocs_192_2026',paragraphs([85])).
contract_provenance_page('c192_2026_main_00085','doc_ocs_192_2026',pages([12])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00086','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c192_2026_main_00086','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',86,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_192_2026',86,pages([12])).
contract_provenance('c192_2026_main_00086','doc_ocs_192_2026',paragraphs([86])).
contract_provenance_page('c192_2026_main_00086','doc_ocs_192_2026',pages([12])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00087','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c192_2026_main_00087','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',87,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_192_2026',87,pages([12])).
contract_provenance('c192_2026_main_00087','doc_ocs_192_2026',paragraphs([87])).
contract_provenance_page('c192_2026_main_00087','doc_ocs_192_2026',pages([12])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00088','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c192_2026_main_00088','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',88,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_192_2026',88,pages([13])).
contract_provenance('c192_2026_main_00088','doc_ocs_192_2026',paragraphs([88])).
contract_provenance_page('c192_2026_main_00088','doc_ocs_192_2026',pages([13])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00089','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c192_2026_main_00089','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',89,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_192_2026',89,pages([13])).
contract_provenance('c192_2026_main_00089','doc_ocs_192_2026',paragraphs([89])).
contract_provenance_page('c192_2026_main_00089','doc_ocs_192_2026',pages([13])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c192_2026_main_00090','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',90,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_192_2026',90,pages([13])).
contract_provenance('c192_2026_main_00090','doc_ocs_192_2026',paragraphs([90])).
contract_provenance_page('c192_2026_main_00090','doc_ocs_192_2026',pages([13])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c192_2026_main_00091','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',91,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_192_2026',91,pages([13])).
contract_provenance('c192_2026_main_00091','doc_ocs_192_2026',paragraphs([91])).
contract_provenance_page('c192_2026_main_00091','doc_ocs_192_2026',pages([13])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c192_2026_main_00092','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_192_2026',92,pages([13])).
contract_provenance('c192_2026_main_00092','doc_ocs_192_2026',paragraphs([92])).
contract_provenance_page('c192_2026_main_00092','doc_ocs_192_2026',pages([13])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c192_2026_main_00093','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_192_2026',93,pages([13])).
contract_provenance('c192_2026_main_00093','doc_ocs_192_2026',paragraphs([93])).
contract_provenance_page('c192_2026_main_00093','doc_ocs_192_2026',pages([13])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c192_2026_main_00094','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_192_2026',94,pages([13])).
contract_provenance('c192_2026_main_00094','doc_ocs_192_2026',paragraphs([94])).
contract_provenance_page('c192_2026_main_00094','doc_ocs_192_2026',pages([13])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c192_2026_main_00095','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_192_2026',95,pages([13])).
contract_provenance('c192_2026_main_00095','doc_ocs_192_2026',paragraphs([95])).
contract_provenance_page('c192_2026_main_00095','doc_ocs_192_2026',pages([13])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c192_2026_main_00096','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_192_2026',96,pages([13])).
contract_provenance('c192_2026_main_00096','doc_ocs_192_2026',paragraphs([96])).
contract_provenance_page('c192_2026_main_00096','doc_ocs_192_2026',pages([13])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c192_2026_main_00097','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_192_2026',97,pages([13])).
contract_provenance('c192_2026_main_00097','doc_ocs_192_2026',paragraphs([97])).
contract_provenance_page('c192_2026_main_00097','doc_ocs_192_2026',pages([13])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c192_2026_main_00098','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_192_2026',98,pages([14])).
contract_provenance('c192_2026_main_00098','doc_ocs_192_2026',paragraphs([98])).
contract_provenance_page('c192_2026_main_00098','doc_ocs_192_2026',pages([14])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c192_2026_main_00099','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_192_2026',99,pages([14])).
contract_provenance('c192_2026_main_00099','doc_ocs_192_2026',paragraphs([99])).
contract_provenance_page('c192_2026_main_00099','doc_ocs_192_2026',pages([14])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c192_2026_main_00100','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_192_2026',100,pages([14])).
contract_provenance('c192_2026_main_00100','doc_ocs_192_2026',paragraphs([100])).
contract_provenance_page('c192_2026_main_00100','doc_ocs_192_2026',pages([14])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; É responsabilidade do preposto: Acompanhar o processo do serviço de Instalação e Configuração; Acompanhar o agendamento e execução dos treinamentos; Agir como interlocutor ou designar técnico responsável para acompanhar os serviços contratados;').
clause_of('c192_2026_main_00101','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; É responsabilidade do preposto: Acompanhar o processo do serviço de Instalação e Configuração; Acompanhar o agendamento e execução dos treinamentos; Agir como interlocutor ou designar técnico responsável para acompanhar os serviços contratados;').
contract_source_location('doc_ocs_192_2026',101,pages([14])).
contract_provenance('c192_2026_main_00101','doc_ocs_192_2026',paragraphs([101])).
contract_provenance_page('c192_2026_main_00101','doc_ocs_192_2026',pages([14])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
clause_of('c192_2026_main_00102','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
contract_source_location('doc_ocs_192_2026',102,pages([14])).
contract_provenance('c192_2026_main_00102','doc_ocs_192_2026',paragraphs([102])).
contract_provenance_page('c192_2026_main_00102','doc_ocs_192_2026',pages([14])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is).').
clause_of('c192_2026_main_00103','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is).').
contract_source_location('doc_ocs_192_2026',103,pages([14])).
contract_provenance('c192_2026_main_00103','doc_ocs_192_2026',paragraphs([103])).
contract_provenance_page('c192_2026_main_00103','doc_ocs_192_2026',pages([14])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
clause_of('c192_2026_main_00104','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
contract_source_location('doc_ocs_192_2026',104,pages([14])).
contract_provenance('c192_2026_main_00104','doc_ocs_192_2026',paragraphs([104])).
contract_provenance_page('c192_2026_main_00104','doc_ocs_192_2026',pages([14])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00105','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade').
clause_of('c192_2026_main_00105','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',105,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade').
contract_source_location('doc_ocs_192_2026',105,pages([14])).
contract_provenance('c192_2026_main_00105','doc_ocs_192_2026',paragraphs([105])).
contract_provenance_page('c192_2026_main_00105','doc_ocs_192_2026',pages([14])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00106','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c192_2026_main_00106','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',106,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_192_2026',106,pages([15])).
contract_provenance('c192_2026_main_00106','doc_ocs_192_2026',paragraphs([106])).
contract_provenance_page('c192_2026_main_00106','doc_ocs_192_2026',pages([15])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00107','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c192_2026_main_00107','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',107,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_192_2026',107,pages([15])).
contract_provenance('c192_2026_main_00107','doc_ocs_192_2026',paragraphs([107])).
contract_provenance_page('c192_2026_main_00107','doc_ocs_192_2026',pages([15])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00108','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c192_2026_main_00108','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',108,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_192_2026',108,pages([15])).
contract_provenance('c192_2026_main_00108','doc_ocs_192_2026',paragraphs([108])).
contract_provenance_page('c192_2026_main_00108','doc_ocs_192_2026',pages([15])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00109','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c192_2026_main_00109','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',109,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_192_2026',109,pages([15])).
contract_provenance('c192_2026_main_00109','doc_ocs_192_2026',paragraphs([109])).
contract_provenance_page('c192_2026_main_00109','doc_ocs_192_2026',pages([15])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00110','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c192_2026_main_00110','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',110,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_192_2026',110,pages([15])).
contract_provenance('c192_2026_main_00110','doc_ocs_192_2026',paragraphs([110])).
contract_provenance_page('c192_2026_main_00110','doc_ocs_192_2026',pages([15])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00111','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c192_2026_main_00111','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',111,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_192_2026',111,pages([15])).
contract_provenance('c192_2026_main_00111','doc_ocs_192_2026',paragraphs([111])).
contract_provenance_page('c192_2026_main_00111','doc_ocs_192_2026',pages([15])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00112','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c192_2026_main_00112','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',112,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_192_2026',112,pages([15])).
contract_provenance('c192_2026_main_00112','doc_ocs_192_2026',paragraphs([112])).
contract_provenance_page('c192_2026_main_00112','doc_ocs_192_2026',pages([15])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00113','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c192_2026_main_00113','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',113,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_192_2026',113,pages([15])).
contract_provenance('c192_2026_main_00113','doc_ocs_192_2026',paragraphs([113])).
contract_provenance_page('c192_2026_main_00113','doc_ocs_192_2026',pages([15])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00114','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c192_2026_main_00114','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',114,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_192_2026',114,pages([15])).
contract_provenance('c192_2026_main_00114','doc_ocs_192_2026',paragraphs([114])).
contract_provenance_page('c192_2026_main_00114','doc_ocs_192_2026',pages([15])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00115','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c192_2026_main_00115','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',115,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_192_2026',115,pages([16])).
contract_provenance('c192_2026_main_00115','doc_ocs_192_2026',paragraphs([115])).
contract_provenance_page('c192_2026_main_00115','doc_ocs_192_2026',pages([16])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00116','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c192_2026_main_00116','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',116,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_192_2026',116,pages([16])).
contract_provenance('c192_2026_main_00116','doc_ocs_192_2026',paragraphs([116])).
contract_provenance_page('c192_2026_main_00116','doc_ocs_192_2026',pages([16])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00117','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c192_2026_main_00117','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',117,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_192_2026',117,pages([16])).
contract_provenance('c192_2026_main_00117','doc_ocs_192_2026',paragraphs([117])).
contract_provenance_page('c192_2026_main_00117','doc_ocs_192_2026',pages([16])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00118','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c192_2026_main_00118','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',118,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_192_2026',118,pages([16])).
contract_provenance('c192_2026_main_00118','doc_ocs_192_2026',paragraphs([118])).
contract_provenance_page('c192_2026_main_00118','doc_ocs_192_2026',pages([16])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00119','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c192_2026_main_00119','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',119,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_192_2026',119,pages([16])).
contract_provenance('c192_2026_main_00119','doc_ocs_192_2026',paragraphs([119])).
contract_provenance_page('c192_2026_main_00119','doc_ocs_192_2026',pages([16])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00120','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c192_2026_main_00120','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',120,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_192_2026',120,pages([16])).
contract_provenance('c192_2026_main_00120','doc_ocs_192_2026',paragraphs([120])).
contract_provenance_page('c192_2026_main_00120','doc_ocs_192_2026',pages([16])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00121','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c192_2026_main_00121','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',121,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_192_2026',121,pages([16])).
contract_provenance('c192_2026_main_00121','doc_ocs_192_2026',paragraphs([121])).
contract_provenance_page('c192_2026_main_00121','doc_ocs_192_2026',pages([16])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00122','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c192_2026_main_00122','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',122,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_192_2026',122,pages([16])).
contract_provenance('c192_2026_main_00122','doc_ocs_192_2026',paragraphs([122])).
contract_provenance_page('c192_2026_main_00122','doc_ocs_192_2026',pages([16])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00123','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c192_2026_main_00123','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',123,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_192_2026',123,pages([17])).
contract_provenance('c192_2026_main_00123','doc_ocs_192_2026',paragraphs([123])).
contract_provenance_page('c192_2026_main_00123','doc_ocs_192_2026',pages([17])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00124','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c192_2026_main_00124','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',124,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_192_2026',124,pages([17])).
contract_provenance('c192_2026_main_00124','doc_ocs_192_2026',paragraphs([124])).
contract_provenance_page('c192_2026_main_00124','doc_ocs_192_2026',pages([17])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00125','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c192_2026_main_00125','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',125,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_192_2026',125,pages([17])).
contract_provenance('c192_2026_main_00125','doc_ocs_192_2026',paragraphs([125])).
contract_provenance_page('c192_2026_main_00125','doc_ocs_192_2026',pages([17])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00126','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c192_2026_main_00126','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',126,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_192_2026',126,pages([17])).
contract_provenance('c192_2026_main_00126','doc_ocs_192_2026',paragraphs([126])).
contract_provenance_page('c192_2026_main_00126','doc_ocs_192_2026',pages([17])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00127','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou').
clause_of('c192_2026_main_00127','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',127,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou').
contract_source_location('doc_ocs_192_2026',127,pages([17])).
contract_provenance('c192_2026_main_00127','doc_ocs_192_2026',paragraphs([127])).
contract_provenance_page('c192_2026_main_00127','doc_ocs_192_2026',pages([17])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00128','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais;').
clause_of('c192_2026_main_00128','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',128,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais;').
contract_source_location('doc_ocs_192_2026',128,pages([18])).
contract_provenance('c192_2026_main_00128','doc_ocs_192_2026',paragraphs([128])).
contract_provenance_page('c192_2026_main_00128','doc_ocs_192_2026',pages([18])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00129','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c192_2026_main_00129','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',129,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_192_2026',129,pages([19])).
contract_provenance('c192_2026_main_00129','doc_ocs_192_2026',paragraphs([129])).
contract_provenance_page('c192_2026_main_00129','doc_ocs_192_2026',pages([19])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00130','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c192_2026_main_00130','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',130,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_192_2026',130,pages([19])).
contract_provenance('c192_2026_main_00130','doc_ocs_192_2026',paragraphs([130])).
contract_provenance_page('c192_2026_main_00130','doc_ocs_192_2026',pages([19])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00131','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias').
clause_of('c192_2026_main_00131','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',131,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias').
contract_source_location('doc_ocs_192_2026',131,pages([19])).
contract_provenance('c192_2026_main_00131','doc_ocs_192_2026',paragraphs([131])).
contract_provenance_page('c192_2026_main_00131','doc_ocs_192_2026',pages([19])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00132','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c192_2026_main_00132','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',132,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_192_2026',132,pages([20])).
contract_provenance('c192_2026_main_00132','doc_ocs_192_2026',paragraphs([132])).
contract_provenance_page('c192_2026_main_00132','doc_ocs_192_2026',pages([20])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00133','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c192_2026_main_00133','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',133,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_192_2026',133,pages([20])).
contract_provenance('c192_2026_main_00133','doc_ocs_192_2026',paragraphs([133])).
contract_provenance_page('c192_2026_main_00133','doc_ocs_192_2026',pages([20])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00134','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c192_2026_main_00134','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',134,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_192_2026',134,pages([20])).
contract_provenance('c192_2026_main_00134','doc_ocs_192_2026',paragraphs([134])).
contract_provenance_page('c192_2026_main_00134','doc_ocs_192_2026',pages([20])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00135','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c192_2026_main_00135','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',135,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_192_2026',135,pages([20])).
contract_provenance('c192_2026_main_00135','doc_ocs_192_2026',paragraphs([135])).
contract_provenance_page('c192_2026_main_00135','doc_ocs_192_2026',pages([20])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00136','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c192_2026_main_00136','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',136,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_192_2026',136,pages([20])).
contract_provenance('c192_2026_main_00136','doc_ocs_192_2026',paragraphs([136])).
contract_provenance_page('c192_2026_main_00136','doc_ocs_192_2026',pages([20])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00137','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c192_2026_main_00137','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',137,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_192_2026',137,pages([21])).
contract_provenance('c192_2026_main_00137','doc_ocs_192_2026',paragraphs([137])).
contract_provenance_page('c192_2026_main_00137','doc_ocs_192_2026',pages([21])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00138','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c192_2026_main_00138','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',138,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_192_2026',138,pages([21])).
contract_provenance('c192_2026_main_00138','doc_ocs_192_2026',paragraphs([138])).
contract_provenance_page('c192_2026_main_00138','doc_ocs_192_2026',pages([21])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00139','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, David Silva Boechat, que atualmente exerce a função de Gerente da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c192_2026_main_00139','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',139,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, David Silva Boechat, que atualmente exerce a função de Gerente da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_192_2026',139,pages([21])).
contract_provenance('c192_2026_main_00139','doc_ocs_192_2026',paragraphs([139])).
contract_provenance_page('c192_2026_main_00139','doc_ocs_192_2026',pages([21])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00140','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Alexandre Britto Goulart e Gedir Fabiano de Moraes Gonçalves, ambos lotados na ATI/DESET/GPRO;').
clause_of('c192_2026_main_00140','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',140,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Alexandre Britto Goulart e Gedir Fabiano de Moraes Gonçalves, ambos lotados na ATI/DESET/GPRO;').
contract_source_location('doc_ocs_192_2026',140,pages([21])).
contract_provenance('c192_2026_main_00140','doc_ocs_192_2026',paragraphs([140])).
contract_provenance_page('c192_2026_main_00140','doc_ocs_192_2026',pages([21])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00141','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c192_2026_main_00141','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',141,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_192_2026',141,pages([21])).
contract_provenance('c192_2026_main_00141','doc_ocs_192_2026',paragraphs([141])).
contract_provenance_page('c192_2026_main_00141','doc_ocs_192_2026',pages([21])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00142','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c192_2026_main_00142','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',142,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_192_2026',142,pages([21])).
contract_provenance('c192_2026_main_00142','doc_ocs_192_2026',paragraphs([142])).
contract_provenance_page('c192_2026_main_00142','doc_ocs_192_2026',pages([21])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00143','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c192_2026_main_00143','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',143,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_192_2026',143,pages([21])).
contract_provenance('c192_2026_main_00143','doc_ocs_192_2026',paragraphs([143])).
contract_provenance_page('c192_2026_main_00143','doc_ocs_192_2026',pages([21])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00144','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c192_2026_main_00144','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',144,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_192_2026',144,pages([21])).
contract_provenance('c192_2026_main_00144','doc_ocs_192_2026',paragraphs([144])).
contract_provenance_page('c192_2026_main_00144','doc_ocs_192_2026',pages([21])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00145','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c192_2026_main_00145','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',145,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_192_2026',145,pages([21])).
contract_provenance('c192_2026_main_00145','doc_ocs_192_2026',paragraphs([145])).
contract_provenance_page('c192_2026_main_00145','doc_ocs_192_2026',pages([21])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00146','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c192_2026_main_00146','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',146,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_192_2026',146,pages([21])).
contract_provenance('c192_2026_main_00146','doc_ocs_192_2026',paragraphs([146])).
contract_provenance_page('c192_2026_main_00146','doc_ocs_192_2026',pages([21])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00147','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes,').
clause_of('c192_2026_main_00147','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',147,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes,').
contract_source_location('doc_ocs_192_2026',147,pages([21])).
contract_provenance('c192_2026_main_00147','doc_ocs_192_2026',paragraphs([147])).
contract_provenance_page('c192_2026_main_00147','doc_ocs_192_2026',pages([21])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00148','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
clause_of('c192_2026_main_00148','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',148,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
contract_source_location('doc_ocs_192_2026',148,pages([22])).
contract_provenance('c192_2026_main_00148','doc_ocs_192_2026',paragraphs([148])).
contract_provenance_page('c192_2026_main_00148','doc_ocs_192_2026',pages([22])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00149','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c192_2026_main_00149','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',149,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_192_2026',149,pages([22])).
contract_provenance('c192_2026_main_00149','doc_ocs_192_2026',paragraphs([149])).
contract_provenance_page('c192_2026_main_00149','doc_ocs_192_2026',pages([22])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00150','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c192_2026_main_00150','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',150,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_192_2026',150,pages([22])).
contract_provenance('c192_2026_main_00150','doc_ocs_192_2026',paragraphs([150])).
contract_provenance_page('c192_2026_main_00150','doc_ocs_192_2026',pages([22])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00151','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c192_2026_main_00151','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',151,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_192_2026',151,pages([22])).
contract_provenance('c192_2026_main_00151','doc_ocs_192_2026',paragraphs([151])).
contract_provenance_page('c192_2026_main_00151','doc_ocs_192_2026',pages([22])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00152','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c192_2026_main_00152','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',152,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_192_2026',152,pages([22])).
contract_provenance('c192_2026_main_00152','doc_ocs_192_2026',paragraphs([152])).
contract_provenance_page('c192_2026_main_00152','doc_ocs_192_2026',pages([22])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00153','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c192_2026_main_00153','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',153,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_192_2026',153,pages([22])).
contract_provenance('c192_2026_main_00153','doc_ocs_192_2026',paragraphs([153])).
contract_provenance_page('c192_2026_main_00153','doc_ocs_192_2026',pages([22])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00154','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c192_2026_main_00154','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',154,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_192_2026',154,pages([22])).
contract_provenance('c192_2026_main_00154','doc_ocs_192_2026',paragraphs([154])).
contract_provenance_page('c192_2026_main_00154','doc_ocs_192_2026',pages([22])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00155','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
clause_of('c192_2026_main_00155','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',155,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_192_2026',155,pages([23])).
contract_provenance('c192_2026_main_00155','doc_ocs_192_2026',paragraphs([155])).
contract_provenance_page('c192_2026_main_00155','doc_ocs_192_2026',pages([23])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00156','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato referente ao serviço de treinamento, condicionada aos seguintes requisitos:').
clause_of('c192_2026_main_00156','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',156,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato referente ao serviço de treinamento, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_192_2026',156,pages([23])).
contract_provenance('c192_2026_main_00156','doc_ocs_192_2026',paragraphs([156])).
contract_provenance_page('c192_2026_main_00156','doc_ocs_192_2026',pages([23])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00157','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
clause_of('c192_2026_main_00157','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',157,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
contract_source_location('doc_ocs_192_2026',157,pages([23])).
contract_provenance('c192_2026_main_00157','doc_ocs_192_2026',paragraphs([157])).
contract_provenance_page('c192_2026_main_00157','doc_ocs_192_2026',pages([23])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00158','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
clause_of('c192_2026_main_00158','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',158,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
contract_source_location('doc_ocs_192_2026',158,pages([23])).
contract_provenance('c192_2026_main_00158','doc_ocs_192_2026',paragraphs([158])).
contract_provenance_page('c192_2026_main_00158','doc_ocs_192_2026',pages([23])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00159','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES.').
clause_of('c192_2026_main_00159','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',159,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES.').
contract_source_location('doc_ocs_192_2026',159,pages([23])).
contract_provenance('c192_2026_main_00159','doc_ocs_192_2026',paragraphs([159])).
contract_provenance_page('c192_2026_main_00159','doc_ocs_192_2026',pages([23])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00160','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada.').
clause_of('c192_2026_main_00160','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',160,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada.').
contract_source_location('doc_ocs_192_2026',160,pages([23])).
contract_provenance('c192_2026_main_00160','doc_ocs_192_2026',paragraphs([160])).
contract_provenance_page('c192_2026_main_00160','doc_ocs_192_2026',pages([23])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00161','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
clause_of('c192_2026_main_00161','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',161,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
contract_source_location('doc_ocs_192_2026',161,pages([23])).
contract_provenance('c192_2026_main_00161','doc_ocs_192_2026',paragraphs([161])).
contract_provenance_page('c192_2026_main_00161','doc_ocs_192_2026',pages([23])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00162','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c192_2026_main_00162','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',162,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_192_2026',162,pages([24])).
contract_provenance('c192_2026_main_00162','doc_ocs_192_2026',paragraphs([162])).
contract_provenance_page('c192_2026_main_00162','doc_ocs_192_2026',pages([24])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00163','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
clause_of('c192_2026_main_00163','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',163,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_192_2026',163,pages([24])).
contract_provenance('c192_2026_main_00163','doc_ocs_192_2026',paragraphs([163])).
contract_provenance_page('c192_2026_main_00163','doc_ocs_192_2026',pages([24])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00164','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c192_2026_main_00164','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',164,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_192_2026',164,pages([24])).
contract_provenance('c192_2026_main_00164','doc_ocs_192_2026',paragraphs([164])).
contract_provenance_page('c192_2026_main_00164','doc_ocs_192_2026',pages([24])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00165','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c192_2026_main_00165','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',165,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_192_2026',165,pages([24])).
contract_provenance('c192_2026_main_00165','doc_ocs_192_2026',paragraphs([165])).
contract_provenance_page('c192_2026_main_00165','doc_ocs_192_2026',pages([24])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00166','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c192_2026_main_00166','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',166,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_192_2026',166,pages([24])).
contract_provenance('c192_2026_main_00166','doc_ocs_192_2026',paragraphs([166])).
contract_provenance_page('c192_2026_main_00166','doc_ocs_192_2026',pages([24])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00167','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c192_2026_main_00167','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',167,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_192_2026',167,pages([24])).
contract_provenance('c192_2026_main_00167','doc_ocs_192_2026',paragraphs([167])).
contract_provenance_page('c192_2026_main_00167','doc_ocs_192_2026',pages([24])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00168','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c192_2026_main_00168','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',168,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_192_2026',168,pages([24])).
contract_provenance('c192_2026_main_00168','doc_ocs_192_2026',paragraphs([168])).
contract_provenance_page('c192_2026_main_00168','doc_ocs_192_2026',pages([24])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00169','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c192_2026_main_00169','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',169,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_192_2026',169,pages([24])).
contract_provenance('c192_2026_main_00169','doc_ocs_192_2026',paragraphs([169])).
contract_provenance_page('c192_2026_main_00169','doc_ocs_192_2026',pages([24])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00170','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c192_2026_main_00170','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',170,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_192_2026',170,pages([24])).
contract_provenance('c192_2026_main_00170','doc_ocs_192_2026',paragraphs([170])).
contract_provenance_page('c192_2026_main_00170','doc_ocs_192_2026',pages([24])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00171','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c192_2026_main_00171','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',171,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_192_2026',171,pages([24])).
contract_provenance('c192_2026_main_00171','doc_ocs_192_2026',paragraphs([171])).
contract_provenance_page('c192_2026_main_00171','doc_ocs_192_2026',pages([24])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00172','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c192_2026_main_00172','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',172,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_192_2026',172,pages([25])).
contract_provenance('c192_2026_main_00172','doc_ocs_192_2026',paragraphs([172])).
contract_provenance_page('c192_2026_main_00172','doc_ocs_192_2026',pages([25])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00173','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c192_2026_main_00173','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',173,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_192_2026',173,pages([25])).
contract_provenance('c192_2026_main_00173','doc_ocs_192_2026',paragraphs([173])).
contract_provenance_page('c192_2026_main_00173','doc_ocs_192_2026',pages([25])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00174','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c192_2026_main_00174','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',174,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_192_2026',174,pages([25])).
contract_provenance('c192_2026_main_00174','doc_ocs_192_2026',paragraphs([174])).
contract_provenance_page('c192_2026_main_00174','doc_ocs_192_2026',pages([25])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00175','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c192_2026_main_00175','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',175,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_192_2026',175,pages([25])).
contract_provenance('c192_2026_main_00175','doc_ocs_192_2026',paragraphs([175])).
contract_provenance_page('c192_2026_main_00175','doc_ocs_192_2026',pages([25])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00176','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c192_2026_main_00176','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',176,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_192_2026',176,pages([25])).
contract_provenance('c192_2026_main_00176','doc_ocs_192_2026',paragraphs([176])).
contract_provenance_page('c192_2026_main_00176','doc_ocs_192_2026',pages([25])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00177','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c192_2026_main_00177','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',177,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_192_2026',177,pages([25])).
contract_provenance('c192_2026_main_00177','doc_ocs_192_2026',paragraphs([177])).
contract_provenance_page('c192_2026_main_00177','doc_ocs_192_2026',pages([25])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00178','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c192_2026_main_00178','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',178,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_192_2026',178,pages([25])).
contract_provenance('c192_2026_main_00178','doc_ocs_192_2026',paragraphs([178])).
contract_provenance_page('c192_2026_main_00178','doc_ocs_192_2026',pages([25])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00179','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c192_2026_main_00179','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',179,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_192_2026',179,pages([25])).
contract_provenance('c192_2026_main_00179','doc_ocs_192_2026',paragraphs([179])).
contract_provenance_page('c192_2026_main_00179','doc_ocs_192_2026',pages([25])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00180','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c192_2026_main_00180','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',180,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_192_2026',180,pages([25])).
contract_provenance('c192_2026_main_00180','doc_ocs_192_2026',paragraphs([180])).
contract_provenance_page('c192_2026_main_00180','doc_ocs_192_2026',pages([25])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00181','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c192_2026_main_00181','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',181,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_192_2026',181,pages([25])).
contract_provenance('c192_2026_main_00181','doc_ocs_192_2026',paragraphs([181])).
contract_provenance_page('c192_2026_main_00181','doc_ocs_192_2026',pages([25])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00182','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c192_2026_main_00182','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',182,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_192_2026',182,pages([26])).
contract_provenance('c192_2026_main_00182','doc_ocs_192_2026',paragraphs([182])).
contract_provenance_page('c192_2026_main_00182','doc_ocs_192_2026',pages([26])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00183','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c192_2026_main_00183','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',183,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_192_2026',183,pages([26])).
contract_provenance('c192_2026_main_00183','doc_ocs_192_2026',paragraphs([183])).
contract_provenance_page('c192_2026_main_00183','doc_ocs_192_2026',pages([26])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00184','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c192_2026_main_00184','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',184,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_192_2026',184,pages([26])).
contract_provenance('c192_2026_main_00184','doc_ocs_192_2026',paragraphs([184])).
contract_provenance_page('c192_2026_main_00184','doc_ocs_192_2026',pages([26])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00185','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c192_2026_main_00185','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',185,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_192_2026',185,pages([26])).
contract_provenance('c192_2026_main_00185','doc_ocs_192_2026',paragraphs([185])).
contract_provenance_page('c192_2026_main_00185','doc_ocs_192_2026',pages([26])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00186','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c192_2026_main_00186','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',186,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_192_2026',186,pages([26])).
contract_provenance('c192_2026_main_00186','doc_ocs_192_2026',paragraphs([186])).
contract_provenance_page('c192_2026_main_00186','doc_ocs_192_2026',pages([26])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00187','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c192_2026_main_00187','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',187,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_192_2026',187,pages([26])).
contract_provenance('c192_2026_main_00187','doc_ocs_192_2026',paragraphs([187])).
contract_provenance_page('c192_2026_main_00187','doc_ocs_192_2026',pages([26])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00188','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c192_2026_main_00188','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',188,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_192_2026',188,pages([26])).
contract_provenance('c192_2026_main_00188','doc_ocs_192_2026',paragraphs([188])).
contract_provenance_page('c192_2026_main_00188','doc_ocs_192_2026',pages([26])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00189','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c192_2026_main_00189','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',189,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_192_2026',189,pages([26])).
contract_provenance('c192_2026_main_00189','doc_ocs_192_2026',paragraphs([189])).
contract_provenance_page('c192_2026_main_00189','doc_ocs_192_2026',pages([26])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00190','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c192_2026_main_00190','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',190,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_192_2026',190,pages([26])).
contract_provenance('c192_2026_main_00190','doc_ocs_192_2026',paragraphs([190])).
contract_provenance_page('c192_2026_main_00190','doc_ocs_192_2026',pages([26])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00191','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c192_2026_main_00191','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',191,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_192_2026',191,pages([26])).
contract_provenance('c192_2026_main_00191','doc_ocs_192_2026',paragraphs([191])).
contract_provenance_page('c192_2026_main_00191','doc_ocs_192_2026',pages([26])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00192','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c192_2026_main_00192','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',192,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_192_2026',192,pages([26])).
contract_provenance('c192_2026_main_00192','doc_ocs_192_2026',paragraphs([192])).
contract_provenance_page('c192_2026_main_00192','doc_ocs_192_2026',pages([26])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00193','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c192_2026_main_00193','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',193,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_192_2026',193,pages([26])).
contract_provenance('c192_2026_main_00193','doc_ocs_192_2026',paragraphs([193])).
contract_provenance_page('c192_2026_main_00193','doc_ocs_192_2026',pages([26])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00194','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO; e').
clause_of('c192_2026_main_00194','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',194,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO; e').
contract_source_location('doc_ocs_192_2026',194,pages([26])).
contract_provenance('c192_2026_main_00194','doc_ocs_192_2026',paragraphs([194])).
contract_provenance_page('c192_2026_main_00194','doc_ocs_192_2026',pages([26])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00195','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c192_2026_main_00195','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',195,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_192_2026',195,pages([27])).
contract_provenance('c192_2026_main_00195','doc_ocs_192_2026',paragraphs([195])).
contract_provenance_page('c192_2026_main_00195','doc_ocs_192_2026',pages([27])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00196','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c192_2026_main_00196','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',196,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_192_2026',196,pages([27])).
contract_provenance('c192_2026_main_00196','doc_ocs_192_2026',paragraphs([196])).
contract_provenance_page('c192_2026_main_00196','doc_ocs_192_2026',pages([27])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00197','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c192_2026_main_00197','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',197,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_192_2026',197,pages([27])).
contract_provenance('c192_2026_main_00197','doc_ocs_192_2026',paragraphs([197])).
contract_provenance_page('c192_2026_main_00197','doc_ocs_192_2026',pages([27])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00198','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c192_2026_main_00198','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',198,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_192_2026',198,pages([27])).
contract_provenance('c192_2026_main_00198','doc_ocs_192_2026',paragraphs([198])).
contract_provenance_page('c192_2026_main_00198','doc_ocs_192_2026',pages([27])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00199','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
clause_of('c192_2026_main_00199','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',199,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
contract_source_location('doc_ocs_192_2026',199,pages([27])).
contract_provenance('c192_2026_main_00199','doc_ocs_192_2026',paragraphs([199])).
contract_provenance_page('c192_2026_main_00199','doc_ocs_192_2026',pages([27])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00200','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c192_2026_main_00200','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',200,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_192_2026',200,pages([27])).
contract_provenance('c192_2026_main_00200','doc_ocs_192_2026',paragraphs([200])).
contract_provenance_page('c192_2026_main_00200','doc_ocs_192_2026',pages([27])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00201','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c192_2026_main_00201','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',201,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_192_2026',201,pages([27])).
contract_provenance('c192_2026_main_00201','doc_ocs_192_2026',paragraphs([201])).
contract_provenance_page('c192_2026_main_00201','doc_ocs_192_2026',pages([27])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00202','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c192_2026_main_00202','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',202,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_192_2026',202,pages([28])).
contract_provenance('c192_2026_main_00202','doc_ocs_192_2026',paragraphs([202])).
contract_provenance_page('c192_2026_main_00202','doc_ocs_192_2026',pages([28])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00203','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c192_2026_main_00203','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',203,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_192_2026',203,pages([28])).
contract_provenance('c192_2026_main_00203','doc_ocs_192_2026',paragraphs([203])).
contract_provenance_page('c192_2026_main_00203','doc_ocs_192_2026',pages([28])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00204','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c192_2026_main_00204','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',204,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_192_2026',204,pages([28])).
contract_provenance('c192_2026_main_00204','doc_ocs_192_2026',paragraphs([204])).
contract_provenance_page('c192_2026_main_00204','doc_ocs_192_2026',pages([28])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00205','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ SOLO NETWORK BRASIL S/A').
clause_of('c192_2026_main_00205','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',205,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ SOLO NETWORK BRASIL S/A').
contract_source_location('doc_ocs_192_2026',205,pages([28])).
contract_provenance('c192_2026_main_00205','doc_ocs_192_2026',paragraphs([205])).
contract_provenance_page('c192_2026_main_00205','doc_ocs_192_2026',pages([28])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00206','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
clause_of('c192_2026_main_00206','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',206,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
contract_source_location('doc_ocs_192_2026',206,pages([28])).
contract_provenance('c192_2026_main_00206','doc_ocs_192_2026',paragraphs([206])).
contract_provenance_page('c192_2026_main_00206','doc_ocs_192_2026',pages([28])).
contract_clause('contrato_ocs_192_2026','c192_2026_main_00207','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','__________________________________ __________________________________').
clause_of('c192_2026_main_00207','contrato_ocs_192_2026').
contract_source_unit('doc_ocs_192_2026',207,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','__________________________________ __________________________________').
contract_source_location('doc_ocs_192_2026',207,pages([28])).
contract_provenance('c192_2026_main_00207','doc_ocs_192_2026',paragraphs([207])).
contract_provenance_page('c192_2026_main_00207','doc_ocs_192_2026',pages([28])).
contract_clause('contrato_ocs_192_2026','c192_2026_et_00001','ET 1','1. OBJETO').
clause_of('c192_2026_et_00001','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',1,'1. OBJETO').
et_source_item('et_ocs_192_2026',1,'1').
et_source_location('et_ocs_192_2026',1,pages([29])).
et_specification('et_ocs_192_2026',1,'windows_server_azure_security','documented_item','1. OBJETO').
et_provenance('c192_2026_et_00001','et_ocs_192_2026',paragraphs([1])).
et_provenance_page('c192_2026_et_00001','et_ocs_192_2026',pages([29])).
et_clause_scope('c192_2026_et_00001','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00002','ET 1.1','1.1. Contratação de Software Assurance e licenças para Windows Server e de créditos Azure para serviços de segurança contemplando treinamento, instalação e configuração e suporte técnico da solução.').
clause_of('c192_2026_et_00002','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',2,'1.1. Contratação de Software Assurance e licenças para Windows Server e de créditos Azure para serviços de segurança contemplando treinamento, instalação e configuração e suporte técnico da solução.').
et_source_item('et_ocs_192_2026',2,'1.1').
et_source_location('et_ocs_192_2026',2,pages([29])).
et_specification('et_ocs_192_2026',2,'windows_server_azure_security','documented_item','1.1. Contratação de Software Assurance e licenças para Windows Server e de créditos Azure para serviços de segurança contemplando treinamento, instalação e configuração e suporte técnico da solução.').
et_provenance('c192_2026_et_00002','et_ocs_192_2026',paragraphs([2])).
et_provenance_page('c192_2026_et_00002','et_ocs_192_2026',pages([29])).
et_clause_scope('c192_2026_et_00002','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00003','ET 1.2','1.2. A tabela abaixo resume os SKUs, descrição do produto, modo de aquisição, quantidades do objeto e informação adicional do produto. Tabela 1 - Lista de Produtos da contratação Item SKU Descrição do Produto Aquisição Qtd. Informação 9GS- CIS Suite Datacenter Core ALng LSA 2L w/o Licença + 36 meses de 1 Imediata 440 00735 Windows Server (Added at Signing) Software Assurance Step-Up Licença + 36 9GS- CIS Suite Datacenter Core ALng SASU 2L – 2 Imediata 68 meses de Software 00136 CIS Standard Core (Added at Signing) Assurance 9GA- CIS Suite Standard Core ALng LSA 2L w/o Licença + 36 meses de 3 Imediata 200 00611 Windows Server (Added at Signing) Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L Licença + 36 meses de 4 Eventual 112 00495 (Added at Signing) Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L (Added Licença + 36 meses de 5 Eventual 116 00006 at Signing) Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L – Licença + 30 meses de 6 Eventual 112 00495 True-Up Ano 1 Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L – True- Licença + 30 meses de 7 Eventual 116 00006 Up Ano 1 Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L – Licença + 18 meses de 8 Eventual 112 00495 True-Up Ano 2 Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L – True- Licença + 18 meses de 9 Eventual 116 00006 Up Ano 2 Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L – Licença + 6 meses de 10 Eventual 112 00495 True-Up Ano 3 Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L – True- Licença + 6 meses de 11 Eventual 116 00006 Up Ano 3 Software Assurance 9GS- 12 meses de Software 12 CIS Suite Datacenter Core ALng SA 2L Eventual 620 00135 Assurance 9GA- 12 meses de Software 13 CIS Suite Standard Core ALng SA 2L Eventual 248 00313 Assurance 6QK- Azure Prepayment – Crédito Azure para uso Conforme o Até 106 14 36 meses 00001 em serviços de segurança (PAYG) Consumo (anuais) 15 N/A Instalação e configuração Imediata 550 Servidores 16 N/A Treinamento Imediata 2 30 horas cada turma 17 N/A Suporte Técnico Imediata 1 12 meses').
clause_of('c192_2026_et_00003','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',3,'1.2. A tabela abaixo resume os SKUs, descrição do produto, modo de aquisição, quantidades do objeto e informação adicional do produto. Tabela 1 - Lista de Produtos da contratação Item SKU Descrição do Produto Aquisição Qtd. Informação 9GS- CIS Suite Datacenter Core ALng LSA 2L w/o Licença + 36 meses de 1 Imediata 440 00735 Windows Server (Added at Signing) Software Assurance Step-Up Licença + 36 9GS- CIS Suite Datacenter Core ALng SASU 2L – 2 Imediata 68 meses de Software 00136 CIS Standard Core (Added at Signing) Assurance 9GA- CIS Suite Standard Core ALng LSA 2L w/o Licença + 36 meses de 3 Imediata 200 00611 Windows Server (Added at Signing) Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L Licença + 36 meses de 4 Eventual 112 00495 (Added at Signing) Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L (Added Licença + 36 meses de 5 Eventual 116 00006 at Signing) Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L – Licença + 30 meses de 6 Eventual 112 00495 True-Up Ano 1 Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L – True- Licença + 30 meses de 7 Eventual 116 00006 Up Ano 1 Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L – Licença + 18 meses de 8 Eventual 112 00495 True-Up Ano 2 Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L – True- Licença + 18 meses de 9 Eventual 116 00006 Up Ano 2 Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L – Licença + 6 meses de 10 Eventual 112 00495 True-Up Ano 3 Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L – True- Licença + 6 meses de 11 Eventual 116 00006 Up Ano 3 Software Assurance 9GS- 12 meses de Software 12 CIS Suite Datacenter Core ALng SA 2L Eventual 620 00135 Assurance 9GA- 12 meses de Software 13 CIS Suite Standard Core ALng SA 2L Eventual 248 00313 Assurance 6QK- Azure Prepayment – Crédito Azure para uso Conforme o Até 106 14 36 meses 00001 em serviços de segurança (PAYG) Consumo (anuais) 15 N/A Instalação e configuração Imediata 550 Servidores 16 N/A Treinamento Imediata 2 30 horas cada turma 17 N/A Suporte Técnico Imediata 1 12 meses').
et_source_item('et_ocs_192_2026',3,'1.2').
et_source_location('et_ocs_192_2026',3,pages([29])).
et_specification('et_ocs_192_2026',3,'windows_server_azure_security','documented_item','1.2. A tabela abaixo resume os SKUs, descrição do produto, modo de aquisição, quantidades do objeto e informação adicional do produto. Tabela 1 - Lista de Produtos da contratação Item SKU Descrição do Produto Aquisição Qtd. Informação 9GS- CIS Suite Datacenter Core ALng LSA 2L w/o Licença + 36 meses de 1 Imediata 440 00735 Windows Server (Added at Signing) Software Assurance Step-Up Licença + 36 9GS- CIS Suite Datacenter Core ALng SASU 2L – 2 Imediata 68 meses de Software 00136 CIS Standard Core (Added at Signing) Assurance 9GA- CIS Suite Standard Core ALng LSA 2L w/o Licença + 36 meses de 3 Imediata 200 00611 Windows Server (Added at Signing) Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L Licença + 36 meses de 4 Eventual 112 00495 (Added at Signing) Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L (Added Licença + 36 meses de 5 Eventual 116 00006 at Signing) Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L – Licença + 30 meses de 6 Eventual 112 00495 True-Up Ano 1 Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L – True- Licença + 30 meses de 7 Eventual 116 00006 Up Ano 1 Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L – Licença + 18 meses de 8 Eventual 112 00495 True-Up Ano 2 Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L – True- Licença + 18 meses de 9 Eventual 116 00006 Up Ano 2 Software Assurance 9GS- CIS Suite Datacenter Core ALng LSA 2L – Licença + 6 meses de 10 Eventual 112 00495 True-Up Ano 3 Software Assurance 9GA- CIS Suite Standard Core ALng LSA 2L – True- Licença + 6 meses de 11 Eventual 116 00006 Up Ano 3 Software Assurance 9GS- 12 meses de Software 12 CIS Suite Datacenter Core ALng SA 2L Eventual 620 00135 Assurance 9GA- 12 meses de Software 13 CIS Suite Standard Core ALng SA 2L Eventual 248 00313 Assurance 6QK- Azure Prepayment – Crédito Azure para uso Conforme o Até 106 14 36 meses 00001 em serviços de segurança (PAYG) Consumo (anuais) 15 N/A Instalação e configuração Imediata 550 Servidores 16 N/A Treinamento Imediata 2 30 horas cada turma 17 N/A Suporte Técnico Imediata 1 12 meses').
et_provenance('c192_2026_et_00003','et_ocs_192_2026',paragraphs([3])).
et_provenance_page('c192_2026_et_00003','et_ocs_192_2026',pages([29])).
et_clause_scope('c192_2026_et_00003','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00004','ET 1.3','1.3. Quanto à aquisição dos softwares, entende-se por “Imediata” a contratação a ser realizada logo após a assinatura do contrato; por “Eventual”, a possibilidade de aquisição, a critério do Banco, sem obrigação de demanda durante a vigência contratual; e por “Conforme o Consumo”, o modelo de pagamento variável, no qual serão devidos').
clause_of('c192_2026_et_00004','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',4,'1.3. Quanto à aquisição dos softwares, entende-se por “Imediata” a contratação a ser realizada logo após a assinatura do contrato; por “Eventual”, a possibilidade de aquisição, a critério do Banco, sem obrigação de demanda durante a vigência contratual; e por “Conforme o Consumo”, o modelo de pagamento variável, no qual serão devidos').
et_source_item('et_ocs_192_2026',4,'1.3').
et_source_location('et_ocs_192_2026',4,pages([29])).
et_specification('et_ocs_192_2026',4,'windows_server_azure_security','documented_item','1.3. Quanto à aquisição dos softwares, entende-se por “Imediata” a contratação a ser realizada logo após a assinatura do contrato; por “Eventual”, a possibilidade de aquisição, a critério do Banco, sem obrigação de demanda durante a vigência contratual; e por “Conforme o Consumo”, o modelo de pagamento variável, no qual serão devidos').
et_provenance('c192_2026_et_00004','et_ocs_192_2026',paragraphs([4])).
et_provenance_page('c192_2026_et_00004','et_ocs_192_2026',pages([29])).
et_clause_scope('c192_2026_et_00004','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00005','ET 1.3','apenas os valores correspondentes aos recursos efetivamente utilizados.').
clause_of('c192_2026_et_00005','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',5,'apenas os valores correspondentes aos recursos efetivamente utilizados.').
et_source_item('et_ocs_192_2026',5,'pagina_30').
et_source_location('et_ocs_192_2026',5,pages([30])).
et_specification('et_ocs_192_2026',5,'windows_server_azure_security','documented_item','apenas os valores correspondentes aos recursos efetivamente utilizados.').
et_provenance('c192_2026_et_00005','et_ocs_192_2026',paragraphs([5])).
et_provenance_page('c192_2026_et_00005','et_ocs_192_2026',pages([30])).
et_clause_scope('c192_2026_et_00005','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00006','ET 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c192_2026_et_00006','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',6,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_192_2026',6,'2').
et_source_location('et_ocs_192_2026',6,pages([30])).
et_specification('et_ocs_192_2026',6,'windows_server_azure_security','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_provenance('c192_2026_et_00006','et_ocs_192_2026',paragraphs([6])).
et_provenance_page('c192_2026_et_00006','et_ocs_192_2026',pages([30])).
et_clause_scope('c192_2026_et_00006','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00007','ET 2.1','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 2- Unidades Funcionais Unidades Funcionais A. Rio de Janeiro DC1 EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: TIVIT RIO Estrada dos Bandeirantes, 10.916 Vargem Pequena – Jacarepaguá - CEP: 22783-111 Rio de Janeiro - RJ').
clause_of('c192_2026_et_00007','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',7,'2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 2- Unidades Funcionais Unidades Funcionais A. Rio de Janeiro DC1 EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: TIVIT RIO Estrada dos Bandeirantes, 10.916 Vargem Pequena – Jacarepaguá - CEP: 22783-111 Rio de Janeiro - RJ').
et_source_item('et_ocs_192_2026',7,'2.1').
et_source_location('et_ocs_192_2026',7,pages([30])).
et_specification('et_ocs_192_2026',7,'windows_server_azure_security','documented_item','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 2- Unidades Funcionais Unidades Funcionais A. Rio de Janeiro DC1 EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Endereço: TIVIT RIO Estrada dos Bandeirantes, 10.916 Vargem Pequena – Jacarepaguá - CEP: 22783-111 Rio de Janeiro - RJ').
et_provenance('c192_2026_et_00007','et_ocs_192_2026',paragraphs([7])).
et_provenance_page('c192_2026_et_00007','et_ocs_192_2026',pages([30])).
et_clause_scope('c192_2026_et_00007','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00008','ET 2.2','2.2. Durante a vigência do CONTRATO, o BNDES poderá trocar o endereço de suas Unidades Funcionais dentro do mesmo município, sem prejuízo ao serviço de suporte técnico, instalação ou garantia prestados pela CONTRATADA.').
clause_of('c192_2026_et_00008','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',8,'2.2. Durante a vigência do CONTRATO, o BNDES poderá trocar o endereço de suas Unidades Funcionais dentro do mesmo município, sem prejuízo ao serviço de suporte técnico, instalação ou garantia prestados pela CONTRATADA.').
et_source_item('et_ocs_192_2026',8,'2.2').
et_source_location('et_ocs_192_2026',8,pages([30])).
et_specification('et_ocs_192_2026',8,'windows_server_azure_security','documented_item','2.2. Durante a vigência do CONTRATO, o BNDES poderá trocar o endereço de suas Unidades Funcionais dentro do mesmo município, sem prejuízo ao serviço de suporte técnico, instalação ou garantia prestados pela CONTRATADA.').
et_provenance('c192_2026_et_00008','et_ocs_192_2026',paragraphs([8])).
et_provenance_page('c192_2026_et_00008','et_ocs_192_2026',pages([30])).
et_clause_scope('c192_2026_et_00008','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00009','ET 3','3. ESPECIFICAÇÕES DO OBJETO').
clause_of('c192_2026_et_00009','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',9,'3. ESPECIFICAÇÕES DO OBJETO').
et_source_item('et_ocs_192_2026',9,'3').
et_source_location('et_ocs_192_2026',9,pages([30])).
et_specification('et_ocs_192_2026',9,'windows_server_azure_security','documented_item','3. ESPECIFICAÇÕES DO OBJETO').
et_provenance('c192_2026_et_00009','et_ocs_192_2026',paragraphs([9])).
et_provenance_page('c192_2026_et_00009','et_ocs_192_2026',pages([30])).
et_clause_scope('c192_2026_et_00009','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00010','ET 3.1','3.1. O objeto é composto pela aquisição de licenças de CIS Suite (Core Infrastructure Suite), de créditos para utilização da plataforma Microsoft Azure, além de instalação, configuração, treinamento e suporte técnico.').
clause_of('c192_2026_et_00010','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',10,'3.1. O objeto é composto pela aquisição de licenças de CIS Suite (Core Infrastructure Suite), de créditos para utilização da plataforma Microsoft Azure, além de instalação, configuração, treinamento e suporte técnico.').
et_source_item('et_ocs_192_2026',10,'3.1').
et_source_location('et_ocs_192_2026',10,pages([30])).
et_specification('et_ocs_192_2026',10,'windows_server_azure_security','documented_item','3.1. O objeto é composto pela aquisição de licenças de CIS Suite (Core Infrastructure Suite), de créditos para utilização da plataforma Microsoft Azure, além de instalação, configuração, treinamento e suporte técnico.').
et_provenance('c192_2026_et_00010','et_ocs_192_2026',paragraphs([10])).
et_provenance_page('c192_2026_et_00010','et_ocs_192_2026',pages([30])).
et_clause_scope('c192_2026_et_00010','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00011','ET 3.2','3.2. O serviço de suporte técnico a ser prestado restringe-se exclusivamente às soluções Microsoft Defender for Cloud e ao System Center, não abrangendo outros produtos, serviços, plataformas ou componentes do ecossistema Microsoft ou de terceiros que eventualmente integrem o ambiente.').
clause_of('c192_2026_et_00011','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',11,'3.2. O serviço de suporte técnico a ser prestado restringe-se exclusivamente às soluções Microsoft Defender for Cloud e ao System Center, não abrangendo outros produtos, serviços, plataformas ou componentes do ecossistema Microsoft ou de terceiros que eventualmente integrem o ambiente.').
et_source_item('et_ocs_192_2026',11,'3.2').
et_source_location('et_ocs_192_2026',11,pages([30])).
et_specification('et_ocs_192_2026',11,'windows_server_azure_security','documented_item','3.2. O serviço de suporte técnico a ser prestado restringe-se exclusivamente às soluções Microsoft Defender for Cloud e ao System Center, não abrangendo outros produtos, serviços, plataformas ou componentes do ecossistema Microsoft ou de terceiros que eventualmente integrem o ambiente.').
et_provenance('c192_2026_et_00011','et_ocs_192_2026',paragraphs([11])).
et_provenance_page('c192_2026_et_00011','et_ocs_192_2026',pages([30])).
et_clause_scope('c192_2026_et_00011','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00012','ET 3.3','3.3. As licenças do CIS Suite são destinadas à cobertura e proteção do ambiente de servidores, permitindo a gestão, atualização e conformidade de licenciamento da infraestrutura computacional do BNDES.').
clause_of('c192_2026_et_00012','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',12,'3.3. As licenças do CIS Suite são destinadas à cobertura e proteção do ambiente de servidores, permitindo a gestão, atualização e conformidade de licenciamento da infraestrutura computacional do BNDES.').
et_source_item('et_ocs_192_2026',12,'3.3').
et_source_location('et_ocs_192_2026',12,pages([30])).
et_specification('et_ocs_192_2026',12,'windows_server_azure_security','documented_item','3.3. As licenças do CIS Suite são destinadas à cobertura e proteção do ambiente de servidores, permitindo a gestão, atualização e conformidade de licenciamento da infraestrutura computacional do BNDES.').
et_provenance('c192_2026_et_00012','et_ocs_192_2026',paragraphs([12])).
et_provenance_page('c192_2026_et_00012','et_ocs_192_2026',pages([30])).
et_clause_scope('c192_2026_et_00012','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00013','ET 3.4','3.4. A contratação das licenças CIS Suite ocorrerá de forma:').
clause_of('c192_2026_et_00013','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',13,'3.4. A contratação das licenças CIS Suite ocorrerá de forma:').
et_source_item('et_ocs_192_2026',13,'3.4').
et_source_location('et_ocs_192_2026',13,pages([30])).
et_specification('et_ocs_192_2026',13,'windows_server_azure_security','documented_item','3.4. A contratação das licenças CIS Suite ocorrerá de forma:').
et_provenance('c192_2026_et_00013','et_ocs_192_2026',paragraphs([13])).
et_provenance_page('c192_2026_et_00013','et_ocs_192_2026',pages([30])).
et_clause_scope('c192_2026_et_00013','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00014','ET 3.4.1','3.4.1. Imediata, para atender às necessidades iniciais do ambiente no início da vigência contratual; e').
clause_of('c192_2026_et_00014','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',14,'3.4.1. Imediata, para atender às necessidades iniciais do ambiente no início da vigência contratual; e').
et_source_item('et_ocs_192_2026',14,'3.4.1').
et_source_location('et_ocs_192_2026',14,pages([30])).
et_specification('et_ocs_192_2026',14,'windows_server_azure_security','documented_item','3.4.1. Imediata, para atender às necessidades iniciais do ambiente no início da vigência contratual; e').
et_provenance('c192_2026_et_00014','et_ocs_192_2026',paragraphs([14])).
et_provenance_page('c192_2026_et_00014','et_ocs_192_2026',pages([30])).
et_clause_scope('c192_2026_et_00014','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00015','ET 3.4.2','3.4.2. Eventual, por meio de aquisições adicionais ao longo da execução do contrato,').
clause_of('c192_2026_et_00015','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',15,'3.4.2. Eventual, por meio de aquisições adicionais ao longo da execução do contrato,').
et_source_item('et_ocs_192_2026',15,'3.4.2').
et_source_location('et_ocs_192_2026',15,pages([30])).
et_specification('et_ocs_192_2026',15,'windows_server_azure_security','documented_item','3.4.2. Eventual, por meio de aquisições adicionais ao longo da execução do contrato,').
et_provenance('c192_2026_et_00015','et_ocs_192_2026',paragraphs([15])).
et_provenance_page('c192_2026_et_00015','et_ocs_192_2026',pages([30])).
et_clause_scope('c192_2026_et_00015','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00016','ET 3.4.2','incluindo expansões decorrentes da evolução do parque tecnológico.').
clause_of('c192_2026_et_00016','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',16,'incluindo expansões decorrentes da evolução do parque tecnológico.').
et_source_item('et_ocs_192_2026',16,'pagina_31').
et_source_location('et_ocs_192_2026',16,pages([31])).
et_specification('et_ocs_192_2026',16,'windows_server_azure_security','documented_item','incluindo expansões decorrentes da evolução do parque tecnológico.').
et_provenance('c192_2026_et_00016','et_ocs_192_2026',paragraphs([16])).
et_provenance_page('c192_2026_et_00016','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_et_00016','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00017','ET 3.5','3.5. As licenças CIS Suite contemplam o serviço de garantia de atualização (Software Assurance) e a contratação de licenciamento perpétuo.').
clause_of('c192_2026_et_00017','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',17,'3.5. As licenças CIS Suite contemplam o serviço de garantia de atualização (Software Assurance) e a contratação de licenciamento perpétuo.').
et_source_item('et_ocs_192_2026',17,'3.5').
et_source_location('et_ocs_192_2026',17,pages([31])).
et_specification('et_ocs_192_2026',17,'windows_server_azure_security','documented_item','3.5. As licenças CIS Suite contemplam o serviço de garantia de atualização (Software Assurance) e a contratação de licenciamento perpétuo.').
et_provenance('c192_2026_et_00017','et_ocs_192_2026',paragraphs([17])).
et_provenance_page('c192_2026_et_00017','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_et_00017','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00018','ET 3.6','3.6. Os serviços de garantia de atualização devem contemplar:').
clause_of('c192_2026_et_00018','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',18,'3.6. Os serviços de garantia de atualização devem contemplar:').
et_source_item('et_ocs_192_2026',18,'3.6').
et_source_location('et_ocs_192_2026',18,pages([31])).
et_specification('et_ocs_192_2026',18,'windows_server_azure_security','documented_item','3.6. Os serviços de garantia de atualização devem contemplar:').
et_provenance('c192_2026_et_00018','et_ocs_192_2026',paragraphs([18])).
et_provenance_page('c192_2026_et_00018','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_et_00018','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00019','ET 3.6.1','3.6.1. Atualização para novas versões do Windows Server suportadas pela Microsoft, inclusive aquelas lançadas após o início da vigência do contrato;').
clause_of('c192_2026_et_00019','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',19,'3.6.1. Atualização para novas versões do Windows Server suportadas pela Microsoft, inclusive aquelas lançadas após o início da vigência do contrato;').
et_source_item('et_ocs_192_2026',19,'3.6.1').
et_source_location('et_ocs_192_2026',19,pages([31])).
et_specification('et_ocs_192_2026',19,'windows_server_azure_security','documented_item','3.6.1. Atualização para novas versões do Windows Server suportadas pela Microsoft, inclusive aquelas lançadas após o início da vigência do contrato;').
et_provenance('c192_2026_et_00019','et_ocs_192_2026',paragraphs([19])).
et_provenance_page('c192_2026_et_00019','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_et_00019','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00020','ET 3.6.2','3.6.2. Atualização para correções de software, correções de segurança, aprimoramentos funcionais ou qualquer outra atualização disponível pela Microsoft;').
clause_of('c192_2026_et_00020','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',20,'3.6.2. Atualização para correções de software, correções de segurança, aprimoramentos funcionais ou qualquer outra atualização disponível pela Microsoft;').
et_source_item('et_ocs_192_2026',20,'3.6.2').
et_source_location('et_ocs_192_2026',20,pages([31])).
et_specification('et_ocs_192_2026',20,'windows_server_azure_security','documented_item','3.6.2. Atualização para correções de software, correções de segurança, aprimoramentos funcionais ou qualquer outra atualização disponível pela Microsoft;').
et_provenance('c192_2026_et_00020','et_ocs_192_2026',paragraphs([20])).
et_provenance_page('c192_2026_et_00020','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_et_00020','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00021','ET 3.6.3','3.6.3. Utilização das licenças em servidores de contingência, os quais são reservados para uso apenas em caso de desastre e não possuem licenças previamente associadas (benefício do Disaster Recovery Rights); e').
clause_of('c192_2026_et_00021','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',21,'3.6.3. Utilização das licenças em servidores de contingência, os quais são reservados para uso apenas em caso de desastre e não possuem licenças previamente associadas (benefício do Disaster Recovery Rights); e').
et_source_item('et_ocs_192_2026',21,'3.6.3').
et_source_location('et_ocs_192_2026',21,pages([31])).
et_specification('et_ocs_192_2026',21,'windows_server_azure_security','documented_item','3.6.3. Utilização das licenças em servidores de contingência, os quais são reservados para uso apenas em caso de desastre e não possuem licenças previamente associadas (benefício do Disaster Recovery Rights); e').
et_provenance('c192_2026_et_00021','et_ocs_192_2026',paragraphs([21])).
et_provenance_page('c192_2026_et_00021','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_et_00021','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00022','ET 3.6.4','3.6.4. Acesso à documentação oficial por meio da Internet.').
clause_of('c192_2026_et_00022','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',22,'3.6.4. Acesso à documentação oficial por meio da Internet.').
et_source_item('et_ocs_192_2026',22,'3.6.4').
et_source_location('et_ocs_192_2026',22,pages([31])).
et_specification('et_ocs_192_2026',22,'windows_server_azure_security','documented_item','3.6.4. Acesso à documentação oficial por meio da Internet.').
et_provenance('c192_2026_et_00022','et_ocs_192_2026',paragraphs([22])).
et_provenance_page('c192_2026_et_00022','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_et_00022','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00023','ET 3.7','3.7. O licenciamento proposto do CIS Suite é baseado no número de núcleos (cores) dos servidores físicos em que o sistema operacional é executado, sendo que cada licença de CIS Suite Windows Server apresentada na tabela da Seção 1 corresponde a dois cores e o correto licenciamento requer, pelo menos, 8 cores para cada processador físico e 16 cores para cada servidor físico.').
clause_of('c192_2026_et_00023','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',23,'3.7. O licenciamento proposto do CIS Suite é baseado no número de núcleos (cores) dos servidores físicos em que o sistema operacional é executado, sendo que cada licença de CIS Suite Windows Server apresentada na tabela da Seção 1 corresponde a dois cores e o correto licenciamento requer, pelo menos, 8 cores para cada processador físico e 16 cores para cada servidor físico.').
et_source_item('et_ocs_192_2026',23,'3.7').
et_source_location('et_ocs_192_2026',23,pages([31])).
et_specification('et_ocs_192_2026',23,'windows_server_azure_security','documented_item','3.7. O licenciamento proposto do CIS Suite é baseado no número de núcleos (cores) dos servidores físicos em que o sistema operacional é executado, sendo que cada licença de CIS Suite Windows Server apresentada na tabela da Seção 1 corresponde a dois cores e o correto licenciamento requer, pelo menos, 8 cores para cada processador físico e 16 cores para cada servidor físico.').
et_provenance('c192_2026_et_00023','et_ocs_192_2026',paragraphs([23])).
et_provenance_page('c192_2026_et_00023','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_et_00023','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00024','ET 3.8','3.8. O serviço de garantia de atualização permite o uso de servidores virtuais nos servidores físicos licenciados, sendo que os servidores com:').
clause_of('c192_2026_et_00024','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',24,'3.8. O serviço de garantia de atualização permite o uso de servidores virtuais nos servidores físicos licenciados, sendo que os servidores com:').
et_source_item('et_ocs_192_2026',24,'3.8').
et_source_location('et_ocs_192_2026',24,pages([31])).
et_specification('et_ocs_192_2026',24,'windows_server_azure_security','documented_item','3.8. O serviço de garantia de atualização permite o uso de servidores virtuais nos servidores físicos licenciados, sendo que os servidores com:').
et_provenance('c192_2026_et_00024','et_ocs_192_2026',paragraphs([24])).
et_provenance_page('c192_2026_et_00024','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_et_00024','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00025','ET 3.8.1','3.8.1. Windows Server Datacenter podem executar número ilimitado de servidores virtuais;').
clause_of('c192_2026_et_00025','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',25,'3.8.1. Windows Server Datacenter podem executar número ilimitado de servidores virtuais;').
et_source_item('et_ocs_192_2026',25,'3.8.1').
et_source_location('et_ocs_192_2026',25,pages([31])).
et_specification('et_ocs_192_2026',25,'windows_server_azure_security','documented_item','3.8.1. Windows Server Datacenter podem executar número ilimitado de servidores virtuais;').
et_provenance('c192_2026_et_00025','et_ocs_192_2026',paragraphs([25])).
et_provenance_page('c192_2026_et_00025','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_et_00025','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00026','ET 3.8.2','3.8.2. Windows Server Standard podem executar até dois servidores virtuais. Caso sejam necessários mais servidores virtuais, o servidor físico deve ser licenciado novamente para cada 2 novos servidores virtuais.').
clause_of('c192_2026_et_00026','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',26,'3.8.2. Windows Server Standard podem executar até dois servidores virtuais. Caso sejam necessários mais servidores virtuais, o servidor físico deve ser licenciado novamente para cada 2 novos servidores virtuais.').
et_source_item('et_ocs_192_2026',26,'3.8.2').
et_source_location('et_ocs_192_2026',26,pages([31])).
et_specification('et_ocs_192_2026',26,'windows_server_azure_security','documented_item','3.8.2. Windows Server Standard podem executar até dois servidores virtuais. Caso sejam necessários mais servidores virtuais, o servidor físico deve ser licenciado novamente para cada 2 novos servidores virtuais.').
et_provenance('c192_2026_et_00026','et_ocs_192_2026',paragraphs([26])).
et_provenance_page('c192_2026_et_00026','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_et_00026','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00027','ET 3.9','3.9. O serviço de garantia de atualização deve permitir a execução de qualquer versão de Windows Server, incluindo: as versões antigas (ex: Windows Server 2003, 2008 e 2012), as versões atualmente suportadas (ex: Windows Server 2016, 2019, 2022 e 2025) e versões que venham a ser lançadas no futuro.').
clause_of('c192_2026_et_00027','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',27,'3.9. O serviço de garantia de atualização deve permitir a execução de qualquer versão de Windows Server, incluindo: as versões antigas (ex: Windows Server 2003, 2008 e 2012), as versões atualmente suportadas (ex: Windows Server 2016, 2019, 2022 e 2025) e versões que venham a ser lançadas no futuro.').
et_source_item('et_ocs_192_2026',27,'3.9').
et_source_location('et_ocs_192_2026',27,pages([31])).
et_specification('et_ocs_192_2026',27,'windows_server_azure_security','documented_item','3.9. O serviço de garantia de atualização deve permitir a execução de qualquer versão de Windows Server, incluindo: as versões antigas (ex: Windows Server 2003, 2008 e 2012), as versões atualmente suportadas (ex: Windows Server 2016, 2019, 2022 e 2025) e versões que venham a ser lançadas no futuro.').
et_provenance('c192_2026_et_00027','et_ocs_192_2026',paragraphs([27])).
et_provenance_page('c192_2026_et_00027','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_et_00027','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00028','ET 3.10','3.10. As novas licenças perpétuas devem garantir a plena utilização do Windows Server em sua versão mais recente, incluindo o Software Assurance com os mesmos benefícios descritos anteriormente.').
clause_of('c192_2026_et_00028','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',28,'3.10. As novas licenças perpétuas devem garantir a plena utilização do Windows Server em sua versão mais recente, incluindo o Software Assurance com os mesmos benefícios descritos anteriormente.').
et_source_item('et_ocs_192_2026',28,'3.10').
et_source_location('et_ocs_192_2026',28,pages([31])).
et_specification('et_ocs_192_2026',28,'windows_server_azure_security','documented_item','3.10. As novas licenças perpétuas devem garantir a plena utilização do Windows Server em sua versão mais recente, incluindo o Software Assurance com os mesmos benefícios descritos anteriormente.').
et_provenance('c192_2026_et_00028','et_ocs_192_2026',paragraphs([28])).
et_provenance_page('c192_2026_et_00028','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_et_00028','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00029','ET 3.11','3.11. O serviço Azure Prepayment, créditos na plataforma Microsoft Azure, são destinados à contratação de serviços de segurança em nuvem, no formato Pay As You Go (PAYG), incluindo a proteção de servidores, cargas de trabalho e componentes da infraestrutura, conforme as necessidades técnicas do ambiente.').
clause_of('c192_2026_et_00029','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',29,'3.11. O serviço Azure Prepayment, créditos na plataforma Microsoft Azure, são destinados à contratação de serviços de segurança em nuvem, no formato Pay As You Go (PAYG), incluindo a proteção de servidores, cargas de trabalho e componentes da infraestrutura, conforme as necessidades técnicas do ambiente.').
et_source_item('et_ocs_192_2026',29,'3.11').
et_source_location('et_ocs_192_2026',29,pages([31])).
et_specification('et_ocs_192_2026',29,'windows_server_azure_security','documented_item','3.11. O serviço Azure Prepayment, créditos na plataforma Microsoft Azure, são destinados à contratação de serviços de segurança em nuvem, no formato Pay As You Go (PAYG), incluindo a proteção de servidores, cargas de trabalho e componentes da infraestrutura, conforme as necessidades técnicas do ambiente.').
et_provenance('c192_2026_et_00029','et_ocs_192_2026',paragraphs([29])).
et_provenance_page('c192_2026_et_00029','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_et_00029','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00030','ET 3.12','3.12. A CONTRATADA deve fornecer o Azure Prepayment – Crédito Azure, na modalidade Pay-As-You-Go (PAYG), destinado ao consumo de serviços de segurança da plataforma Microsoft Azure, conforme necessidades do BNDES. O quantitativo previsto é de até 106 (cento e seis) créditos anuais, pelo período de 36 (trinta e seis) meses, totalizando até 318 (trezentos e dezoito) créditos ao longo da vigência contratual.').
clause_of('c192_2026_et_00030','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',30,'3.12. A CONTRATADA deve fornecer o Azure Prepayment – Crédito Azure, na modalidade Pay-As-You-Go (PAYG), destinado ao consumo de serviços de segurança da plataforma Microsoft Azure, conforme necessidades do BNDES. O quantitativo previsto é de até 106 (cento e seis) créditos anuais, pelo período de 36 (trinta e seis) meses, totalizando até 318 (trezentos e dezoito) créditos ao longo da vigência contratual.').
et_source_item('et_ocs_192_2026',30,'3.12').
et_source_location('et_ocs_192_2026',30,pages([32])).
et_specification('et_ocs_192_2026',30,'windows_server_azure_security','documented_item','3.12. A CONTRATADA deve fornecer o Azure Prepayment – Crédito Azure, na modalidade Pay-As-You-Go (PAYG), destinado ao consumo de serviços de segurança da plataforma Microsoft Azure, conforme necessidades do BNDES. O quantitativo previsto é de até 106 (cento e seis) créditos anuais, pelo período de 36 (trinta e seis) meses, totalizando até 318 (trezentos e dezoito) créditos ao longo da vigência contratual.').
et_provenance('c192_2026_et_00030','et_ocs_192_2026',paragraphs([30])).
et_provenance_page('c192_2026_et_00030','et_ocs_192_2026',pages([32])).
et_clause_scope('c192_2026_et_00030','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00031','ET 3.13','3.13. Os créditos deverão ser disponibilizados de forma anual, vinculados à(s) assinatura(s) Azure do BNDES, permitindo a utilização flexível e sob demanda, conforme o consumo efetivo dos serviços de segurança habilitados. A cobrança deverá ocorrer estritamente com base no uso real dos serviços (modelo PAYG), sem exigência de consumo mínimo mensal, respeitando os valores e regras vigentes da Microsoft para o Azure Prepayment.').
clause_of('c192_2026_et_00031','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',31,'3.13. Os créditos deverão ser disponibilizados de forma anual, vinculados à(s) assinatura(s) Azure do BNDES, permitindo a utilização flexível e sob demanda, conforme o consumo efetivo dos serviços de segurança habilitados. A cobrança deverá ocorrer estritamente com base no uso real dos serviços (modelo PAYG), sem exigência de consumo mínimo mensal, respeitando os valores e regras vigentes da Microsoft para o Azure Prepayment.').
et_source_item('et_ocs_192_2026',31,'3.13').
et_source_location('et_ocs_192_2026',31,pages([32])).
et_specification('et_ocs_192_2026',31,'windows_server_azure_security','documented_item','3.13. Os créditos deverão ser disponibilizados de forma anual, vinculados à(s) assinatura(s) Azure do BNDES, permitindo a utilização flexível e sob demanda, conforme o consumo efetivo dos serviços de segurança habilitados. A cobrança deverá ocorrer estritamente com base no uso real dos serviços (modelo PAYG), sem exigência de consumo mínimo mensal, respeitando os valores e regras vigentes da Microsoft para o Azure Prepayment.').
et_provenance('c192_2026_et_00031','et_ocs_192_2026',paragraphs([31])).
et_provenance_page('c192_2026_et_00031','et_ocs_192_2026',pages([32])).
et_clause_scope('c192_2026_et_00031','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00032','ET 3.14','3.14. Os créditos contratados deverão ser elegíveis para utilização em serviços de segurança nativos do Azure, incluindo, mas não se limitando a, Microsoft Defender for Cloud e seus registros (logs), e demais serviços correlatos disponibilizados no catálogo oficial da Microsoft Azure, desde que classificados como serviços de segurança.').
clause_of('c192_2026_et_00032','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',32,'3.14. Os créditos contratados deverão ser elegíveis para utilização em serviços de segurança nativos do Azure, incluindo, mas não se limitando a, Microsoft Defender for Cloud e seus registros (logs), e demais serviços correlatos disponibilizados no catálogo oficial da Microsoft Azure, desde que classificados como serviços de segurança.').
et_source_item('et_ocs_192_2026',32,'3.14').
et_source_location('et_ocs_192_2026',32,pages([32])).
et_specification('et_ocs_192_2026',32,'windows_server_azure_security','documented_item','3.14. Os créditos contratados deverão ser elegíveis para utilização em serviços de segurança nativos do Azure, incluindo, mas não se limitando a, Microsoft Defender for Cloud e seus registros (logs), e demais serviços correlatos disponibilizados no catálogo oficial da Microsoft Azure, desde que classificados como serviços de segurança.').
et_provenance('c192_2026_et_00032','et_ocs_192_2026',paragraphs([32])).
et_provenance_page('c192_2026_et_00032','et_ocs_192_2026',pages([32])).
et_clause_scope('c192_2026_et_00032','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00033','ET 3.15','3.15. Parte dos créditos contratados serão utilizados na solução de segurança Microsoft Defender for Cloud que deve ter capacidade de gerar logs, filtrar e enviar eventos de alertas e incidentes para o SIEM IBM QRadar e para SYSLOG, suportando, pelo menos, o formato padrão CEF (Common Event Format) de mensagens. Os alertas enviados devem conter as informações de nome do alerta, severidade, status, entidade comprometida, táticas e técnicas MITRE ATT&CK®1 associadas, horário de início e fim do alerta e origem do alerta.').
clause_of('c192_2026_et_00033','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',33,'3.15. Parte dos créditos contratados serão utilizados na solução de segurança Microsoft Defender for Cloud que deve ter capacidade de gerar logs, filtrar e enviar eventos de alertas e incidentes para o SIEM IBM QRadar e para SYSLOG, suportando, pelo menos, o formato padrão CEF (Common Event Format) de mensagens. Os alertas enviados devem conter as informações de nome do alerta, severidade, status, entidade comprometida, táticas e técnicas MITRE ATT&CK®1 associadas, horário de início e fim do alerta e origem do alerta.').
et_source_item('et_ocs_192_2026',33,'3.15').
et_source_location('et_ocs_192_2026',33,pages([32])).
et_specification('et_ocs_192_2026',33,'windows_server_azure_security','documented_item','3.15. Parte dos créditos contratados serão utilizados na solução de segurança Microsoft Defender for Cloud que deve ter capacidade de gerar logs, filtrar e enviar eventos de alertas e incidentes para o SIEM IBM QRadar e para SYSLOG, suportando, pelo menos, o formato padrão CEF (Common Event Format) de mensagens. Os alertas enviados devem conter as informações de nome do alerta, severidade, status, entidade comprometida, táticas e técnicas MITRE ATT&CK®1 associadas, horário de início e fim do alerta e origem do alerta.').
et_provenance('c192_2026_et_00033','et_ocs_192_2026',paragraphs([33])).
et_provenance_page('c192_2026_et_00033','et_ocs_192_2026',pages([32])).
et_clause_scope('c192_2026_et_00033','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00034','ET 3.16','3.16. O fornecimento deverá contemplar o correto provisionamento, ativação e manutenção dos créditos durante toda a vigência contratual, assegurando sua disponibilidade contínua, bem como a compatibilidade com contratos e modelos de licenciamento Microsoft já existentes no BNDES. Não deverá haver limitação técnica ou contratual que impeça a expansão, redução ou redistribuição do consumo entre os serviços de segurança, observadas as políticas da fabricante.').
clause_of('c192_2026_et_00034','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',34,'3.16. O fornecimento deverá contemplar o correto provisionamento, ativação e manutenção dos créditos durante toda a vigência contratual, assegurando sua disponibilidade contínua, bem como a compatibilidade com contratos e modelos de licenciamento Microsoft já existentes no BNDES. Não deverá haver limitação técnica ou contratual que impeça a expansão, redução ou redistribuição do consumo entre os serviços de segurança, observadas as políticas da fabricante.').
et_source_item('et_ocs_192_2026',34,'3.16').
et_source_location('et_ocs_192_2026',34,pages([32])).
et_specification('et_ocs_192_2026',34,'windows_server_azure_security','documented_item','3.16. O fornecimento deverá contemplar o correto provisionamento, ativação e manutenção dos créditos durante toda a vigência contratual, assegurando sua disponibilidade contínua, bem como a compatibilidade com contratos e modelos de licenciamento Microsoft já existentes no BNDES. Não deverá haver limitação técnica ou contratual que impeça a expansão, redução ou redistribuição do consumo entre os serviços de segurança, observadas as políticas da fabricante.').
et_provenance('c192_2026_et_00034','et_ocs_192_2026',paragraphs([34])).
et_provenance_page('c192_2026_et_00034','et_ocs_192_2026',pages([32])).
et_clause_scope('c192_2026_et_00034','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00035','ET 3.17','3.17. A CONTRATADA deverá garantir que os créditos não possuam restrições de uso além das impostas pela própria Microsoft, não podendo expirar antes do término do respectivo período anual contratado, exceto se integralmente consumidos. Deverá, ainda, assegurar que a utilização dos créditos esteja em conformidade com as políticas de segurança, conformidade e governança da plataforma Azure.').
clause_of('c192_2026_et_00035','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',35,'3.17. A CONTRATADA deverá garantir que os créditos não possuam restrições de uso além das impostas pela própria Microsoft, não podendo expirar antes do término do respectivo período anual contratado, exceto se integralmente consumidos. Deverá, ainda, assegurar que a utilização dos créditos esteja em conformidade com as políticas de segurança, conformidade e governança da plataforma Azure.').
et_source_item('et_ocs_192_2026',35,'3.17').
et_source_location('et_ocs_192_2026',35,pages([32])).
et_specification('et_ocs_192_2026',35,'windows_server_azure_security','documented_item','3.17. A CONTRATADA deverá garantir que os créditos não possuam restrições de uso além das impostas pela própria Microsoft, não podendo expirar antes do término do respectivo período anual contratado, exceto se integralmente consumidos. Deverá, ainda, assegurar que a utilização dos créditos esteja em conformidade com as políticas de segurança, conformidade e governança da plataforma Azure.').
et_provenance('c192_2026_et_00035','et_ocs_192_2026',paragraphs([35])).
et_provenance_page('c192_2026_et_00035','et_ocs_192_2026',pages([32])).
et_clause_scope('c192_2026_et_00035','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00036','ET 3.18','3.18. Com o objetivo de garantir o pleno aproveitamento dos produtos e benefícios contratados, a CONTRATADA deverá prestar assistência contratual completa durante A estrutura MITRE ATT&CK® é uma base de conhecimento de táticas e técnicas projetadas para caçadores de ameaças, defensores e Red Teams para ajudar a classificar ataques, identificar a atribuição e os objetivos do ataque e avaliar o risco de uma organização. As organizações podem usar a estrutura para identificar as lacunas de segurança e priorizar as ações com base no risco.').
clause_of('c192_2026_et_00036','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',36,'3.18. Com o objetivo de garantir o pleno aproveitamento dos produtos e benefícios contratados, a CONTRATADA deverá prestar assistência contratual completa durante A estrutura MITRE ATT&CK® é uma base de conhecimento de táticas e técnicas projetadas para caçadores de ameaças, defensores e Red Teams para ajudar a classificar ataques, identificar a atribuição e os objetivos do ataque e avaliar o risco de uma organização. As organizações podem usar a estrutura para identificar as lacunas de segurança e priorizar as ações com base no risco.').
et_source_item('et_ocs_192_2026',36,'3.18').
et_source_location('et_ocs_192_2026',36,pages([32])).
et_specification('et_ocs_192_2026',36,'windows_server_azure_security','documented_item','3.18. Com o objetivo de garantir o pleno aproveitamento dos produtos e benefícios contratados, a CONTRATADA deverá prestar assistência contratual completa durante A estrutura MITRE ATT&CK® é uma base de conhecimento de táticas e técnicas projetadas para caçadores de ameaças, defensores e Red Teams para ajudar a classificar ataques, identificar a atribuição e os objetivos do ataque e avaliar o risco de uma organização. As organizações podem usar a estrutura para identificar as lacunas de segurança e priorizar as ações com base no risco.').
et_provenance('c192_2026_et_00036','et_ocs_192_2026',paragraphs([36])).
et_provenance_page('c192_2026_et_00036','et_ocs_192_2026',pages([32])).
et_clause_scope('c192_2026_et_00036','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00037','ET 3.18','a vigência do contrato, incluindo:').
clause_of('c192_2026_et_00037','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',37,'a vigência do contrato, incluindo:').
et_source_item('et_ocs_192_2026',37,'pagina_33').
et_source_location('et_ocs_192_2026',37,pages([33])).
et_specification('et_ocs_192_2026',37,'windows_server_azure_security','documented_item','a vigência do contrato, incluindo:').
et_provenance('c192_2026_et_00037','et_ocs_192_2026',paragraphs([37])).
et_provenance_page('c192_2026_et_00037','et_ocs_192_2026',pages([33])).
et_clause_scope('c192_2026_et_00037','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00038','ET 3.18.1','3.18.1. Planejamento, capacitação, orientação e apoio ao BNDES na ativação e utilização dos benefícios previstos, com realização de reuniões sempre que necessário;').
clause_of('c192_2026_et_00038','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',38,'3.18.1. Planejamento, capacitação, orientação e apoio ao BNDES na ativação e utilização dos benefícios previstos, com realização de reuniões sempre que necessário;').
et_source_item('et_ocs_192_2026',38,'3.18.1').
et_source_location('et_ocs_192_2026',38,pages([33])).
et_specification('et_ocs_192_2026',38,'windows_server_azure_security','documented_item','3.18.1. Planejamento, capacitação, orientação e apoio ao BNDES na ativação e utilização dos benefícios previstos, com realização de reuniões sempre que necessário;').
et_provenance('c192_2026_et_00038','et_ocs_192_2026',paragraphs([38])).
et_provenance_page('c192_2026_et_00038','et_ocs_192_2026',pages([33])).
et_clause_scope('c192_2026_et_00038','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00039','ET 3.18.2','3.18.2. Comunicação imediata em caso de quaisquer alterações nas regras de licenciamento ou na concessão de benefícios relacionados ao contrato.').
clause_of('c192_2026_et_00039','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',39,'3.18.2. Comunicação imediata em caso de quaisquer alterações nas regras de licenciamento ou na concessão de benefícios relacionados ao contrato.').
et_source_item('et_ocs_192_2026',39,'3.18.2').
et_source_location('et_ocs_192_2026',39,pages([33])).
et_specification('et_ocs_192_2026',39,'windows_server_azure_security','documented_item','3.18.2. Comunicação imediata em caso de quaisquer alterações nas regras de licenciamento ou na concessão de benefícios relacionados ao contrato.').
et_provenance('c192_2026_et_00039','et_ocs_192_2026',paragraphs([39])).
et_provenance_page('c192_2026_et_00039','et_ocs_192_2026',pages([33])).
et_clause_scope('c192_2026_et_00039','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00040','ET 4','4. SERVIÇO DE INSTALAÇÃO E CONFIGURAÇÃO').
clause_of('c192_2026_et_00040','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',40,'4. SERVIÇO DE INSTALAÇÃO E CONFIGURAÇÃO').
et_source_item('et_ocs_192_2026',40,'4').
et_source_location('et_ocs_192_2026',40,pages([33])).
et_specification('et_ocs_192_2026',40,'windows_server_azure_security','documented_item','4. SERVIÇO DE INSTALAÇÃO E CONFIGURAÇÃO').
et_provenance('c192_2026_et_00040','et_ocs_192_2026',paragraphs([40])).
et_provenance_page('c192_2026_et_00040','et_ocs_192_2026',pages([33])).
et_clause_scope('c192_2026_et_00040','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00041','ET 4.1','4.1. O serviço de instalação e configuração do Microsoft Defender for Cloud e da suíte Microsoft System Center deverá ser iniciado no prazo máximo de 5 (cinco) dias úteis, contados a partir da solicitação do BNDES, e deverá ser concluído em até 120 (cento e vinte) dias corridos, igualmente contados da data da referida solicitação.').
clause_of('c192_2026_et_00041','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',41,'4.1. O serviço de instalação e configuração do Microsoft Defender for Cloud e da suíte Microsoft System Center deverá ser iniciado no prazo máximo de 5 (cinco) dias úteis, contados a partir da solicitação do BNDES, e deverá ser concluído em até 120 (cento e vinte) dias corridos, igualmente contados da data da referida solicitação.').
et_source_item('et_ocs_192_2026',41,'4.1').
et_source_location('et_ocs_192_2026',41,pages([33])).
et_specification('et_ocs_192_2026',41,'windows_server_azure_security','documented_item','4.1. O serviço de instalação e configuração do Microsoft Defender for Cloud e da suíte Microsoft System Center deverá ser iniciado no prazo máximo de 5 (cinco) dias úteis, contados a partir da solicitação do BNDES, e deverá ser concluído em até 120 (cento e vinte) dias corridos, igualmente contados da data da referida solicitação.').
et_provenance('c192_2026_et_00041','et_ocs_192_2026',paragraphs([41])).
et_provenance_page('c192_2026_et_00041','et_ocs_192_2026',pages([33])).
et_clause_scope('c192_2026_et_00041','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00042','ET 4.2','4.2. A CONTRATADA deve realizar a instalação e configuração do Windows Defender for Cloud para até 550 (quinhentos e cinquenta) servidores físicos ou virtuais, Windows Server ou Red Hat Enterprise Linux, nas dependências das Unidades Funcionais do BNDES em que forem solicitadas, com apoio de equipe destacada pelo BNDES. Esse quantitativo corresponde a aproximadamente 50% dos servidores do BNDES, as demais instalações serão realizadas pela equipe técnica do BNDES.').
clause_of('c192_2026_et_00042','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',42,'4.2. A CONTRATADA deve realizar a instalação e configuração do Windows Defender for Cloud para até 550 (quinhentos e cinquenta) servidores físicos ou virtuais, Windows Server ou Red Hat Enterprise Linux, nas dependências das Unidades Funcionais do BNDES em que forem solicitadas, com apoio de equipe destacada pelo BNDES. Esse quantitativo corresponde a aproximadamente 50% dos servidores do BNDES, as demais instalações serão realizadas pela equipe técnica do BNDES.').
et_source_item('et_ocs_192_2026',42,'4.2').
et_source_location('et_ocs_192_2026',42,pages([33])).
et_specification('et_ocs_192_2026',42,'windows_server_azure_security','documented_item','4.2. A CONTRATADA deve realizar a instalação e configuração do Windows Defender for Cloud para até 550 (quinhentos e cinquenta) servidores físicos ou virtuais, Windows Server ou Red Hat Enterprise Linux, nas dependências das Unidades Funcionais do BNDES em que forem solicitadas, com apoio de equipe destacada pelo BNDES. Esse quantitativo corresponde a aproximadamente 50% dos servidores do BNDES, as demais instalações serão realizadas pela equipe técnica do BNDES.').
et_provenance('c192_2026_et_00042','et_ocs_192_2026',paragraphs([42])).
et_provenance_page('c192_2026_et_00042','et_ocs_192_2026',pages([33])).
et_clause_scope('c192_2026_et_00042','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00043','ET 4.2.1','4.2.1. A critério do BNDES, o quantitativo de servidores inicialmente previsto poderá ser revisto para menor, caso seja constatado que as atividades de instalação e configuração já contemplaram todos os tipos de servidores existentes, de modo que as instalações remanescentes sigam os mesmos procedimentos técnicos e operacionais já executados.').
clause_of('c192_2026_et_00043','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',43,'4.2.1. A critério do BNDES, o quantitativo de servidores inicialmente previsto poderá ser revisto para menor, caso seja constatado que as atividades de instalação e configuração já contemplaram todos os tipos de servidores existentes, de modo que as instalações remanescentes sigam os mesmos procedimentos técnicos e operacionais já executados.').
et_source_item('et_ocs_192_2026',43,'4.2.1').
et_source_location('et_ocs_192_2026',43,pages([33])).
et_specification('et_ocs_192_2026',43,'windows_server_azure_security','documented_item','4.2.1. A critério do BNDES, o quantitativo de servidores inicialmente previsto poderá ser revisto para menor, caso seja constatado que as atividades de instalação e configuração já contemplaram todos os tipos de servidores existentes, de modo que as instalações remanescentes sigam os mesmos procedimentos técnicos e operacionais já executados.').
et_provenance('c192_2026_et_00043','et_ocs_192_2026',paragraphs([43])).
et_provenance_page('c192_2026_et_00043','et_ocs_192_2026',pages([33])).
et_clause_scope('c192_2026_et_00043','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00044','ET 4.3','4.3. O serviço de instalação e configuração constitui-se na execução de todas as atividades necessárias à colocação do Windows Defender for Cloud em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES. Englobam esta operação, no mínimo, as seguintes atividades:').
clause_of('c192_2026_et_00044','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',44,'4.3. O serviço de instalação e configuração constitui-se na execução de todas as atividades necessárias à colocação do Windows Defender for Cloud em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES. Englobam esta operação, no mínimo, as seguintes atividades:').
et_source_item('et_ocs_192_2026',44,'4.3').
et_source_location('et_ocs_192_2026',44,pages([33])).
et_specification('et_ocs_192_2026',44,'windows_server_azure_security','documented_item','4.3. O serviço de instalação e configuração constitui-se na execução de todas as atividades necessárias à colocação do Windows Defender for Cloud em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES. Englobam esta operação, no mínimo, as seguintes atividades:').
et_provenance('c192_2026_et_00044','et_ocs_192_2026',paragraphs([44])).
et_provenance_page('c192_2026_et_00044','et_ocs_192_2026',pages([33])).
et_clause_scope('c192_2026_et_00044','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00045','ET 4.3.1','4.3.1. O planejamento da instalação e configuração, através da elaboração de uma lista de atividades e configurações a serem realizadas e o devido sequenciamento delas;').
clause_of('c192_2026_et_00045','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',45,'4.3.1. O planejamento da instalação e configuração, através da elaboração de uma lista de atividades e configurações a serem realizadas e o devido sequenciamento delas;').
et_source_item('et_ocs_192_2026',45,'4.3.1').
et_source_location('et_ocs_192_2026',45,pages([33])).
et_specification('et_ocs_192_2026',45,'windows_server_azure_security','documented_item','4.3.1. O planejamento da instalação e configuração, através da elaboração de uma lista de atividades e configurações a serem realizadas e o devido sequenciamento delas;').
et_provenance('c192_2026_et_00045','et_ocs_192_2026',paragraphs([45])).
et_provenance_page('c192_2026_et_00045','et_ocs_192_2026',pages([33])).
et_clause_scope('c192_2026_et_00045','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00046','ET 4.3.2','4.3.2. A análise e mitigação de riscos operacionais envolvidos na instalação e configuração;').
clause_of('c192_2026_et_00046','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',46,'4.3.2. A análise e mitigação de riscos operacionais envolvidos na instalação e configuração;').
et_source_item('et_ocs_192_2026',46,'4.3.2').
et_source_location('et_ocs_192_2026',46,pages([33])).
et_specification('et_ocs_192_2026',46,'windows_server_azure_security','documented_item','4.3.2. A análise e mitigação de riscos operacionais envolvidos na instalação e configuração;').
et_provenance('c192_2026_et_00046','et_ocs_192_2026',paragraphs([46])).
et_provenance_page('c192_2026_et_00046','et_ocs_192_2026',pages([33])).
et_clause_scope('c192_2026_et_00046','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00047','ET 4.3.3','4.3.3. A realização de simulações e testes da instalação e configuração.').
clause_of('c192_2026_et_00047','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',47,'4.3.3. A realização de simulações e testes da instalação e configuração.').
et_source_item('et_ocs_192_2026',47,'4.3.3').
et_source_location('et_ocs_192_2026',47,pages([33])).
et_specification('et_ocs_192_2026',47,'windows_server_azure_security','documented_item','4.3.3. A realização de simulações e testes da instalação e configuração.').
et_provenance('c192_2026_et_00047','et_ocs_192_2026',paragraphs([47])).
et_provenance_page('c192_2026_et_00047','et_ocs_192_2026',pages([33])).
et_clause_scope('c192_2026_et_00047','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00048','ET 4.4','4.4. A instalação e a configuração do Microsoft Defender for Cloud deverão ser executadas em até 10 (dez) fases, as quais deverão ser devidamente planejadas, orientadas e acompanhadas pela CONTRATADA. Inicialmente, a solução deverá operar em modo de monitoração, limitado à observação, geração de alertas e registro de eventos, sem').
clause_of('c192_2026_et_00048','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',48,'4.4. A instalação e a configuração do Microsoft Defender for Cloud deverão ser executadas em até 10 (dez) fases, as quais deverão ser devidamente planejadas, orientadas e acompanhadas pela CONTRATADA. Inicialmente, a solução deverá operar em modo de monitoração, limitado à observação, geração de alertas e registro de eventos, sem').
et_source_item('et_ocs_192_2026',48,'4.4').
et_source_location('et_ocs_192_2026',48,pages([33])).
et_specification('et_ocs_192_2026',48,'windows_server_azure_security','documented_item','4.4. A instalação e a configuração do Microsoft Defender for Cloud deverão ser executadas em até 10 (dez) fases, as quais deverão ser devidamente planejadas, orientadas e acompanhadas pela CONTRATADA. Inicialmente, a solução deverá operar em modo de monitoração, limitado à observação, geração de alertas e registro de eventos, sem').
et_provenance('c192_2026_et_00048','et_ocs_192_2026',paragraphs([48])).
et_provenance_page('c192_2026_et_00048','et_ocs_192_2026',pages([33])).
et_clause_scope('c192_2026_et_00048','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00049','ET 4.4','a realização de bloqueios ou ações corretivas automáticas.').
clause_of('c192_2026_et_00049','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',49,'a realização de bloqueios ou ações corretivas automáticas.').
et_source_item('et_ocs_192_2026',49,'pagina_34').
et_source_location('et_ocs_192_2026',49,pages([34])).
et_specification('et_ocs_192_2026',49,'windows_server_azure_security','documented_item','a realização de bloqueios ou ações corretivas automáticas.').
et_provenance('c192_2026_et_00049','et_ocs_192_2026',paragraphs([49])).
et_provenance_page('c192_2026_et_00049','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_et_00049','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00050','ET 4.5','4.5. Após período a ser previamente acordado com o BNDES, e em conformidade com as melhores práticas recomendadas pelo fabricante, a solução deverá ser gradativamente migrada para o modo de prevenção, no qual estarão habilitadas as funcionalidades de bloqueio e remoção de comportamentos maliciosos identificados.').
clause_of('c192_2026_et_00050','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',50,'4.5. Após período a ser previamente acordado com o BNDES, e em conformidade com as melhores práticas recomendadas pelo fabricante, a solução deverá ser gradativamente migrada para o modo de prevenção, no qual estarão habilitadas as funcionalidades de bloqueio e remoção de comportamentos maliciosos identificados.').
et_source_item('et_ocs_192_2026',50,'4.5').
et_source_location('et_ocs_192_2026',50,pages([34])).
et_specification('et_ocs_192_2026',50,'windows_server_azure_security','documented_item','4.5. Após período a ser previamente acordado com o BNDES, e em conformidade com as melhores práticas recomendadas pelo fabricante, a solução deverá ser gradativamente migrada para o modo de prevenção, no qual estarão habilitadas as funcionalidades de bloqueio e remoção de comportamentos maliciosos identificados.').
et_provenance('c192_2026_et_00050','et_ocs_192_2026',paragraphs([50])).
et_provenance_page('c192_2026_et_00050','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_et_00050','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00051','ET 4.6','4.6. Do total de fases previstas, 5 (cinco) deverão ser executadas em modo de monitoração e 5 (cinco) em modo de prevenção. A CONTRATADA será responsável por identificar, tratar e solucionar todos os problemas, alertas, incidentes ou inconformidades detectadas ao longo de todas as fases, em ambos os modos de operação.').
clause_of('c192_2026_et_00051','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',51,'4.6. Do total de fases previstas, 5 (cinco) deverão ser executadas em modo de monitoração e 5 (cinco) em modo de prevenção. A CONTRATADA será responsável por identificar, tratar e solucionar todos os problemas, alertas, incidentes ou inconformidades detectadas ao longo de todas as fases, em ambos os modos de operação.').
et_source_item('et_ocs_192_2026',51,'4.6').
et_source_location('et_ocs_192_2026',51,pages([34])).
et_specification('et_ocs_192_2026',51,'windows_server_azure_security','documented_item','4.6. Do total de fases previstas, 5 (cinco) deverão ser executadas em modo de monitoração e 5 (cinco) em modo de prevenção. A CONTRATADA será responsável por identificar, tratar e solucionar todos os problemas, alertas, incidentes ou inconformidades detectadas ao longo de todas as fases, em ambos os modos de operação.').
et_provenance('c192_2026_et_00051','et_ocs_192_2026',paragraphs([51])).
et_provenance_page('c192_2026_et_00051','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_et_00051','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00052','ET 4.7','4.7. A instalação da suíte Microsoft System Center deverá ser realizada em máquinas virtuais disponibilizadas no ambiente VMware on-premises do BNDES. A implantação deverá observar as melhores práticas recomendadas pelo fabricante, contemplando as configurações adequadas e o dimensionamento do número de máquinas virtuais necessárias para atender, de forma eficiente e segura, à demanda dos servidores cobertos pelas licenças adquiridas.').
clause_of('c192_2026_et_00052','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',52,'4.7. A instalação da suíte Microsoft System Center deverá ser realizada em máquinas virtuais disponibilizadas no ambiente VMware on-premises do BNDES. A implantação deverá observar as melhores práticas recomendadas pelo fabricante, contemplando as configurações adequadas e o dimensionamento do número de máquinas virtuais necessárias para atender, de forma eficiente e segura, à demanda dos servidores cobertos pelas licenças adquiridas.').
et_source_item('et_ocs_192_2026',52,'4.7').
et_source_location('et_ocs_192_2026',52,pages([34])).
et_specification('et_ocs_192_2026',52,'windows_server_azure_security','documented_item','4.7. A instalação da suíte Microsoft System Center deverá ser realizada em máquinas virtuais disponibilizadas no ambiente VMware on-premises do BNDES. A implantação deverá observar as melhores práticas recomendadas pelo fabricante, contemplando as configurações adequadas e o dimensionamento do número de máquinas virtuais necessárias para atender, de forma eficiente e segura, à demanda dos servidores cobertos pelas licenças adquiridas.').
et_provenance('c192_2026_et_00052','et_ocs_192_2026',paragraphs([52])).
et_provenance_page('c192_2026_et_00052','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_et_00052','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00053','ET 4.8','4.8. A critério do BNDES, algumas atividades do serviço de instalação deverão ocorrer em finais de semana, feriados ou em dias úteis fora do horário compreendido entre 9:00 e 20:00 horas, com vistas a minimizar o impacto à disponibilidade dos sistemas e do ambiente de Tecnologia da Informação do BNDES.').
clause_of('c192_2026_et_00053','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',53,'4.8. A critério do BNDES, algumas atividades do serviço de instalação deverão ocorrer em finais de semana, feriados ou em dias úteis fora do horário compreendido entre 9:00 e 20:00 horas, com vistas a minimizar o impacto à disponibilidade dos sistemas e do ambiente de Tecnologia da Informação do BNDES.').
et_source_item('et_ocs_192_2026',53,'4.8').
et_source_location('et_ocs_192_2026',53,pages([34])).
et_specification('et_ocs_192_2026',53,'windows_server_azure_security','documented_item','4.8. A critério do BNDES, algumas atividades do serviço de instalação deverão ocorrer em finais de semana, feriados ou em dias úteis fora do horário compreendido entre 9:00 e 20:00 horas, com vistas a minimizar o impacto à disponibilidade dos sistemas e do ambiente de Tecnologia da Informação do BNDES.').
et_provenance('c192_2026_et_00053','et_ocs_192_2026',paragraphs([53])).
et_provenance_page('c192_2026_et_00053','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_et_00053','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00054','ET 4.9','4.9. As fases dos modos de monitoração e de prevenção poderão ser executadas de forma paralela, desde que devidamente planejadas, justificadas tecnicamente e previamente acordadas com o BNDES, sem prejuízo à segurança, à estabilidade do ambiente ou aos objetivos estabelecidos neste Termo de Referência.').
clause_of('c192_2026_et_00054','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',54,'4.9. As fases dos modos de monitoração e de prevenção poderão ser executadas de forma paralela, desde que devidamente planejadas, justificadas tecnicamente e previamente acordadas com o BNDES, sem prejuízo à segurança, à estabilidade do ambiente ou aos objetivos estabelecidos neste Termo de Referência.').
et_source_item('et_ocs_192_2026',54,'4.9').
et_source_location('et_ocs_192_2026',54,pages([34])).
et_specification('et_ocs_192_2026',54,'windows_server_azure_security','documented_item','4.9. As fases dos modos de monitoração e de prevenção poderão ser executadas de forma paralela, desde que devidamente planejadas, justificadas tecnicamente e previamente acordadas com o BNDES, sem prejuízo à segurança, à estabilidade do ambiente ou aos objetivos estabelecidos neste Termo de Referência.').
et_provenance('c192_2026_et_00054','et_ocs_192_2026',paragraphs([54])).
et_provenance_page('c192_2026_et_00054','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_et_00054','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00055','ET 4.10','4.10. Concluídos os serviços de instalação e configuração, a CONTRATADA deverá apresentar documentação completa da solução implantada. A documentação apresentará, no mínimo, as seguintes informações:').
clause_of('c192_2026_et_00055','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',55,'4.10. Concluídos os serviços de instalação e configuração, a CONTRATADA deverá apresentar documentação completa da solução implantada. A documentação apresentará, no mínimo, as seguintes informações:').
et_source_item('et_ocs_192_2026',55,'4.10').
et_source_location('et_ocs_192_2026',55,pages([34])).
et_specification('et_ocs_192_2026',55,'windows_server_azure_security','documented_item','4.10. Concluídos os serviços de instalação e configuração, a CONTRATADA deverá apresentar documentação completa da solução implantada. A documentação apresentará, no mínimo, as seguintes informações:').
et_provenance('c192_2026_et_00055','et_ocs_192_2026',paragraphs([55])).
et_provenance_page('c192_2026_et_00055','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_et_00055','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00056','ET 4.10.1','4.10.1. Todo o processo de instalação e configuração dos equipamentos;').
clause_of('c192_2026_et_00056','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',56,'4.10.1. Todo o processo de instalação e configuração dos equipamentos;').
et_source_item('et_ocs_192_2026',56,'4.10.1').
et_source_location('et_ocs_192_2026',56,pages([34])).
et_specification('et_ocs_192_2026',56,'windows_server_azure_security','documented_item','4.10.1. Todo o processo de instalação e configuração dos equipamentos;').
et_provenance('c192_2026_et_00056','et_ocs_192_2026',paragraphs([56])).
et_provenance_page('c192_2026_et_00056','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_et_00056','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00057','ET 4.10.2','4.10.2. Todo o processo de instalação e configuração dos softwares da solução;').
clause_of('c192_2026_et_00057','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',57,'4.10.2. Todo o processo de instalação e configuração dos softwares da solução;').
et_source_item('et_ocs_192_2026',57,'4.10.2').
et_source_location('et_ocs_192_2026',57,pages([34])).
et_specification('et_ocs_192_2026',57,'windows_server_azure_security','documented_item','4.10.2. Todo o processo de instalação e configuração dos softwares da solução;').
et_provenance('c192_2026_et_00057','et_ocs_192_2026',paragraphs([57])).
et_provenance_page('c192_2026_et_00057','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_et_00057','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00058','ET 4.10.3','4.10.3. Processos não documentados pelo fabricante, que dizem respeito à instalação e configuração dos produtos;').
clause_of('c192_2026_et_00058','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',58,'4.10.3. Processos não documentados pelo fabricante, que dizem respeito à instalação e configuração dos produtos;').
et_source_item('et_ocs_192_2026',58,'4.10.3').
et_source_location('et_ocs_192_2026',58,pages([34])).
et_specification('et_ocs_192_2026',58,'windows_server_azure_security','documented_item','4.10.3. Processos não documentados pelo fabricante, que dizem respeito à instalação e configuração dos produtos;').
et_provenance('c192_2026_et_00058','et_ocs_192_2026',paragraphs([58])).
et_provenance_page('c192_2026_et_00058','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_et_00058','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00059','ET 4.10.4','4.10.4. Todas as informações sobre correções (patches) aplicadas nos softwares;').
clause_of('c192_2026_et_00059','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',59,'4.10.4. Todas as informações sobre correções (patches) aplicadas nos softwares;').
et_source_item('et_ocs_192_2026',59,'4.10.4').
et_source_location('et_ocs_192_2026',59,pages([34])).
et_specification('et_ocs_192_2026',59,'windows_server_azure_security','documented_item','4.10.4. Todas as informações sobre correções (patches) aplicadas nos softwares;').
et_provenance('c192_2026_et_00059','et_ocs_192_2026',paragraphs([59])).
et_provenance_page('c192_2026_et_00059','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_et_00059','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00060','ET 5','5. SERVIÇO DE TREINAMENTO').
clause_of('c192_2026_et_00060','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',60,'5. SERVIÇO DE TREINAMENTO').
et_source_item('et_ocs_192_2026',60,'5').
et_source_location('et_ocs_192_2026',60,pages([34])).
et_specification('et_ocs_192_2026',60,'windows_server_azure_security','documented_item','5. SERVIÇO DE TREINAMENTO').
et_provenance('c192_2026_et_00060','et_ocs_192_2026',paragraphs([60])).
et_provenance_page('c192_2026_et_00060','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_et_00060','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00061','ET 5.1','5.1. O serviço de treinamento deverá começar em até 5 (cinco) dias úteis a partir da solicitação do BNDES.').
clause_of('c192_2026_et_00061','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',61,'5.1. O serviço de treinamento deverá começar em até 5 (cinco) dias úteis a partir da solicitação do BNDES.').
et_source_item('et_ocs_192_2026',61,'5.1').
et_source_location('et_ocs_192_2026',61,pages([34])).
et_specification('et_ocs_192_2026',61,'windows_server_azure_security','documented_item','5.1. O serviço de treinamento deverá começar em até 5 (cinco) dias úteis a partir da solicitação do BNDES.').
et_provenance('c192_2026_et_00061','et_ocs_192_2026',paragraphs([61])).
et_provenance_page('c192_2026_et_00061','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_et_00061','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00062','ET 5.2','5.2. A CONTRATADA deverá prestar treinamento para 2 turmas, de forma presencial,').
clause_of('c192_2026_et_00062','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',62,'5.2. A CONTRATADA deverá prestar treinamento para 2 turmas, de forma presencial,').
et_source_item('et_ocs_192_2026',62,'5.2').
et_source_location('et_ocs_192_2026',62,pages([34])).
et_specification('et_ocs_192_2026',62,'windows_server_azure_security','documented_item','5.2. A CONTRATADA deverá prestar treinamento para 2 turmas, de forma presencial,').
et_provenance('c192_2026_et_00062','et_ocs_192_2026',paragraphs([62])).
et_provenance_page('c192_2026_et_00062','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_et_00062','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00063','ET 5.2','contemplando em cada turma até 8 (oito) pessoas, referente à instalação, configuração e operação do Windows Defender for Cloud e da suíte Microsoft System Center.').
clause_of('c192_2026_et_00063','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',63,'contemplando em cada turma até 8 (oito) pessoas, referente à instalação, configuração e operação do Windows Defender for Cloud e da suíte Microsoft System Center.').
et_source_item('et_ocs_192_2026',63,'pagina_35').
et_source_location('et_ocs_192_2026',63,pages([35])).
et_specification('et_ocs_192_2026',63,'windows_server_azure_security','documented_item','contemplando em cada turma até 8 (oito) pessoas, referente à instalação, configuração e operação do Windows Defender for Cloud e da suíte Microsoft System Center.').
et_provenance('c192_2026_et_00063','et_ocs_192_2026',paragraphs([63])).
et_provenance_page('c192_2026_et_00063','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00063','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00064','ET 5.3','5.3. Uma turma será no período da manhã, das 9:00 às 13:00 horas, e outra no período da tarde, das 14:00 às 18:00 horas.').
clause_of('c192_2026_et_00064','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',64,'5.3. Uma turma será no período da manhã, das 9:00 às 13:00 horas, e outra no período da tarde, das 14:00 às 18:00 horas.').
et_source_item('et_ocs_192_2026',64,'5.3').
et_source_location('et_ocs_192_2026',64,pages([35])).
et_specification('et_ocs_192_2026',64,'windows_server_azure_security','documented_item','5.3. Uma turma será no período da manhã, das 9:00 às 13:00 horas, e outra no período da tarde, das 14:00 às 18:00 horas.').
et_provenance('c192_2026_et_00064','et_ocs_192_2026',paragraphs([64])).
et_provenance_page('c192_2026_et_00064','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00064','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00065','ET 5.4','5.4. O treinamento de ambas as turmas será em paralelo e se iniciará, preferencialmente, em uma segunda-feira de uma semana sem feriados.').
clause_of('c192_2026_et_00065','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',65,'5.4. O treinamento de ambas as turmas será em paralelo e se iniciará, preferencialmente, em uma segunda-feira de uma semana sem feriados.').
et_source_item('et_ocs_192_2026',65,'5.4').
et_source_location('et_ocs_192_2026',65,pages([35])).
et_specification('et_ocs_192_2026',65,'windows_server_azure_security','documented_item','5.4. O treinamento de ambas as turmas será em paralelo e se iniciará, preferencialmente, em uma segunda-feira de uma semana sem feriados.').
et_provenance('c192_2026_et_00065','et_ocs_192_2026',paragraphs([65])).
et_provenance_page('c192_2026_et_00065','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00065','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00066','ET 5.5','5.5. A carga horária mínima do treinamento é de 30 (trinta) horas para cada turma, devendo ser realizado nas dependências do BNDES no município do Rio de Janeiro ou, a critério do BNDES, realizado por videoconferência.').
clause_of('c192_2026_et_00066','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',66,'5.5. A carga horária mínima do treinamento é de 30 (trinta) horas para cada turma, devendo ser realizado nas dependências do BNDES no município do Rio de Janeiro ou, a critério do BNDES, realizado por videoconferência.').
et_source_item('et_ocs_192_2026',66,'5.5').
et_source_location('et_ocs_192_2026',66,pages([35])).
et_specification('et_ocs_192_2026',66,'windows_server_azure_security','documented_item','5.5. A carga horária mínima do treinamento é de 30 (trinta) horas para cada turma, devendo ser realizado nas dependências do BNDES no município do Rio de Janeiro ou, a critério do BNDES, realizado por videoconferência.').
et_provenance('c192_2026_et_00066','et_ocs_192_2026',paragraphs([66])).
et_provenance_page('c192_2026_et_00066','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00066','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00067','ET 5.6','5.6. O instrutor da CONTRATADA deverá realizar a preparação do ambiente a ser utilizado durante o treinamento.').
clause_of('c192_2026_et_00067','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',67,'5.6. O instrutor da CONTRATADA deverá realizar a preparação do ambiente a ser utilizado durante o treinamento.').
et_source_item('et_ocs_192_2026',67,'5.6').
et_source_location('et_ocs_192_2026',67,pages([35])).
et_specification('et_ocs_192_2026',67,'windows_server_azure_security','documented_item','5.6. O instrutor da CONTRATADA deverá realizar a preparação do ambiente a ser utilizado durante o treinamento.').
et_provenance('c192_2026_et_00067','et_ocs_192_2026',paragraphs([67])).
et_provenance_page('c192_2026_et_00067','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00067','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00068','ET 5.7','5.7. Deverá ser fornecido material didático oficial do fabricante ou, a critério do BNDES, material didático não oficial previamente aprovado pelos técnicos do BNDES, em português ou inglês, para todos os profissionais do BNDES que participarão do treinamento.').
clause_of('c192_2026_et_00068','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',68,'5.7. Deverá ser fornecido material didático oficial do fabricante ou, a critério do BNDES, material didático não oficial previamente aprovado pelos técnicos do BNDES, em português ou inglês, para todos os profissionais do BNDES que participarão do treinamento.').
et_source_item('et_ocs_192_2026',68,'5.7').
et_source_location('et_ocs_192_2026',68,pages([35])).
et_specification('et_ocs_192_2026',68,'windows_server_azure_security','documented_item','5.7. Deverá ser fornecido material didático oficial do fabricante ou, a critério do BNDES, material didático não oficial previamente aprovado pelos técnicos do BNDES, em português ou inglês, para todos os profissionais do BNDES que participarão do treinamento.').
et_provenance('c192_2026_et_00068','et_ocs_192_2026',paragraphs([68])).
et_provenance_page('c192_2026_et_00068','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00068','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00069','ET 5.8','5.8. O treinamento deverá abranger, de forma teórica e prática, as funcionalidades, configurações e boas práticas de uso do Microsoft Defender for Cloud e da suíte Microsoft System Center, contemplando seus principais componentes e cenários de utilização em ambientes corporativos.').
clause_of('c192_2026_et_00069','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',69,'5.8. O treinamento deverá abranger, de forma teórica e prática, as funcionalidades, configurações e boas práticas de uso do Microsoft Defender for Cloud e da suíte Microsoft System Center, contemplando seus principais componentes e cenários de utilização em ambientes corporativos.').
et_source_item('et_ocs_192_2026',69,'5.8').
et_source_location('et_ocs_192_2026',69,pages([35])).
et_specification('et_ocs_192_2026',69,'windows_server_azure_security','documented_item','5.8. O treinamento deverá abranger, de forma teórica e prática, as funcionalidades, configurações e boas práticas de uso do Microsoft Defender for Cloud e da suíte Microsoft System Center, contemplando seus principais componentes e cenários de utilização em ambientes corporativos.').
et_provenance('c192_2026_et_00069','et_ocs_192_2026',paragraphs([69])).
et_provenance_page('c192_2026_et_00069','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00069','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00070','ET 5.9','5.9. A carga horária do treinamento deverá ser distribuída em 10 (dez) horas destinadas ao Microsoft Defender for Cloud e 20 (vinte) horas destinadas à suíte Microsoft System Center, podendo essa distribuição ser ajustada, mediante comum acordo com o BNDES, conforme as necessidades institucionais.').
clause_of('c192_2026_et_00070','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',70,'5.9. A carga horária do treinamento deverá ser distribuída em 10 (dez) horas destinadas ao Microsoft Defender for Cloud e 20 (vinte) horas destinadas à suíte Microsoft System Center, podendo essa distribuição ser ajustada, mediante comum acordo com o BNDES, conforme as necessidades institucionais.').
et_source_item('et_ocs_192_2026',70,'5.9').
et_source_location('et_ocs_192_2026',70,pages([35])).
et_specification('et_ocs_192_2026',70,'windows_server_azure_security','documented_item','5.9. A carga horária do treinamento deverá ser distribuída em 10 (dez) horas destinadas ao Microsoft Defender for Cloud e 20 (vinte) horas destinadas à suíte Microsoft System Center, podendo essa distribuição ser ajustada, mediante comum acordo com o BNDES, conforme as necessidades institucionais.').
et_provenance('c192_2026_et_00070','et_ocs_192_2026',paragraphs([70])).
et_provenance_page('c192_2026_et_00070','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00070','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00071','ET 5.10','5.10. O conteúdo do treinamento deverá, no mínimo, abordar as etapas: Microsoft Defender for Cloud').
clause_of('c192_2026_et_00071','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',71,'5.10. O conteúdo do treinamento deverá, no mínimo, abordar as etapas: Microsoft Defender for Cloud').
et_source_item('et_ocs_192_2026',71,'5.10').
et_source_location('et_ocs_192_2026',71,pages([35])).
et_specification('et_ocs_192_2026',71,'windows_server_azure_security','documented_item','5.10. O conteúdo do treinamento deverá, no mínimo, abordar as etapas: Microsoft Defender for Cloud').
et_provenance('c192_2026_et_00071','et_ocs_192_2026',paragraphs([71])).
et_provenance_page('c192_2026_et_00071','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00071','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00072','ET 5.10.1','5.10.1. Introdução ao Microsoft Defender for Cloud').
clause_of('c192_2026_et_00072','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',72,'5.10.1. Introdução ao Microsoft Defender for Cloud').
et_source_item('et_ocs_192_2026',72,'5.10.1').
et_source_location('et_ocs_192_2026',72,pages([35])).
et_specification('et_ocs_192_2026',72,'windows_server_azure_security','documented_item','5.10.1. Introdução ao Microsoft Defender for Cloud').
et_provenance('c192_2026_et_00072','et_ocs_192_2026',paragraphs([72])).
et_provenance_page('c192_2026_et_00072','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00072','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00073','ET 1.1.1.1','1.1.1.1. Conceito de plataforma unificada de segurança em nuvem.').
clause_of('c192_2026_et_00073','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',73,'1.1.1.1. Conceito de plataforma unificada de segurança em nuvem.').
et_source_item('et_ocs_192_2026',73,'1.1.1.1').
et_source_location('et_ocs_192_2026',73,pages([35])).
et_specification('et_ocs_192_2026',73,'windows_server_azure_security','documented_item','1.1.1.1. Conceito de plataforma unificada de segurança em nuvem.').
et_provenance('c192_2026_et_00073','et_ocs_192_2026',paragraphs([73])).
et_provenance_page('c192_2026_et_00073','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00073','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00074','ET 1.1.1.2','1.1.1.2. Papel do Defender for Cloud na proteção de ambientes Azure e híbridos.').
clause_of('c192_2026_et_00074','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',74,'1.1.1.2. Papel do Defender for Cloud na proteção de ambientes Azure e híbridos.').
et_source_item('et_ocs_192_2026',74,'1.1.1.2').
et_source_location('et_ocs_192_2026',74,pages([35])).
et_specification('et_ocs_192_2026',74,'windows_server_azure_security','documented_item','1.1.1.2. Papel do Defender for Cloud na proteção de ambientes Azure e híbridos.').
et_provenance('c192_2026_et_00074','et_ocs_192_2026',paragraphs([74])).
et_provenance_page('c192_2026_et_00074','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00074','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00075','ET 1.1.1.3','1.1.1.3. Componentes principais.').
clause_of('c192_2026_et_00075','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',75,'1.1.1.3. Componentes principais.').
et_source_item('et_ocs_192_2026',75,'1.1.1.3').
et_source_location('et_ocs_192_2026',75,pages([35])).
et_specification('et_ocs_192_2026',75,'windows_server_azure_security','documented_item','1.1.1.3. Componentes principais.').
et_provenance('c192_2026_et_00075','et_ocs_192_2026',paragraphs([75])).
et_provenance_page('c192_2026_et_00075','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00075','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00076','ET 5.10.2','5.10.2. Arquitetura e Componentes Essenciais').
clause_of('c192_2026_et_00076','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',76,'5.10.2. Arquitetura e Componentes Essenciais').
et_source_item('et_ocs_192_2026',76,'5.10.2').
et_source_location('et_ocs_192_2026',76,pages([35])).
et_specification('et_ocs_192_2026',76,'windows_server_azure_security','documented_item','5.10.2. Arquitetura e Componentes Essenciais').
et_provenance('c192_2026_et_00076','et_ocs_192_2026',paragraphs([76])).
et_provenance_page('c192_2026_et_00076','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00076','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00077','ET 1.1.1.4','1.1.1.4. Funcionamento geral da plataforma de segurança.').
clause_of('c192_2026_et_00077','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',77,'1.1.1.4. Funcionamento geral da plataforma de segurança.').
et_source_item('et_ocs_192_2026',77,'1.1.1.4').
et_source_location('et_ocs_192_2026',77,pages([35])).
et_specification('et_ocs_192_2026',77,'windows_server_azure_security','documented_item','1.1.1.4. Funcionamento geral da plataforma de segurança.').
et_provenance('c192_2026_et_00077','et_ocs_192_2026',paragraphs([77])).
et_provenance_page('c192_2026_et_00077','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00077','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00078','ET 1.1.1.5','1.1.1.5. Conceito de Secure Score e recomendações automáticas.').
clause_of('c192_2026_et_00078','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',78,'1.1.1.5. Conceito de Secure Score e recomendações automáticas.').
et_source_item('et_ocs_192_2026',78,'1.1.1.5').
et_source_location('et_ocs_192_2026',78,pages([35])).
et_specification('et_ocs_192_2026',78,'windows_server_azure_security','documented_item','1.1.1.5. Conceito de Secure Score e recomendações automáticas.').
et_provenance('c192_2026_et_00078','et_ocs_192_2026',paragraphs([78])).
et_provenance_page('c192_2026_et_00078','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00078','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00079','ET 1.1.1.6','1.1.1.6. Visão geral das cargas protegidas.').
clause_of('c192_2026_et_00079','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',79,'1.1.1.6. Visão geral das cargas protegidas.').
et_source_item('et_ocs_192_2026',79,'1.1.1.6').
et_source_location('et_ocs_192_2026',79,pages([35])).
et_specification('et_ocs_192_2026',79,'windows_server_azure_security','documented_item','1.1.1.6. Visão geral das cargas protegidas.').
et_provenance('c192_2026_et_00079','et_ocs_192_2026',paragraphs([79])).
et_provenance_page('c192_2026_et_00079','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00079','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00080','ET 5.10.3','5.10.3. Configuração Inicial e Conexão de Ambientes').
clause_of('c192_2026_et_00080','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',80,'5.10.3. Configuração Inicial e Conexão de Ambientes').
et_source_item('et_ocs_192_2026',80,'5.10.3').
et_source_location('et_ocs_192_2026',80,pages([35])).
et_specification('et_ocs_192_2026',80,'windows_server_azure_security','documented_item','5.10.3. Configuração Inicial e Conexão de Ambientes').
et_provenance('c192_2026_et_00080','et_ocs_192_2026',paragraphs([80])).
et_provenance_page('c192_2026_et_00080','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00080','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00081','ET 1.1.1.7','1.1.1.7. Acesso ao portal do Defender for Cloud.').
clause_of('c192_2026_et_00081','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',81,'1.1.1.7. Acesso ao portal do Defender for Cloud.').
et_source_item('et_ocs_192_2026',81,'1.1.1.7').
et_source_location('et_ocs_192_2026',81,pages([35])).
et_specification('et_ocs_192_2026',81,'windows_server_azure_security','documented_item','1.1.1.7. Acesso ao portal do Defender for Cloud.').
et_provenance('c192_2026_et_00081','et_ocs_192_2026',paragraphs([81])).
et_provenance_page('c192_2026_et_00081','et_ocs_192_2026',pages([35])).
et_clause_scope('c192_2026_et_00081','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00082','ET 1.1.1.8','1.1.1.8. Environment Settings: assinatura, grupos de gerenciamento, escopo e tipos de recursos.').
clause_of('c192_2026_et_00082','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',82,'1.1.1.8. Environment Settings: assinatura, grupos de gerenciamento, escopo e tipos de recursos.').
et_source_item('et_ocs_192_2026',82,'1.1.1.8').
et_source_location('et_ocs_192_2026',82,pages([36])).
et_specification('et_ocs_192_2026',82,'windows_server_azure_security','documented_item','1.1.1.8. Environment Settings: assinatura, grupos de gerenciamento, escopo e tipos de recursos.').
et_provenance('c192_2026_et_00082','et_ocs_192_2026',paragraphs([82])).
et_provenance_page('c192_2026_et_00082','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00082','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00083','ET 1.1.1.9','1.1.1.9. Conexão com ambientes on-premises.').
clause_of('c192_2026_et_00083','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',83,'1.1.1.9. Conexão com ambientes on-premises.').
et_source_item('et_ocs_192_2026',83,'1.1.1.9').
et_source_location('et_ocs_192_2026',83,pages([36])).
et_specification('et_ocs_192_2026',83,'windows_server_azure_security','documented_item','1.1.1.9. Conexão com ambientes on-premises.').
et_provenance('c192_2026_et_00083','et_ocs_192_2026',paragraphs([83])).
et_provenance_page('c192_2026_et_00083','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00083','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00084','ET 1.1.1.10','1.1.1.10. Atividades pertinentes ao serviço de instalação e configuração.').
clause_of('c192_2026_et_00084','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',84,'1.1.1.10. Atividades pertinentes ao serviço de instalação e configuração.').
et_source_item('et_ocs_192_2026',84,'1.1.1.10').
et_source_location('et_ocs_192_2026',84,pages([36])).
et_specification('et_ocs_192_2026',84,'windows_server_azure_security','documented_item','1.1.1.10. Atividades pertinentes ao serviço de instalação e configuração.').
et_provenance('c192_2026_et_00084','et_ocs_192_2026',paragraphs([84])).
et_provenance_page('c192_2026_et_00084','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00084','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00085','ET 5.10.4','5.10.4. Gestão de Segurança').
clause_of('c192_2026_et_00085','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',85,'5.10.4. Gestão de Segurança').
et_source_item('et_ocs_192_2026',85,'5.10.4').
et_source_location('et_ocs_192_2026',85,pages([36])).
et_specification('et_ocs_192_2026',85,'windows_server_azure_security','documented_item','5.10.4. Gestão de Segurança').
et_provenance('c192_2026_et_00085','et_ocs_192_2026',paragraphs([85])).
et_provenance_page('c192_2026_et_00085','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00085','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00086','ET 1.1.1.11','1.1.1.11. Aplicação de políticas de segurança e padrões: Azure Security Benchmark, NIST, CIS etc.').
clause_of('c192_2026_et_00086','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',86,'1.1.1.11. Aplicação de políticas de segurança e padrões: Azure Security Benchmark, NIST, CIS etc.').
et_source_item('et_ocs_192_2026',86,'1.1.1.11').
et_source_location('et_ocs_192_2026',86,pages([36])).
et_specification('et_ocs_192_2026',86,'windows_server_azure_security','documented_item','1.1.1.11. Aplicação de políticas de segurança e padrões: Azure Security Benchmark, NIST, CIS etc.').
et_provenance('c192_2026_et_00086','et_ocs_192_2026',paragraphs([86])).
et_provenance_page('c192_2026_et_00086','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00086','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00087','ET 1.1.1.12','1.1.1.12. Interpretação e ação sobre recomendações de melhoria.').
clause_of('c192_2026_et_00087','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',87,'1.1.1.12. Interpretação e ação sobre recomendações de melhoria.').
et_source_item('et_ocs_192_2026',87,'1.1.1.12').
et_source_location('et_ocs_192_2026',87,pages([36])).
et_specification('et_ocs_192_2026',87,'windows_server_azure_security','documented_item','1.1.1.12. Interpretação e ação sobre recomendações de melhoria.').
et_provenance('c192_2026_et_00087','et_ocs_192_2026',paragraphs([87])).
et_provenance_page('c192_2026_et_00087','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00087','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00088','ET 1.1.1.13','1.1.1.13. Monitoramento de conformidade regulatória.').
clause_of('c192_2026_et_00088','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',88,'1.1.1.13. Monitoramento de conformidade regulatória.').
et_source_item('et_ocs_192_2026',88,'1.1.1.13').
et_source_location('et_ocs_192_2026',88,pages([36])).
et_specification('et_ocs_192_2026',88,'windows_server_azure_security','documented_item','1.1.1.13. Monitoramento de conformidade regulatória.').
et_provenance('c192_2026_et_00088','et_ocs_192_2026',paragraphs([88])).
et_provenance_page('c192_2026_et_00088','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00088','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00089','ET 5.10.5','5.10.5. Monitoramento e Resposta a Ameaças').
clause_of('c192_2026_et_00089','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',89,'5.10.5. Monitoramento e Resposta a Ameaças').
et_source_item('et_ocs_192_2026',89,'5.10.5').
et_source_location('et_ocs_192_2026',89,pages([36])).
et_specification('et_ocs_192_2026',89,'windows_server_azure_security','documented_item','5.10.5. Monitoramento e Resposta a Ameaças').
et_provenance('c192_2026_et_00089','et_ocs_192_2026',paragraphs([89])).
et_provenance_page('c192_2026_et_00089','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00089','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00090','ET 1.1.1.14','1.1.1.14. Visão geral dos alertas, incidentes e painéis de investigação.').
clause_of('c192_2026_et_00090','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',90,'1.1.1.14. Visão geral dos alertas, incidentes e painéis de investigação.').
et_source_item('et_ocs_192_2026',90,'1.1.1.14').
et_source_location('et_ocs_192_2026',90,pages([36])).
et_specification('et_ocs_192_2026',90,'windows_server_azure_security','documented_item','1.1.1.14. Visão geral dos alertas, incidentes e painéis de investigação.').
et_provenance('c192_2026_et_00090','et_ocs_192_2026',paragraphs([90])).
et_provenance_page('c192_2026_et_00090','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00090','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00091','ET 1.1.1.15','1.1.1.15. Ações de resposta recomendadas.').
clause_of('c192_2026_et_00091','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',91,'1.1.1.15. Ações de resposta recomendadas.').
et_source_item('et_ocs_192_2026',91,'1.1.1.15').
et_source_location('et_ocs_192_2026',91,pages([36])).
et_specification('et_ocs_192_2026',91,'windows_server_azure_security','documented_item','1.1.1.15. Ações de resposta recomendadas.').
et_provenance('c192_2026_et_00091','et_ocs_192_2026',paragraphs([91])).
et_provenance_page('c192_2026_et_00091','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00091','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00092','ET 1.1.1.16','1.1.1.16. Integração com o Defender for Endpoint e análise comportamental.').
clause_of('c192_2026_et_00092','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',92,'1.1.1.16. Integração com o Defender for Endpoint e análise comportamental.').
et_source_item('et_ocs_192_2026',92,'1.1.1.16').
et_source_location('et_ocs_192_2026',92,pages([36])).
et_specification('et_ocs_192_2026',92,'windows_server_azure_security','documented_item','1.1.1.16. Integração com o Defender for Endpoint e análise comportamental.').
et_provenance('c192_2026_et_00092','et_ocs_192_2026',paragraphs([92])).
et_provenance_page('c192_2026_et_00092','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00092','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00093','ET 5.10.6','5.10.6. Configurações Avançadas de Proteção').
clause_of('c192_2026_et_00093','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',93,'5.10.6. Configurações Avançadas de Proteção').
et_source_item('et_ocs_192_2026',93,'5.10.6').
et_source_location('et_ocs_192_2026',93,pages([36])).
et_specification('et_ocs_192_2026',93,'windows_server_azure_security','documented_item','5.10.6. Configurações Avançadas de Proteção').
et_provenance('c192_2026_et_00093','et_ocs_192_2026',paragraphs([93])).
et_provenance_page('c192_2026_et_00093','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00093','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00094','ET 1.1.1.17','1.1.1.17. Auto provisionamento de agentes e extensões.').
clause_of('c192_2026_et_00094','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',94,'1.1.1.17. Auto provisionamento de agentes e extensões.').
et_source_item('et_ocs_192_2026',94,'1.1.1.17').
et_source_location('et_ocs_192_2026',94,pages([36])).
et_specification('et_ocs_192_2026',94,'windows_server_azure_security','documented_item','1.1.1.17. Auto provisionamento de agentes e extensões.').
et_provenance('c192_2026_et_00094','et_ocs_192_2026',paragraphs([94])).
et_provenance_page('c192_2026_et_00094','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00094','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00095','ET 1.1.1.18','1.1.1.18. Notificações de segurança e governança de alertas.').
clause_of('c192_2026_et_00095','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',95,'1.1.1.18. Notificações de segurança e governança de alertas.').
et_source_item('et_ocs_192_2026',95,'1.1.1.18').
et_source_location('et_ocs_192_2026',95,pages([36])).
et_specification('et_ocs_192_2026',95,'windows_server_azure_security','documented_item','1.1.1.18. Notificações de segurança e governança de alertas.').
et_provenance('c192_2026_et_00095','et_ocs_192_2026',paragraphs([95])).
et_provenance_page('c192_2026_et_00095','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00095','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00096','ET 1.1.1.19','1.1.1.19. Regras de acesso JustinTime (JIT) para VMs. Microsoft System Center').
clause_of('c192_2026_et_00096','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',96,'1.1.1.19. Regras de acesso JustinTime (JIT) para VMs. Microsoft System Center').
et_source_item('et_ocs_192_2026',96,'1.1.1.19').
et_source_location('et_ocs_192_2026',96,pages([36])).
et_specification('et_ocs_192_2026',96,'windows_server_azure_security','documented_item','1.1.1.19. Regras de acesso JustinTime (JIT) para VMs. Microsoft System Center').
et_provenance('c192_2026_et_00096','et_ocs_192_2026',paragraphs([96])).
et_provenance_page('c192_2026_et_00096','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00096','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00097','ET 5.10.7','5.10.7. Visão Geral do Microsoft System Center').
clause_of('c192_2026_et_00097','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',97,'5.10.7. Visão Geral do Microsoft System Center').
et_source_item('et_ocs_192_2026',97,'5.10.7').
et_source_location('et_ocs_192_2026',97,pages([36])).
et_specification('et_ocs_192_2026',97,'windows_server_azure_security','documented_item','5.10.7. Visão Geral do Microsoft System Center').
et_provenance('c192_2026_et_00097','et_ocs_192_2026',paragraphs([97])).
et_provenance_page('c192_2026_et_00097','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00097','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00098','ET 1.1.1.20','1.1.1.20. Conceitos e objetivos da suíte System Center').
clause_of('c192_2026_et_00098','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',98,'1.1.1.20. Conceitos e objetivos da suíte System Center').
et_source_item('et_ocs_192_2026',98,'1.1.1.20').
et_source_location('et_ocs_192_2026',98,pages([36])).
et_specification('et_ocs_192_2026',98,'windows_server_azure_security','documented_item','1.1.1.20. Conceitos e objetivos da suíte System Center').
et_provenance('c192_2026_et_00098','et_ocs_192_2026',paragraphs([98])).
et_provenance_page('c192_2026_et_00098','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00098','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00099','ET 1.1.1.21','1.1.1.21. Componentes do System Center e seus papéis').
clause_of('c192_2026_et_00099','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',99,'1.1.1.21. Componentes do System Center e seus papéis').
et_source_item('et_ocs_192_2026',99,'1.1.1.21').
et_source_location('et_ocs_192_2026',99,pages([36])).
et_specification('et_ocs_192_2026',99,'windows_server_azure_security','documented_item','1.1.1.21. Componentes do System Center e seus papéis').
et_provenance('c192_2026_et_00099','et_ocs_192_2026',paragraphs([99])).
et_provenance_page('c192_2026_et_00099','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00099','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00100','ET 1.1.1.22','1.1.1.22. Integração com o Windows Server, Active Directory e Azure').
clause_of('c192_2026_et_00100','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',100,'1.1.1.22. Integração com o Windows Server, Active Directory e Azure').
et_source_item('et_ocs_192_2026',100,'1.1.1.22').
et_source_location('et_ocs_192_2026',100,pages([36])).
et_specification('et_ocs_192_2026',100,'windows_server_azure_security','documented_item','1.1.1.22. Integração com o Windows Server, Active Directory e Azure').
et_provenance('c192_2026_et_00100','et_ocs_192_2026',paragraphs([100])).
et_provenance_page('c192_2026_et_00100','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00100','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00101','ET 5.10.8','5.10.8. Arquitetura e Planejamento').
clause_of('c192_2026_et_00101','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',101,'5.10.8. Arquitetura e Planejamento').
et_source_item('et_ocs_192_2026',101,'5.10.8').
et_source_location('et_ocs_192_2026',101,pages([36])).
et_specification('et_ocs_192_2026',101,'windows_server_azure_security','documented_item','5.10.8. Arquitetura e Planejamento').
et_provenance('c192_2026_et_00101','et_ocs_192_2026',paragraphs([101])).
et_provenance_page('c192_2026_et_00101','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00101','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00102','ET 1.1.1.23','1.1.1.23. Requisitos de hardware e software').
clause_of('c192_2026_et_00102','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',102,'1.1.1.23. Requisitos de hardware e software').
et_source_item('et_ocs_192_2026',102,'1.1.1.23').
et_source_location('et_ocs_192_2026',102,pages([36])).
et_specification('et_ocs_192_2026',102,'windows_server_azure_security','documented_item','1.1.1.23. Requisitos de hardware e software').
et_provenance('c192_2026_et_00102','et_ocs_192_2026',paragraphs([102])).
et_provenance_page('c192_2026_et_00102','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00102','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00103','ET 1.1.1.24','1.1.1.24. Modelos de implantação (on-premises e híbrido)').
clause_of('c192_2026_et_00103','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',103,'1.1.1.24. Modelos de implantação (on-premises e híbrido)').
et_source_item('et_ocs_192_2026',103,'1.1.1.24').
et_source_location('et_ocs_192_2026',103,pages([36])).
et_specification('et_ocs_192_2026',103,'windows_server_azure_security','documented_item','1.1.1.24. Modelos de implantação (on-premises e híbrido)').
et_provenance('c192_2026_et_00103','et_ocs_192_2026',paragraphs([103])).
et_provenance_page('c192_2026_et_00103','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00103','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00104','ET 1.1.1.25','1.1.1.25. Boas práticas de dimensionamento e alta disponibilidade').
clause_of('c192_2026_et_00104','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',104,'1.1.1.25. Boas práticas de dimensionamento e alta disponibilidade').
et_source_item('et_ocs_192_2026',104,'1.1.1.25').
et_source_location('et_ocs_192_2026',104,pages([36])).
et_specification('et_ocs_192_2026',104,'windows_server_azure_security','documented_item','1.1.1.25. Boas práticas de dimensionamento e alta disponibilidade').
et_provenance('c192_2026_et_00104','et_ocs_192_2026',paragraphs([104])).
et_provenance_page('c192_2026_et_00104','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00104','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00105','ET 5.10.9','5.10.9. System Center Configuration Manager (SCCM / MECM)').
clause_of('c192_2026_et_00105','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',105,'5.10.9. System Center Configuration Manager (SCCM / MECM)').
et_source_item('et_ocs_192_2026',105,'5.10.9').
et_source_location('et_ocs_192_2026',105,pages([36])).
et_specification('et_ocs_192_2026',105,'windows_server_azure_security','documented_item','5.10.9. System Center Configuration Manager (SCCM / MECM)').
et_provenance('c192_2026_et_00105','et_ocs_192_2026',paragraphs([105])).
et_provenance_page('c192_2026_et_00105','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00105','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00106','ET 1.1.1.26','1.1.1.26. Gerenciamento de dispositivos e coleções').
clause_of('c192_2026_et_00106','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',106,'1.1.1.26. Gerenciamento de dispositivos e coleções').
et_source_item('et_ocs_192_2026',106,'1.1.1.26').
et_source_location('et_ocs_192_2026',106,pages([36])).
et_specification('et_ocs_192_2026',106,'windows_server_azure_security','documented_item','1.1.1.26. Gerenciamento de dispositivos e coleções').
et_provenance('c192_2026_et_00106','et_ocs_192_2026',paragraphs([106])).
et_provenance_page('c192_2026_et_00106','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00106','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00107','ET 1.1.1.27','1.1.1.27. Distribuição e atualização de software').
clause_of('c192_2026_et_00107','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',107,'1.1.1.27. Distribuição e atualização de software').
et_source_item('et_ocs_192_2026',107,'1.1.1.27').
et_source_location('et_ocs_192_2026',107,pages([36])).
et_specification('et_ocs_192_2026',107,'windows_server_azure_security','documented_item','1.1.1.27. Distribuição e atualização de software').
et_provenance('c192_2026_et_00107','et_ocs_192_2026',paragraphs([107])).
et_provenance_page('c192_2026_et_00107','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00107','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00108','ET 1.1.1.28','1.1.1.28. Gerenciamento de patches e compliance').
clause_of('c192_2026_et_00108','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',108,'1.1.1.28. Gerenciamento de patches e compliance').
et_source_item('et_ocs_192_2026',108,'1.1.1.28').
et_source_location('et_ocs_192_2026',108,pages([36])).
et_specification('et_ocs_192_2026',108,'windows_server_azure_security','documented_item','1.1.1.28. Gerenciamento de patches e compliance').
et_provenance('c192_2026_et_00108','et_ocs_192_2026',paragraphs([108])).
et_provenance_page('c192_2026_et_00108','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00108','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00109','ET 1.1.1.29','1.1.1.29. Inventário de hardware e software').
clause_of('c192_2026_et_00109','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',109,'1.1.1.29. Inventário de hardware e software').
et_source_item('et_ocs_192_2026',109,'1.1.1.29').
et_source_location('et_ocs_192_2026',109,pages([36])).
et_specification('et_ocs_192_2026',109,'windows_server_azure_security','documented_item','1.1.1.29. Inventário de hardware e software').
et_provenance('c192_2026_et_00109','et_ocs_192_2026',paragraphs([109])).
et_provenance_page('c192_2026_et_00109','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00109','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00110','ET 5.10.10','5.10.10. System Center Operations Manager (SCOM)').
clause_of('c192_2026_et_00110','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',110,'5.10.10. System Center Operations Manager (SCOM)').
et_source_item('et_ocs_192_2026',110,'5.10.10').
et_source_location('et_ocs_192_2026',110,pages([36])).
et_specification('et_ocs_192_2026',110,'windows_server_azure_security','documented_item','5.10.10. System Center Operations Manager (SCOM)').
et_provenance('c192_2026_et_00110','et_ocs_192_2026',paragraphs([110])).
et_provenance_page('c192_2026_et_00110','et_ocs_192_2026',pages([36])).
et_clause_scope('c192_2026_et_00110','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00111','ET 1.1.1.30','1.1.1.30. Monitoramento de infraestrutura e aplicações').
clause_of('c192_2026_et_00111','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',111,'1.1.1.30. Monitoramento de infraestrutura e aplicações').
et_source_item('et_ocs_192_2026',111,'1.1.1.30').
et_source_location('et_ocs_192_2026',111,pages([37])).
et_specification('et_ocs_192_2026',111,'windows_server_azure_security','documented_item','1.1.1.30. Monitoramento de infraestrutura e aplicações').
et_provenance('c192_2026_et_00111','et_ocs_192_2026',paragraphs([111])).
et_provenance_page('c192_2026_et_00111','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00111','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00112','ET 1.1.1.31','1.1.1.31. Management Packs').
clause_of('c192_2026_et_00112','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',112,'1.1.1.31. Management Packs').
et_source_item('et_ocs_192_2026',112,'1.1.1.31').
et_source_location('et_ocs_192_2026',112,pages([37])).
et_specification('et_ocs_192_2026',112,'windows_server_azure_security','documented_item','1.1.1.31. Management Packs').
et_provenance('c192_2026_et_00112','et_ocs_192_2026',paragraphs([112])).
et_provenance_page('c192_2026_et_00112','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00112','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00113','ET 1.1.1.32','1.1.1.32. Alertas, relatórios e dashboards').
clause_of('c192_2026_et_00113','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',113,'1.1.1.32. Alertas, relatórios e dashboards').
et_source_item('et_ocs_192_2026',113,'1.1.1.32').
et_source_location('et_ocs_192_2026',113,pages([37])).
et_specification('et_ocs_192_2026',113,'windows_server_azure_security','documented_item','1.1.1.32. Alertas, relatórios e dashboards').
et_provenance('c192_2026_et_00113','et_ocs_192_2026',paragraphs([113])).
et_provenance_page('c192_2026_et_00113','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00113','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00114','ET 1.1.1.33','1.1.1.33. Monitoramento de desempenho e disponibilidade').
clause_of('c192_2026_et_00114','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',114,'1.1.1.33. Monitoramento de desempenho e disponibilidade').
et_source_item('et_ocs_192_2026',114,'1.1.1.33').
et_source_location('et_ocs_192_2026',114,pages([37])).
et_specification('et_ocs_192_2026',114,'windows_server_azure_security','documented_item','1.1.1.33. Monitoramento de desempenho e disponibilidade').
et_provenance('c192_2026_et_00114','et_ocs_192_2026',paragraphs([114])).
et_provenance_page('c192_2026_et_00114','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00114','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00115','ET 5.10.11','5.10.11. System Center Data Protection Manager (DPM)').
clause_of('c192_2026_et_00115','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',115,'5.10.11. System Center Data Protection Manager (DPM)').
et_source_item('et_ocs_192_2026',115,'5.10.11').
et_source_location('et_ocs_192_2026',115,pages([37])).
et_specification('et_ocs_192_2026',115,'windows_server_azure_security','documented_item','5.10.11. System Center Data Protection Manager (DPM)').
et_provenance('c192_2026_et_00115','et_ocs_192_2026',paragraphs([115])).
et_provenance_page('c192_2026_et_00115','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00115','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00116','ET 1.1.1.34','1.1.1.34. Conceitos de backup e recuperação').
clause_of('c192_2026_et_00116','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',116,'1.1.1.34. Conceitos de backup e recuperação').
et_source_item('et_ocs_192_2026',116,'1.1.1.34').
et_source_location('et_ocs_192_2026',116,pages([37])).
et_specification('et_ocs_192_2026',116,'windows_server_azure_security','documented_item','1.1.1.34. Conceitos de backup e recuperação').
et_provenance('c192_2026_et_00116','et_ocs_192_2026',paragraphs([116])).
et_provenance_page('c192_2026_et_00116','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00116','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00117','ET 1.1.1.35','1.1.1.35. Proteção de workloads (servidores, VMs e aplicações)').
clause_of('c192_2026_et_00117','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',117,'1.1.1.35. Proteção de workloads (servidores, VMs e aplicações)').
et_source_item('et_ocs_192_2026',117,'1.1.1.35').
et_source_location('et_ocs_192_2026',117,pages([37])).
et_specification('et_ocs_192_2026',117,'windows_server_azure_security','documented_item','1.1.1.35. Proteção de workloads (servidores, VMs e aplicações)').
et_provenance('c192_2026_et_00117','et_ocs_192_2026',paragraphs([117])).
et_provenance_page('c192_2026_et_00117','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00117','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00118','ET 1.1.1.36','1.1.1.36. Estratégias de retenção e recuperação de desastres').
clause_of('c192_2026_et_00118','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',118,'1.1.1.36. Estratégias de retenção e recuperação de desastres').
et_source_item('et_ocs_192_2026',118,'1.1.1.36').
et_source_location('et_ocs_192_2026',118,pages([37])).
et_specification('et_ocs_192_2026',118,'windows_server_azure_security','documented_item','1.1.1.36. Estratégias de retenção e recuperação de desastres').
et_provenance('c192_2026_et_00118','et_ocs_192_2026',paragraphs([118])).
et_provenance_page('c192_2026_et_00118','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00118','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00119','ET 5.10.12','5.10.12. Automação e Orquestração').
clause_of('c192_2026_et_00119','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',119,'5.10.12. Automação e Orquestração').
et_source_item('et_ocs_192_2026',119,'5.10.12').
et_source_location('et_ocs_192_2026',119,pages([37])).
et_specification('et_ocs_192_2026',119,'windows_server_azure_security','documented_item','5.10.12. Automação e Orquestração').
et_provenance('c192_2026_et_00119','et_ocs_192_2026',paragraphs([119])).
et_provenance_page('c192_2026_et_00119','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00119','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00120','ET 1.1.1.37','1.1.1.37. Introdução ao System Center Orchestrator').
clause_of('c192_2026_et_00120','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',120,'1.1.1.37. Introdução ao System Center Orchestrator').
et_source_item('et_ocs_192_2026',120,'1.1.1.37').
et_source_location('et_ocs_192_2026',120,pages([37])).
et_specification('et_ocs_192_2026',120,'windows_server_azure_security','documented_item','1.1.1.37. Introdução ao System Center Orchestrator').
et_provenance('c192_2026_et_00120','et_ocs_192_2026',paragraphs([120])).
et_provenance_page('c192_2026_et_00120','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00120','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00121','ET 1.1.1.38','1.1.1.38. Runbooks e automação de tarefas operacionais').
clause_of('c192_2026_et_00121','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',121,'1.1.1.38. Runbooks e automação de tarefas operacionais').
et_source_item('et_ocs_192_2026',121,'1.1.1.38').
et_source_location('et_ocs_192_2026',121,pages([37])).
et_specification('et_ocs_192_2026',121,'windows_server_azure_security','documented_item','1.1.1.38. Runbooks e automação de tarefas operacionais').
et_provenance('c192_2026_et_00121','et_ocs_192_2026',paragraphs([121])).
et_provenance_page('c192_2026_et_00121','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00121','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00122','ET 1.1.1.39','1.1.1.39. Integração com PowerShell').
clause_of('c192_2026_et_00122','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',122,'1.1.1.39. Integração com PowerShell').
et_source_item('et_ocs_192_2026',122,'1.1.1.39').
et_source_location('et_ocs_192_2026',122,pages([37])).
et_specification('et_ocs_192_2026',122,'windows_server_azure_security','documented_item','1.1.1.39. Integração com PowerShell').
et_provenance('c192_2026_et_00122','et_ocs_192_2026',paragraphs([122])).
et_provenance_page('c192_2026_et_00122','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00122','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00123','ET 5.10.13','5.10.13. Segurança, Governança e Conformidade').
clause_of('c192_2026_et_00123','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',123,'5.10.13. Segurança, Governança e Conformidade').
et_source_item('et_ocs_192_2026',123,'5.10.13').
et_source_location('et_ocs_192_2026',123,pages([37])).
et_specification('et_ocs_192_2026',123,'windows_server_azure_security','documented_item','5.10.13. Segurança, Governança e Conformidade').
et_provenance('c192_2026_et_00123','et_ocs_192_2026',paragraphs([123])).
et_provenance_page('c192_2026_et_00123','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00123','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00124','ET 1.1.1.40','1.1.1.40. Controle de acesso e delegação de permissões').
clause_of('c192_2026_et_00124','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',124,'1.1.1.40. Controle de acesso e delegação de permissões').
et_source_item('et_ocs_192_2026',124,'1.1.1.40').
et_source_location('et_ocs_192_2026',124,pages([37])).
et_specification('et_ocs_192_2026',124,'windows_server_azure_security','documented_item','1.1.1.40. Controle de acesso e delegação de permissões').
et_provenance('c192_2026_et_00124','et_ocs_192_2026',paragraphs([124])).
et_provenance_page('c192_2026_et_00124','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00124','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00125','ET 1.1.1.41','1.1.1.41. Auditoria e relatórios operacionais').
clause_of('c192_2026_et_00125','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',125,'1.1.1.41. Auditoria e relatórios operacionais').
et_source_item('et_ocs_192_2026',125,'1.1.1.41').
et_source_location('et_ocs_192_2026',125,pages([37])).
et_specification('et_ocs_192_2026',125,'windows_server_azure_security','documented_item','1.1.1.41. Auditoria e relatórios operacionais').
et_provenance('c192_2026_et_00125','et_ocs_192_2026',paragraphs([125])).
et_provenance_page('c192_2026_et_00125','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00125','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00126','ET 1.1.1.42','1.1.1.42. Boas práticas de segurança').
clause_of('c192_2026_et_00126','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',126,'1.1.1.42. Boas práticas de segurança').
et_source_item('et_ocs_192_2026',126,'1.1.1.42').
et_source_location('et_ocs_192_2026',126,pages([37])).
et_specification('et_ocs_192_2026',126,'windows_server_azure_security','documented_item','1.1.1.42. Boas práticas de segurança').
et_provenance('c192_2026_et_00126','et_ocs_192_2026',paragraphs([126])).
et_provenance_page('c192_2026_et_00126','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00126','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00127','ET 5.10.14','5.10.14. Integração e Cenários Híbridos').
clause_of('c192_2026_et_00127','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',127,'5.10.14. Integração e Cenários Híbridos').
et_source_item('et_ocs_192_2026',127,'5.10.14').
et_source_location('et_ocs_192_2026',127,pages([37])).
et_specification('et_ocs_192_2026',127,'windows_server_azure_security','documented_item','5.10.14. Integração e Cenários Híbridos').
et_provenance('c192_2026_et_00127','et_ocs_192_2026',paragraphs([127])).
et_provenance_page('c192_2026_et_00127','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00127','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00128','ET 1.1.1.43','1.1.1.43. Integração com Azure e serviços em nuvem').
clause_of('c192_2026_et_00128','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',128,'1.1.1.43. Integração com Azure e serviços em nuvem').
et_source_item('et_ocs_192_2026',128,'1.1.1.43').
et_source_location('et_ocs_192_2026',128,pages([37])).
et_specification('et_ocs_192_2026',128,'windows_server_azure_security','documented_item','1.1.1.43. Integração com Azure e serviços em nuvem').
et_provenance('c192_2026_et_00128','et_ocs_192_2026',paragraphs([128])).
et_provenance_page('c192_2026_et_00128','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00128','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00129','ET 1.1.1.44','1.1.1.44. Monitoramento e gerenciamento híbrido').
clause_of('c192_2026_et_00129','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',129,'1.1.1.44. Monitoramento e gerenciamento híbrido').
et_source_item('et_ocs_192_2026',129,'1.1.1.44').
et_source_location('et_ocs_192_2026',129,pages([37])).
et_specification('et_ocs_192_2026',129,'windows_server_azure_security','documented_item','1.1.1.44. Monitoramento e gerenciamento híbrido').
et_provenance('c192_2026_et_00129','et_ocs_192_2026',paragraphs([129])).
et_provenance_page('c192_2026_et_00129','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00129','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00130','ET 5.10.15','5.10.15. Boas Práticas Operacionais e Troubleshooting').
clause_of('c192_2026_et_00130','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',130,'5.10.15. Boas Práticas Operacionais e Troubleshooting').
et_source_item('et_ocs_192_2026',130,'5.10.15').
et_source_location('et_ocs_192_2026',130,pages([37])).
et_specification('et_ocs_192_2026',130,'windows_server_azure_security','documented_item','5.10.15. Boas Práticas Operacionais e Troubleshooting').
et_provenance('c192_2026_et_00130','et_ocs_192_2026',paragraphs([130])).
et_provenance_page('c192_2026_et_00130','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00130','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00131','ET 1.1.1.45','1.1.1.45. Manutenção do ambiente').
clause_of('c192_2026_et_00131','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',131,'1.1.1.45. Manutenção do ambiente').
et_source_item('et_ocs_192_2026',131,'1.1.1.45').
et_source_location('et_ocs_192_2026',131,pages([37])).
et_specification('et_ocs_192_2026',131,'windows_server_azure_security','documented_item','1.1.1.45. Manutenção do ambiente').
et_provenance('c192_2026_et_00131','et_ocs_192_2026',paragraphs([131])).
et_provenance_page('c192_2026_et_00131','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00131','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00132','ET 1.1.1.46','1.1.1.46. Atualizações e lifecycle management').
clause_of('c192_2026_et_00132','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',132,'1.1.1.46. Atualizações e lifecycle management').
et_source_item('et_ocs_192_2026',132,'1.1.1.46').
et_source_location('et_ocs_192_2026',132,pages([37])).
et_specification('et_ocs_192_2026',132,'windows_server_azure_security','documented_item','1.1.1.46. Atualizações e lifecycle management').
et_provenance('c192_2026_et_00132','et_ocs_192_2026',paragraphs([132])).
et_provenance_page('c192_2026_et_00132','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00132','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00133','ET 1.1.1.47','1.1.1.47. Resolução de problemas comuns').
clause_of('c192_2026_et_00133','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',133,'1.1.1.47. Resolução de problemas comuns').
et_source_item('et_ocs_192_2026',133,'1.1.1.47').
et_source_location('et_ocs_192_2026',133,pages([37])).
et_specification('et_ocs_192_2026',133,'windows_server_azure_security','documented_item','1.1.1.47. Resolução de problemas comuns').
et_provenance('c192_2026_et_00133','et_ocs_192_2026',paragraphs([133])).
et_provenance_page('c192_2026_et_00133','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00133','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00134','ET 5.11','5.11. O treinamento deverá ser eminentemente prático, com exercícios realizados em um ambiente de treinamento análogo ao ambiente de produção, de forma a ser possível realizar os mesmos procedimentos que serão realizados durante a instalação e configuração do software.').
clause_of('c192_2026_et_00134','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',134,'5.11. O treinamento deverá ser eminentemente prático, com exercícios realizados em um ambiente de treinamento análogo ao ambiente de produção, de forma a ser possível realizar os mesmos procedimentos que serão realizados durante a instalação e configuração do software.').
et_source_item('et_ocs_192_2026',134,'5.11').
et_source_location('et_ocs_192_2026',134,pages([37])).
et_specification('et_ocs_192_2026',134,'windows_server_azure_security','documented_item','5.11. O treinamento deverá ser eminentemente prático, com exercícios realizados em um ambiente de treinamento análogo ao ambiente de produção, de forma a ser possível realizar os mesmos procedimentos que serão realizados durante a instalação e configuração do software.').
et_provenance('c192_2026_et_00134','et_ocs_192_2026',paragraphs([134])).
et_provenance_page('c192_2026_et_00134','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00134','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00135','ET 5.12','5.12. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA.').
clause_of('c192_2026_et_00135','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',135,'5.12. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA.').
et_source_item('et_ocs_192_2026',135,'5.12').
et_source_location('et_ocs_192_2026',135,pages([37])).
et_specification('et_ocs_192_2026',135,'windows_server_azure_security','documented_item','5.12. Todas as despesas necessárias à prestação do serviço, inclusive com deslocamento e hospedagem de profissionais da CONTRATADA, serão de exclusiva responsabilidade da CONTRATADA.').
et_provenance('c192_2026_et_00135','et_ocs_192_2026',paragraphs([135])).
et_provenance_page('c192_2026_et_00135','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00135','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00136','ET 5.13','5.13. Poderá, excepcionalmente, o BNDES permitir à Contratada subcontratar o serviço de treinamento. Em caso de subcontratação do serviço de treinamento, a CONTRATADA deverá informar o nome da Subcontratada que o executará e o valor total da subcontratação, com antecedência mínima de 5 (cinco) dias úteis em relação a data de').
clause_of('c192_2026_et_00136','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',136,'5.13. Poderá, excepcionalmente, o BNDES permitir à Contratada subcontratar o serviço de treinamento. Em caso de subcontratação do serviço de treinamento, a CONTRATADA deverá informar o nome da Subcontratada que o executará e o valor total da subcontratação, com antecedência mínima de 5 (cinco) dias úteis em relação a data de').
et_source_item('et_ocs_192_2026',136,'5.13').
et_source_location('et_ocs_192_2026',136,pages([37])).
et_specification('et_ocs_192_2026',136,'windows_server_azure_security','documented_item','5.13. Poderá, excepcionalmente, o BNDES permitir à Contratada subcontratar o serviço de treinamento. Em caso de subcontratação do serviço de treinamento, a CONTRATADA deverá informar o nome da Subcontratada que o executará e o valor total da subcontratação, com antecedência mínima de 5 (cinco) dias úteis em relação a data de').
et_provenance('c192_2026_et_00136','et_ocs_192_2026',paragraphs([136])).
et_provenance_page('c192_2026_et_00136','et_ocs_192_2026',pages([37])).
et_clause_scope('c192_2026_et_00136','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00137','ET 5.13','início do treinamento.').
clause_of('c192_2026_et_00137','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',137,'início do treinamento.').
et_source_item('et_ocs_192_2026',137,'pagina_38').
et_source_location('et_ocs_192_2026',137,pages([38])).
et_specification('et_ocs_192_2026',137,'windows_server_azure_security','documented_item','início do treinamento.').
et_provenance('c192_2026_et_00137','et_ocs_192_2026',paragraphs([137])).
et_provenance_page('c192_2026_et_00137','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_et_00137','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00138','ET 5.14','5.14. Será de exclusiva responsabilidade da CONTRATADA o pagamento do serviço de treinamento prestado pela Subcontratada.').
clause_of('c192_2026_et_00138','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',138,'5.14. Será de exclusiva responsabilidade da CONTRATADA o pagamento do serviço de treinamento prestado pela Subcontratada.').
et_source_item('et_ocs_192_2026',138,'5.14').
et_source_location('et_ocs_192_2026',138,pages([38])).
et_specification('et_ocs_192_2026',138,'windows_server_azure_security','documented_item','5.14. Será de exclusiva responsabilidade da CONTRATADA o pagamento do serviço de treinamento prestado pela Subcontratada.').
et_provenance('c192_2026_et_00138','et_ocs_192_2026',paragraphs([138])).
et_provenance_page('c192_2026_et_00138','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_et_00138','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00139','ET 6','6. SERVIÇO DE SUPORTE TÉCNICO').
clause_of('c192_2026_et_00139','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',139,'6. SERVIÇO DE SUPORTE TÉCNICO').
et_source_item('et_ocs_192_2026',139,'6').
et_source_location('et_ocs_192_2026',139,pages([38])).
et_specification('et_ocs_192_2026',139,'windows_server_azure_security','documented_item','6. SERVIÇO DE SUPORTE TÉCNICO').
et_provenance('c192_2026_et_00139','et_ocs_192_2026',paragraphs([139])).
et_provenance_page('c192_2026_et_00139','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_et_00139','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00140','ET 6.1','6.1. O serviço de suporte técnico da CONTRATADA abrangerá o software Windows Defender for Cloud e a suíte Microsoft System Center e seu ecossistema. O serviço de suporte técnico não contempla o suporte técnico do fabricante.').
clause_of('c192_2026_et_00140','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',140,'6.1. O serviço de suporte técnico da CONTRATADA abrangerá o software Windows Defender for Cloud e a suíte Microsoft System Center e seu ecossistema. O serviço de suporte técnico não contempla o suporte técnico do fabricante.').
et_source_item('et_ocs_192_2026',140,'6.1').
et_source_location('et_ocs_192_2026',140,pages([38])).
et_specification('et_ocs_192_2026',140,'windows_server_azure_security','documented_item','6.1. O serviço de suporte técnico da CONTRATADA abrangerá o software Windows Defender for Cloud e a suíte Microsoft System Center e seu ecossistema. O serviço de suporte técnico não contempla o suporte técnico do fabricante.').
et_provenance('c192_2026_et_00140','et_ocs_192_2026',paragraphs([140])).
et_provenance_page('c192_2026_et_00140','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_et_00140','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00141','ET 6.2','6.2. O serviço de suporte técnico deverá iniciar-se a partir da data de emissão do “Termo de Recebimento da Instalação”, devendo ser prestado por um período de até 12 (doze) meses corridos.').
clause_of('c192_2026_et_00141','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',141,'6.2. O serviço de suporte técnico deverá iniciar-se a partir da data de emissão do “Termo de Recebimento da Instalação”, devendo ser prestado por um período de até 12 (doze) meses corridos.').
et_source_item('et_ocs_192_2026',141,'6.2').
et_source_location('et_ocs_192_2026',141,pages([38])).
et_specification('et_ocs_192_2026',141,'windows_server_azure_security','documented_item','6.2. O serviço de suporte técnico deverá iniciar-se a partir da data de emissão do “Termo de Recebimento da Instalação”, devendo ser prestado por um período de até 12 (doze) meses corridos.').
et_provenance('c192_2026_et_00141','et_ocs_192_2026',paragraphs([141])).
et_provenance_page('c192_2026_et_00141','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_et_00141','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00142','ET 6.3','6.3. A prestação do serviço de suporte técnico poderá ser interrompida a qualquer momento durante a vigência do contrato, por meio de solicitação enviada pelo gestor do contrato ou pelo fiscal do contrato com o prazo mínimo de 30 dias de antecedência, sem qualquer ônus ao BNDES.').
clause_of('c192_2026_et_00142','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',142,'6.3. A prestação do serviço de suporte técnico poderá ser interrompida a qualquer momento durante a vigência do contrato, por meio de solicitação enviada pelo gestor do contrato ou pelo fiscal do contrato com o prazo mínimo de 30 dias de antecedência, sem qualquer ônus ao BNDES.').
et_source_item('et_ocs_192_2026',142,'6.3').
et_source_location('et_ocs_192_2026',142,pages([38])).
et_specification('et_ocs_192_2026',142,'windows_server_azure_security','documented_item','6.3. A prestação do serviço de suporte técnico poderá ser interrompida a qualquer momento durante a vigência do contrato, por meio de solicitação enviada pelo gestor do contrato ou pelo fiscal do contrato com o prazo mínimo de 30 dias de antecedência, sem qualquer ônus ao BNDES.').
et_provenance('c192_2026_et_00142','et_ocs_192_2026',paragraphs([142])).
et_provenance_page('c192_2026_et_00142','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_et_00142','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00143','ET 6.4','6.4. Como requisito para o início do suporte técnico, a CONTRATADA deverá disponibilizar número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, para o esclarecimento de dúvidas de configuração da equipe técnica do BNDES.').
clause_of('c192_2026_et_00143','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',143,'6.4. Como requisito para o início do suporte técnico, a CONTRATADA deverá disponibilizar número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, para o esclarecimento de dúvidas de configuração da equipe técnica do BNDES.').
et_source_item('et_ocs_192_2026',143,'6.4').
et_source_location('et_ocs_192_2026',143,pages([38])).
et_specification('et_ocs_192_2026',143,'windows_server_azure_security','documented_item','6.4. Como requisito para o início do suporte técnico, a CONTRATADA deverá disponibilizar número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, para o esclarecimento de dúvidas de configuração da equipe técnica do BNDES.').
et_provenance('c192_2026_et_00143','et_ocs_192_2026',paragraphs([143])).
et_provenance_page('c192_2026_et_00143','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_et_00143','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00144','ET 6.5','6.5. O serviço de suporte técnico, sempre que necessário, deverá ser prestado nas instalações do BNDES (on-site), em todas as Unidades Funcionais especificadas no item 2 destas especificações técnicas, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
clause_of('c192_2026_et_00144','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',144,'6.5. O serviço de suporte técnico, sempre que necessário, deverá ser prestado nas instalações do BNDES (on-site), em todas as Unidades Funcionais especificadas no item 2 destas especificações técnicas, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
et_source_item('et_ocs_192_2026',144,'6.5').
et_source_location('et_ocs_192_2026',144,pages([38])).
et_specification('et_ocs_192_2026',144,'windows_server_azure_security','documented_item','6.5. O serviço de suporte técnico, sempre que necessário, deverá ser prestado nas instalações do BNDES (on-site), em todas as Unidades Funcionais especificadas no item 2 destas especificações técnicas, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
et_provenance('c192_2026_et_00144','et_ocs_192_2026',paragraphs([144])).
et_provenance_page('c192_2026_et_00144','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_et_00144','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00145','ET 6.6','6.6. Na eventualidade de não ser possível a execução remota, a CONTRATADA deverá prestar o serviço presencialmente nas instalações do BNDES.').
clause_of('c192_2026_et_00145','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',145,'6.6. Na eventualidade de não ser possível a execução remota, a CONTRATADA deverá prestar o serviço presencialmente nas instalações do BNDES.').
et_source_item('et_ocs_192_2026',145,'6.6').
et_source_location('et_ocs_192_2026',145,pages([38])).
et_specification('et_ocs_192_2026',145,'windows_server_azure_security','documented_item','6.6. Na eventualidade de não ser possível a execução remota, a CONTRATADA deverá prestar o serviço presencialmente nas instalações do BNDES.').
et_provenance('c192_2026_et_00145','et_ocs_192_2026',paragraphs([145])).
et_provenance_page('c192_2026_et_00145','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_et_00145','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00146','ET 6.7','6.7. O serviço de suporte técnico englobará as seguintes atividades, complementares à garantia, cuja classificação e prazos de Service Level Agreement (SLA) serão definidos dentre os abaixo, a critério do BNDES, no momento da abertura dos chamados, sem ônus adicionais para o BNDES:').
clause_of('c192_2026_et_00146','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',146,'6.7. O serviço de suporte técnico englobará as seguintes atividades, complementares à garantia, cuja classificação e prazos de Service Level Agreement (SLA) serão definidos dentre os abaixo, a critério do BNDES, no momento da abertura dos chamados, sem ônus adicionais para o BNDES:').
et_source_item('et_ocs_192_2026',146,'6.7').
et_source_location('et_ocs_192_2026',146,pages([38])).
et_specification('et_ocs_192_2026',146,'windows_server_azure_security','documented_item','6.7. O serviço de suporte técnico englobará as seguintes atividades, complementares à garantia, cuja classificação e prazos de Service Level Agreement (SLA) serão definidos dentre os abaixo, a critério do BNDES, no momento da abertura dos chamados, sem ônus adicionais para o BNDES:').
et_provenance('c192_2026_et_00146','et_ocs_192_2026',paragraphs([146])).
et_provenance_page('c192_2026_et_00146','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_et_00146','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00147','ET 6.7.1','6.7.1. Manutenção corretiva urgente, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 8 (oito) horas corridas após a comunicação formal do BNDES por meio de telefone ou e-mail;').
clause_of('c192_2026_et_00147','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',147,'6.7.1. Manutenção corretiva urgente, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 8 (oito) horas corridas após a comunicação formal do BNDES por meio de telefone ou e-mail;').
et_source_item('et_ocs_192_2026',147,'6.7.1').
et_source_location('et_ocs_192_2026',147,pages([38])).
et_specification('et_ocs_192_2026',147,'windows_server_azure_security','documented_item','6.7.1. Manutenção corretiva urgente, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 8 (oito) horas corridas após a comunicação formal do BNDES por meio de telefone ou e-mail;').
et_provenance('c192_2026_et_00147','et_ocs_192_2026',paragraphs([147])).
et_provenance_page('c192_2026_et_00147','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_et_00147','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00148','ET 6.7.2','6.7.2. Manutenção corretiva normal, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 24 (vinte e quatro) horas corridas após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
clause_of('c192_2026_et_00148','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',148,'6.7.2. Manutenção corretiva normal, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 24 (vinte e quatro) horas corridas após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
et_source_item('et_ocs_192_2026',148,'6.7.2').
et_source_location('et_ocs_192_2026',148,pages([38])).
et_specification('et_ocs_192_2026',148,'windows_server_azure_security','documented_item','6.7.2. Manutenção corretiva normal, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 24 (vinte e quatro) horas corridas após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
et_provenance('c192_2026_et_00148','et_ocs_192_2026',paragraphs([148])).
et_provenance_page('c192_2026_et_00148','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_et_00148','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00149','ET 6.7.3','6.7.3. Atendimento, para a resolução de problemas de operação e configuração, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 48 (quarenta e oito) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail;').
clause_of('c192_2026_et_00149','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',149,'6.7.3. Atendimento, para a resolução de problemas de operação e configuração, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 48 (quarenta e oito) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail;').
et_source_item('et_ocs_192_2026',149,'6.7.3').
et_source_location('et_ocs_192_2026',149,pages([39])).
et_specification('et_ocs_192_2026',149,'windows_server_azure_security','documented_item','6.7.3. Atendimento, para a resolução de problemas de operação e configuração, com tempo de início de atendimento de até 4 (quatro) horas corridas e tempo de resolução de até 48 (quarenta e oito) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail;').
et_provenance('c192_2026_et_00149','et_ocs_192_2026',paragraphs([149])).
et_provenance_page('c192_2026_et_00149','et_ocs_192_2026',pages([39])).
et_clause_scope('c192_2026_et_00149','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00150','ET 6.7.4','6.7.4. Dúvidas e esclarecimentos menores, tempo de início de atendimento de até 5 (cinco) dias úteis e tempo de resolução de até 20 (vinte) dias úteis, após a requisição formal do BNDES, por meio de telefone ou e-mail;').
clause_of('c192_2026_et_00150','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',150,'6.7.4. Dúvidas e esclarecimentos menores, tempo de início de atendimento de até 5 (cinco) dias úteis e tempo de resolução de até 20 (vinte) dias úteis, após a requisição formal do BNDES, por meio de telefone ou e-mail;').
et_source_item('et_ocs_192_2026',150,'6.7.4').
et_source_location('et_ocs_192_2026',150,pages([39])).
et_specification('et_ocs_192_2026',150,'windows_server_azure_security','documented_item','6.7.4. Dúvidas e esclarecimentos menores, tempo de início de atendimento de até 5 (cinco) dias úteis e tempo de resolução de até 20 (vinte) dias úteis, após a requisição formal do BNDES, por meio de telefone ou e-mail;').
et_provenance('c192_2026_et_00150','et_ocs_192_2026',paragraphs([150])).
et_provenance_page('c192_2026_et_00150','et_ocs_192_2026',pages([39])).
et_clause_scope('c192_2026_et_00150','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00151','ET 6.8','6.8. A Tabela 3- Tempos de atendimento acordados (SLA) sumariza os tempos de atendimento acordados. Tabela 3- Tempos de atendimento acordados (SLA) Início de atendimento Manutenção Corretiva urgente Até 4 (quatro) horas corridas Manutenção Corretiva normal Até 4 (quatro) horas corridas Problemas de operação e configuração Até 4 (quatro) horas corridas Dúvidas e esclarecimentos menores Até 5 (cinco) dias úteis').
clause_of('c192_2026_et_00151','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',151,'6.8. A Tabela 3- Tempos de atendimento acordados (SLA) sumariza os tempos de atendimento acordados. Tabela 3- Tempos de atendimento acordados (SLA) Início de atendimento Manutenção Corretiva urgente Até 4 (quatro) horas corridas Manutenção Corretiva normal Até 4 (quatro) horas corridas Problemas de operação e configuração Até 4 (quatro) horas corridas Dúvidas e esclarecimentos menores Até 5 (cinco) dias úteis').
et_source_item('et_ocs_192_2026',151,'6.8').
et_source_location('et_ocs_192_2026',151,pages([39])).
et_specification('et_ocs_192_2026',151,'windows_server_azure_security','documented_item','6.8. A Tabela 3- Tempos de atendimento acordados (SLA) sumariza os tempos de atendimento acordados. Tabela 3- Tempos de atendimento acordados (SLA) Início de atendimento Manutenção Corretiva urgente Até 4 (quatro) horas corridas Manutenção Corretiva normal Até 4 (quatro) horas corridas Problemas de operação e configuração Até 4 (quatro) horas corridas Dúvidas e esclarecimentos menores Até 5 (cinco) dias úteis').
et_provenance('c192_2026_et_00151','et_ocs_192_2026',paragraphs([151])).
et_provenance_page('c192_2026_et_00151','et_ocs_192_2026',pages([39])).
et_clause_scope('c192_2026_et_00151','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00152','ET 6.9','6.9. Considerar-se-á como tempo de início de atendimento o período compreendido entre a abertura do chamado, por meio de telefone ou e-mail, e a chegada do técnico da CONTRATADA na unidade funcional do BNDES a que se refere o chamado ou, em casos de problema que não precise da visita presencial, o contato do técnico da Contratada com a equipe técnica do BNDES.').
clause_of('c192_2026_et_00152','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',152,'6.9. Considerar-se-á como tempo de início de atendimento o período compreendido entre a abertura do chamado, por meio de telefone ou e-mail, e a chegada do técnico da CONTRATADA na unidade funcional do BNDES a que se refere o chamado ou, em casos de problema que não precise da visita presencial, o contato do técnico da Contratada com a equipe técnica do BNDES.').
et_source_item('et_ocs_192_2026',152,'6.9').
et_source_location('et_ocs_192_2026',152,pages([39])).
et_specification('et_ocs_192_2026',152,'windows_server_azure_security','documented_item','6.9. Considerar-se-á como tempo de início de atendimento o período compreendido entre a abertura do chamado, por meio de telefone ou e-mail, e a chegada do técnico da CONTRATADA na unidade funcional do BNDES a que se refere o chamado ou, em casos de problema que não precise da visita presencial, o contato do técnico da Contratada com a equipe técnica do BNDES.').
et_provenance('c192_2026_et_00152','et_ocs_192_2026',paragraphs([152])).
et_provenance_page('c192_2026_et_00152','et_ocs_192_2026',pages([39])).
et_clause_scope('c192_2026_et_00152','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00153','ET 6.10','6.10. Considerar-se-á como tempo de resolução o período compreendido entre o início do atendimento e a resolução final dele.').
clause_of('c192_2026_et_00153','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',153,'6.10. Considerar-se-á como tempo de resolução o período compreendido entre o início do atendimento e a resolução final dele.').
et_source_item('et_ocs_192_2026',153,'6.10').
et_source_location('et_ocs_192_2026',153,pages([39])).
et_specification('et_ocs_192_2026',153,'windows_server_azure_security','documented_item','6.10. Considerar-se-á como tempo de resolução o período compreendido entre o início do atendimento e a resolução final dele.').
et_provenance('c192_2026_et_00153','et_ocs_192_2026',paragraphs([153])).
et_provenance_page('c192_2026_et_00153','et_ocs_192_2026',pages([39])).
et_clause_scope('c192_2026_et_00153','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00154','ET 6.10.1','6.10.1. O prazo para resolução dos chamados técnicos poderá ser suspenso quando a CONTRATADA comprovar, de forma objetiva e documentada, que a causa do incidente ou problema identificado depende exclusivamente de análise, correção ou intervenção da fabricante, não sendo passível de solução direta pela própria Contratada. Nessa hipótese, o prazo de atendimento permanecerá suspenso até que a fabricante apresente a solução ou orientação técnica necessária para a resolução do chamado, momento a partir do qual o prazo voltará a ser contabilizado.').
clause_of('c192_2026_et_00154','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',154,'6.10.1. O prazo para resolução dos chamados técnicos poderá ser suspenso quando a CONTRATADA comprovar, de forma objetiva e documentada, que a causa do incidente ou problema identificado depende exclusivamente de análise, correção ou intervenção da fabricante, não sendo passível de solução direta pela própria Contratada. Nessa hipótese, o prazo de atendimento permanecerá suspenso até que a fabricante apresente a solução ou orientação técnica necessária para a resolução do chamado, momento a partir do qual o prazo voltará a ser contabilizado.').
et_source_item('et_ocs_192_2026',154,'6.10.1').
et_source_location('et_ocs_192_2026',154,pages([39])).
et_specification('et_ocs_192_2026',154,'windows_server_azure_security','documented_item','6.10.1. O prazo para resolução dos chamados técnicos poderá ser suspenso quando a CONTRATADA comprovar, de forma objetiva e documentada, que a causa do incidente ou problema identificado depende exclusivamente de análise, correção ou intervenção da fabricante, não sendo passível de solução direta pela própria Contratada. Nessa hipótese, o prazo de atendimento permanecerá suspenso até que a fabricante apresente a solução ou orientação técnica necessária para a resolução do chamado, momento a partir do qual o prazo voltará a ser contabilizado.').
et_provenance('c192_2026_et_00154','et_ocs_192_2026',paragraphs([154])).
et_provenance_page('c192_2026_et_00154','et_ocs_192_2026',pages([39])).
et_clause_scope('c192_2026_et_00154','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00155','ET 6.11','6.11. Ao final de cada mês, a CONTRATADA deverá emitir um relatório contendo, no mínimo:').
clause_of('c192_2026_et_00155','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',155,'6.11. Ao final de cada mês, a CONTRATADA deverá emitir um relatório contendo, no mínimo:').
et_source_item('et_ocs_192_2026',155,'6.11').
et_source_location('et_ocs_192_2026',155,pages([39])).
et_specification('et_ocs_192_2026',155,'windows_server_azure_security','documented_item','6.11. Ao final de cada mês, a CONTRATADA deverá emitir um relatório contendo, no mínimo:').
et_provenance('c192_2026_et_00155','et_ocs_192_2026',paragraphs([155])).
et_provenance_page('c192_2026_et_00155','et_ocs_192_2026',pages([39])).
et_clause_scope('c192_2026_et_00155','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00156','ET 6.11.1','6.11.1. Número do chamado;').
clause_of('c192_2026_et_00156','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',156,'6.11.1. Número do chamado;').
et_source_item('et_ocs_192_2026',156,'6.11.1').
et_source_location('et_ocs_192_2026',156,pages([39])).
et_specification('et_ocs_192_2026',156,'windows_server_azure_security','documented_item','6.11.1. Número do chamado;').
et_provenance('c192_2026_et_00156','et_ocs_192_2026',paragraphs([156])).
et_provenance_page('c192_2026_et_00156','et_ocs_192_2026',pages([39])).
et_clause_scope('c192_2026_et_00156','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00157','ET 6.11.2','6.11.2. Data e hora do chamado;').
clause_of('c192_2026_et_00157','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',157,'6.11.2. Data e hora do chamado;').
et_source_item('et_ocs_192_2026',157,'6.11.2').
et_source_location('et_ocs_192_2026',157,pages([39])).
et_specification('et_ocs_192_2026',157,'windows_server_azure_security','documented_item','6.11.2. Data e hora do chamado;').
et_provenance('c192_2026_et_00157','et_ocs_192_2026',paragraphs([157])).
et_provenance_page('c192_2026_et_00157','et_ocs_192_2026',pages([39])).
et_clause_scope('c192_2026_et_00157','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00158','ET 6.11.3','6.11.3. Data e hora do início e do término do atendimento;').
clause_of('c192_2026_et_00158','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',158,'6.11.3. Data e hora do início e do término do atendimento;').
et_source_item('et_ocs_192_2026',158,'6.11.3').
et_source_location('et_ocs_192_2026',158,pages([39])).
et_specification('et_ocs_192_2026',158,'windows_server_azure_security','documented_item','6.11.3. Data e hora do início e do término do atendimento;').
et_provenance('c192_2026_et_00158','et_ocs_192_2026',paragraphs([158])).
et_provenance_page('c192_2026_et_00158','et_ocs_192_2026',pages([39])).
et_clause_scope('c192_2026_et_00158','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00159','ET 6.11.4','6.11.4. Identificação do defeito;').
clause_of('c192_2026_et_00159','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',159,'6.11.4. Identificação do defeito;').
et_source_item('et_ocs_192_2026',159,'6.11.4').
et_source_location('et_ocs_192_2026',159,pages([39])).
et_specification('et_ocs_192_2026',159,'windows_server_azure_security','documented_item','6.11.4. Identificação do defeito;').
et_provenance('c192_2026_et_00159','et_ocs_192_2026',paragraphs([159])).
et_provenance_page('c192_2026_et_00159','et_ocs_192_2026',pages([39])).
et_clause_scope('c192_2026_et_00159','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00160','ET 6.11.5','6.11.5. Identificação unívoca do equipamento (componente que apresentou problema);').
clause_of('c192_2026_et_00160','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',160,'6.11.5. Identificação unívoca do equipamento (componente que apresentou problema);').
et_source_item('et_ocs_192_2026',160,'6.11.5').
et_source_location('et_ocs_192_2026',160,pages([39])).
et_specification('et_ocs_192_2026',160,'windows_server_azure_security','documented_item','6.11.5. Identificação unívoca do equipamento (componente que apresentou problema);').
et_provenance('c192_2026_et_00160','et_ocs_192_2026',paragraphs([160])).
et_provenance_page('c192_2026_et_00160','et_ocs_192_2026',pages([39])).
et_clause_scope('c192_2026_et_00160','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00161','ET 6.11.6','6.11.6. Providências adotadas.').
clause_of('c192_2026_et_00161','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',161,'6.11.6. Providências adotadas.').
et_source_item('et_ocs_192_2026',161,'6.11.6').
et_source_location('et_ocs_192_2026',161,pages([39])).
et_specification('et_ocs_192_2026',161,'windows_server_azure_security','documented_item','6.11.6. Providências adotadas.').
et_provenance('c192_2026_et_00161','et_ocs_192_2026',paragraphs([161])).
et_provenance_page('c192_2026_et_00161','et_ocs_192_2026',pages([39])).
et_clause_scope('c192_2026_et_00161','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00162','ET 6.12','6.12. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento das solicitações de suporte técnico abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico e garantia.').
clause_of('c192_2026_et_00162','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',162,'6.12. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento das solicitações de suporte técnico abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico e garantia.').
et_source_item('et_ocs_192_2026',162,'6.12').
et_source_location('et_ocs_192_2026',162,pages([40])).
et_specification('et_ocs_192_2026',162,'windows_server_azure_security','documented_item','6.12. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento das solicitações de suporte técnico abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico e garantia.').
et_provenance('c192_2026_et_00162','et_ocs_192_2026',paragraphs([162])).
et_provenance_page('c192_2026_et_00162','et_ocs_192_2026',pages([40])).
et_clause_scope('c192_2026_et_00162','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00163','ET 6.13','6.13. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
clause_of('c192_2026_et_00163','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',163,'6.13. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
et_source_item('et_ocs_192_2026',163,'6.13').
et_source_location('et_ocs_192_2026',163,pages([40])).
et_specification('et_ocs_192_2026',163,'windows_server_azure_security','documented_item','6.13. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
et_provenance('c192_2026_et_00163','et_ocs_192_2026',paragraphs([163])).
et_provenance_page('c192_2026_et_00163','et_ocs_192_2026',pages([40])).
et_clause_scope('c192_2026_et_00163','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00164','ET 7','7. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇOS Declaração da própria LICITANTE de que possui a condição de Government Partner junto à Microsoft; Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
clause_of('c192_2026_et_00164','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',164,'7. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇOS Declaração da própria LICITANTE de que possui a condição de Government Partner junto à Microsoft; Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_source_item('et_ocs_192_2026',164,'7').
et_source_location('et_ocs_192_2026',164,pages([40])).
et_specification('et_ocs_192_2026',164,'windows_server_azure_security','documented_item','7. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇOS Declaração da própria LICITANTE de que possui a condição de Government Partner junto à Microsoft; Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_provenance('c192_2026_et_00164','et_ocs_192_2026',paragraphs([164])).
et_provenance_page('c192_2026_et_00164','et_ocs_192_2026',pages([40])).
et_clause_scope('c192_2026_et_00164','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00165','ET 7.1.1','7.1.1. Descrição clara do OBJETO a que se refere.').
clause_of('c192_2026_et_00165','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',165,'7.1.1. Descrição clara do OBJETO a que se refere.').
et_source_item('et_ocs_192_2026',165,'7.1.1').
et_source_location('et_ocs_192_2026',165,pages([40])).
et_specification('et_ocs_192_2026',165,'windows_server_azure_security','documented_item','7.1.1. Descrição clara do OBJETO a que se refere.').
et_provenance('c192_2026_et_00165','et_ocs_192_2026',paragraphs([165])).
et_provenance_page('c192_2026_et_00165','et_ocs_192_2026',pages([40])).
et_clause_scope('c192_2026_et_00165','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00166','ET 7.1.2','7.1.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
clause_of('c192_2026_et_00166','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',166,'7.1.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_source_item('et_ocs_192_2026',166,'7.1.2').
et_source_location('et_ocs_192_2026',166,pages([40])).
et_specification('et_ocs_192_2026',166,'windows_server_azure_security','documented_item','7.1.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_provenance('c192_2026_et_00166','et_ocs_192_2026',paragraphs([166])).
et_provenance_page('c192_2026_et_00166','et_ocs_192_2026',pages([40])).
et_clause_scope('c192_2026_et_00166','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00167','ET 7.1.3','7.1.3. Identificação do responsável, com seu CPF e e-mail.').
clause_of('c192_2026_et_00167','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',167,'7.1.3. Identificação do responsável, com seu CPF e e-mail.').
et_source_item('et_ocs_192_2026',167,'7.1.3').
et_source_location('et_ocs_192_2026',167,pages([40])).
et_specification('et_ocs_192_2026',167,'windows_server_azure_security','documented_item','7.1.3. Identificação do responsável, com seu CPF e e-mail.').
et_provenance('c192_2026_et_00167','et_ocs_192_2026',paragraphs([167])).
et_provenance_page('c192_2026_et_00167','et_ocs_192_2026',pages([40])).
et_clause_scope('c192_2026_et_00167','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00168','ET 7.1.4','7.1.4. Data e assinatura do responsável.').
clause_of('c192_2026_et_00168','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',168,'7.1.4. Data e assinatura do responsável.').
et_source_item('et_ocs_192_2026',168,'7.1.4').
et_source_location('et_ocs_192_2026',168,pages([40])).
et_specification('et_ocs_192_2026',168,'windows_server_azure_security','documented_item','7.1.4. Data e assinatura do responsável.').
et_provenance('c192_2026_et_00168','et_ocs_192_2026',paragraphs([168])).
et_provenance_page('c192_2026_et_00168','et_ocs_192_2026',pages([40])).
et_clause_scope('c192_2026_et_00168','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00169','ET 7.1.5','7.1.5. Prazo de validade da proposta.').
clause_of('c192_2026_et_00169','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',169,'7.1.5. Prazo de validade da proposta.').
et_source_item('et_ocs_192_2026',169,'7.1.5').
et_source_location('et_ocs_192_2026',169,pages([40])).
et_specification('et_ocs_192_2026',169,'windows_server_azure_security','documented_item','7.1.5. Prazo de validade da proposta.').
et_provenance('c192_2026_et_00169','et_ocs_192_2026',paragraphs([169])).
et_provenance_page('c192_2026_et_00169','et_ocs_192_2026',pages([40])).
et_clause_scope('c192_2026_et_00169','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00170','ET 7.1.6','7.1.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. A LICITANTE, quando convocada, deverá apresentar planilha de preços que indique os valores unitários, totais e global, conforme modelo disponibilizado.').
clause_of('c192_2026_et_00170','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',170,'7.1.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. A LICITANTE, quando convocada, deverá apresentar planilha de preços que indique os valores unitários, totais e global, conforme modelo disponibilizado.').
et_source_item('et_ocs_192_2026',170,'7.1.6').
et_source_location('et_ocs_192_2026',170,pages([40])).
et_specification('et_ocs_192_2026',170,'windows_server_azure_security','documented_item','7.1.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. A LICITANTE, quando convocada, deverá apresentar planilha de preços que indique os valores unitários, totais e global, conforme modelo disponibilizado.').
et_provenance('c192_2026_et_00170','et_ocs_192_2026',paragraphs([170])).
et_provenance_page('c192_2026_et_00170','et_ocs_192_2026',pages([40])).
et_clause_scope('c192_2026_et_00170','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00171','ET 7.2','7.2. As descrições constantes na planilha de preços disponibilizada estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta.').
clause_of('c192_2026_et_00171','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',171,'7.2. As descrições constantes na planilha de preços disponibilizada estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta.').
et_source_item('et_ocs_192_2026',171,'7.2').
et_source_location('et_ocs_192_2026',171,pages([40])).
et_specification('et_ocs_192_2026',171,'windows_server_azure_security','documented_item','7.2. As descrições constantes na planilha de preços disponibilizada estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao descritivo contido nestas Especificações Técnicas para a correta elaboração da proposta.').
et_provenance('c192_2026_et_00171','et_ocs_192_2026',paragraphs([171])).
et_provenance_page('c192_2026_et_00171','et_ocs_192_2026',pages([40])).
et_clause_scope('c192_2026_et_00171','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00172','ET 7.3','7.3. Deverão ser anexados à proposta, para fins de aceitação da proposta, os seguintes documentos:').
clause_of('c192_2026_et_00172','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',172,'7.3. Deverão ser anexados à proposta, para fins de aceitação da proposta, os seguintes documentos:').
et_source_item('et_ocs_192_2026',172,'7.3').
et_source_location('et_ocs_192_2026',172,pages([40])).
et_specification('et_ocs_192_2026',172,'windows_server_azure_security','documented_item','7.3. Deverão ser anexados à proposta, para fins de aceitação da proposta, os seguintes documentos:').
et_provenance('c192_2026_et_00172','et_ocs_192_2026',paragraphs([172])).
et_provenance_page('c192_2026_et_00172','et_ocs_192_2026',pages([40])).
et_clause_scope('c192_2026_et_00172','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00173','ET 7.3.1','7.3.1. Declaração da própria LICITANTE de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade);').
clause_of('c192_2026_et_00173','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',173,'7.3.1. Declaração da própria LICITANTE de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade);').
et_source_item('et_ocs_192_2026',173,'7.3.1').
et_source_location('et_ocs_192_2026',173,pages([40])).
et_specification('et_ocs_192_2026',173,'windows_server_azure_security','documented_item','7.3.1. Declaração da própria LICITANTE de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade);').
et_provenance('c192_2026_et_00173','et_ocs_192_2026',paragraphs([173])).
et_provenance_page('c192_2026_et_00173','et_ocs_192_2026',pages([40])).
et_clause_scope('c192_2026_et_00173','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00174','ET 7.3.2','7.3.2. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
clause_of('c192_2026_et_00174','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',174,'7.3.2. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
et_source_item('et_ocs_192_2026',174,'7.3.2').
et_source_location('et_ocs_192_2026',174,pages([40])).
et_specification('et_ocs_192_2026',174,'windows_server_azure_security','documented_item','7.3.2. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
et_provenance('c192_2026_et_00174','et_ocs_192_2026',paragraphs([174])).
et_provenance_page('c192_2026_et_00174','et_ocs_192_2026',pages([40])).
et_clause_scope('c192_2026_et_00174','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00175','ET 7.3.3','7.3.3. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital.').
clause_of('c192_2026_et_00175','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',175,'7.3.3. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital.').
et_source_item('et_ocs_192_2026',175,'7.3.3').
et_source_location('et_ocs_192_2026',175,pages([41])).
et_specification('et_ocs_192_2026',175,'windows_server_azure_security','documented_item','7.3.3. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital.').
et_provenance('c192_2026_et_00175','et_ocs_192_2026',paragraphs([175])).
et_provenance_page('c192_2026_et_00175','et_ocs_192_2026',pages([41])).
et_clause_scope('c192_2026_et_00175','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00176','ET 7.4','7.4. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c192_2026_et_00176','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',176,'7.4. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_192_2026',176,'7.4').
et_source_location('et_ocs_192_2026',176,pages([41])).
et_specification('et_ocs_192_2026',176,'windows_server_azure_security','documented_item','7.4. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_provenance('c192_2026_et_00176','et_ocs_192_2026',paragraphs([176])).
et_provenance_page('c192_2026_et_00176','et_ocs_192_2026',pages([41])).
et_clause_scope('c192_2026_et_00176','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00177','ET 7.5','7.5. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em reais (R$).').
clause_of('c192_2026_et_00177','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',177,'7.5. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em reais (R$).').
et_source_item('et_ocs_192_2026',177,'7.5').
et_source_location('et_ocs_192_2026',177,pages([41])).
et_specification('et_ocs_192_2026',177,'windows_server_azure_security','documented_item','7.5. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em reais (R$).').
et_provenance('c192_2026_et_00177','et_ocs_192_2026',paragraphs([177])).
et_provenance_page('c192_2026_et_00177','et_ocs_192_2026',pages([41])).
et_clause_scope('c192_2026_et_00177','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00178','ET 7.6','7.6. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
clause_of('c192_2026_et_00178','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',178,'7.6. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_source_item('et_ocs_192_2026',178,'7.6').
et_source_location('et_ocs_192_2026',178,pages([41])).
et_specification('et_ocs_192_2026',178,'windows_server_azure_security','documented_item','7.6. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_provenance('c192_2026_et_00178','et_ocs_192_2026',paragraphs([178])).
et_provenance_page('c192_2026_et_00178','et_ocs_192_2026',pages([41])).
et_clause_scope('c192_2026_et_00178','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00179','ET 7.7','7.7. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
clause_of('c192_2026_et_00179','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',179,'7.7. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_source_item('et_ocs_192_2026',179,'7.7').
et_source_location('et_ocs_192_2026',179,pages([41])).
et_specification('et_ocs_192_2026',179,'windows_server_azure_security','documented_item','7.7. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_provenance('c192_2026_et_00179','et_ocs_192_2026',paragraphs([179])).
et_provenance_page('c192_2026_et_00179','et_ocs_192_2026',pages([41])).
et_clause_scope('c192_2026_et_00179','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00180','ET 8','8. REQUISITOS PARA HABILITAÇÃO').
clause_of('c192_2026_et_00180','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',180,'8. REQUISITOS PARA HABILITAÇÃO').
et_source_item('et_ocs_192_2026',180,'8').
et_source_location('et_ocs_192_2026',180,pages([41])).
et_specification('et_ocs_192_2026',180,'windows_server_azure_security','documented_item','8. REQUISITOS PARA HABILITAÇÃO').
et_provenance('c192_2026_et_00180','et_ocs_192_2026',paragraphs([180])).
et_provenance_page('c192_2026_et_00180','et_ocs_192_2026',pages([41])).
et_clause_scope('c192_2026_et_00180','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00181','ET 8.1','8.1. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, a LICITANTE deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor global da contratação.').
clause_of('c192_2026_et_00181','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',181,'8.1. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, a LICITANTE deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor global da contratação.').
et_source_item('et_ocs_192_2026',181,'8.1').
et_source_location('et_ocs_192_2026',181,pages([41])).
et_specification('et_ocs_192_2026',181,'windows_server_azure_security','documented_item','8.1. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, a LICITANTE deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor global da contratação.').
et_provenance('c192_2026_et_00181','et_ocs_192_2026',paragraphs([181])).
et_provenance_page('c192_2026_et_00181','et_ocs_192_2026',pages([41])).
et_clause_scope('c192_2026_et_00181','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00182','ET 9','9. CONDIÇÕES DE ENTREGA').
clause_of('c192_2026_et_00182','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',182,'9. CONDIÇÕES DE ENTREGA').
et_source_item('et_ocs_192_2026',182,'9').
et_source_location('et_ocs_192_2026',182,pages([41])).
et_specification('et_ocs_192_2026',182,'windows_server_azure_security','documented_item','9. CONDIÇÕES DE ENTREGA').
et_provenance('c192_2026_et_00182','et_ocs_192_2026',paragraphs([182])).
et_provenance_page('c192_2026_et_00182','et_ocs_192_2026',pages([41])).
et_clause_scope('c192_2026_et_00182','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00183','ET 9.1','9.1. Realizar uma Reunião de Abertura do Projeto com a equipe do BNDES em que serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto.').
clause_of('c192_2026_et_00183','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',183,'9.1. Realizar uma Reunião de Abertura do Projeto com a equipe do BNDES em que serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto.').
et_source_item('et_ocs_192_2026',183,'9.1').
et_source_location('et_ocs_192_2026',183,pages([41])).
et_specification('et_ocs_192_2026',183,'windows_server_azure_security','documented_item','9.1. Realizar uma Reunião de Abertura do Projeto com a equipe do BNDES em que serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto.').
et_provenance('c192_2026_et_00183','et_ocs_192_2026',paragraphs([183])).
et_provenance_page('c192_2026_et_00183','et_ocs_192_2026',pages([41])).
et_clause_scope('c192_2026_et_00183','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00184','ET 9.2','9.2. Informar o telefone direto e e-mail para comunicação com o preposto.').
clause_of('c192_2026_et_00184','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',184,'9.2. Informar o telefone direto e e-mail para comunicação com o preposto.').
et_source_item('et_ocs_192_2026',184,'9.2').
et_source_location('et_ocs_192_2026',184,pages([41])).
et_specification('et_ocs_192_2026',184,'windows_server_azure_security','documented_item','9.2. Informar o telefone direto e e-mail para comunicação com o preposto.').
et_provenance('c192_2026_et_00184','et_ocs_192_2026',paragraphs([184])).
et_provenance_page('c192_2026_et_00184','et_ocs_192_2026',pages([41])).
et_clause_scope('c192_2026_et_00184','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00185','ET 9.3','9.3. Apresentar os Termos de Confidencialidade assinados pelos profissionais envolvidos na execução dos serviços ao BNDES, bem como pelos representantes legais da empresa, conforme itens 17.1.5 e 17.1.6 destas especificações técnicas.').
clause_of('c192_2026_et_00185','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',185,'9.3. Apresentar os Termos de Confidencialidade assinados pelos profissionais envolvidos na execução dos serviços ao BNDES, bem como pelos representantes legais da empresa, conforme itens 17.1.5 e 17.1.6 destas especificações técnicas.').
et_source_item('et_ocs_192_2026',185,'9.3').
et_source_location('et_ocs_192_2026',185,pages([41])).
et_specification('et_ocs_192_2026',185,'windows_server_azure_security','documented_item','9.3. Apresentar os Termos de Confidencialidade assinados pelos profissionais envolvidos na execução dos serviços ao BNDES, bem como pelos representantes legais da empresa, conforme itens 17.1.5 e 17.1.6 destas especificações técnicas.').
et_provenance('c192_2026_et_00185','et_ocs_192_2026',paragraphs([185])).
et_provenance_page('c192_2026_et_00185','et_ocs_192_2026',pages([41])).
et_clause_scope('c192_2026_et_00185','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00186','ET 9.4','9.4. Após a conclusão dos Serviços de Instalação e Configuração constantes no item 4, a Comissão de Recebimento do BNDES realizará testes para averiguar o correto funcionamento dos softwares, em um prazo de até 15 (quinze) dias corridos. Uma vez aprovadas a instalação e configuração dos softwares pela Comissão de Recebimento do BNDES, será emitido o “Termo de Recebimento da Instalação”.').
clause_of('c192_2026_et_00186','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',186,'9.4. Após a conclusão dos Serviços de Instalação e Configuração constantes no item 4, a Comissão de Recebimento do BNDES realizará testes para averiguar o correto funcionamento dos softwares, em um prazo de até 15 (quinze) dias corridos. Uma vez aprovadas a instalação e configuração dos softwares pela Comissão de Recebimento do BNDES, será emitido o “Termo de Recebimento da Instalação”.').
et_source_item('et_ocs_192_2026',186,'9.4').
et_source_location('et_ocs_192_2026',186,pages([41])).
et_specification('et_ocs_192_2026',186,'windows_server_azure_security','documented_item','9.4. Após a conclusão dos Serviços de Instalação e Configuração constantes no item 4, a Comissão de Recebimento do BNDES realizará testes para averiguar o correto funcionamento dos softwares, em um prazo de até 15 (quinze) dias corridos. Uma vez aprovadas a instalação e configuração dos softwares pela Comissão de Recebimento do BNDES, será emitido o “Termo de Recebimento da Instalação”.').
et_provenance('c192_2026_et_00186','et_ocs_192_2026',paragraphs([186])).
et_provenance_page('c192_2026_et_00186','et_ocs_192_2026',pages([41])).
et_clause_scope('c192_2026_et_00186','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00187','ET 9.5','9.5. Após a conclusão do Serviço de Treinamento, constantes no item 5, a Comissão de Recebimento do BNDES verificará a conclusão integral do Serviço de Treinamento, em conformidade com as condições, escopo e requisitos estabelecidos, em um prazo de até 15 (quinze) dias corridos. Uma vez aprovado o treinamento pela Comissão de Recebimento do BNDES, será emitido o “Termo de Recebimento de Treinamento”.').
clause_of('c192_2026_et_00187','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',187,'9.5. Após a conclusão do Serviço de Treinamento, constantes no item 5, a Comissão de Recebimento do BNDES verificará a conclusão integral do Serviço de Treinamento, em conformidade com as condições, escopo e requisitos estabelecidos, em um prazo de até 15 (quinze) dias corridos. Uma vez aprovado o treinamento pela Comissão de Recebimento do BNDES, será emitido o “Termo de Recebimento de Treinamento”.').
et_source_item('et_ocs_192_2026',187,'9.5').
et_source_location('et_ocs_192_2026',187,pages([42])).
et_specification('et_ocs_192_2026',187,'windows_server_azure_security','documented_item','9.5. Após a conclusão do Serviço de Treinamento, constantes no item 5, a Comissão de Recebimento do BNDES verificará a conclusão integral do Serviço de Treinamento, em conformidade com as condições, escopo e requisitos estabelecidos, em um prazo de até 15 (quinze) dias corridos. Uma vez aprovado o treinamento pela Comissão de Recebimento do BNDES, será emitido o “Termo de Recebimento de Treinamento”.').
et_provenance('c192_2026_et_00187','et_ocs_192_2026',paragraphs([187])).
et_provenance_page('c192_2026_et_00187','et_ocs_192_2026',pages([42])).
et_clause_scope('c192_2026_et_00187','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00188','ET 9.6','9.6. A CONTRATADA deverá solucionar, obrigatoriamente, em até 5 (cinco) dias corridos, contados a partir da notificação à Equipe Técnica de Instalação da CONTRATADA, quaisquer problemas detectados pela Comissão de Recebimento BNDES, referentes ao funcionamento dos softwares, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos ou alteração dos compromissos assumidos junto ao BNDES.').
clause_of('c192_2026_et_00188','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',188,'9.6. A CONTRATADA deverá solucionar, obrigatoriamente, em até 5 (cinco) dias corridos, contados a partir da notificação à Equipe Técnica de Instalação da CONTRATADA, quaisquer problemas detectados pela Comissão de Recebimento BNDES, referentes ao funcionamento dos softwares, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos ou alteração dos compromissos assumidos junto ao BNDES.').
et_source_item('et_ocs_192_2026',188,'9.6').
et_source_location('et_ocs_192_2026',188,pages([42])).
et_specification('et_ocs_192_2026',188,'windows_server_azure_security','documented_item','9.6. A CONTRATADA deverá solucionar, obrigatoriamente, em até 5 (cinco) dias corridos, contados a partir da notificação à Equipe Técnica de Instalação da CONTRATADA, quaisquer problemas detectados pela Comissão de Recebimento BNDES, referentes ao funcionamento dos softwares, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos ou alteração dos compromissos assumidos junto ao BNDES.').
et_provenance('c192_2026_et_00188','et_ocs_192_2026',paragraphs([188])).
et_provenance_page('c192_2026_et_00188','et_ocs_192_2026',pages([42])).
et_clause_scope('c192_2026_et_00188','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00189','ET 9.7','9.7. A prestação do serviço de garantia de atualização e a vigência do licenciamento perpétuo deverão ter início a partir da data de assinatura do contrato ou em 27/05/2026, prevalecendo a data que ocorrer por último, considerando que:').
clause_of('c192_2026_et_00189','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',189,'9.7. A prestação do serviço de garantia de atualização e a vigência do licenciamento perpétuo deverão ter início a partir da data de assinatura do contrato ou em 27/05/2026, prevalecendo a data que ocorrer por último, considerando que:').
et_source_item('et_ocs_192_2026',189,'9.7').
et_source_location('et_ocs_192_2026',189,pages([42])).
et_specification('et_ocs_192_2026',189,'windows_server_azure_security','documented_item','9.7. A prestação do serviço de garantia de atualização e a vigência do licenciamento perpétuo deverão ter início a partir da data de assinatura do contrato ou em 27/05/2026, prevalecendo a data que ocorrer por último, considerando que:').
et_provenance('c192_2026_et_00189','et_ocs_192_2026',paragraphs([189])).
et_provenance_page('c192_2026_et_00189','et_ocs_192_2026',pages([42])).
et_clause_scope('c192_2026_et_00189','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00190','ET 9.7.1','9.7.1. Para o licenciamento mínimo, a contratada deve fornecer os produtos no início do contrato, com validade para os 36 meses de vigência;').
clause_of('c192_2026_et_00190','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',190,'9.7.1. Para o licenciamento mínimo, a contratada deve fornecer os produtos no início do contrato, com validade para os 36 meses de vigência;').
et_source_item('et_ocs_192_2026',190,'9.7.1').
et_source_location('et_ocs_192_2026',190,pages([42])).
et_specification('et_ocs_192_2026',190,'windows_server_azure_security','documented_item','9.7.1. Para o licenciamento mínimo, a contratada deve fornecer os produtos no início do contrato, com validade para os 36 meses de vigência;').
et_provenance('c192_2026_et_00190','et_ocs_192_2026',paragraphs([190])).
et_provenance_page('c192_2026_et_00190','et_ocs_192_2026',pages([42])).
et_clause_scope('c192_2026_et_00190','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00191','ET 9.7.2','9.7.2. Caso haja necessidade de licenciamento do quantitativo adicional (eventual), em todo ou em parte, este poderá ser solicitado no início do contrato, no segundo ou no terceiro ano de vigência;').
clause_of('c192_2026_et_00191','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',191,'9.7.2. Caso haja necessidade de licenciamento do quantitativo adicional (eventual), em todo ou em parte, este poderá ser solicitado no início do contrato, no segundo ou no terceiro ano de vigência;').
et_source_item('et_ocs_192_2026',191,'9.7.2').
et_source_location('et_ocs_192_2026',191,pages([42])).
et_specification('et_ocs_192_2026',191,'windows_server_azure_security','documented_item','9.7.2. Caso haja necessidade de licenciamento do quantitativo adicional (eventual), em todo ou em parte, este poderá ser solicitado no início do contrato, no segundo ou no terceiro ano de vigência;').
et_provenance('c192_2026_et_00191','et_ocs_192_2026',paragraphs([191])).
et_provenance_page('c192_2026_et_00191','et_ocs_192_2026',pages([42])).
et_clause_scope('c192_2026_et_00191','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00192','ET 1.5.1.1','1.5.1.1. Também poderão ser adquiridas licenças adicionais ao longo da execução do contrato, por meio de True-Ups, conforme itens 6 a 11 da Tabela 1 - Lista de Produtos da contratação.').
clause_of('c192_2026_et_00192','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',192,'1.5.1.1. Também poderão ser adquiridas licenças adicionais ao longo da execução do contrato, por meio de True-Ups, conforme itens 6 a 11 da Tabela 1 - Lista de Produtos da contratação.').
et_source_item('et_ocs_192_2026',192,'1.5.1.1').
et_source_location('et_ocs_192_2026',192,pages([42])).
et_specification('et_ocs_192_2026',192,'windows_server_azure_security','documented_item','1.5.1.1. Também poderão ser adquiridas licenças adicionais ao longo da execução do contrato, por meio de True-Ups, conforme itens 6 a 11 da Tabela 1 - Lista de Produtos da contratação.').
et_provenance('c192_2026_et_00192','et_ocs_192_2026',paragraphs([192])).
et_provenance_page('c192_2026_et_00192','et_ocs_192_2026',pages([42])).
et_clause_scope('c192_2026_et_00192','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00193','ET 9.7.3','9.7.3. A CONTRATADA deve ativar os licenciamentos junto à Microsoft em até 10 dias corridos, contados da solicitação do BNDES;').
clause_of('c192_2026_et_00193','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',193,'9.7.3. A CONTRATADA deve ativar os licenciamentos junto à Microsoft em até 10 dias corridos, contados da solicitação do BNDES;').
et_source_item('et_ocs_192_2026',193,'9.7.3').
et_source_location('et_ocs_192_2026',193,pages([42])).
et_specification('et_ocs_192_2026',193,'windows_server_azure_security','documented_item','9.7.3. A CONTRATADA deve ativar os licenciamentos junto à Microsoft em até 10 dias corridos, contados da solicitação do BNDES;').
et_provenance('c192_2026_et_00193','et_ocs_192_2026',paragraphs([193])).
et_provenance_page('c192_2026_et_00193','et_ocs_192_2026',pages([42])).
et_clause_scope('c192_2026_et_00193','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00194','ET 9.7.4','9.7.4. Após a ativação do serviço, no início do contrato ou nos anos subsequentes, caso haja necessidade de licenciamento adicional (eventual), a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar à CONTRATADA as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente às quantidades ativadas.').
clause_of('c192_2026_et_00194','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',194,'9.7.4. Após a ativação do serviço, no início do contrato ou nos anos subsequentes, caso haja necessidade de licenciamento adicional (eventual), a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar à CONTRATADA as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente às quantidades ativadas.').
et_source_item('et_ocs_192_2026',194,'9.7.4').
et_source_location('et_ocs_192_2026',194,pages([42])).
et_specification('et_ocs_192_2026',194,'windows_server_azure_security','documented_item','9.7.4. Após a ativação do serviço, no início do contrato ou nos anos subsequentes, caso haja necessidade de licenciamento adicional (eventual), a Comissão de Recebimento emitirá o Termo de Recebimento Provisório referente às quantidades ativadas. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar à CONTRATADA as correções que se fizerem necessárias. Após a verificação da conformidade do serviço, será emitido o Termo de Recebimento Definitivo referente às quantidades ativadas.').
et_provenance('c192_2026_et_00194','et_ocs_192_2026',paragraphs([194])).
et_provenance_page('c192_2026_et_00194','et_ocs_192_2026',pages([42])).
et_clause_scope('c192_2026_et_00194','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00195','ET 9.8','9.8. O BNDES reserva-se à prerrogativa, a seu exclusivo critério, de proceder à validação diretamente junto à Microsoft de quaisquer informações apresentadas pela CONTRATADA, para fins de comprovação do fornecimento dos itens objeto deste contrato cujo atendimento dependa da fabricante.').
clause_of('c192_2026_et_00195','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',195,'9.8. O BNDES reserva-se à prerrogativa, a seu exclusivo critério, de proceder à validação diretamente junto à Microsoft de quaisquer informações apresentadas pela CONTRATADA, para fins de comprovação do fornecimento dos itens objeto deste contrato cujo atendimento dependa da fabricante.').
et_source_item('et_ocs_192_2026',195,'9.8').
et_source_location('et_ocs_192_2026',195,pages([42])).
et_specification('et_ocs_192_2026',195,'windows_server_azure_security','documented_item','9.8. O BNDES reserva-se à prerrogativa, a seu exclusivo critério, de proceder à validação diretamente junto à Microsoft de quaisquer informações apresentadas pela CONTRATADA, para fins de comprovação do fornecimento dos itens objeto deste contrato cujo atendimento dependa da fabricante.').
et_provenance('c192_2026_et_00195','et_ocs_192_2026',paragraphs([195])).
et_provenance_page('c192_2026_et_00195','et_ocs_192_2026',pages([42])).
et_clause_scope('c192_2026_et_00195','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00196','ET 9.8.1','9.8.1. Caso o BNDES julgue que as consultas na interface da conta de cliente do sistema online de licenciamento da fabricante não sejam suficientes para comprovar, inequivocamente, a propriedade, natureza, quantidade, vigência ou a efetiva ativação dos itens contratados junto à fabricante, poderá exigir, e a CONTRATADA deverá providenciar, Declaração Formal da fabricante ratificando as informações necessárias. Tal comprovação é exigível a cada período anual de vigência em que houver licenciamento, ou a qualquer momento que o BNDES julgar necessário.').
clause_of('c192_2026_et_00196','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',196,'9.8.1. Caso o BNDES julgue que as consultas na interface da conta de cliente do sistema online de licenciamento da fabricante não sejam suficientes para comprovar, inequivocamente, a propriedade, natureza, quantidade, vigência ou a efetiva ativação dos itens contratados junto à fabricante, poderá exigir, e a CONTRATADA deverá providenciar, Declaração Formal da fabricante ratificando as informações necessárias. Tal comprovação é exigível a cada período anual de vigência em que houver licenciamento, ou a qualquer momento que o BNDES julgar necessário.').
et_source_item('et_ocs_192_2026',196,'9.8.1').
et_source_location('et_ocs_192_2026',196,pages([43])).
et_specification('et_ocs_192_2026',196,'windows_server_azure_security','documented_item','9.8.1. Caso o BNDES julgue que as consultas na interface da conta de cliente do sistema online de licenciamento da fabricante não sejam suficientes para comprovar, inequivocamente, a propriedade, natureza, quantidade, vigência ou a efetiva ativação dos itens contratados junto à fabricante, poderá exigir, e a CONTRATADA deverá providenciar, Declaração Formal da fabricante ratificando as informações necessárias. Tal comprovação é exigível a cada período anual de vigência em que houver licenciamento, ou a qualquer momento que o BNDES julgar necessário.').
et_provenance('c192_2026_et_00196','et_ocs_192_2026',paragraphs([196])).
et_provenance_page('c192_2026_et_00196','et_ocs_192_2026',pages([43])).
et_clause_scope('c192_2026_et_00196','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00197','ET 9.9','9.9. O quantitativo adicional (eventual) a ser contratado no todo ou em parte no modelo de licenciamento perpétuo deve ser definido e informado pelo BNDES, se couber, no início de cada período anual.').
clause_of('c192_2026_et_00197','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',197,'9.9. O quantitativo adicional (eventual) a ser contratado no todo ou em parte no modelo de licenciamento perpétuo deve ser definido e informado pelo BNDES, se couber, no início de cada período anual.').
et_source_item('et_ocs_192_2026',197,'9.9').
et_source_location('et_ocs_192_2026',197,pages([43])).
et_specification('et_ocs_192_2026',197,'windows_server_azure_security','documented_item','9.9. O quantitativo adicional (eventual) a ser contratado no todo ou em parte no modelo de licenciamento perpétuo deve ser definido e informado pelo BNDES, se couber, no início de cada período anual.').
et_provenance('c192_2026_et_00197','et_ocs_192_2026',paragraphs([197])).
et_provenance_page('c192_2026_et_00197','et_ocs_192_2026',pages([43])).
et_clause_scope('c192_2026_et_00197','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00198','ET 9.10','9.10. O BNDES pode optar por não licenciar o quantitativo adicional (eventual) ou parte dele durante a vigência contratual.').
clause_of('c192_2026_et_00198','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',198,'9.10. O BNDES pode optar por não licenciar o quantitativo adicional (eventual) ou parte dele durante a vigência contratual.').
et_source_item('et_ocs_192_2026',198,'9.10').
et_source_location('et_ocs_192_2026',198,pages([43])).
et_specification('et_ocs_192_2026',198,'windows_server_azure_security','documented_item','9.10. O BNDES pode optar por não licenciar o quantitativo adicional (eventual) ou parte dele durante a vigência contratual.').
et_provenance('c192_2026_et_00198','et_ocs_192_2026',paragraphs([198])).
et_provenance_page('c192_2026_et_00198','et_ocs_192_2026',pages([43])).
et_clause_scope('c192_2026_et_00198','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00199','ET 9.11','9.11. A CONTRATADA deve comprovar a condição de Government Partner da Microsoft ao longo de toda a execução do contrato, ficando a critério do BNDES a comprovação junto à Microsoft.').
clause_of('c192_2026_et_00199','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',199,'9.11. A CONTRATADA deve comprovar a condição de Government Partner da Microsoft ao longo de toda a execução do contrato, ficando a critério do BNDES a comprovação junto à Microsoft.').
et_source_item('et_ocs_192_2026',199,'9.11').
et_source_location('et_ocs_192_2026',199,pages([43])).
et_specification('et_ocs_192_2026',199,'windows_server_azure_security','documented_item','9.11. A CONTRATADA deve comprovar a condição de Government Partner da Microsoft ao longo de toda a execução do contrato, ficando a critério do BNDES a comprovação junto à Microsoft.').
et_provenance('c192_2026_et_00199','et_ocs_192_2026',paragraphs([199])).
et_provenance_page('c192_2026_et_00199','et_ocs_192_2026',pages([43])).
et_clause_scope('c192_2026_et_00199','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00200','ET 10','10. VIGÊNCIA').
clause_of('c192_2026_et_00200','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',200,'10. VIGÊNCIA').
et_source_item('et_ocs_192_2026',200,'10').
et_source_location('et_ocs_192_2026',200,pages([43])).
et_specification('et_ocs_192_2026',200,'windows_server_azure_security','documented_item','10. VIGÊNCIA').
et_provenance('c192_2026_et_00200','et_ocs_192_2026',paragraphs([200])).
et_provenance_page('c192_2026_et_00200','et_ocs_192_2026',pages([43])).
et_clause_scope('c192_2026_et_00200','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00201','ET 10.1','10.1. O CONTRATO a ser celebrado com a vencedora do certame terá a vigência de 36 (trinta e seis) meses, contados da assinatura do contrato ou de 27/05/2026, prevalecendo a data que ocorrer por último.').
clause_of('c192_2026_et_00201','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',201,'10.1. O CONTRATO a ser celebrado com a vencedora do certame terá a vigência de 36 (trinta e seis) meses, contados da assinatura do contrato ou de 27/05/2026, prevalecendo a data que ocorrer por último.').
et_source_item('et_ocs_192_2026',201,'10.1').
et_source_location('et_ocs_192_2026',201,pages([43])).
et_specification('et_ocs_192_2026',201,'windows_server_azure_security','documented_item','10.1. O CONTRATO a ser celebrado com a vencedora do certame terá a vigência de 36 (trinta e seis) meses, contados da assinatura do contrato ou de 27/05/2026, prevalecendo a data que ocorrer por último.').
et_provenance('c192_2026_et_00201','et_ocs_192_2026',paragraphs([201])).
et_provenance_page('c192_2026_et_00201','et_ocs_192_2026',pages([43])).
et_clause_scope('c192_2026_et_00201','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00202','ET 10.1.1','10.1.1. Após esse período, caso seja configurada a hipótese prevista no inciso II do art. 71 da Lei nº 13.303/2016, sem prejuízo de eventuais alterações legislativas posteriores, ou conforme a legislação vigente à época da prorrogação que venha a disciplinar a matéria, o BNDES poderá, de forma devidamente justificada, prorrogar o contrato por até mais 36 (trinta e seis) meses, mediante a concordância da CONTRATADA.').
clause_of('c192_2026_et_00202','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',202,'10.1.1. Após esse período, caso seja configurada a hipótese prevista no inciso II do art. 71 da Lei nº 13.303/2016, sem prejuízo de eventuais alterações legislativas posteriores, ou conforme a legislação vigente à época da prorrogação que venha a disciplinar a matéria, o BNDES poderá, de forma devidamente justificada, prorrogar o contrato por até mais 36 (trinta e seis) meses, mediante a concordância da CONTRATADA.').
et_source_item('et_ocs_192_2026',202,'10.1.1').
et_source_location('et_ocs_192_2026',202,pages([43])).
et_specification('et_ocs_192_2026',202,'windows_server_azure_security','documented_item','10.1.1. Após esse período, caso seja configurada a hipótese prevista no inciso II do art. 71 da Lei nº 13.303/2016, sem prejuízo de eventuais alterações legislativas posteriores, ou conforme a legislação vigente à época da prorrogação que venha a disciplinar a matéria, o BNDES poderá, de forma devidamente justificada, prorrogar o contrato por até mais 36 (trinta e seis) meses, mediante a concordância da CONTRATADA.').
et_provenance('c192_2026_et_00202','et_ocs_192_2026',paragraphs([202])).
et_provenance_page('c192_2026_et_00202','et_ocs_192_2026',pages([43])).
et_clause_scope('c192_2026_et_00202','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00203','ET 11','11. CONDIÇÕES DE PAGAMENTO').
clause_of('c192_2026_et_00203','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',203,'11. CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_192_2026',203,'11').
et_source_location('et_ocs_192_2026',203,pages([43])).
et_specification('et_ocs_192_2026',203,'windows_server_azure_security','documented_item','11. CONDIÇÕES DE PAGAMENTO').
et_provenance('c192_2026_et_00203','et_ocs_192_2026',paragraphs([203])).
et_provenance_page('c192_2026_et_00203','et_ocs_192_2026',pages([43])).
et_clause_scope('c192_2026_et_00203','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00204','ET 11.1','11.1. O BNDES efetuará o pagamento referente aos licenciamentos CIS Suite e de Software Assurance contratados em três parcelas anuais, conforme abaixo:').
clause_of('c192_2026_et_00204','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',204,'11.1. O BNDES efetuará o pagamento referente aos licenciamentos CIS Suite e de Software Assurance contratados em três parcelas anuais, conforme abaixo:').
et_source_item('et_ocs_192_2026',204,'11.1').
et_source_location('et_ocs_192_2026',204,pages([43])).
et_specification('et_ocs_192_2026',204,'windows_server_azure_security','documented_item','11.1. O BNDES efetuará o pagamento referente aos licenciamentos CIS Suite e de Software Assurance contratados em três parcelas anuais, conforme abaixo:').
et_provenance('c192_2026_et_00204','et_ocs_192_2026',paragraphs([204])).
et_provenance_page('c192_2026_et_00204','et_ocs_192_2026',pages([43])).
et_clause_scope('c192_2026_et_00204','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00205','ET 11.1.1','11.1.1. Primeiro ano: Mediante comprovação de que a CONTRATADA firmou o licenciamento mínimo junto à fabricante em favor do BNDES para prestação dos 36 meses de contrato, após emissão de Termo de Recebimento – Primeiro Período emitido pelo BNDES;').
clause_of('c192_2026_et_00205','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',205,'11.1.1. Primeiro ano: Mediante comprovação de que a CONTRATADA firmou o licenciamento mínimo junto à fabricante em favor do BNDES para prestação dos 36 meses de contrato, após emissão de Termo de Recebimento – Primeiro Período emitido pelo BNDES;').
et_source_item('et_ocs_192_2026',205,'11.1.1').
et_source_location('et_ocs_192_2026',205,pages([43])).
et_specification('et_ocs_192_2026',205,'windows_server_azure_security','documented_item','11.1.1. Primeiro ano: Mediante comprovação de que a CONTRATADA firmou o licenciamento mínimo junto à fabricante em favor do BNDES para prestação dos 36 meses de contrato, após emissão de Termo de Recebimento – Primeiro Período emitido pelo BNDES;').
et_provenance('c192_2026_et_00205','et_ocs_192_2026',paragraphs([205])).
et_provenance_page('c192_2026_et_00205','et_ocs_192_2026',pages([43])).
et_clause_scope('c192_2026_et_00205','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00206','ET 11.1.2','11.1.2. Segundo ano: Mediante comprovação de que a CONTRATADA firmou o licenciamento junto à fabricante em favor do BNDES, caso haja solicitação de').
clause_of('c192_2026_et_00206','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',206,'11.1.2. Segundo ano: Mediante comprovação de que a CONTRATADA firmou o licenciamento junto à fabricante em favor do BNDES, caso haja solicitação de').
et_source_item('et_ocs_192_2026',206,'11.1.2').
et_source_location('et_ocs_192_2026',206,pages([43])).
et_specification('et_ocs_192_2026',206,'windows_server_azure_security','documented_item','11.1.2. Segundo ano: Mediante comprovação de que a CONTRATADA firmou o licenciamento junto à fabricante em favor do BNDES, caso haja solicitação de').
et_provenance('c192_2026_et_00206','et_ocs_192_2026',paragraphs([206])).
et_provenance_page('c192_2026_et_00206','et_ocs_192_2026',pages([43])).
et_clause_scope('c192_2026_et_00206','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00207','ET 11.1.2','licenças adicionais, após emissão de Termo de Recebimento – Segundo Período emitido pelo BNDES;').
clause_of('c192_2026_et_00207','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',207,'licenças adicionais, após emissão de Termo de Recebimento – Segundo Período emitido pelo BNDES;').
et_source_item('et_ocs_192_2026',207,'pagina_44').
et_source_location('et_ocs_192_2026',207,pages([44])).
et_specification('et_ocs_192_2026',207,'windows_server_azure_security','documented_item','licenças adicionais, após emissão de Termo de Recebimento – Segundo Período emitido pelo BNDES;').
et_provenance('c192_2026_et_00207','et_ocs_192_2026',paragraphs([207])).
et_provenance_page('c192_2026_et_00207','et_ocs_192_2026',pages([44])).
et_clause_scope('c192_2026_et_00207','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00208','ET 11.1.3','11.1.3. Terceiro ano: Mediante comprovação de que a CONTRATADA firmou o licenciamento junto à fabricante em favor do BNDES, caso haja solicitação de licenças adicionais, após emissão de Termo de Recebimento – Terceiro Período emitido pelo BNDES.').
clause_of('c192_2026_et_00208','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',208,'11.1.3. Terceiro ano: Mediante comprovação de que a CONTRATADA firmou o licenciamento junto à fabricante em favor do BNDES, caso haja solicitação de licenças adicionais, após emissão de Termo de Recebimento – Terceiro Período emitido pelo BNDES.').
et_source_item('et_ocs_192_2026',208,'11.1.3').
et_source_location('et_ocs_192_2026',208,pages([44])).
et_specification('et_ocs_192_2026',208,'windows_server_azure_security','documented_item','11.1.3. Terceiro ano: Mediante comprovação de que a CONTRATADA firmou o licenciamento junto à fabricante em favor do BNDES, caso haja solicitação de licenças adicionais, após emissão de Termo de Recebimento – Terceiro Período emitido pelo BNDES.').
et_provenance('c192_2026_et_00208','et_ocs_192_2026',paragraphs([208])).
et_provenance_page('c192_2026_et_00208','et_ocs_192_2026',pages([44])).
et_clause_scope('c192_2026_et_00208','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00209','ET 11.2','11.2. As licenças adicionais adquiridas por meio de True-Ups, fora do pagamento anual, serão faturadas de forma à vista, em parcela única, mediante comprovação de que a CONTRATADA firmou o licenciamento junto à fabricante em favor do BNDES.').
clause_of('c192_2026_et_00209','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',209,'11.2. As licenças adicionais adquiridas por meio de True-Ups, fora do pagamento anual, serão faturadas de forma à vista, em parcela única, mediante comprovação de que a CONTRATADA firmou o licenciamento junto à fabricante em favor do BNDES.').
et_source_item('et_ocs_192_2026',209,'11.2').
et_source_location('et_ocs_192_2026',209,pages([44])).
et_specification('et_ocs_192_2026',209,'windows_server_azure_security','documented_item','11.2. As licenças adicionais adquiridas por meio de True-Ups, fora do pagamento anual, serão faturadas de forma à vista, em parcela única, mediante comprovação de que a CONTRATADA firmou o licenciamento junto à fabricante em favor do BNDES.').
et_provenance('c192_2026_et_00209','et_ocs_192_2026',paragraphs([209])).
et_provenance_page('c192_2026_et_00209','et_ocs_192_2026',pages([44])).
et_clause_scope('c192_2026_et_00209','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00210','ET 11.3','11.3. O valor correspondente ao Azure Prepayment – Crédito Azure será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor de prestação do serviço cobrados proporcionalmente ao utilizado (PAYG);').
clause_of('c192_2026_et_00210','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',210,'11.3. O valor correspondente ao Azure Prepayment – Crédito Azure será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor de prestação do serviço cobrados proporcionalmente ao utilizado (PAYG);').
et_source_item('et_ocs_192_2026',210,'11.3').
et_source_location('et_ocs_192_2026',210,pages([44])).
et_specification('et_ocs_192_2026',210,'windows_server_azure_security','documented_item','11.3. O valor correspondente ao Azure Prepayment – Crédito Azure será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor de prestação do serviço cobrados proporcionalmente ao utilizado (PAYG);').
et_provenance('c192_2026_et_00210','et_ocs_192_2026',paragraphs([210])).
et_provenance_page('c192_2026_et_00210','et_ocs_192_2026',pages([44])).
et_clause_scope('c192_2026_et_00210','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00211','ET 11.4','11.4. Após a emissão do “Termo de Recebimento da Instalação” pela Comissão de Recebimento do BNDES, nos termos do item 9.4, será pago o valor referente aos Serviços de Instalação e configuração que tenham sido realizados, constantes do referido termo, em até 10 (dez) dias úteis, após a apresentação da Nota Fiscal/Fatura do serviço.').
clause_of('c192_2026_et_00211','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',211,'11.4. Após a emissão do “Termo de Recebimento da Instalação” pela Comissão de Recebimento do BNDES, nos termos do item 9.4, será pago o valor referente aos Serviços de Instalação e configuração que tenham sido realizados, constantes do referido termo, em até 10 (dez) dias úteis, após a apresentação da Nota Fiscal/Fatura do serviço.').
et_source_item('et_ocs_192_2026',211,'11.4').
et_source_location('et_ocs_192_2026',211,pages([44])).
et_specification('et_ocs_192_2026',211,'windows_server_azure_security','documented_item','11.4. Após a emissão do “Termo de Recebimento da Instalação” pela Comissão de Recebimento do BNDES, nos termos do item 9.4, será pago o valor referente aos Serviços de Instalação e configuração que tenham sido realizados, constantes do referido termo, em até 10 (dez) dias úteis, após a apresentação da Nota Fiscal/Fatura do serviço.').
et_provenance('c192_2026_et_00211','et_ocs_192_2026',paragraphs([211])).
et_provenance_page('c192_2026_et_00211','et_ocs_192_2026',pages([44])).
et_clause_scope('c192_2026_et_00211','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00212','ET 11.5','11.5. Após a emissão do “Termo de Recebimento do Treinamento” pela Comissão de Recebimento do BNDES, nos termos do item 9.5, será pago o valor global referente ao serviço de treinamento em até 10 (dez) dias úteis, após a apresentação da Nota Fiscal/Fatura do serviço.').
clause_of('c192_2026_et_00212','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',212,'11.5. Após a emissão do “Termo de Recebimento do Treinamento” pela Comissão de Recebimento do BNDES, nos termos do item 9.5, será pago o valor global referente ao serviço de treinamento em até 10 (dez) dias úteis, após a apresentação da Nota Fiscal/Fatura do serviço.').
et_source_item('et_ocs_192_2026',212,'11.5').
et_source_location('et_ocs_192_2026',212,pages([44])).
et_specification('et_ocs_192_2026',212,'windows_server_azure_security','documented_item','11.5. Após a emissão do “Termo de Recebimento do Treinamento” pela Comissão de Recebimento do BNDES, nos termos do item 9.5, será pago o valor global referente ao serviço de treinamento em até 10 (dez) dias úteis, após a apresentação da Nota Fiscal/Fatura do serviço.').
et_provenance('c192_2026_et_00212','et_ocs_192_2026',paragraphs([212])).
et_provenance_page('c192_2026_et_00212','et_ocs_192_2026',pages([44])).
et_clause_scope('c192_2026_et_00212','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00213','ET 11.6','11.6. Serão observados os seguintes procedimentos e prazos relativos ao pagamento dos serviços de suporte técnico contratados:').
clause_of('c192_2026_et_00213','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',213,'11.6. Serão observados os seguintes procedimentos e prazos relativos ao pagamento dos serviços de suporte técnico contratados:').
et_source_item('et_ocs_192_2026',213,'11.6').
et_source_location('et_ocs_192_2026',213,pages([44])).
et_specification('et_ocs_192_2026',213,'windows_server_azure_security','documented_item','11.6. Serão observados os seguintes procedimentos e prazos relativos ao pagamento dos serviços de suporte técnico contratados:').
et_provenance('c192_2026_et_00213','et_ocs_192_2026',paragraphs([213])).
et_provenance_page('c192_2026_et_00213','et_ocs_192_2026',pages([44])).
et_clause_scope('c192_2026_et_00213','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00214','ET 11.6.1','11.6.1. O valor correspondente ao serviço de suporte técnico será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do Contrato na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e último meses de prestação do serviço cobrados proporcionalmente ao tempo utilizado;').
clause_of('c192_2026_et_00214','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',214,'11.6.1. O valor correspondente ao serviço de suporte técnico será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do Contrato na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e último meses de prestação do serviço cobrados proporcionalmente ao tempo utilizado;').
et_source_item('et_ocs_192_2026',214,'11.6.1').
et_source_location('et_ocs_192_2026',214,pages([44])).
et_specification('et_ocs_192_2026',214,'windows_server_azure_security','documented_item','11.6.1. O valor correspondente ao serviço de suporte técnico será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do Contrato na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e último meses de prestação do serviço cobrados proporcionalmente ao tempo utilizado;').
et_provenance('c192_2026_et_00214','et_ocs_192_2026',paragraphs([214])).
et_provenance_page('c192_2026_et_00214','et_ocs_192_2026',pages([44])).
et_clause_scope('c192_2026_et_00214','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00215','ET 11.7','11.7. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico, este deverá ser encaminhado ao protocolo do BNDES para o devido registro de recebimento;').
clause_of('c192_2026_et_00215','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',215,'11.7. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico, este deverá ser encaminhado ao protocolo do BNDES para o devido registro de recebimento;').
et_source_item('et_ocs_192_2026',215,'11.7').
et_source_location('et_ocs_192_2026',215,pages([44])).
et_specification('et_ocs_192_2026',215,'windows_server_azure_security','documented_item','11.7. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico, este deverá ser encaminhado ao protocolo do BNDES para o devido registro de recebimento;').
et_provenance('c192_2026_et_00215','et_ocs_192_2026',paragraphs([215])).
et_provenance_page('c192_2026_et_00215','et_ocs_192_2026',pages([44])).
et_clause_scope('c192_2026_et_00215','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00216','ET 11.8','11.8. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, a CONTRATADA deverá emitir novo documento de').
clause_of('c192_2026_et_00216','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',216,'11.8. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, a CONTRATADA deverá emitir novo documento de').
et_source_item('et_ocs_192_2026',216,'11.8').
et_source_location('et_ocs_192_2026',216,pages([44])).
et_specification('et_ocs_192_2026',216,'windows_server_azure_security','documented_item','11.8. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, a CONTRATADA deverá emitir novo documento de').
et_provenance('c192_2026_et_00216','et_ocs_192_2026',paragraphs([216])).
et_provenance_page('c192_2026_et_00216','et_ocs_192_2026',pages([44])).
et_clause_scope('c192_2026_et_00216','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00217','ET 11.8','cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c192_2026_et_00217','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',217,'cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_192_2026',217,'pagina_45').
et_source_location('et_ocs_192_2026',217,pages([45])).
et_specification('et_ocs_192_2026',217,'windows_server_azure_security','documented_item','cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_provenance('c192_2026_et_00217','et_ocs_192_2026',paragraphs([217])).
et_provenance_page('c192_2026_et_00217','et_ocs_192_2026',pages([45])).
et_clause_scope('c192_2026_et_00217','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00218','ET 11.9','11.9. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
clause_of('c192_2026_et_00218','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',218,'11.9. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
et_source_item('et_ocs_192_2026',218,'11.9').
et_source_location('et_ocs_192_2026',218,pages([45])).
et_specification('et_ocs_192_2026',218,'windows_server_azure_security','documented_item','11.9. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
et_provenance('c192_2026_et_00218','et_ocs_192_2026',paragraphs([218])).
et_provenance_page('c192_2026_et_00218','et_ocs_192_2026',pages([45])).
et_clause_scope('c192_2026_et_00218','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00219','ET 11.10','11.10. Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA.').
clause_of('c192_2026_et_00219','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',219,'11.10. Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA.').
et_source_item('et_ocs_192_2026',219,'11.10').
et_source_location('et_ocs_192_2026',219,pages([45])).
et_specification('et_ocs_192_2026',219,'windows_server_azure_security','documented_item','11.10. Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA.').
et_provenance('c192_2026_et_00219','et_ocs_192_2026',paragraphs([219])).
et_provenance_page('c192_2026_et_00219','et_ocs_192_2026',pages([45])).
et_clause_scope('c192_2026_et_00219','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00220','ET 11.11','11.11. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
clause_of('c192_2026_et_00220','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',220,'11.11. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
et_source_item('et_ocs_192_2026',220,'11.11').
et_source_location('et_ocs_192_2026',220,pages([45])).
et_specification('et_ocs_192_2026',220,'windows_server_azure_security','documented_item','11.11. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
et_provenance('c192_2026_et_00220','et_ocs_192_2026',paragraphs([220])).
et_provenance_page('c192_2026_et_00220','et_ocs_192_2026',pages([45])).
et_clause_scope('c192_2026_et_00220','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00221','ET 12','12. ACORDO DE NÍVEIS DE SERVIÇOS E AJUSTES DE PAGAMENTO').
clause_of('c192_2026_et_00221','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',221,'12. ACORDO DE NÍVEIS DE SERVIÇOS E AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_192_2026',221,'12').
et_source_location('et_ocs_192_2026',221,pages([45])).
et_specification('et_ocs_192_2026',221,'windows_server_azure_security','documented_item','12. ACORDO DE NÍVEIS DE SERVIÇOS E AJUSTES DE PAGAMENTO').
et_provenance('c192_2026_et_00221','et_ocs_192_2026',paragraphs([221])).
et_provenance_page('c192_2026_et_00221','et_ocs_192_2026',pages([45])).
et_clause_scope('c192_2026_et_00221','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00222','ET 12.1','12.1. Os ajustes de pagamento estabelecidos neste item serão comunicados pelo BNDES à CONTRATADA juntamente com o(s) respectivo(s) Termo(s) de Recebimento.').
clause_of('c192_2026_et_00222','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',222,'12.1. Os ajustes de pagamento estabelecidos neste item serão comunicados pelo BNDES à CONTRATADA juntamente com o(s) respectivo(s) Termo(s) de Recebimento.').
et_source_item('et_ocs_192_2026',222,'12.1').
et_source_location('et_ocs_192_2026',222,pages([45])).
et_specification('et_ocs_192_2026',222,'windows_server_azure_security','documented_item','12.1. Os ajustes de pagamento estabelecidos neste item serão comunicados pelo BNDES à CONTRATADA juntamente com o(s) respectivo(s) Termo(s) de Recebimento.').
et_provenance('c192_2026_et_00222','et_ocs_192_2026',paragraphs([222])).
et_provenance_page('c192_2026_et_00222','et_ocs_192_2026',pages([45])).
et_clause_scope('c192_2026_et_00222','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00223','ET 12.2','12.2. Na hipótese de atraso no fornecimento das licenças para o primeiro ano de contrato, conforme estabelecidos no item 9.7.3, e por dia de atraso no fornecimento de licenças adicionais, se houver, para os anos subsequentes, será aplicado ajuste nos pagamentos de 0,2% (dois décimos por cento) do valor anual por dia corrido de atraso. Este desconto estará limitado a 10% do valor anual. Ultrapassado este limite a CONTRATADA estará sujeita às penalidades descritas na seção 13.').
clause_of('c192_2026_et_00223','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',223,'12.2. Na hipótese de atraso no fornecimento das licenças para o primeiro ano de contrato, conforme estabelecidos no item 9.7.3, e por dia de atraso no fornecimento de licenças adicionais, se houver, para os anos subsequentes, será aplicado ajuste nos pagamentos de 0,2% (dois décimos por cento) do valor anual por dia corrido de atraso. Este desconto estará limitado a 10% do valor anual. Ultrapassado este limite a CONTRATADA estará sujeita às penalidades descritas na seção 13.').
et_source_item('et_ocs_192_2026',223,'12.2').
et_source_location('et_ocs_192_2026',223,pages([45])).
et_specification('et_ocs_192_2026',223,'windows_server_azure_security','documented_item','12.2. Na hipótese de atraso no fornecimento das licenças para o primeiro ano de contrato, conforme estabelecidos no item 9.7.3, e por dia de atraso no fornecimento de licenças adicionais, se houver, para os anos subsequentes, será aplicado ajuste nos pagamentos de 0,2% (dois décimos por cento) do valor anual por dia corrido de atraso. Este desconto estará limitado a 10% do valor anual. Ultrapassado este limite a CONTRATADA estará sujeita às penalidades descritas na seção 13.').
et_provenance('c192_2026_et_00223','et_ocs_192_2026',paragraphs([223])).
et_provenance_page('c192_2026_et_00223','et_ocs_192_2026',pages([45])).
et_clause_scope('c192_2026_et_00223','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00224','ET 12.3','12.3. Os ajustes de pagamento estabelecidos dessa seção poderão ser efetuados na fatura que corresponde à competência imediatamente posterior àquela da ocorrência de violação ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último ano de vigência do Contrato de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro (pagamento de boleto bancário, transferência para conta ou outra forma que o BNDES informar).').
clause_of('c192_2026_et_00224','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',224,'12.3. Os ajustes de pagamento estabelecidos dessa seção poderão ser efetuados na fatura que corresponde à competência imediatamente posterior àquela da ocorrência de violação ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último ano de vigência do Contrato de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro (pagamento de boleto bancário, transferência para conta ou outra forma que o BNDES informar).').
et_source_item('et_ocs_192_2026',224,'12.3').
et_source_location('et_ocs_192_2026',224,pages([45])).
et_specification('et_ocs_192_2026',224,'windows_server_azure_security','documented_item','12.3. Os ajustes de pagamento estabelecidos dessa seção poderão ser efetuados na fatura que corresponde à competência imediatamente posterior àquela da ocorrência de violação ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último ano de vigência do Contrato de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro (pagamento de boleto bancário, transferência para conta ou outra forma que o BNDES informar).').
et_provenance('c192_2026_et_00224','et_ocs_192_2026',paragraphs([224])).
et_provenance_page('c192_2026_et_00224','et_ocs_192_2026',pages([45])).
et_clause_scope('c192_2026_et_00224','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00225','ET 12.4','12.4. Na hipótese de atraso na conclusão dos serviços de instalação e configuração ou de início do treinamento, conforme estabelecidos nos itens 4.1 e 5.1, será aplicado ajuste no pagamento de 1% (um por cento) do valor do serviço por dia corrido de atraso. Este desconto estará limitado a 20% do valor do serviço.').
clause_of('c192_2026_et_00225','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',225,'12.4. Na hipótese de atraso na conclusão dos serviços de instalação e configuração ou de início do treinamento, conforme estabelecidos nos itens 4.1 e 5.1, será aplicado ajuste no pagamento de 1% (um por cento) do valor do serviço por dia corrido de atraso. Este desconto estará limitado a 20% do valor do serviço.').
et_source_item('et_ocs_192_2026',225,'12.4').
et_source_location('et_ocs_192_2026',225,pages([45])).
et_specification('et_ocs_192_2026',225,'windows_server_azure_security','documented_item','12.4. Na hipótese de atraso na conclusão dos serviços de instalação e configuração ou de início do treinamento, conforme estabelecidos nos itens 4.1 e 5.1, será aplicado ajuste no pagamento de 1% (um por cento) do valor do serviço por dia corrido de atraso. Este desconto estará limitado a 20% do valor do serviço.').
et_provenance('c192_2026_et_00225','et_ocs_192_2026',paragraphs([225])).
et_provenance_page('c192_2026_et_00225','et_ocs_192_2026',pages([45])).
et_clause_scope('c192_2026_et_00225','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00226','ET 12.5','12.5. O descumprimento dos prazos de SLA do serviço de suporte, item 6.8, sujeitará à CONTRATADA à redução de 1% do valor da fatura mensal do serviço de Suporte Técnico por cada unidade de tempo que exceda os prazos especificados naquele item,').
clause_of('c192_2026_et_00226','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',226,'12.5. O descumprimento dos prazos de SLA do serviço de suporte, item 6.8, sujeitará à CONTRATADA à redução de 1% do valor da fatura mensal do serviço de Suporte Técnico por cada unidade de tempo que exceda os prazos especificados naquele item,').
et_source_item('et_ocs_192_2026',226,'12.5').
et_source_location('et_ocs_192_2026',226,pages([45])).
et_specification('et_ocs_192_2026',226,'windows_server_azure_security','documented_item','12.5. O descumprimento dos prazos de SLA do serviço de suporte, item 6.8, sujeitará à CONTRATADA à redução de 1% do valor da fatura mensal do serviço de Suporte Técnico por cada unidade de tempo que exceda os prazos especificados naquele item,').
et_provenance('c192_2026_et_00226','et_ocs_192_2026',paragraphs([226])).
et_provenance_page('c192_2026_et_00226','et_ocs_192_2026',pages([45])).
et_clause_scope('c192_2026_et_00226','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00227','ET 12.5','conforme tabela a seguir. Início de Tipo de chamado Ajuste de pagamento atendimento Manutenção Corretiva urgente Redução de 1% do valor da fatura Até 4 (quatro) Manutenção Corretiva normal mensal do serviço de Suporte horas corridas Problemas de operação e configuração Técnico por hora corrida de atraso Redução de 1% do valor da fatura Até 5 (cinco) Dúvidas e esclarecimentos menores mensal do serviço de Suporte dias úteis Técnico por dia útil de atraso Tabela 4 - Acordo de nível de serviço para início do atendimento').
clause_of('c192_2026_et_00227','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',227,'conforme tabela a seguir. Início de Tipo de chamado Ajuste de pagamento atendimento Manutenção Corretiva urgente Redução de 1% do valor da fatura Até 4 (quatro) Manutenção Corretiva normal mensal do serviço de Suporte horas corridas Problemas de operação e configuração Técnico por hora corrida de atraso Redução de 1% do valor da fatura Até 5 (cinco) Dúvidas e esclarecimentos menores mensal do serviço de Suporte dias úteis Técnico por dia útil de atraso Tabela 4 - Acordo de nível de serviço para início do atendimento').
et_source_item('et_ocs_192_2026',227,'pagina_46').
et_source_location('et_ocs_192_2026',227,pages([46])).
et_specification('et_ocs_192_2026',227,'windows_server_azure_security','documented_item','conforme tabela a seguir. Início de Tipo de chamado Ajuste de pagamento atendimento Manutenção Corretiva urgente Redução de 1% do valor da fatura Até 4 (quatro) Manutenção Corretiva normal mensal do serviço de Suporte horas corridas Problemas de operação e configuração Técnico por hora corrida de atraso Redução de 1% do valor da fatura Até 5 (cinco) Dúvidas e esclarecimentos menores mensal do serviço de Suporte dias úteis Técnico por dia útil de atraso Tabela 4 - Acordo de nível de serviço para início do atendimento').
et_provenance('c192_2026_et_00227','et_ocs_192_2026',paragraphs([227])).
et_provenance_page('c192_2026_et_00227','et_ocs_192_2026',pages([46])).
et_clause_scope('c192_2026_et_00227','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00228','ET 12.6','12.6. Os ajustes estabelecidos nessa seção serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
clause_of('c192_2026_et_00228','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',228,'12.6. Os ajustes estabelecidos nessa seção serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
et_source_item('et_ocs_192_2026',228,'12.6').
et_source_location('et_ocs_192_2026',228,pages([46])).
et_specification('et_ocs_192_2026',228,'windows_server_azure_security','documented_item','12.6. Os ajustes estabelecidos nessa seção serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
et_provenance('c192_2026_et_00228','et_ocs_192_2026',paragraphs([228])).
et_provenance_page('c192_2026_et_00228','et_ocs_192_2026',pages([46])).
et_clause_scope('c192_2026_et_00228','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00229','ET 12.7','12.7. Os prazos máximos estipulados no item 6.8 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
clause_of('c192_2026_et_00229','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',229,'12.7. Os prazos máximos estipulados no item 6.8 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_source_item('et_ocs_192_2026',229,'12.7').
et_source_location('et_ocs_192_2026',229,pages([46])).
et_specification('et_ocs_192_2026',229,'windows_server_azure_security','documented_item','12.7. Os prazos máximos estipulados no item 6.8 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_provenance('c192_2026_et_00229','et_ocs_192_2026',paragraphs([229])).
et_provenance_page('c192_2026_et_00229','et_ocs_192_2026',pages([46])).
et_clause_scope('c192_2026_et_00229','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00230','ET 12.8','12.8. A contagem do tempo de atendimento/Resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c192_2026_et_00230','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',230,'12.8. A contagem do tempo de atendimento/Resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_192_2026',230,'12.8').
et_source_location('et_ocs_192_2026',230,pages([46])).
et_specification('et_ocs_192_2026',230,'windows_server_azure_security','documented_item','12.8. A contagem do tempo de atendimento/Resolução do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_provenance('c192_2026_et_00230','et_ocs_192_2026',paragraphs([230])).
et_provenance_page('c192_2026_et_00230','et_ocs_192_2026',pages([46])).
et_clause_scope('c192_2026_et_00230','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00231','ET 12.9','12.9. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c192_2026_et_00231','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',231,'12.9. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_192_2026',231,'12.9').
et_source_location('et_ocs_192_2026',231,pages([46])).
et_specification('et_ocs_192_2026',231,'windows_server_azure_security','documented_item','12.9. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_provenance('c192_2026_et_00231','et_ocs_192_2026',paragraphs([231])).
et_provenance_page('c192_2026_et_00231','et_ocs_192_2026',pages([46])).
et_clause_scope('c192_2026_et_00231','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00232','ET 12.10','12.10. O Gestor do Contrato também poderá alterar o tipo de chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c192_2026_et_00232','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',232,'12.10. O Gestor do Contrato também poderá alterar o tipo de chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_192_2026',232,'12.10').
et_source_location('et_ocs_192_2026',232,pages([46])).
et_specification('et_ocs_192_2026',232,'windows_server_azure_security','documented_item','12.10. O Gestor do Contrato também poderá alterar o tipo de chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_provenance('c192_2026_et_00232','et_ocs_192_2026',paragraphs([232])).
et_provenance_page('c192_2026_et_00232','et_ocs_192_2026',pages([46])).
et_clause_scope('c192_2026_et_00232','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00233','ET 12.11','12.11. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 13.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
clause_of('c192_2026_et_00233','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',233,'12.11. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 13.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_item('et_ocs_192_2026',233,'12.11').
et_source_location('et_ocs_192_2026',233,pages([46])).
et_specification('et_ocs_192_2026',233,'windows_server_azure_security','documented_item','12.11. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 13.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_provenance('c192_2026_et_00233','et_ocs_192_2026',paragraphs([233])).
et_provenance_page('c192_2026_et_00233','et_ocs_192_2026',pages([46])).
et_clause_scope('c192_2026_et_00233','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00234','ET 12.11.1','12.11.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
clause_of('c192_2026_et_00234','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',234,'12.11.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_item('et_ocs_192_2026',234,'12.11.1').
et_source_location('et_ocs_192_2026',234,pages([46])).
et_specification('et_ocs_192_2026',234,'windows_server_azure_security','documented_item','12.11.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_provenance('c192_2026_et_00234','et_ocs_192_2026',paragraphs([234])).
et_provenance_page('c192_2026_et_00234','et_ocs_192_2026',pages([46])).
et_clause_scope('c192_2026_et_00234','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00235','ET 12.11.2','12.11.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
clause_of('c192_2026_et_00235','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',235,'12.11.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_source_item('et_ocs_192_2026',235,'12.11.2').
et_source_location('et_ocs_192_2026',235,pages([46])).
et_specification('et_ocs_192_2026',235,'windows_server_azure_security','documented_item','12.11.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_provenance('c192_2026_et_00235','et_ocs_192_2026',paragraphs([235])).
et_provenance_page('c192_2026_et_00235','et_ocs_192_2026',pages([46])).
et_clause_scope('c192_2026_et_00235','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00236','ET 12.12','12.12. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em').
clause_of('c192_2026_et_00236','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',236,'12.12. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em').
et_source_item('et_ocs_192_2026',236,'12.12').
et_source_location('et_ocs_192_2026',236,pages([46])).
et_specification('et_ocs_192_2026',236,'windows_server_azure_security','documented_item','12.12. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em').
et_provenance('c192_2026_et_00236','et_ocs_192_2026',paragraphs([236])).
et_provenance_page('c192_2026_et_00236','et_ocs_192_2026',pages([46])).
et_clause_scope('c192_2026_et_00236','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00237','ET 12.12','faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
clause_of('c192_2026_et_00237','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',237,'faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_item('et_ocs_192_2026',237,'pagina_47').
et_source_location('et_ocs_192_2026',237,pages([47])).
et_specification('et_ocs_192_2026',237,'windows_server_azure_security','documented_item','faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do Contrato de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_provenance('c192_2026_et_00237','et_ocs_192_2026',paragraphs([237])).
et_provenance_page('c192_2026_et_00237','et_ocs_192_2026',pages([47])).
et_clause_scope('c192_2026_et_00237','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00238','ET 13','13. PENALIDADES').
clause_of('c192_2026_et_00238','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',238,'13. PENALIDADES').
et_source_item('et_ocs_192_2026',238,'13').
et_source_location('et_ocs_192_2026',238,pages([47])).
et_specification('et_ocs_192_2026',238,'windows_server_azure_security','documented_item','13. PENALIDADES').
et_provenance('c192_2026_et_00238','et_ocs_192_2026',paragraphs([238])).
et_provenance_page('c192_2026_et_00238','et_ocs_192_2026',pages([47])).
et_clause_scope('c192_2026_et_00238','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00239','ET 13.1','13.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c192_2026_et_00239','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',239,'13.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_192_2026',239,'13.1').
et_source_location('et_ocs_192_2026',239,pages([47])).
et_specification('et_ocs_192_2026',239,'windows_server_azure_security','documented_item','13.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_provenance('c192_2026_et_00239','et_ocs_192_2026',paragraphs([239])).
et_provenance_page('c192_2026_et_00239','et_ocs_192_2026',pages([47])).
et_clause_scope('c192_2026_et_00239','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00240','ET 13.1.1','13.1.1. Advertência;').
clause_of('c192_2026_et_00240','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',240,'13.1.1. Advertência;').
et_source_item('et_ocs_192_2026',240,'13.1.1').
et_source_location('et_ocs_192_2026',240,pages([47])).
et_specification('et_ocs_192_2026',240,'windows_server_azure_security','documented_item','13.1.1. Advertência;').
et_provenance('c192_2026_et_00240','et_ocs_192_2026',paragraphs([240])).
et_provenance_page('c192_2026_et_00240','et_ocs_192_2026',pages([47])).
et_clause_scope('c192_2026_et_00240','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00241','ET 13.1.2','13.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos previstos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
clause_of('c192_2026_et_00241','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',241,'13.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos previstos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
et_source_item('et_ocs_192_2026',241,'13.1.2').
et_source_location('et_ocs_192_2026',241,pages([47])).
et_specification('et_ocs_192_2026',241,'windows_server_azure_security','documented_item','13.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos previstos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
et_provenance('c192_2026_et_00241','et_ocs_192_2026',paragraphs([241])).
et_provenance_page('c192_2026_et_00241','et_ocs_192_2026',pages([47])).
et_clause_scope('c192_2026_et_00241','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00242','ET 13.1.3','13.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
clause_of('c192_2026_et_00242','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',242,'13.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_source_item('et_ocs_192_2026',242,'13.1.3').
et_source_location('et_ocs_192_2026',242,pages([47])).
et_specification('et_ocs_192_2026',242,'windows_server_azure_security','documented_item','13.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_provenance('c192_2026_et_00242','et_ocs_192_2026',paragraphs([242])).
et_provenance_page('c192_2026_et_00242','et_ocs_192_2026',pages([47])).
et_clause_scope('c192_2026_et_00242','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00243','ET 13.1.4','13.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c192_2026_et_00243','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',243,'13.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_source_item('et_ocs_192_2026',243,'13.1.4').
et_source_location('et_ocs_192_2026',243,pages([47])).
et_specification('et_ocs_192_2026',243,'windows_server_azure_security','documented_item','13.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_provenance('c192_2026_et_00243','et_ocs_192_2026',paragraphs([243])).
et_provenance_page('c192_2026_et_00243','et_ocs_192_2026',pages([47])).
et_clause_scope('c192_2026_et_00243','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00244','ET 13.2','13.2. O valor da multa poderá ser descontado da nota fiscal, da garantia contratual ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of('c192_2026_et_00244','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',244,'13.2. O valor da multa poderá ser descontado da nota fiscal, da garantia contratual ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_item('et_ocs_192_2026',244,'13.2').
et_source_location('et_ocs_192_2026',244,pages([47])).
et_specification('et_ocs_192_2026',244,'windows_server_azure_security','documented_item','13.2. O valor da multa poderá ser descontado da nota fiscal, da garantia contratual ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_provenance('c192_2026_et_00244','et_ocs_192_2026',paragraphs([244])).
et_provenance_page('c192_2026_et_00244','et_ocs_192_2026',pages([47])).
et_clause_scope('c192_2026_et_00244','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00245','ET 13.3','13.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
clause_of('c192_2026_et_00245','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',245,'13.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_source_item('et_ocs_192_2026',245,'13.3').
et_source_location('et_ocs_192_2026',245,pages([47])).
et_specification('et_ocs_192_2026',245,'windows_server_azure_security','documented_item','13.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_provenance('c192_2026_et_00245','et_ocs_192_2026',paragraphs([245])).
et_provenance_page('c192_2026_et_00245','et_ocs_192_2026',pages([47])).
et_clause_scope('c192_2026_et_00245','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00246','ET 13.4','13.4. O somatório de todas as penalidades aplicadas em razão do item 13.1 estará limitado a 30% (trinta por cento) do valor global do CONTRATO durante toda a vigência contratual.').
clause_of('c192_2026_et_00246','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',246,'13.4. O somatório de todas as penalidades aplicadas em razão do item 13.1 estará limitado a 30% (trinta por cento) do valor global do CONTRATO durante toda a vigência contratual.').
et_source_item('et_ocs_192_2026',246,'13.4').
et_source_location('et_ocs_192_2026',246,pages([47])).
et_specification('et_ocs_192_2026',246,'windows_server_azure_security','documented_item','13.4. O somatório de todas as penalidades aplicadas em razão do item 13.1 estará limitado a 30% (trinta por cento) do valor global do CONTRATO durante toda a vigência contratual.').
et_provenance('c192_2026_et_00246','et_ocs_192_2026',paragraphs([246])).
et_provenance_page('c192_2026_et_00246','et_ocs_192_2026',pages([47])).
et_clause_scope('c192_2026_et_00246','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00247','ET 13.5','13.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
clause_of('c192_2026_et_00247','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',247,'13.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_item('et_ocs_192_2026',247,'13.5').
et_source_location('et_ocs_192_2026',247,pages([47])).
et_specification('et_ocs_192_2026',247,'windows_server_azure_security','documented_item','13.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_provenance('c192_2026_et_00247','et_ocs_192_2026',paragraphs([247])).
et_provenance_page('c192_2026_et_00247','et_ocs_192_2026',pages([47])).
et_clause_scope('c192_2026_et_00247','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00248','ET 14','14. REAJUSTE').
clause_of('c192_2026_et_00248','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',248,'14. REAJUSTE').
et_source_item('et_ocs_192_2026',248,'14').
et_source_location('et_ocs_192_2026',248,pages([47])).
et_specification('et_ocs_192_2026',248,'windows_server_azure_security','documented_item','14. REAJUSTE').
et_provenance('c192_2026_et_00248','et_ocs_192_2026',paragraphs([248])).
et_provenance_page('c192_2026_et_00248','et_ocs_192_2026',pages([47])).
et_clause_scope('c192_2026_et_00248','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00249','ET 14.1','14.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
clause_of('c192_2026_et_00249','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',249,'14.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_source_item('et_ocs_192_2026',249,'14.1').
et_source_location('et_ocs_192_2026',249,pages([47])).
et_specification('et_ocs_192_2026',249,'windows_server_azure_security','documented_item','14.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_provenance('c192_2026_et_00249','et_ocs_192_2026',paragraphs([249])).
et_provenance_page('c192_2026_et_00249','et_ocs_192_2026',pages([47])).
et_clause_scope('c192_2026_et_00249','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00250','ET 14.1','BY BNDES _ cizsstcesz:2::unare zene tle a.20xz010 B Unidade Gestora: AJIJULICIGLIC3').
clause_of('c192_2026_et_00250','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',250,'BY BNDES _ cizsstcesz:2::unare zene tle a.20xz010 B Unidade Gestora: AJIJULICIGLIC3').
et_source_item('et_ocs_192_2026',250,'pagina_48').
et_source_location('et_ocs_192_2026',250,pages([48])).
et_specification('et_ocs_192_2026',250,'windows_server_azure_security','documented_item','BY BNDES _ cizsstcesz:2::unare zene tle a.20xz010 B Unidade Gestora: AJIJULICIGLIC3').
et_provenance('c192_2026_et_00250','et_ocs_192_2026',paragraphs([250])).
et_provenance_page('c192_2026_et_00250','et_ocs_192_2026',pages([48])).
et_clause_scope('c192_2026_et_00250','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00251','ET 15','15. VALOR ESTIMADO DA LICITACAO').
clause_of('c192_2026_et_00251','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',251,'15. VALOR ESTIMADO DA LICITACAO').
et_source_item('et_ocs_192_2026',251,'15').
et_source_location('et_ocs_192_2026',251,pages([48])).
et_specification('et_ocs_192_2026',251,'windows_server_azure_security','documented_item','15. VALOR ESTIMADO DA LICITACAO').
et_provenance('c192_2026_et_00251','et_ocs_192_2026',paragraphs([251])).
et_provenance_page('c192_2026_et_00251','et_ocs_192_2026',pages([48])).
et_clause_scope('c192_2026_et_00251','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00252','ET 15.1.0','15.1.0 valor global maximo estimado para a contratagaéo é de até R$14.853.608,22 (quatorze milhGes, oitocentos e cinquenta e trés mil, seiscentos e oito reais e vinte e dois centavos), conforme detalhado no Anexo III — Pesquisa de Pregos.').
clause_of('c192_2026_et_00252','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',252,'15.1.0 valor global maximo estimado para a contratagaéo é de até R$14.853.608,22 (quatorze milhGes, oitocentos e cinquenta e trés mil, seiscentos e oito reais e vinte e dois centavos), conforme detalhado no Anexo III — Pesquisa de Pregos.').
et_source_item('et_ocs_192_2026',252,'15.1.0').
et_source_location('et_ocs_192_2026',252,pages([48])).
et_specification('et_ocs_192_2026',252,'windows_server_azure_security','documented_item','15.1.0 valor global maximo estimado para a contratagaéo é de até R$14.853.608,22 (quatorze milhGes, oitocentos e cinquenta e trés mil, seiscentos e oito reais e vinte e dois centavos), conforme detalhado no Anexo III — Pesquisa de Pregos.').
et_provenance('c192_2026_et_00252','et_ocs_192_2026',paragraphs([252])).
et_provenance_page('c192_2026_et_00252','et_ocs_192_2026',pages([48])).
et_clause_scope('c192_2026_et_00252','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00253','ET 15.2','15.2. Cabe ressaltar que o valor global estimado para 0 item constitui o maximo aceitavel pelo BNDES no procedimento licitatorio.').
clause_of('c192_2026_et_00253','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',253,'15.2. Cabe ressaltar que o valor global estimado para 0 item constitui o maximo aceitavel pelo BNDES no procedimento licitatorio.').
et_source_item('et_ocs_192_2026',253,'15.2').
et_source_location('et_ocs_192_2026',253,pages([48])).
et_specification('et_ocs_192_2026',253,'windows_server_azure_security','documented_item','15.2. Cabe ressaltar que o valor global estimado para 0 item constitui o maximo aceitavel pelo BNDES no procedimento licitatorio.').
et_provenance('c192_2026_et_00253','et_ocs_192_2026',paragraphs([253])).
et_provenance_page('c192_2026_et_00253','et_ocs_192_2026',pages([48])).
et_clause_scope('c192_2026_et_00253','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00254','ET 15.3','15.3. Os subtotais expressos na tabela abaixo serao os valores maximos estimados por SUBGRUPO no certame.').
clause_of('c192_2026_et_00254','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',254,'15.3. Os subtotais expressos na tabela abaixo serao os valores maximos estimados por SUBGRUPO no certame.').
et_source_item('et_ocs_192_2026',254,'15.3').
et_source_location('et_ocs_192_2026',254,pages([48])).
et_specification('et_ocs_192_2026',254,'windows_server_azure_security','documented_item','15.3. Os subtotais expressos na tabela abaixo serao os valores maximos estimados por SUBGRUPO no certame.').
et_provenance('c192_2026_et_00254','et_ocs_192_2026',paragraphs([254])).
et_provenance_page('c192_2026_et_00254','et_ocs_192_2026',pages([48])).
et_clause_scope('c192_2026_et_00254','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00255','ET 15.3','ip) Patt Descrigdio ata]. Valor Subtotal Number Unitério').
clause_of('c192_2026_et_00255','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',255,'ip) Patt Descrigdio ata]. Valor Subtotal Number Unitério').
et_source_item('et_ocs_192_2026',255,'pagina_48').
et_source_location('et_ocs_192_2026',255,pages([48])).
et_specification('et_ocs_192_2026',255,'windows_server_azure_security','documented_item','ip) Patt Descrigdio ata]. Valor Subtotal Number Unitério').
et_provenance('c192_2026_et_00255','et_ocs_192_2026',paragraphs([255])).
et_provenance_page('c192_2026_et_00255','et_ocs_192_2026',pages([48])).
et_clause_scope('c192_2026_et_00255','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00256','ET 15.3','1)965-00735 |CissteDCCore ALNG LicSAPk MVL 2Lic woWinSvrlic CoreLic 440/MIEReeee2.564.129,60 2[965-00136 [Microsoft Cisstedccore Aing Sasu MVL 2Lic CisSTDcore Corelic 68M) 474,733,384 39GA-00611 |cisstestdCore ALNG LicSAPk MVL 2Lic woWinSvrLic CoreLic 200/ERSyXug _ 338.414,00 SUBTOTAL PARA AQUISICAO IMEDIATA 3,477.277,44 4]9Gs-00495 |Cisstedccore Alng Licsapk MVL 2lic Corelic 112 MRR ey 892.049,76 5[9GA-00006 |Cis Suite STD Core Aing Lsa 2L iy 2.00818 MP 6[965-00495 |Cisstedccore Alng Licsapk MVL 2Lic Corelic TUP 1 112/NENeeey| 1.080.925,44 7[9GA-00006 [Cis Suite STD Core Alng Lsa 2L TUP 1 116 [| 287.912,00 8[9G5-00495 |Cisstedccore Alng Licsapk MVL 2Lic Corelic TUP 2 112/ERGey) 914.613,28 9[9GA-00006 [cis Suite STD Core Aing Lsa 2L TUP 2 116 [ERO 243.651,04 10|9G5-00495 |Cisstedccore Aing Licsapk MVL 2Lic Corelic TUP 3 112/NEER Ey) 676.863,04 11|9GA-00006 |Cis Suite STD Core Alng Lsa 2L TUP 3 iy 155517 BG 12|9GS-00135 [Microsoft Cisstedccore Alng Sa MVL 2Lic Corelic 620/NEERU) 3.077.122,00 13|9GA-00313 [Microsoft CissteSTDcore Aing Sa MVL 2Lic Corelic 248|EEEEE) — 293.954,40 SUBTOTAL PARA AQUISIGAO OPCIONAL 7.885.079,56 [24]6cx-00001 [azure Prepayment [106 /RRERGFRE 2.975.587,48 SUBTOTAL PARA AZURE OPCIONAL| 2.975.587,48 15|Servicos de Instalagao e Configuracdo 550 servidores Fl) 306.554,62 [IEWaeet 6 Sais de Treinamento no Microsoft defender for Cloud e System Center (30 horas cada a) aaamas| raaesn SUBTOTAL PARA INSTALAGAO E TREINAMENTO] 380,049,904 [17]Suporte Técnico (calculado como 0,325% do SUBTOTAL PARA AQUISIGAO IMEDIATA) | 12EREY 135.613,20 SUBTOTAL PARA SUPORTE TECNICO| 135.613,80').
clause_of('c192_2026_et_00256','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',256,'1)965-00735 |CissteDCCore ALNG LicSAPk MVL 2Lic woWinSvrlic CoreLic 440/MIEReeee2.564.129,60 2[965-00136 [Microsoft Cisstedccore Aing Sasu MVL 2Lic CisSTDcore Corelic 68M) 474,733,384 39GA-00611 |cisstestdCore ALNG LicSAPk MVL 2Lic woWinSvrLic CoreLic 200/ERSyXug _ 338.414,00 SUBTOTAL PARA AQUISICAO IMEDIATA 3,477.277,44 4]9Gs-00495 |Cisstedccore Alng Licsapk MVL 2lic Corelic 112 MRR ey 892.049,76 5[9GA-00006 |Cis Suite STD Core Aing Lsa 2L iy 2.00818 MP 6[965-00495 |Cisstedccore Alng Licsapk MVL 2Lic Corelic TUP 1 112/NENeeey| 1.080.925,44 7[9GA-00006 [Cis Suite STD Core Alng Lsa 2L TUP 1 116 [| 287.912,00 8[9G5-00495 |Cisstedccore Alng Licsapk MVL 2Lic Corelic TUP 2 112/ERGey) 914.613,28 9[9GA-00006 [cis Suite STD Core Aing Lsa 2L TUP 2 116 [ERO 243.651,04 10|9G5-00495 |Cisstedccore Aing Licsapk MVL 2Lic Corelic TUP 3 112/NEER Ey) 676.863,04 11|9GA-00006 |Cis Suite STD Core Alng Lsa 2L TUP 3 iy 155517 BG 12|9GS-00135 [Microsoft Cisstedccore Alng Sa MVL 2Lic Corelic 620/NEERU) 3.077.122,00 13|9GA-00313 [Microsoft CissteSTDcore Aing Sa MVL 2Lic Corelic 248|EEEEE) — 293.954,40 SUBTOTAL PARA AQUISIGAO OPCIONAL 7.885.079,56 [24]6cx-00001 [azure Prepayment [106 /RRERGFRE 2.975.587,48 SUBTOTAL PARA AZURE OPCIONAL| 2.975.587,48 15|Servicos de Instalagao e Configuracdo 550 servidores Fl) 306.554,62 [IEWaeet 6 Sais de Treinamento no Microsoft defender for Cloud e System Center (30 horas cada a) aaamas| raaesn SUBTOTAL PARA INSTALAGAO E TREINAMENTO] 380,049,904 [17]Suporte Técnico (calculado como 0,325% do SUBTOTAL PARA AQUISIGAO IMEDIATA) | 12EREY 135.613,20 SUBTOTAL PARA SUPORTE TECNICO| 135.613,80').
et_source_item('et_ocs_192_2026',256,'pagina_48').
et_source_location('et_ocs_192_2026',256,pages([48])).
et_specification('et_ocs_192_2026',256,'windows_server_azure_security','documented_item','1)965-00735 |CissteDCCore ALNG LicSAPk MVL 2Lic woWinSvrlic CoreLic 440/MIEReeee2.564.129,60 2[965-00136 [Microsoft Cisstedccore Aing Sasu MVL 2Lic CisSTDcore Corelic 68M) 474,733,384 39GA-00611 |cisstestdCore ALNG LicSAPk MVL 2Lic woWinSvrLic CoreLic 200/ERSyXug _ 338.414,00 SUBTOTAL PARA AQUISICAO IMEDIATA 3,477.277,44 4]9Gs-00495 |Cisstedccore Alng Licsapk MVL 2lic Corelic 112 MRR ey 892.049,76 5[9GA-00006 |Cis Suite STD Core Aing Lsa 2L iy 2.00818 MP 6[965-00495 |Cisstedccore Alng Licsapk MVL 2Lic Corelic TUP 1 112/NENeeey| 1.080.925,44 7[9GA-00006 [Cis Suite STD Core Alng Lsa 2L TUP 1 116 [| 287.912,00 8[9G5-00495 |Cisstedccore Alng Licsapk MVL 2Lic Corelic TUP 2 112/ERGey) 914.613,28 9[9GA-00006 [cis Suite STD Core Aing Lsa 2L TUP 2 116 [ERO 243.651,04 10|9G5-00495 |Cisstedccore Aing Licsapk MVL 2Lic Corelic TUP 3 112/NEER Ey) 676.863,04 11|9GA-00006 |Cis Suite STD Core Alng Lsa 2L TUP 3 iy 155517 BG 12|9GS-00135 [Microsoft Cisstedccore Alng Sa MVL 2Lic Corelic 620/NEERU) 3.077.122,00 13|9GA-00313 [Microsoft CissteSTDcore Aing Sa MVL 2Lic Corelic 248|EEEEE) — 293.954,40 SUBTOTAL PARA AQUISIGAO OPCIONAL 7.885.079,56 [24]6cx-00001 [azure Prepayment [106 /RRERGFRE 2.975.587,48 SUBTOTAL PARA AZURE OPCIONAL| 2.975.587,48 15|Servicos de Instalagao e Configuracdo 550 servidores Fl) 306.554,62 [IEWaeet 6 Sais de Treinamento no Microsoft defender for Cloud e System Center (30 horas cada a) aaamas| raaesn SUBTOTAL PARA INSTALAGAO E TREINAMENTO] 380,049,904 [17]Suporte Técnico (calculado como 0,325% do SUBTOTAL PARA AQUISIGAO IMEDIATA) | 12EREY 135.613,20 SUBTOTAL PARA SUPORTE TECNICO| 135.613,80').
et_provenance('c192_2026_et_00256','et_ocs_192_2026',paragraphs([256])).
et_provenance_page('c192_2026_et_00256','et_ocs_192_2026',pages([48])).
et_clause_scope('c192_2026_et_00256','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00257','ET 15.3','VALOR GLOBAL ESTIMADO| RS 14.853.608,22').
clause_of('c192_2026_et_00257','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',257,'VALOR GLOBAL ESTIMADO| RS 14.853.608,22').
et_source_item('et_ocs_192_2026',257,'pagina_48').
et_source_location('et_ocs_192_2026',257,pages([48])).
et_specification('et_ocs_192_2026',257,'windows_server_azure_security','documented_item','VALOR GLOBAL ESTIMADO| RS 14.853.608,22').
et_provenance('c192_2026_et_00257','et_ocs_192_2026',paragraphs([257])).
et_provenance_page('c192_2026_et_00257','et_ocs_192_2026',pages([48])).
et_clause_scope('c192_2026_et_00257','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00258','ET 16','16. GARANTIA CONTRATUAL').
clause_of('c192_2026_et_00258','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',258,'16. GARANTIA CONTRATUAL').
et_source_item('et_ocs_192_2026',258,'16').
et_source_location('et_ocs_192_2026',258,pages([48])).
et_specification('et_ocs_192_2026',258,'windows_server_azure_security','documented_item','16. GARANTIA CONTRATUAL').
et_provenance('c192_2026_et_00258','et_ocs_192_2026',paragraphs([258])).
et_provenance_page('c192_2026_et_00258','et_ocs_192_2026',pages([48])).
et_clause_scope('c192_2026_et_00258','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00259','ET 16.1','16.1. ACONTRATADA devera prestar garantia contratual, no prazo de até 10 dias Uteis apds').
clause_of('c192_2026_et_00259','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',259,'16.1. ACONTRATADA devera prestar garantia contratual, no prazo de até 10 dias Uteis apds').
et_source_item('et_ocs_192_2026',259,'16.1').
et_source_location('et_ocs_192_2026',259,pages([48])).
et_specification('et_ocs_192_2026',259,'windows_server_azure_security','documented_item','16.1. ACONTRATADA devera prestar garantia contratual, no prazo de até 10 dias Uteis apds').
et_provenance('c192_2026_et_00259','et_ocs_192_2026',paragraphs([259])).
et_provenance_page('c192_2026_et_00259','et_ocs_192_2026',pages([48])).
et_clause_scope('c192_2026_et_00259','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00260','ET 16.1','a convocagao pelo Gestor do Contrato, prorrogaveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1° da Lei n° 13.303/2016.').
clause_of('c192_2026_et_00260','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',260,'a convocagao pelo Gestor do Contrato, prorrogaveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1° da Lei n° 13.303/2016.').
et_source_item('et_ocs_192_2026',260,'pagina_48').
et_source_location('et_ocs_192_2026',260,pages([48])).
et_specification('et_ocs_192_2026',260,'windows_server_azure_security','documented_item','a convocagao pelo Gestor do Contrato, prorrogaveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1° da Lei n° 13.303/2016.').
et_provenance('c192_2026_et_00260','et_ocs_192_2026',paragraphs([260])).
et_provenance_page('c192_2026_et_00260','et_ocs_192_2026',pages([48])).
et_clause_scope('c192_2026_et_00260','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00261','ET 17','17. OBRIGACOES ESPECIAIS DA CONTRATADA').
clause_of('c192_2026_et_00261','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',261,'17. OBRIGACOES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_192_2026',261,'17').
et_source_location('et_ocs_192_2026',261,pages([48])).
et_specification('et_ocs_192_2026',261,'windows_server_azure_security','documented_item','17. OBRIGACOES ESPECIAIS DA CONTRATADA').
et_provenance('c192_2026_et_00261','et_ocs_192_2026',paragraphs([261])).
et_provenance_page('c192_2026_et_00261','et_ocs_192_2026',pages([48])).
et_clause_scope('c192_2026_et_00261','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00262','ET 17.1','17.1. Além das demais obrigagdes estipuladas no CONTRATO ou estabelecidas em lei,').
clause_of('c192_2026_et_00262','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',262,'17.1. Além das demais obrigagdes estipuladas no CONTRATO ou estabelecidas em lei,').
et_source_item('et_ocs_192_2026',262,'17.1').
et_source_location('et_ocs_192_2026',262,pages([48])).
et_specification('et_ocs_192_2026',262,'windows_server_azure_security','documented_item','17.1. Além das demais obrigagdes estipuladas no CONTRATO ou estabelecidas em lei,').
et_provenance('c192_2026_et_00262','et_ocs_192_2026',paragraphs([262])).
et_provenance_page('c192_2026_et_00262','et_ocs_192_2026',pages([48])).
et_clause_scope('c192_2026_et_00262','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00263','ET 17.1','constituem, ainda, obrigações da CONTRATADA:').
clause_of('c192_2026_et_00263','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',263,'constituem, ainda, obrigações da CONTRATADA:').
et_source_item('et_ocs_192_2026',263,'pagina_49').
et_source_location('et_ocs_192_2026',263,pages([49])).
et_specification('et_ocs_192_2026',263,'windows_server_azure_security','documented_item','constituem, ainda, obrigações da CONTRATADA:').
et_provenance('c192_2026_et_00263','et_ocs_192_2026',paragraphs([263])).
et_provenance_page('c192_2026_et_00263','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00263','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00264','ET 17.1.1','17.1.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço;').
clause_of('c192_2026_et_00264','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',264,'17.1.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço;').
et_source_item('et_ocs_192_2026',264,'17.1.1').
et_source_location('et_ocs_192_2026',264,pages([49])).
et_specification('et_ocs_192_2026',264,'windows_server_azure_security','documented_item','17.1.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço;').
et_provenance('c192_2026_et_00264','et_ocs_192_2026',paragraphs([264])).
et_provenance_page('c192_2026_et_00264','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00264','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00265','ET 17.1.2','17.1.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES;').
clause_of('c192_2026_et_00265','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',265,'17.1.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES;').
et_source_item('et_ocs_192_2026',265,'17.1.2').
et_source_location('et_ocs_192_2026',265,pages([49])).
et_specification('et_ocs_192_2026',265,'windows_server_azure_security','documented_item','17.1.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES;').
et_provenance('c192_2026_et_00265','et_ocs_192_2026',paragraphs([265])).
et_provenance_page('c192_2026_et_00265','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00265','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00266','ET 17.1.3','17.1.3. É responsabilidade do preposto:').
clause_of('c192_2026_et_00266','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',266,'17.1.3. É responsabilidade do preposto:').
et_source_item('et_ocs_192_2026',266,'17.1.3').
et_source_location('et_ocs_192_2026',266,pages([49])).
et_specification('et_ocs_192_2026',266,'windows_server_azure_security','documented_item','17.1.3. É responsabilidade do preposto:').
et_provenance('c192_2026_et_00266','et_ocs_192_2026',paragraphs([266])).
et_provenance_page('c192_2026_et_00266','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00266','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00267','ET 17.1.3.1','17.1.3.1. Acompanhar o processo do serviço de Instalação e Configuração;').
clause_of('c192_2026_et_00267','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',267,'17.1.3.1. Acompanhar o processo do serviço de Instalação e Configuração;').
et_source_item('et_ocs_192_2026',267,'17.1.3.1').
et_source_location('et_ocs_192_2026',267,pages([49])).
et_specification('et_ocs_192_2026',267,'windows_server_azure_security','documented_item','17.1.3.1. Acompanhar o processo do serviço de Instalação e Configuração;').
et_provenance('c192_2026_et_00267','et_ocs_192_2026',paragraphs([267])).
et_provenance_page('c192_2026_et_00267','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00267','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00268','ET 17.1.3.2','17.1.3.2. Acompanhar o agendamento e execução dos treinamentos;').
clause_of('c192_2026_et_00268','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',268,'17.1.3.2. Acompanhar o agendamento e execução dos treinamentos;').
et_source_item('et_ocs_192_2026',268,'17.1.3.2').
et_source_location('et_ocs_192_2026',268,pages([49])).
et_specification('et_ocs_192_2026',268,'windows_server_azure_security','documented_item','17.1.3.2. Acompanhar o agendamento e execução dos treinamentos;').
et_provenance('c192_2026_et_00268','et_ocs_192_2026',paragraphs([268])).
et_provenance_page('c192_2026_et_00268','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00268','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00269','ET 17.1.3.3','17.1.3.3. Agir como interlocutor ou designar técnico responsável para acompanhar os serviços contratados;').
clause_of('c192_2026_et_00269','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',269,'17.1.3.3. Agir como interlocutor ou designar técnico responsável para acompanhar os serviços contratados;').
et_source_item('et_ocs_192_2026',269,'17.1.3.3').
et_source_location('et_ocs_192_2026',269,pages([49])).
et_specification('et_ocs_192_2026',269,'windows_server_azure_security','documented_item','17.1.3.3. Agir como interlocutor ou designar técnico responsável para acompanhar os serviços contratados;').
et_provenance('c192_2026_et_00269','et_ocs_192_2026',paragraphs([269])).
et_provenance_page('c192_2026_et_00269','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00269','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00270','ET 17.1.3.4','17.1.3.4. Garantir que os prazos estabelecidos no item 6 sejam cumpridos.').
clause_of('c192_2026_et_00270','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',270,'17.1.3.4. Garantir que os prazos estabelecidos no item 6 sejam cumpridos.').
et_source_item('et_ocs_192_2026',270,'17.1.3.4').
et_source_location('et_ocs_192_2026',270,pages([49])).
et_specification('et_ocs_192_2026',270,'windows_server_azure_security','documented_item','17.1.3.4. Garantir que os prazos estabelecidos no item 6 sejam cumpridos.').
et_provenance('c192_2026_et_00270','et_ocs_192_2026',paragraphs([270])).
et_provenance_page('c192_2026_et_00270','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00270','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00271','ET 17.1.4','17.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c192_2026_et_00271','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',271,'17.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_192_2026',271,'17.1.4').
et_source_location('et_ocs_192_2026',271,pages([49])).
et_specification('et_ocs_192_2026',271,'windows_server_azure_security','documented_item','17.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_provenance('c192_2026_et_00271','et_ocs_192_2026',paragraphs([271])).
et_provenance_page('c192_2026_et_00271','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00271','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00272','ET 17.1.5','17.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
clause_of('c192_2026_et_00272','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',272,'17.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
et_source_item('et_ocs_192_2026',272,'17.1.5').
et_source_location('et_ocs_192_2026',272,pages([49])).
et_specification('et_ocs_192_2026',272,'windows_server_azure_security','documented_item','17.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
et_provenance('c192_2026_et_00272','et_ocs_192_2026',paragraphs([272])).
et_provenance_page('c192_2026_et_00272','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00272','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00273','ET 17.1.6','17.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
clause_of('c192_2026_et_00273','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',273,'17.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
et_source_item('et_ocs_192_2026',273,'17.1.6').
et_source_location('et_ocs_192_2026',273,pages([49])).
et_specification('et_ocs_192_2026',273,'windows_server_azure_security','documented_item','17.1.6. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
et_provenance('c192_2026_et_00273','et_ocs_192_2026',paragraphs([273])).
et_provenance_page('c192_2026_et_00273','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00273','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00274','ET 17.1.7','17.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
clause_of('c192_2026_et_00274','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',274,'17.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_source_item('et_ocs_192_2026',274,'17.1.7').
et_source_location('et_ocs_192_2026',274,pages([49])).
et_specification('et_ocs_192_2026',274,'windows_server_azure_security','documented_item','17.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_provenance('c192_2026_et_00274','et_ocs_192_2026',paragraphs([274])).
et_provenance_page('c192_2026_et_00274','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00274','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00275','ET 17.1.8','17.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c192_2026_et_00275','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',275,'17.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_item('et_ocs_192_2026',275,'17.1.8').
et_source_location('et_ocs_192_2026',275,pages([49])).
et_specification('et_ocs_192_2026',275,'windows_server_azure_security','documented_item','17.1.8. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_provenance('c192_2026_et_00275','et_ocs_192_2026',paragraphs([275])).
et_provenance_page('c192_2026_et_00275','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00275','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00276','ET 17.1.9','17.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of('c192_2026_et_00276','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',276,'17.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_source_item('et_ocs_192_2026',276,'17.1.9').
et_source_location('et_ocs_192_2026',276,pages([49])).
et_specification('et_ocs_192_2026',276,'windows_server_azure_security','documented_item','17.1.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_provenance('c192_2026_et_00276','et_ocs_192_2026',paragraphs([276])).
et_provenance_page('c192_2026_et_00276','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00276','general').
contract_clause('contrato_ocs_192_2026','c192_2026_et_00277','ET 17.1.10','17.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
clause_of('c192_2026_et_00277','contrato_ocs_192_2026').
et_source_paragraph('et_ocs_192_2026',277,'17.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
et_source_item('et_ocs_192_2026',277,'17.1.10').
et_source_location('et_ocs_192_2026',277,pages([49])).
et_specification('et_ocs_192_2026',277,'windows_server_azure_security','documented_item','17.1.10. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
et_provenance('c192_2026_et_00277','et_ocs_192_2026',paragraphs([277])).
et_provenance_page('c192_2026_et_00277','et_ocs_192_2026',pages([49])).
et_clause_scope('c192_2026_et_00277','general').
et_document('et_ocs_192_2026','Contrato_OCS_192_2026.pdf','f162d47d44701524a6da6eb5ed2862693ffad7764ee1e3938d0653a2e53418f4').
et_document_for_contract('et_ocs_192_2026','contrato_ocs_192_2026').
et_document_pdf_pages('et_ocs_192_2026',[29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49]).
et_document_link('et_ocs_192_2026','contrato_ocs_192_2026','c192_2026_main_00004').
annex_document_status('contrato_ocs_192_2026',2,'contract_annex_document').
annex_source_unit('doc_ocs_192_2026',2,'page_50',[50],'ANEXO II - PROPOSTA < S solo NETWORK ‘Ao Banco Nacional De Desenvolvimento Econémico E Social — BNDES A/C Comiss&o de Licitagao Pregao Eletrénico n° 14/2026 PROPOSTA COMERCIAL AJUSTADA A empresa Solo Network Brasil S.A., pessoa juridica com sede na Rod. Jodo Leopoldo Jacomel, n° 12.162, Sala 27, Centro, Pinhais-PR, CEP: 83.323-410, inscrita no CNPJ n? 00.258.246/0001-68 e inscricdo estadual n° 90586791- 16, neste ato representada por seu representante legal o Sr. Rafael Félix Hahn Lehmkuhl, Brasileiro, Gerente De Contas portador da Carteira de Identidade n°, e inscrito no CPF/MF com o n°, telefone ME. © ail: zoverno@solonetwork.com.br , em atendimento ao disposto no Edital do Pregao Eletrénico N° 90014/2026, apés andlise do referido instrumento convocatério e tendo pleno conhecimento do seu contetido, se propée a fornecer/prestar os servicos, objeto desta licitagao, sob sua inteira responsabilidade, nas condig6es e precos a seguir: Licitante: Razao Social: Solo Network Brasil S.A. CPI: 00.258.246/0001-68 Endereco: Rod. Joo Leopoldo Jacomel, n° 12.162, Sala 27, Centro, Pinhais-PR, CEP: 83.323-410 Telefone: 41 3051 7519 E-mail: governo@solonetwork.com.br Representante Legal: Nome: Rafael Félix Hahn Lehmkuhl! Nacionalidade: brasileiro Estado Civi Profisséo: Gerente De Contas Func3o Na Sociedade: Procurador Estabelecimentos Vinculados A Execucdo Contratual (Matriz): Razao Social: Solo Network Brasil S.A. CNPJ: 00.258.246/0001-68 Endereco: Rod. Jodo Leopoldo Jacomel, n° 12.162, Sala 27, Centro, Pinhais-PR, CEP: 83.323-410 Descricdo Do Obieto Ofertado: Contratagdo de Software Assurance e licencas para Windows Server e de créditos Azure para servicos de seguranca contemplando treinamento, instalaco e configuracdo e suporte técnico da solugdo, na modalidade Pregdo Eletrénico, por menor preco global, e modo de disputa aberto e fechado, conforme as especificacdes do Edital e de seus Anexos. Rodovia Dep. Jodo Leopoldo Jacomel, 12.162 - Sala 27 - Centro - Pinh: 83.323-410 + solonetwork.com.br | 0800 604 9596').
annex_source_unit('doc_ocs_192_2026',2,'page_51',[51],'solo vif NETWORK Naloruntano [Valortotal, 12] ‘tem | Part! Qa Descrigao jan rseseee Sag ‘Valor Total36 Meses 1__| 9658-00735 | 440 [Microsoft CSSteDCCore AING LicSAPk MUL 2Lic woWinSurLic Core Lic RS 183998] RS 809.591.20 | RS 2.428.773.60. 2 _|9G5-00136 [68 |Microsoff Cisstedccore Ang Sasu MUL 2Lic Cis STDcore Corelic RS 2ISLI4 | RS 148.317.52 | RS 444,952.56 3_| 9GA.00611 | 200 soft CISSteStdCore ALNG LicSAPk MVL 2Lic woWimSwrLic Core Lic BS 528,04 | RS__105,608.00 | RS 316.824.00 4_| 9GS-00895 | 112 [Microsoft Cisstedccore Ang Laesapk ML 2Lxc Corelic RS 265491 | RS __297349.92 | RS 892.049,76 5_| 9GA00006 | 116_|Microsoft Cis Suite STD Core Ang Isa 2L_ BS 68271 | RS 79.194.36 | RS 237 583.08 6 | 9G5-00495 | 112 [Microsoft Cisstedccore Alng Licsapk MVL2Lic Corelic TUP ANO 1 BS RS 30536464 [ RS 916.093,92 7 [9400006 [116 [Microsof Cis Suite STD Core Anz isa 2L TUP ANO1 BS RS 8133572 | RS 244 007.16 Subtotal: [RS sana = Valoruntano [Valortotal, 12] Item | Part Descrigao pan 12meses alam ‘ValorTotal24Meses 8 | 9GS-00495 | 112 [MicrosoftCisstedecore Alng Licsapk MVL2Lic Corelic TUP ANO 2 RS 3460.10 RS 387.531.20[ RS 775.06240 ‘9 | 9.00006 |"116 [MicrosoftCis Suite SID Core Ainglsa 2LTUP ANO2 RS 890.07 | RS 103248.12 | RS 206.496. 24 I ‘Subtotal: | RS 981 558,68, S Veloraniano Trem [Part] Od Descrigao para 2 meses, Valortotal para 12 meses 10_| 9G5-00495 | 112 [MicrosoftCisstedccore Alng Licsapk MVL2Lic Corelic TUP ANO 3 RS 5.66241 | RS 634.189.92 Ti_| 9Ga00006 [116 srosoftCis Suite SID Core Amgisa 2LTUP ANO3, RS 145674 [RS 168.981.84 Subtotal: [RS EEE Vlorunitano | Velortotalpara 12 Tem [Part Qa Descriga0, patyaie pins ‘Valor Total36Meses 12_| 9GS-00135 | 620 [Microsoft Cisstedccore Alng Sa M\\L 2Lic Corelic RS 1654.36 | RS _1.025.703.20 | RS. 3.077.109.60 13_[/9GA.00313 [248 [Microsoft CissteSTDcore Alng Sa MV 2Lic Corelic BS 395.06 [RS 97.974.88 [RS 293.924.64 i “Subtotal: | RS 337103424 E Vlorunitane | Valortotalpara 2) Item | Part Od Descripao pam i?ineses anes ‘Valor Total36Meses 14 _| 6QK00001 | 106 [Microsoft Azure Prepayment BS O84 TRS 916:908.48 | RS 2.750.725,44 i ‘Subtotal: | RS 2750-12544 ‘Hem [Part Number] Ota Deserigao Valoruniane Valor Total 15 oad 550_|Seracos de Instalacao e Co ico 550 seruidores BS 557.30 | RS 306.515.00 16 onl 2 __|Servicos de Tremamento no Microsoft defender for Cloude SystemCenter_| RS 36.747.64 [ RS 7349528 17 = [iF Snore Tecmo RS_1130115 | RS 735,613.80 ‘Sabtotal: [RS 315.624.08 | Le 13. O Licitante Solo Network Brasil S.A., declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregio em referéncia, bem como todas as condicdes de execucdo do objeto, propondo sua execucao pelo valor global de: RS is mil M observado os valores unitdrios cotados na planilha acima. Declara ainda, conforme disposto no Anexo | da Instrugdo Normativa SGD/ME n° 01/201 9, baseada no Acérdao. n° 2.569/201 8 do Plendrio do TCU, a nao ocorréncia de registro de oportunidade, em atencdo a garantia dos principios da isonomia e da selecdo da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuigdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, o Licitante Solo Network Brasil S.A., informa que a validade da presente proposta é de 60(sessenta) dias. Demais condicSes: Ao efetuar essa proposta, esta empresa proponente declara ter tomado pleno conhecimento do Edital, do Termo. de Referéncia e dos demais documentos integrantes da presente licitacdo estando ciente das obrigag6es das partes e das condicdes de prestacdo dos servicos; Esta empresa proponente atesta o atendimento das exigéncias técnicas previstas no Termo de Referéncia (Anexo 1) do Edital; A empresa Solo Network Brasil S.A., declara que é empresa revendedora autorizada Microsoft caracterizada como License Solution Partner (LSP), estando apta a operacionalizar por sua matriz e/ou suas filiais legalmente constituidas acordos Microsoft Select, Select Plus, Academic Select Plus, GGWA for Large Organizations, Enterprise Rodovia Dep. Jodo Leopoldo Jacomel, 12.162 - Sala 27 ~ Centro - Pinhais - PR 83.323-410 +» solonetwork.com.br | 0800 604 9596').
annex_source_unit('doc_ocs_192_2026',2,'page_52',[52],'< S solo NETWORK Agreements (EA, EAS e SCE), Government Select, Enrollment for Education Solutions (EES), Microsoft Products and (AEP), e Microsoft Cloud Solution Provider (CSP). Validacdo através do link de acesso publico: https://partner.microsoft.com/pt-br/licensing/parceiros%2OIsp . Razdo pela qual a presente proposta foi redigida de acordo com a terminologia e condi¢des da fabricante Microsoft, respeitando e acatando suas determinagdes, que poderdo ser consultadas através do link: https://solonetwork.com.br/Microsoft/Apendice-A.pdf . De acordo com legislac3o em vigor, eu Rafael Félix Hahn Lehmkuhl, portador da Carteira de Identidade n° e inscrito no CPF/MF com o n° (NNN declaro estar ciente da responsabilidade que assumo pelas informacées constantes dessa proposta. Services Agreements (MPSA) e GIA (Government Integrator Agreement). Sendo também reconhecida como integrante dos seguintes programas: Government Program Partner (GPP), Microsoft Authorized Education Partner ha RAFAEL FELIX | Assinado deforma _— : digital por RAFAEL FELIX Pinhais-PR, 19 de maio de 2026. HAHN HAHN LEHMKUHL gg LEHMKUH| Dados: 2026.05.19 ‘SOLO NETWORK BRASIL S.A. CNP: 00.258.246/0001-68 RAFAEL FELIX HAHN LEHMKUHL PROCURADOR Rodovia Dep. Jodo Leopoldo Jacomel, 12.162 - Sala 27 - Centro - Pinh: 83.323-410 + solonetwork.com.br | 0800 604 9596').
annex_document_status('contrato_ocs_192_2026',3,'contract_annex_document').
annex_source_unit('doc_ocs_192_2026',3,'page_53',[53],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura do 01. Diligência da Contratada na contratual por culpa da sistema operacional e aplicação execução contratual. Contratada. de penalidades. Atraso na 02. Os pagamentos referentes a implantação do Microsoft licenças e aos serviços só serão Defender for Cloud efetuados após a comprovação da ativação do licenciamento do fabricante e da implantação dos serviços de segurança e de gerenciamento. Fatos retardadores ou Período sem cobertura de 01. Diligência da Contratada na impeditivos da execução do licenciamentos e suporte execução contratual. Contrato próprios do risco técnico. 02. Planejamento empresarial. ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura do 01. Cumprimento pelo BNDES contratual por culpa do BNDES sistema operacional e aplicação das atividades necessárias a de penalidades. Atraso na regular execução contratual. implantação do Microsoft Defender for Cloud Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. 53').
annex_source_unit('doc_ocs_192_2026',3,'page_54',[54],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras Variação da inflação Aumento do custo do produto Reajuste pelo ICTI. e/ou do serviço. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. 54').
annex_source_unit('doc_ocs_192_2026',3,'page_55',[55],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de parceira Período sem cobertura do 01. Negociação com fabricante comercial do fabricante por sistema operacional e aplicação para manter a prestação do parte da Contratada de penalidades. Atraso na serviço. implantação do Microsoft 02. A contratação estabelece Defender for Cloud. que apenas parceiros classificados como Microsoft Government Partners possam participar do certame, em conformidade com as diretrizes de comercialização do próprio fabricante Microsoft para o segmento governamental. Ressalta-se que tal requisito decorre de política oficial do fabricante e não constitui restrição indevida à competitividade. Ademais, na hipótese de eventual perda da certificação pelo parceiro contratado, a Microsoft assegura a continuidade do fornecimento e do suporte, diretamente ou por meio da designação de parceiro habilitado, garantindo a mitigação de riscos e a manutenção dos serviços. Alterações no modelo de Possível impacto financeiro e 01. Negociação com fabricante comercialização e prestação do modificação dos níveis de para se adequar ao novo serviço pela fabricante prestação do serviço. modelo. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Estimativa incorreta de cores x Problemas na operação do 01. Opção de aquisição de versão Windows software licenças (True-UPs) para acomodar eventuais necessidades. 55').
annex_source_unit('doc_ocs_192_2026',3,'page_56',[56],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras Custos subestimados (créditos Estouro de orçamento/créditos e 01. Os créditos Azure serão Azure, Log Analytics, retenção) risco de interrupção de pagos no sistema de pagamento cobertura conforme o uso e foi adicionado um percentual de 10% como margem de segurança. Falhas de onboarding (Azure Servidores sem proteção/ 01. Liberação de URLs/portas. Arc, proxy/SSL inspection) telemetria; lacunas de detecção 02. Monitoramento ativo (Health checks). 03. Azure Policy para auto- onboarding. Arquitetura subdimensionada Lentidão, filas e gargalos na 01. Revisão por especialista. para o System Center distribuição/monitoramento 02. Planejamento da capacidade. D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação com necessário, ou ainda de valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. 56').
annex_document_status('contrato_ocs_192_2026',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_192_2026',4,'page_57',[57],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL SOLO NETWORK BRASIL S/A, com sede na Rodovia João Leopoldo Jacomel, nº 12162, Sala 27 a 48, 1º Andar, Bairro Centro, em Pinhais, Estado do Paraná, CEP 83.323-410, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 00.258.246/0001-68, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 192/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 57').
annex_source_unit('doc_ocs_192_2026',4,'page_58',[58],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 192/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 192/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 192/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer 58').
annex_source_unit('doc_ocs_192_2026',4,'page_59',[59],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 192/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter 59').
annex_source_unit('doc_ocs_192_2026',4,'page_60',[60],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 192/2026. DE ACORDO, RESPONSÁVEL 60').
annex_document_status('contrato_ocs_192_2026',5,'template_only').
annex_source_unit('doc_ocs_192_2026',5,'page_61',[61],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V – TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 192/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 61').
annex_source_unit('doc_ocs_192_2026',5,'page_62',[62],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 192/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 192/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 192/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 62').
annex_source_unit('doc_ocs_192_2026',5,'page_63',[63],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 192/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. 63').
annex_source_unit('doc_ocs_192_2026',5,'page_64',[64],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 192/2026, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 64').
annex_document_status('contrato_ocs_192_2026',6,'template_only').
annex_source_unit('doc_ocs_192_2026',6,'page_65',[65],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO VI - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL DO SUBCONTRATADO _____________________________, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade SOLO NETWORK BRASIL S/A para a prestação de parcela(s) dos serviços do Contrato OCS nº 192/2026 (SRM 4400007016) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 65').
annex_source_unit('doc_ocs_192_2026',6,'page_66',[66],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 192/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 192/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 192/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 66').
annex_source_unit('doc_ocs_192_2026',6,'page_67',[67],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 192/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade SOLO NETWORK BRASIL S/A e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Representante Legal do Subcontratado: ______________________________ 67').
document_unit_parent('c192_2026_norm_0001','c192_2026_main_00004').
contract_provenance('c192_2026_norm_0001','doc_ocs_192_2026',paragraphs([4])).
contract_provenance_page('c192_2026_norm_0001','doc_ocs_192_2026',pages([2])).
contract_clause('contrato_ocs_192_2026','c192_2026_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a contratação de Software Assurance e licenças para Windows Server e de créditos Azure para serviços de segurança contemplando treinamento, instalação e configuração e suporte técnico da solução, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 014/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c192_2026_norm_0001','contrato_ocs_192_2026').
contract_legal_relation('c192_2026_norm_0001','duty_to_act','c192_2026_provider','perform_contracted_service','none','general').
contract_action_target('c192_2026_norm_0001','perform_contracted_service','windows_server_azure_security').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c192_2026_lm_0001','duty_to_act').
instance_of('c192_2026_lm_0001','hsp_burden_or_lack').
legal_moment_source('c192_2026_lm_0001','c192_2026_norm_0001').
legal_moment_bearer('c192_2026_lm_0001','c192_2026_provider').
legal_moment_action('c192_2026_lm_0001','perform_contracted_service').
legal_moment_condition('c192_2026_lm_0001','none').
legal_moment_part_of_agreement('c192_2026_lm_0001','contrato_ocs_192_2026').
legal_relation_instance('c192_2026_norm_0001','duty_to_act','c192_2026_provider','perform_contracted_service').
document_unit_parent('c192_2026_norm_0002','c192_2026_main_00139').
contract_provenance('c192_2026_norm_0002','doc_ocs_192_2026',paragraphs([139])).
contract_provenance_page('c192_2026_norm_0002','doc_ocs_192_2026',pages([21])).
contract_clause('contrato_ocs_192_2026','c192_2026_norm_0002','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, David Silva Boechat, que atualmente exerce a função de Gerente da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c192_2026_norm_0002','contrato_ocs_192_2026').
contract_legal_relation('c192_2026_norm_0002','right_to_action','c192_2026_customer','audit_contract_execution','none','general').
contract_action_target('c192_2026_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c192_2026_lm_0002','right_to_action').
instance_of('c192_2026_lm_0002','sc_entitlement').
legal_moment_source('c192_2026_lm_0002','c192_2026_norm_0002').
legal_moment_bearer('c192_2026_lm_0002','c192_2026_customer').
legal_moment_action('c192_2026_lm_0002','audit_contract_execution').
legal_moment_condition('c192_2026_lm_0002','none').
legal_moment_part_of_agreement('c192_2026_lm_0002','contrato_ocs_192_2026').
legal_relation_instance('c192_2026_norm_0002','right_to_action','c192_2026_customer','audit_contract_execution').
document_unit_parent('c192_2026_norm_0003','c192_2026_main_00126').
contract_provenance('c192_2026_norm_0003','doc_ocs_192_2026',paragraphs([126])).
contract_provenance_page('c192_2026_norm_0003','doc_ocs_192_2026',pages([17])).
contract_clause('contrato_ocs_192_2026','c192_2026_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c192_2026_norm_0003','contrato_ocs_192_2026').
contract_legal_relation('c192_2026_norm_0003','duty_to_act','c192_2026_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c192_2026_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c192_2026_lm_0003','duty_to_act').
instance_of('c192_2026_lm_0003','hsp_burden_or_lack').
legal_moment_source('c192_2026_lm_0003','c192_2026_norm_0003').
legal_moment_bearer('c192_2026_lm_0003','c192_2026_provider').
legal_moment_action('c192_2026_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c192_2026_lm_0003','none').
legal_moment_part_of_agreement('c192_2026_lm_0003','contrato_ocs_192_2026').
legal_relation_instance('c192_2026_norm_0003','duty_to_act','c192_2026_provider','comply_with_signed_confidentiality_term').
annex_source_unit('doc_ocs_192_2026',4,'clausula_primeira',[57],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 192/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_192_2026',4,'clausula_primeira','c192_2026_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c192_2026_norm_0004','doc_ocs_192_2026',4,'clausula_primeira',[57]).
contract_clause('contrato_ocs_192_2026','c192_2026_norm_0004','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 192/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c192_2026_norm_0004','contrato_ocs_192_2026').
annex_legal_relation('c192_2026_norm_0004','duty_to_act','c192_2026_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c192_2026_norm_0004','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c192_2026_lm_0004','duty_to_act').
instance_of('c192_2026_lm_0004','hsp_burden_or_lack').
legal_moment_source('c192_2026_lm_0004','c192_2026_norm_0004').
legal_moment_bearer('c192_2026_lm_0004','c192_2026_provider').
legal_moment_action('c192_2026_lm_0004','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c192_2026_lm_0004','none').
legal_moment_part_of_agreement('c192_2026_lm_0004','contrato_ocs_192_2026').
legal_relation_instance('c192_2026_norm_0004','duty_to_act','c192_2026_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c192_2026_norm_0005','c192_2026_et_00002').
et_provenance('c192_2026_norm_0005','et_ocs_192_2026',paragraphs([2])).
et_provenance_page('c192_2026_norm_0005','et_ocs_192_2026',pages([29])).
et_clause_scope('c192_2026_norm_0005','general').
contract_clause('contrato_ocs_192_2026','c192_2026_norm_0005','ET 1.1','1.1. Contratação de Software Assurance e licenças para Windows Server e de créditos Azure para serviços de segurança contemplando treinamento, instalação e configuração e suporte técnico da solução.').
clause_of('c192_2026_norm_0005','contrato_ocs_192_2026').
et_legal_relation('c192_2026_norm_0005','duty_to_act','c192_2026_provider','provide_software_updates_and_support','none','general').
et_action_target('c192_2026_norm_0005','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c192_2026_lm_0005','duty_to_act').
instance_of('c192_2026_lm_0005','hsp_burden_or_lack').
legal_moment_source('c192_2026_lm_0005','c192_2026_norm_0005').
legal_moment_bearer('c192_2026_lm_0005','c192_2026_provider').
legal_moment_action('c192_2026_lm_0005','provide_software_updates_and_support').
legal_moment_condition('c192_2026_lm_0005','none').
legal_moment_part_of_agreement('c192_2026_lm_0005','contrato_ocs_192_2026').
legal_relation_instance('c192_2026_norm_0005','duty_to_act','c192_2026_provider','provide_software_updates_and_support').
document_unit_parent('c192_2026_norm_0006','c192_2026_et_00042').
et_provenance('c192_2026_norm_0006','et_ocs_192_2026',paragraphs([42])).
et_provenance_page('c192_2026_norm_0006','et_ocs_192_2026',pages([33])).
et_clause_scope('c192_2026_norm_0006','general').
contract_clause('contrato_ocs_192_2026','c192_2026_norm_0006','ET 4.2','4.2. A CONTRATADA deve realizar a instalação e configuração do Windows Defender for Cloud para até 550 (quinhentos e cinquenta) servidores físicos ou virtuais, Windows Server ou Red Hat Enterprise Linux, nas dependências das Unidades Funcionais do BNDES em que forem solicitadas, com apoio de equipe destacada pelo BNDES. Esse quantitativo corresponde a aproximadamente 50% dos servidores do BNDES, as demais instalações serão realizadas pela equipe técnica do BNDES.').
clause_of('c192_2026_norm_0006','contrato_ocs_192_2026').
et_legal_relation('c192_2026_norm_0006','duty_to_act','c192_2026_provider','install_and_configure_security_solution','upon_customer_request','general').
et_action_target('c192_2026_norm_0006','install_and_configure_security_solution','customer_servers').
action_type('install_and_configure_security_solution').
action_label('install_and_configure_security_solution','install and configure security solution').
instance_of('c192_2026_lm_0006','duty_to_act').
instance_of('c192_2026_lm_0006','hsp_burden_or_lack').
legal_moment_source('c192_2026_lm_0006','c192_2026_norm_0006').
legal_moment_bearer('c192_2026_lm_0006','c192_2026_provider').
legal_moment_action('c192_2026_lm_0006','install_and_configure_security_solution').
legal_moment_condition('c192_2026_lm_0006','upon_customer_request').
legal_moment_part_of_agreement('c192_2026_lm_0006','contrato_ocs_192_2026').
document_unit_parent('c192_2026_norm_0007','c192_2026_et_00042').
et_provenance('c192_2026_norm_0007','et_ocs_192_2026',paragraphs([42])).
et_provenance_page('c192_2026_norm_0007','et_ocs_192_2026',pages([33])).
et_clause_scope('c192_2026_norm_0007','general').
contract_clause('contrato_ocs_192_2026','c192_2026_norm_0007','ET 4.2','4.2. A CONTRATADA deve realizar a instalação e configuração do Windows Defender for Cloud para até 550 (quinhentos e cinquenta) servidores físicos ou virtuais, Windows Server ou Red Hat Enterprise Linux, nas dependências das Unidades Funcionais do BNDES em que forem solicitadas, com apoio de equipe destacada pelo BNDES. Esse quantitativo corresponde a aproximadamente 50% dos servidores do BNDES, as demais instalações serão realizadas pela equipe técnica do BNDES.').
clause_of('c192_2026_norm_0007','contrato_ocs_192_2026').
et_legal_relation('c192_2026_norm_0007','duty_to_act','c192_2026_provider','perform_on_site_service','upon_customer_request','general').
et_action_target('c192_2026_norm_0007','perform_on_site_service','customer_facilities').
action_type('perform_on_site_service').
action_label('perform_on_site_service','perform on site service').
instance_of('c192_2026_lm_0007','duty_to_act').
instance_of('c192_2026_lm_0007','hsp_burden_or_lack').
legal_moment_source('c192_2026_lm_0007','c192_2026_norm_0007').
legal_moment_bearer('c192_2026_lm_0007','c192_2026_provider').
legal_moment_action('c192_2026_lm_0007','perform_on_site_service').
legal_moment_condition('c192_2026_lm_0007','upon_customer_request').
legal_moment_part_of_agreement('c192_2026_lm_0007','contrato_ocs_192_2026').
document_unit_parent('c192_2026_norm_0008','c192_2026_et_00052').
et_provenance('c192_2026_norm_0008','et_ocs_192_2026',paragraphs([52])).
et_provenance_page('c192_2026_norm_0008','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_norm_0008','general').
contract_clause('contrato_ocs_192_2026','c192_2026_norm_0008','ET 4.7','4.7. A instalação da suíte Microsoft System Center deverá ser realizada em máquinas virtuais disponibilizadas no ambiente VMware on-premises do BNDES. A implantação deverá observar as melhores práticas recomendadas pelo fabricante, contemplando as configurações adequadas e o dimensionamento do número de máquinas virtuais necessárias para atender, de forma eficiente e segura, à demanda dos servidores cobertos pelas licenças adquiridas.').
clause_of('c192_2026_norm_0008','contrato_ocs_192_2026').
et_legal_relation('c192_2026_norm_0008','duty_to_act','c192_2026_provider','install_system_management_suite','none','general').
et_action_target('c192_2026_norm_0008','install_system_management_suite','customer_virtual_machines').
action_type('install_system_management_suite').
action_label('install_system_management_suite','install system management suite').
instance_of('c192_2026_lm_0008','duty_to_act').
instance_of('c192_2026_lm_0008','hsp_burden_or_lack').
legal_moment_source('c192_2026_lm_0008','c192_2026_norm_0008').
legal_moment_bearer('c192_2026_lm_0008','c192_2026_provider').
legal_moment_action('c192_2026_lm_0008','install_system_management_suite').
legal_moment_condition('c192_2026_lm_0008','none').
legal_moment_part_of_agreement('c192_2026_lm_0008','contrato_ocs_192_2026').
legal_relation_instance('c192_2026_norm_0008','duty_to_act','c192_2026_provider','install_system_management_suite').
document_unit_parent('c192_2026_norm_0009','c192_2026_et_00140').
et_provenance('c192_2026_norm_0009','et_ocs_192_2026',paragraphs([140])).
et_provenance_page('c192_2026_norm_0009','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_norm_0009','general').
contract_clause('contrato_ocs_192_2026','c192_2026_norm_0009','ET 6.1','6.1. O serviço de suporte técnico da CONTRATADA abrangerá o software Windows Defender for Cloud e a suíte Microsoft System Center e seu ecossistema. O serviço de suporte técnico não contempla o suporte técnico do fabricante.').
clause_of('c192_2026_norm_0009','contrato_ocs_192_2026').
et_legal_relation('c192_2026_norm_0009','duty_to_act','c192_2026_provider','provide_technical_support','none','general').
et_action_target('c192_2026_norm_0009','provide_technical_support','customer_systems').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c192_2026_lm_0009','duty_to_act').
instance_of('c192_2026_lm_0009','hsp_burden_or_lack').
legal_moment_source('c192_2026_lm_0009','c192_2026_norm_0009').
legal_moment_bearer('c192_2026_lm_0009','c192_2026_provider').
legal_moment_action('c192_2026_lm_0009','provide_technical_support').
legal_moment_condition('c192_2026_lm_0009','none').
legal_moment_part_of_agreement('c192_2026_lm_0009','contrato_ocs_192_2026').
legal_relation_instance('c192_2026_norm_0009','duty_to_act','c192_2026_provider','provide_technical_support').
document_unit_parent('c192_2026_norm_0010','c192_2026_et_00144').
et_provenance('c192_2026_norm_0010','et_ocs_192_2026',paragraphs([144])).
et_provenance_page('c192_2026_norm_0010','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_norm_0010','general').
contract_clause('contrato_ocs_192_2026','c192_2026_norm_0010','ET 6.5','6.5. O serviço de suporte técnico, sempre que necessário, deverá ser prestado nas instalações do BNDES (on-site), em todas as Unidades Funcionais especificadas no item 2 destas especificações técnicas, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
clause_of('c192_2026_norm_0010','contrato_ocs_192_2026').
et_legal_relation('c192_2026_norm_0010','duty_to_act','c192_2026_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c192_2026_norm_0010','make_technician_available_for_on_site_support','customer_facilities').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
instance_of('c192_2026_lm_0010','duty_to_act').
instance_of('c192_2026_lm_0010','hsp_burden_or_lack').
legal_moment_source('c192_2026_lm_0010','c192_2026_norm_0010').
legal_moment_bearer('c192_2026_lm_0010','c192_2026_provider').
legal_moment_action('c192_2026_lm_0010','make_technician_available_for_on_site_support').
legal_moment_condition('c192_2026_lm_0010','none').
legal_moment_part_of_agreement('c192_2026_lm_0010','contrato_ocs_192_2026').
legal_relation_instance('c192_2026_norm_0010','duty_to_act','c192_2026_provider','make_technician_available_for_on_site_support').
document_unit_parent('c192_2026_norm_0011','c192_2026_et_00145').
et_provenance('c192_2026_norm_0011','et_ocs_192_2026',paragraphs([145])).
et_provenance_page('c192_2026_norm_0011','et_ocs_192_2026',pages([38])).
et_clause_scope('c192_2026_norm_0011','general').
contract_clause('contrato_ocs_192_2026','c192_2026_norm_0011','ET 6.6','6.6. Na eventualidade de não ser possível a execução remota, a CONTRATADA deverá prestar o serviço presencialmente nas instalações do BNDES.').
clause_of('c192_2026_norm_0011','contrato_ocs_192_2026').
et_legal_relation('c192_2026_norm_0011','duty_to_act','c192_2026_provider','perform_on_site_service','if_remote_execution_not_possible','general').
et_action_target('c192_2026_norm_0011','perform_on_site_service','customer_facilities').
instance_of('c192_2026_lm_0011','duty_to_act').
instance_of('c192_2026_lm_0011','hsp_burden_or_lack').
legal_moment_source('c192_2026_lm_0011','c192_2026_norm_0011').
legal_moment_bearer('c192_2026_lm_0011','c192_2026_provider').
legal_moment_action('c192_2026_lm_0011','perform_on_site_service').
legal_moment_condition('c192_2026_lm_0011','if_remote_execution_not_possible').
legal_moment_part_of_agreement('c192_2026_lm_0011','contrato_ocs_192_2026').
document_unit_parent('c192_2026_norm_0012','c192_2026_et_00018').
et_provenance('c192_2026_norm_0012','et_ocs_192_2026',paragraphs([18])).
et_provenance_page('c192_2026_norm_0012','et_ocs_192_2026',pages([31])).
et_clause_scope('c192_2026_norm_0012','general').
contract_clause('contrato_ocs_192_2026','c192_2026_norm_0012','ET 3.6','3.6. Os serviços de garantia de atualização devem contemplar:').
clause_of('c192_2026_norm_0012','contrato_ocs_192_2026').
et_legal_relation('c192_2026_norm_0012','duty_to_act','c192_2026_provider','provide_software_updates_and_support','none','general').
et_action_target('c192_2026_norm_0012','provide_software_updates_and_support','customer_software_platform').
instance_of('c192_2026_lm_0012','duty_to_act').
instance_of('c192_2026_lm_0012','hsp_burden_or_lack').
legal_moment_source('c192_2026_lm_0012','c192_2026_norm_0012').
legal_moment_bearer('c192_2026_lm_0012','c192_2026_provider').
legal_moment_action('c192_2026_lm_0012','provide_software_updates_and_support').
legal_moment_condition('c192_2026_lm_0012','none').
legal_moment_part_of_agreement('c192_2026_lm_0012','contrato_ocs_192_2026').
legal_relation_instance('c192_2026_norm_0012','duty_to_act','c192_2026_provider','provide_software_updates_and_support').
document_unit_parent('c192_2026_norm_0013','c192_2026_et_00059').
et_provenance('c192_2026_norm_0013','et_ocs_192_2026',paragraphs([59])).
et_provenance_page('c192_2026_norm_0013','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_norm_0013','general').
contract_clause('contrato_ocs_192_2026','c192_2026_norm_0013','ET 4.10.4','4.10.4. Todas as informações sobre correções (patches) aplicadas nos softwares;').
clause_of('c192_2026_norm_0013','contrato_ocs_192_2026').
et_legal_relation('c192_2026_norm_0013','duty_to_act','c192_2026_provider','document_applied_software_patches','none','general').
et_action_target('c192_2026_norm_0013','document_applied_software_patches','customer_security_solution').
action_type('document_applied_software_patches').
action_label('document_applied_software_patches','document applied software patches').
instance_of('c192_2026_lm_0013','duty_to_act').
instance_of('c192_2026_lm_0013','hsp_burden_or_lack').
legal_moment_source('c192_2026_lm_0013','c192_2026_norm_0013').
legal_moment_bearer('c192_2026_lm_0013','c192_2026_provider').
legal_moment_action('c192_2026_lm_0013','document_applied_software_patches').
legal_moment_condition('c192_2026_lm_0013','none').
legal_moment_part_of_agreement('c192_2026_lm_0013','contrato_ocs_192_2026').
legal_relation_instance('c192_2026_norm_0013','duty_to_act','c192_2026_provider','document_applied_software_patches').
document_unit_parent('c192_2026_norm_0014','c192_2026_et_00055').
et_provenance('c192_2026_norm_0014','et_ocs_192_2026',paragraphs([55])).
et_provenance_page('c192_2026_norm_0014','et_ocs_192_2026',pages([34])).
et_clause_scope('c192_2026_norm_0014','general').
contract_clause('contrato_ocs_192_2026','c192_2026_norm_0014','ET 4.10','4.10. Concluídos os serviços de instalação e configuração, a CONTRATADA deverá apresentar documentação completa da solução implantada. A documentação apresentará, no mínimo, as seguintes informações:').
clause_of('c192_2026_norm_0014','contrato_ocs_192_2026').
et_legal_relation('c192_2026_norm_0014','duty_to_act','c192_2026_provider','deliver_implementation_documentation','none','general').
et_action_target('c192_2026_norm_0014','deliver_implementation_documentation','customer_security_solution').
action_type('deliver_implementation_documentation').
action_label('deliver_implementation_documentation','deliver implementation documentation').
instance_of('c192_2026_lm_0014','duty_to_act').
instance_of('c192_2026_lm_0014','hsp_burden_or_lack').
legal_moment_source('c192_2026_lm_0014','c192_2026_norm_0014').
legal_moment_bearer('c192_2026_lm_0014','c192_2026_provider').
legal_moment_action('c192_2026_lm_0014','deliver_implementation_documentation').
legal_moment_condition('c192_2026_lm_0014','none').
legal_moment_part_of_agreement('c192_2026_lm_0014','contrato_ocs_192_2026').
legal_relation_instance('c192_2026_norm_0014','duty_to_act','c192_2026_provider','deliver_implementation_documentation').
contract_risk_allocation('contrato_ocs_192_2026','risk_192_2026_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura do sistema operacional e aplicação de penalidades. Atraso na implantação do Microsoft Defender for Cloud','01. Diligência da Contratada na execução contratual. 02. Os pagamentos referentes a licenças e aos serviços só serão efetuados após a comprovação da ativação do licenciamento do fabricante e da implantação dos serviços de segurança e de gerenciamento.','Contratada').
contract_risk_allocation_source('risk_192_2026_001','doc_ocs_192_2026',53,102).
contract_risk_allocation('contrato_ocs_192_2026','risk_192_2026_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura de licenciamentos e suporte técnico.','01. Diligência da Contratada na execução contratual. 02. Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_192_2026_002','doc_ocs_192_2026',53,103).
contract_risk_allocation('contrato_ocs_192_2026','risk_192_2026_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura do sistema operacional e aplicação de penalidades. Atraso na implantação do Microsoft Defender for Cloud','01. Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_192_2026_003','doc_ocs_192_2026',53,202).
contract_risk_allocation('contrato_ocs_192_2026','risk_192_2026_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','01. Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_192_2026_004','doc_ocs_192_2026',53,203).
contract_risk_allocation('contrato_ocs_192_2026','risk_192_2026_005','Risco Atinente ao Tempo da Execução','Variação da inflação','Aumento do custo do produto e/ou do serviço.','Reajuste pelo ICTI.','BNDES').
contract_risk_allocation_source('risk_192_2026_005','doc_ocs_192_2026',54,102).
contract_risk_allocation('contrato_ocs_192_2026','risk_192_2026_006','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','01. Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_192_2026_006','doc_ocs_192_2026',54,202).
contract_risk_allocation('contrato_ocs_192_2026','risk_192_2026_007','Risco da Atividade Empresarial','Perda da condição de parceira comercial do fabricante por parte da Contratada','Período sem cobertura do sistema operacional e aplicação de penalidades. Atraso na implantação do Microsoft Defender for Cloud.','01. Negociação com fabricante para manter a prestação do serviço. 02. A contratação estabelece que apenas parceiros classificados como Microsoft Government Partners possam participar do certame, em conformidade com as diretrizes de comercialização do próprio fabricante Microsoft para o segmento governamental. Ressalta-se que tal requisito decorre de política oficial do fabricante e não constitui restrição indevida à competitividade. Ademais, na hipótese de eventual perda da certificação pelo parceiro contratado, a Microsoft assegura a continuidade do fornecimento e do suporte, diretamente ou por meio da designação de parceiro habilitado, garantindo a mitigação de riscos e a manutenção dos serviços.','BNDES').
contract_risk_allocation_source('risk_192_2026_007','doc_ocs_192_2026',55,102).
contract_risk_allocation('contrato_ocs_192_2026','risk_192_2026_008','Risco da Atividade Empresarial','Alterações no modelo de comercialização e prestação do serviço pela fabricante','Possível impacto financeiro e modificação dos níveis de prestação do serviço.','01. Negociação com fabricante para se adequar ao novo modelo.','BNDES').
contract_risk_allocation_source('risk_192_2026_008','doc_ocs_192_2026',55,103).
contract_risk_allocation('contrato_ocs_192_2026','risk_192_2026_009','Risco Técnico e/ou Operacional','Estimativa incorreta de cores x versão Windows','Problemas na operação do software','01. Opção de aquisição de licenças (True-UPs) para acomodar eventuais necessidades.','BNDES').
contract_risk_allocation_source('risk_192_2026_009','doc_ocs_192_2026',55,202).
contract_risk_allocation('contrato_ocs_192_2026','risk_192_2026_010','Risco Técnico e/ou Operacional','Custos subestimados (créditos Azure, Log Analytics, retenção)','Estouro de orçamento/créditos e risco de interrupção de cobertura','01. Os créditos Azure serão pagos no sistema de pagamento conforme o uso e foi adicionado um percentual de 10% como margem de segurança.','BNDES').
contract_risk_allocation_source('risk_192_2026_010','doc_ocs_192_2026',56,102).
contract_risk_allocation('contrato_ocs_192_2026','risk_192_2026_011','Risco Técnico e/ou Operacional','Falhas de onboarding (Azure Arc, proxy/SSL inspection)','Servidores sem proteção/ telemetria; lacunas de detecção','01. Liberação de URLs/portas. 02. Monitoramento ativo (Health checks). 03. Azure Policy para auto- onboarding.','BNDES').
contract_risk_allocation_source('risk_192_2026_011','doc_ocs_192_2026',56,103).
contract_risk_allocation('contrato_ocs_192_2026','risk_192_2026_012','Risco Técnico e/ou Operacional','Arquitetura subdimensionada para o System Center','Lentidão, filas e gargalos na distribuição/monitoramento','01. Revisão por especialista. 02. Planejamento da capacidade.','BNDES').
contract_risk_allocation_source('risk_192_2026_012','doc_ocs_192_2026',56,104).
contract_risk_allocation('contrato_ocs_192_2026','risk_192_2026_013','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','01. Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_192_2026_013','doc_ocs_192_2026',56,202).
