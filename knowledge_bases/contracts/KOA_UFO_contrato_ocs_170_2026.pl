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

% === ABox: OCS 170/2026 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_170_2026','Contrato_OCS_170_2026.pdf','96f775ad73a712f117bbe152dc18966c7474209544ff4eed283633de902a76a2',61).
fkm_document_for_contract('doc_ocs_170_2026','contrato_ocs_170_2026').
source_page('doc_ocs_170_2026',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 170/2026 CONTRATO SAP Nº 4400006996 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMERCIO & DISTRIBUICAO LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMERCIO & DISTRIBUICAO LTDA, com sede na Avenida Silva Jardim, 2600, conjunto 204, condomínio New Zealand Empresarial, bairro Água Verde, Curitiba, Paraná, CEP 80.240-020, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19, e FILIAL na Rodovia Antônio Heil, 6250, Km 6, Galpão C, Módulo 38, Bairro Itaipava, CEP 88.318-112, Município de Itajaí, Estado de Santa Catarina, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004- 61, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 013/2026 - BNDES, autorizado em 17/04/2026, por intermédio da IP ATI/DESET nº 13/2026, de 15/04/2026, conforme previsão orçamentária sob as rubricas n° 1750100071, 3101700040, 3101600011 e 3101700010, centro de custos nº ATI/DESET - BN30005000 e CC TI1 - BN0004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a aquisição de 1 (um) equipamento fitoteca automatizada compatível com o modelo de fita IBM 3592 JC, fitas de limpeza e os serviços de instalação, configuração, garantia e assistência técnica, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de: 1').
source_page('doc_ocs_170_2026',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a) Até 12 (doze) meses contados da assinatura do Contrato, considerando-se o somatório dos prazos referentes à aquisição dos equipamentos, instalação, conforme prazos estabelecidos no item Erro! Fonte de referência não encontrada. do Termo de Referência, e uma margem de segurança, encerrando-se com a emissão do Termo de Recebimento Definitivo do equipamento; b) 60 (sessenta) meses contados da emissão do “Termo de Recebimento da Instalação”, no que se refere aos serviços de assistência técnica à solução, com possibilidade de prorrogação por até mais 60 (sessenta) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. 2').
source_page('doc_ocs_170_2026',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 3.744.181,54 (três milhões, setecentos e quarenta e quatro mil, cento e oitenta e um reais e cinquenta e quatro centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, na forma prevista nas Especificações Técnicas, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa desta: fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento dos tributos, se a legislação tributária assim exigir – 3').
source_page('doc_ocs_170_2026',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato. Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato; II. número do pedido SAP, a ser informado pelo Gestor do Contrato; III. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; IV. descrição detalhada do objeto executado e dos respectivos valores; 4').
source_page('doc_ocs_170_2026',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 V. período de referência da execução do objeto; VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; IX. CNPJ do tomador do serviço: 33.657.248/0001-89; X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XI. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XIII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso; II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e 5').
source_page('doc_ocs_170_2026',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento). Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 12/05/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa 6').
source_page('doc_ocs_170_2026',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; 7').
source_page('doc_ocs_170_2026',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, 8').
source_page('doc_ocs_170_2026',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 no valor de R$ 187.209,07 (cento e oitenta e sete mil, duzentos e nove reais e sete centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. 9').
source_page('doc_ocs_170_2026',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: 10').
source_page('doc_ocs_170_2026',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato. XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; 11').
source_page('doc_ocs_170_2026',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. 12').
source_page('doc_ocs_170_2026',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob 13').
source_page('doc_ocs_170_2026',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas 14').
source_page('doc_ocs_170_2026',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. 15').
source_page('doc_ocs_170_2026',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. 16').
source_page('doc_ocs_170_2026',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Gedir Fabiano de Moraes Gonçalves, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Leonardo Ferreira Moura e Felipe Belsholff Pina, que atualmente exerce estão lotados na ATI/DESET/GPRO; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, 17').
source_page('doc_ocs_170_2026',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: 18').
source_page('doc_ocs_170_2026',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos 19').
source_page('doc_ocs_170_2026',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que 20').
source_page('doc_ocs_170_2026',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; e XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 013/2026 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. 21').
source_page('doc_ocs_170_2026',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ VS DATA COMERCIO & DISTRIBUICAO LTDA Testemunhas: ___________________________________ _________________________________ 22').
source_page('doc_ocs_170_2026',23,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES ANEXO | - TERMO DE REFERENCIA 1. OBJETO 1.1. Contratagao de 1 (um) equipamento fitoteca automatizada compativel com o modelo de fita IBM 3592 JC, fitas de limpeza e os servigos de instalagao, configuragao, garantia e assisténcia técnica pelo prazo de 60 (sessenta) meses de acordo com as seguintes especificagdes técnicas. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os escrit6rios do BNDES listados na tabela abaixo serao denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). ades Funcionais A. Rio de Janeiro (Data Center principal e prédio administrativo) DC1 - Data Center principal do BNDES EDSERJ - Edificio de Servigos do BNDES Avenida Republica do Chile, 100 Centro - CEP: 20031-917 - Rio de Janeiro - RJ B. Rio de Janeiro (Data Center alternativo e sala de operacdes) DC2 - Data Center alternativo do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - Rio de Janeiro - RJ CEP: 22783-111 2.2. Durante a vigéncia do CONTRATO o BNDES podera mover os componentes da solugao entre as suas unidades sem prejuizo ao servigo de garantia e assisténcia técnica prestado pela CONTRATADA. 2.2.1. Em relagao as localidades listadas no item 2.1, podera haver alteracao de enderego durante a vigéncia do CONTRATO, devendo ser mantidas as obrigagcdes da CONTRATADA listadas nestas especificagdes técnicas, sem custos adicionais para o BNDES. O novo enderego estara localizado dentro de um raio de até 100 km (cem quilémetros) da localidade A (EDSERv). 3. CONDIGOES GERAIS. 3.1. Todos os componentes das solucées, sejam eles hardware ou software deverao fazer parte da linha de produgao do respectivo fabricante na data da sessao de abertura das propostas e nao devem possuir data de fim de comercializagado e/ou assisténcia técnica anunciada. Para aferir esta informacao, a equipe técnica do BNDES fara a consulta ao site do fabricante na Internet, onde devera constar 0 produto e/ou material como em produgao. 3.1.1. Eventualmente na condigao do site do fabricante nao possuir a informagao ou estiver indisponivel, sera aceita declaragao timbrada, em lingua portuguesa (ou tradugao juramentada junto a original em lingua estrangeira) e assinada pelo setor comercial do fabricante. Nela, devem constar informagdes que possam identificar o(s) equipamento(s) a serem fornecido(s) ao BNDES, as informacdes acerca da linha de produgao, do fim da comercializagao e do fim da assisténcia técnica. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servico ATIDESET/GPRO Gerente ATIDESETIGPRO Mate, 11816-8 Matr. 09510-9 23').
source_page('doc_ocs_170_2026',24,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital BIBNDES vriisie cess arvotser MS 3.1.2. Os documentos, fisicos ou digitais, devem ser passiveis de verificagéo de autenticidade. 3.2. Todos os equipamentos fornecidos deverao ser novos e acondicionados em suas embalagens originais de fabrica, e virem acompanhados dos manuais de instalagao em portugués do Brasil ou em inglés podendo ser impressos ou em midia digital. 3.3. Deverao ser fornecidos em conjunto com a solugao ofertada, todos os acessorios, softwares, licengas de uso e opcionais necessarios para atendimento as caracteristicas definidas no escopo destas especificagdes. 3.4. Todos os softwares integrantes da solugao ofertada devem ser fornecidos na versao mais nova comercializada na data da abertura das propostas. 3.5. As caracteristicas técnicas descritas para todos os equipamentos, dispositivos, materiais, softwares e servicos solicitados neste documento sao as caracteristicas minimas que devem ser atendidas pelos LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compativeis com os requisitos destas especificagdes. 3.6. A equipe técnica que dara suporte a licitagao podera, sempre que julgar necessario, realizar consultas com 0 objetivo de esclarecer duvidas quanto ao atendimento dos requisitos técnicos minimos exigidos. 4. VISTORIA 4.1. Os LICITANTES terdo direito, a seu critério, de visitar as dependéncias do BNDES para fins de vistoria, com o objetivo de avaliar as condigdes dos servigos a serem realizados, em dias e horarios previamente acordados. 4.2. O LICITANTE que nao realizar a vistoria nao podera alegar qualquer desconhecimento das condigdes para a perfeita compreensao do objeto e integral execugao contratual nos termos previstos nas Especificagées Técnicas. 4.3. Durante a vistoria, as empresas interessadas serao acompanhadas por um representante do BNDES, devendo marcar previamente a visita pelo e-mail licitacoes.infra@bndes.gov.br. 4.4. Todas as vistorias deverao ocorrer em até 2 (dois) dias Uteis antes da data de abertura das propostas. 4.5. As vistorias serao realizadas em dias Uteis no horario local entre 10:00h e 18:00h. 4.6. A vistoria podera ser utilizada pelos LICITANTES para aferir as condigdes gerais dos servigos a serem executados, tais como: 4.6.1. A viabilidade e forma de transporte dos equipamentos para o CPD e para o local, dentro do CPD, designado para a instalacao. 4.6.2. A viabilidade e forma de uso da infraestrutura elétrica ja existente no local designado do CPD para instalagao dos equipamentos, tal como: a quantidade e tipo de plugs, de tomadas, de disjuntores e de cabos, a disponibilidade de circuitos elétricos bifasicos, a tensao elétrica e as demais caracteristicas técnicas necessarias para o pleno funcionamento da solugao. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servico ATIDESET/GPRO Gerente ATIDESETIGPRO Mate, 11816-8 Matr. 09510-9 24').
source_page('doc_ocs_170_2026',25,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 4.6.3. A viabilidade e forma de uso da infraestrutura de cabeamento estruturado ja existente no local designado do CPD para instalagao dos equipamentos, tal como: compatibilidade e existéncia da infraestrutura para conectar o(s) equipamento(s) e as demais caracteristicas téecnicas necessarias para o pleno funcionamento destes. 4.6.4. A viabilidade e forma de posicionar as saidas de ventilagao dos equipamentos de forma a respeitar 0 conceito de corredor quente e corredor frio do CPD. 4.6.5. A viabilidade e forma de instalagéo dos equipamentos no espaco fisico designado pelo BNDES no CPD. 4.6.6. Durante a vistoria, nas dependéncias do CPD, nao sera permitido o porte de imas, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicagao de voz e de dados de qualquer tipo, de cameras fotograficas e de video, de alimentos, de liquidos ou de quaisquer outros elementos estranhos as atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES. 4.7. Nesta vistoria, as empresas interessadas podem verificar as condigdes e o grau de dificuldade para realizagao dos servigos, podendo ser efetuados os exames e as medigdes necessarias. 4.8. A vistoria podera ser realizada quantas vezes a empresa interessada julgar necessario para a elaboracao de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessarios para o total conhecimento de todas as particularidades dos servigos, nao sendo aceitas, para efeitos legais, posteriores alegagdes de desconhecimento, decorrente de erros ou impericias no levantamento executado. 5. PROPOSTA DE PRECOS 5.1. O LICITANTE devera cotar em valores unitarios e globais, para o fornecimento do equipamento fitoteca, das fitas de limpeza, instalagao e demais servigos do objeto da licitagao, acrescidos de todos os componentes, acessorios, software, licen¢as de uso e opcionais necessarios a operacao plena do conjunto, de acordo com as exigéncias do edital e seus anexos. 5.2. A Proposta de Pregos devera conter obrigatoriamente os seguintes itens abaixo relacionados: 5.2.1. Descrigao do OBJETO. 5.2.2. Identificagao do LICITANTE: nome, enderego completo, CEP e CNPu. 5.2.3. Identificagao do responsavel, com seu CPF e e-mail. 5.2.4. Data e assinatura do responsavel. 5.2.5. Prazo de validade da proposta. 5.2.6. Descrigao das caracteristicas dos equipamentos que serao utilizados. 5.2.7. Planilhas com as cotagdes, conforme modelo em formato Excel disponibilizado junto ao edital. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servico ATIDESET/GPRO Gerente ATIDESETIGPRO Mate, 11816-8 Matr. 09510-9').
source_page('doc_ocs_170_2026',26,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 5.3. Os precgos deverao ser preenchidos conforme o respectivo modelo de planilha disponibilizado, cabendo a equipe do BNDES, responsavel pela andalise técnica das propostas, a validagao dos resultados dos calculos apresentados pelo LICITANTE. 5.4. As descrigdes constantes nos modelos de planilhas de precos, estao apresentadas sob forma resumida, sendo obrigatéria, portanto, a consulta as respectivas especificagdes neste documento, para a correta definigao do material, equipamentos e servigos a serem fornecidos. 5.5. Nos precos cotados deverao estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis. 5.6. A Proposta de Prego devera ser redigida em lingua portuguesa, salvo quanto as expresses técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de precos ou qualquer outra condigao que induza o julgamento a ter mais de um resultado, com todos os pregos expressos em Reais (R$). 5.7. A Proposta devera ter prazo de validade nao inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas. 5.8. O valor global da proposta comercial correspondera ao somatorio dos precos globais de aquisigao dos equipamentos, softwares e acessérios, em conjunto com o prego dos servicos, além do valor correspondente a 60 (sessenta) meses do servico de assisténcia técnica, conforme a Planilha de Formagao de Pregos disponibilizada em arquivo digital no formato Excel. 5.9. Os LICITANTES nao poderd@o alterar a estrutura das planilhas de formagao de precos. 6. REQUISITOS PARA HABILITAGAO 6.1. Deverao ser apresentados atestado(s) de capacidade técnica, expedido(s) por pessoa(s) juridica(s) de direito publico ou privado, que comprove(m) que o LICITANTE executou ou executa, de maneira satisfatoria, objeto da mesma natureza ou similar ao respectivo item da presente licitagao. 6.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitagao o fornecimento, instalagao e prestagao de servicos de assisténcia técnica por, pelo menos, 12 (doze) meses consecutivos, de um equipamento fitoteca. 6.3. Nao sera aceito somatdrio de atestados para a comprovagao da capacidade técnica. 6.4. O(s) atestado(s) devera(ao) conter as seguintes informagdes minimas: 6.4.1. Nome comercial da(s) sociedade(s) atestante(s); 6.4.2. O periodo de execugao do servigo; 6.4.3. Nome, cargo/fungao e contato corporativo do(s) representante(s) da(s) sociedade(s) atestante(s) que vier(em) a assinar 0(s) atestado(s); 6.4.4. Descrigao do objeto atestado, contendo dados que permitam a aferigao de sua similaridade com o objeto licitado; 6.4.5. Data da emiss&o do(s) atestado(s). Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servico ATIDESET/GPRO Gerente ATIDESETIGPRO Mate, 11816-8 Matr. 09510-9 26').
source_page('doc_ocs_170_2026',27,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 6.5. | Considerando a relevancia dos servicgos para o BNDES, serao exigidos os indices econdmico-financeiros usualmente adotados no ambito das contratagdes publicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvéncia Geral (SG), observando-se que, caso os indices apresentem resultado inferior a 1, o LICITANTE devera comprovar que possui patriménio liquido ou capital social de, no minimo, 10% (dez por cento) do valor global da contratagao. 7. REQUISITOS PARA ACEITAGAO DA PROPOSTA 7.1. Serao exigidos, para aceitagao da proposta, os seguintes requisitos: 7.1.1. Planilha de pregos, conforme requisitos do item 5 deste Anexo e arquivo digital em formato Excel disponibilizado. 7.1.2. Declaragao de que a proposta comercial atende a todos os prazos, requisitos e especificagdes técnicas, conforme modelo definido no Edital. 7.1.2.1. A declaragao devera conter uma comprovagao ponto a ponto, do atendimento aos requisitos e caracteristicas técnicas exigidas neste documento, por meio de referéncia a documento oficial do fabricante, incluindo pagina e paragrafo onde pode ser encontrada a mengao expressa ao atendimento da funcionalidade. 7.1.3. Caso o LICITANTE nAo seja o proprio fabricante da solugao, declaracao do proprio LICITANTE de que a garantia e o servico de assisténcia técnica serao contratados pelo LICITANTE junto ao fabricante da solugao ofertada, para todo o material e equipamentos fornecidos durante toda a vigéncia do servico de assisténcia técnica, conforme modelo definido no Edital. 7.1.4. Documento contendo, obrigatoriamente, a descrig¢aéo detalhada com cédigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitagao. 7.1.5. _Documentagao complementar, se requisitada pela Equipe Técnica de apoio ao Pregoeiro ou a Comissao, tais como catalogos, manuais, pagina impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento as especificagées. 7.1.5.1. Caso nao seja possivel comprovar a adequagao as especificagdes técnicas através dos documentos acima citados, sera aceita a apresentagao de “Declaragao do Fabricante” assinada pelo seu representante legal ou por empregados ou prepostos aos quais tenham sido outorgados poderes para esse fim, comprovando o atendimento da exigencia. 7.1.5.2. Na hipdtese de conflito entre a informagao sobre atendimento a requisito técnico que consta na documentagao complementar e a que consta na “Declaragao do Fabricante”, prevalecera, para fins de analise por parte do BNDES, 0 disposto na documentagao complementar apresentada. 7.2. A LICITANTE devera apresentar declaragao que possui autorizagao formal do fabricante para comercializar 0 equipamento e servicos objeto desta contratagao. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servico ATIDESET/GPRO Gerente ATIDESETIGPRO Mate, 11816-8 Matr. 09510-9 27').
source_page('doc_ocs_170_2026',28,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 7.3. Como condigao para aceitagao da proposta, a equipe técnica que dara suporte a licitagao podera, sempre que julgar necessario, realizar diligéncia com vistas a comprovagao das caracteristicas técnicas exigidas para os equipamentos e softwares. 8. ESPECIFICAGOES TECNICAS 8.1. No ambito deste documento, a partir deste ponto, o termo “solugao” passa a designar o conjunto integrado de hardware e software, enquanto o termo “equipamento” refere-se exclusivamente ao componente de hardware. 8.2. A CONTRATADA devera fornecer 1 (uma) solucao para gerenciamento de fitas magnéticas tipo 3592 JC. 8.3. FITOTECA 8.3.1. O equipamento devera ser do tipo biblioteca de fitas (fitoteca) automatizada, nova e de primeiro uso, com capacidade interna para pelo menos 550 (quinhentos e cinquenta) slots para fitas modelo 3592 JC, plenamente acessiveis e gerenciaveis pelo sistema de controle da biblioteca. 8.3.2. O equipamento devera possuir no minimo 12 (doze) drives modelo 3592, compativeis com as fitas modelo IBM 3592JC para leitura e gravagao, cada um com velocidade nativa de leitura e gravagao de, pelo menos, 300 GBps (trezentos gigaBytes por segundo). 8.3.3. Cada drive de fita deve possuir 2 (duas) portas fibre channel de 8 Gbps (oito giga bits por segundo). 8.3.4. A solugao devera suportar operacao simultanea de multiplos drives. 8.3.5. A solugao deve suportar a automacao completa de movimentagao das fitas gerenciavel pelo sistema operacional Windows Server versao 2019 e superiores. 8.3.6. A solucao deve ser plenamente compativel com softwares de backup IBM Storage Protect (antigo TSM). 8.3.7. O equipamento devera incluir recursos de gerenciamento, monitoramento, logs de operacao, redundancia de componentes criticos, exceto para o brago robotico, e estar apto a operar em regime 24x7, atendendo a ambiente de missao critica. 8.3.8. O equipamento deve possuir ao menos 2 (duas) portas de rede Ethernet 1000BASE- T (par trangado RJ-45), 1000BASE-SX multimodo ou 10GBASE-SR multimodo, com seus respectivos transceivers compativeis e respectivos conectores LC para configuragao e administragao do equipamento. 8.4. FITAS DE LIMPEZA 8.4.1. Até 40 (quarenta) fitas de limpeza. 8.4.2. As fitas de limpeza deverao ser novas, originais, de primeiro uso, acondicionado em embalagem original de fabrica, lacrada e plenamente compativeis com drives de fita padrao IBM TS1160/1150, devendo atender integralmente as recomendagdes técnicas do fabricante dos drives quanto ao processo de limpeza automatica. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servico ATIDESET/GPRO Gerente ATIDESETIGPRO Mate, 11816-8 Matr. 09510-9 28').
source_page('doc_ocs_170_2026',29,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital BIBNDES rises tcreesingmes Sons exes 8.4.3. Capacidade de limpeza da fita de 50 usos. 8.4.4. Fitas de limpeza Part number 18P7535. 8.4.5. Cada fita de limpeza devera possuir identificagao eletrénica (memory chip) compativel com os drives 3592, permitindo o controle automatico de uso e a inibigado do cartucho apés 0 atingimento do numero maximo de ciclos de limpeza suportados, conforme especificagao do fabricante. 8.4.6. As fitas de limpeza deverao ser compativeis com operagao em bibliotecas de fitas automatizadas (fitotecas), incluindo movimentagao robotica, reconhecimento automatico pelo drive e execugao segura do procedimento de limpeza, sem necessidade de intervengao manual adicional. 8.4.7. Por fim, as fitas de limpeza deverao possuir garantia contra defeitos de fabricagao, assegurando a confiabilidade do processo de manutengao preventiva da fitoteca corporativa. 8.4.8. O quantitativo de fitas magnéticas indicado neste Termo de Referéncia é estimativo e destinado exclusivamente ao planejamento da contratagao, nao implicando compromisso do BNDES quanto a aquisicao ou ao consumo total ou parcial das quantidades previstas, que estarao condicionadas as necessidades efetivas e a formalizagao do respectivo instrumento contratual. 8.5. INFRAESTRUTURA 8.5.1. O BNDES ira prover 0 cabeamento de rede dptico e metalico conforme os padrées e quantitativos definidos a seguir: 8.5.1.1. Optico (multimodo OM3 e monomodo OS1, OS2 ou ITU-T G.652.D): cassetes MPO (traseira) x LC duplex (frontal), distribuidores internos épticos (DIO) modulares de alta densidade 1U (para encaixe de, no minimo, 3 cassetes de 24 fibras) e cabos dpticos trunk MPO. 8.5.1.2. Metalico (blindado): tomadas fémeas RJ45 (para encaixe nos pontos de consolidagao e nos patch panels), pontos de consolidagao, cabo blindado categoria 6A e patch panels angulares descarregados 1U 48 (quarenta e oito) portas. 8.5.1.3. Serao disponibilizados até 24 (vinte e quatro) enlaces dpticos (portas e cabeamentos) para a interligagao do equipamento com os switches SAN do BNDES 8.5.1.4. Serao disponibilizados até 4 (quatro) enlaces dpticos (portas e cabeamentos) ou até 4 (quatro) enlaces metalicos (portas e cabeamentos) para a interligacao do equipamento com os switches LAN do BNDES. 8.5.1.5. | Para cada enlace fornecido, sera disponibilizado um par de cordées (patches cords) conforme especificagao a seguir: 8.5.1.6. Optico: cordao de 3 (trés) metros de fibras multimodo OM3 com conectores LC duplex. 8.5.1.7. Metalico: cordao de 3 (trés) metros de pares metalicos blindados categoria 6A com conectores RJ45. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servico ATIDESET/GPRO Gerente ATIDESETIGPRO Mate, 11816-8 Matr. 09510-9 29').
source_page('doc_ocs_170_2026',30,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 8.5.2. Caso a infraestrutura do Data Center alternativo do BNDES nao tenha capacidade ou nao seja compativel para conectar todas as portas da solugao a ser fornecida, a CONTRATADA devera fornecer, instalar e manter suporte em uma infraestrutura adicional para atender a este propésito, que ira compor a solugao. 8.5.3. O gerenciamento de toda a solugao devera ser realizado por meio de interface grafica acessivel via web, com controle de acesso seguro via Hypertext Transfer Protocol Secure (HTTPS), bem como interface Command Line Interface (CLI) com controle de acesso seguro via Transport Layer Security (TLS) ou Secure Socket Layer (SSL). 8.6. GERENCIAMENTO 8.6.1. A solucao devera possibilitar a identificagao de problemas e monitoramento do uso do equipamento. 8.6.2. Devera permitir monitoramento proativo por meio de uma conex€o via Internet, auma central de assisténcia técnica do fabricante ou de um representante autorizado, que opere em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana. Esse monitoramento deve permitir a abertura automatica de chamados de assisténcia técnica para reposicao de componentes defeituosos ou de componentes que apresentem indicios de falha iminente. 8.6.3. O monitoramento remoto devera permitir a sua ativagao e desativacao a qualquer momento pelo BNDES. 8.7. CARACTERISTICAS FISICAS E ELETRICAS 8.7.1. Alimentagao redundante: Todos os equipamentos da solugao deverao utilizar 2 (duas) linhas de fornecimento de energia elétrica de forma que continue em operagao em caso de falha do fornecimento de energia em uma das linhas. Cada linha de alimentagao do Data Center ira fornecer, no maximo, 10 kW (dez Kilowatts), com configuragao de circuitos bifasicos (2 fases + neutro + terra) ou trifasicos (3 fases + neutro + terra), ambos com frequéncia de 60Hz (sessenta Hertz) e diferenga de tensao de 220V (duzentos e vinte Volts) entre fases. 8.7.1.1. O funcionamento da alimentagao e da fonte redundante deve ser testada antes da solugao entrar em produgao. 8.7.2. Consumo de energia: O consumo de cada rack nao podera ultrapassar 8 (oito) KW. 8.7.3. Peso maximo: cada equipamento devera atender as restrigdes de carga do piso elevado conforme abaixo: 8.7.3.1. Carga concentrada maxima de 500 kg (quinhentos quilos). 8.7.3.2. Carga distribuida maxima de 1.400 kg/m? (mil e quatrocentros quilos por metro quadrado). 8.7.3.3. Carga rolante maxima de 300 kg (trezentos quilos - roda de 3”). 8.7.4. Refrigeracao a ar: deve ser totalmente refrigerado a ar e possuir exaustao do ar quente pela parte traseira ou pelo topo dos gabinetes (racks). Se a exaustao for feita pelo topo dos racks, devera ser fornecido e instalado pela CONTRATADA os rebatedores e acessorios necessarios para preserva a segregagao de corredores quentes e frios do CPD do BNDES. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo AT/DESET/GPRO Gerente ATIDESET/GPRO Male. 11816-8 Matr. 09510-9 30').
source_page('doc_ocs_170_2026',31,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 9. 9.1. 9.2. 9.3. 9.4. 9.5. 9.6. 8.7.5. A solugao deve ser capaz de operar entre 18°C e 32°C. 8.7.6. Os equipamentos com dissipagao ativa deverao possuir ventiladores hot-pluggable, com redundancia N+1, ou seja, deve haver um ventilador adicional para redundancia, de forma que seja possivel substituir um ventilador defeituoso sem a necessidade de interromper o funcionamento do sistema e sem danos ao equipamento. 8.7.7. A CONTRATADA devera observar que a solugao e quaisquer componentes necessarios a sua instalagao (tal como bastidores) devem passar pelas portas (externas e internas) dos CPDs do BNDES, cujas dimensées limite sao 1,95m (um virgula noventa e cinco metro) de altura e 0,9m (nove décimos de metro) de largura e deverao ser observados todos os espagos disponiveis para sua movimentagao até a localizacao definitiva dentro dos CPDs. PRAZOS E CONDIGOES DA ENTREGA DOS PRODUTOS E DA PRESTACAO DOS SERVICOS O BNDES encaminhara em até 90 (noventa) dias corridos da assinatura do contrato uma solicitagao formal de entrega autorizando a CONTRATADA a tomar as providéncias necessarias para a entrega dos materiais. Na ocasiao o BNDES ira definir a Unidade Funcional do BNDES onde sera a entrega, dentre as opcdes estabelecidas no item 2. A entrega devera ser comunicada ao Gestor do Contrato com antecedéncia prévia de 24 (vinte e quatro) horas. Nesta comunicagao, deverda ser enviada ao Gestor do Contrato arelacao dos materiais a serem entregues, identificados pelos respectivos part-numbers e numeros de série, dimensdes, peso e quantidade de volumes que serao entregues, bem como, cdpia das notas fiscais de remessa que acompanharao as mercadorias durante o transporte. A entrega devera ser realizada de segunda a sexta-feira, nos seguintes horarios: das 10h30min as 12h30min e das 13h30min as 16h30min. Entregas fora destes dias e horarios so poderao ser realizadas com a anuéncia do gestor do contrato. A CONTRATADA sera responsavel pela entrega das mercadorias nas areas e enderego indicados pelo BNDES, devendo prover a equipe, as ferramentas e os equipamentos necessarios para realizar o transporte. Caso o BNDES identifique, no momento da entrega das mercadorias, que a CONTRATADA nao apresenta os recursos necessarios para realizar o servigo de maneira adequada, a entrega podera ser cancelada, sem que isto venha a justificar qualquer dilagéo nos prazos, aumento dos custos previstos ou alteracao dos compromissos assumidos junto ao BNDES. A CONTRATADA devera corrigir as falhas apontadas pelo BNDES e reagendar o servigo de entrega. A CONTRATADA cevera cumprir em até 30 (trinta) dias corridos, contados a partir da solicitagao formal de entrega, emitida através de e-mail ou carta pelo Gestor do Contrato, os seguintes requisitos, como condigao para emissao dos “Termos de Recebimento Provisorio”: 9.6.1. Realizar uma Reuniao de Abertura do Projeto com a equipe do BNDES, em uma das unidades funcionais listadas no item 2 ou através de videoconferéncia, onde serao apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execugao do projeto. borado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo AT/DESET/GPRO Gerente ATIDESET/GPRO Male. 11816-8 Matr. 09510-9').
source_page('doc_ocs_170_2026',32,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 9.7. 9.8. 9.9. 9.6.2. Realizar a comprovacgao de vinculo juridico de um profissional Gerente de Projeto que sera responsavel pelo gerenciamento das atividades do projeto, por parte da CONTRATADA, durante as etapas de entrega e instalagao, até a emissao do “Termo de Recebimento Definitivo”. 9.6.3. Apresentar os Termos de Confidencialidade assinados pelos representantes legais da CONTRATADA e pelos profissionais a serem alocados no BNDES, conforme modelos constantes do Edital. A CONTRATADA devera cumprir, em até 90 (noventa) dias corridos, contados a partir da solicitagao formal de entrega da solugao, emitida através de e-mail ou carta pelo Gestor do Contrato, os seguintes requisitos, como condigao para emissao do “Termo de Recebimento Provisorio”: 9.7.1. Realizar uma reuniao de planejamento da entrega, com a equipe do BNDES, onde serao apresentados os recursos, pessoas e procedimentos envolvidos com a entrega dos equipamentos e o transporte destes para dentro do CPD do BNDES. 9.7.2. Entregar todos os componentes da solugao ofertada. 9.7.3. Realizar prova de autenticidade dos equipamentos junto ao BNDES, por intermédio da apresentagao da nota fiscal, para equipamentos fabricados em territério nacional ou importados que tenham sido adquiridos diretamente pela representacao do fabricante dos equipamentos estabelecida em territério nacional. Para equipamentos fabricados no exterior que tenham sido importados diretamente pela CONTRATADA ou que nao tenham sido adquiridos junto a representacgao do fabricante dos equipamentos em territério nacional, sera obrigatério apresentar, também, a guia de importagao emitida pela alfandega brasileira, juntamente com a comprovagao da quitacao do tributo estadual correspondente (ICMS — importagao) ou documento equivalente. 9.7.4. Entregar declaragao do fabricante dos equipamentos ofertados que serao suportados durante toda a vigéncia do contrato. 9.7.5. Entregar documentagao comprobatoria da contratagao da garantia e da assisténcia técnica junto ao fabricante da solucao ofertada, pelo prazo previsto nestas Especificag6es Técnicas e conforme declaragaéo prestada para atendimento ao item 7.1.3 destas Especificagées. A CONTRATADA devera concluir a prestagao do Servico de Instalagao da Solucao, conforme previsto no item 11 destas especificagées, em até 30 (trinta) dias corridos, contados a partir da solicitagao formal do BNDES que podera ser realizada em até 30 (dias) corridos da data de emissao do “Termo de Recebimento Provisorio” (ver item 10.1.1). A CONTRATADA devera providenciar a substituigao proativa de qualquer um dos profissionais envolvidos com a instalagao e assisténcia técnica durante o periodo de testes, por outro profissional igualmente qualificado, por motivo de auséncia de qualquer natureza. A substituigao devera ocorrer em no maximo 24 horas do inicio da auséncia verificada. 10. CONDICGOES DE RECEBIMENTO E PAGAMENTO Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo AT/DESET/GPRO Gerente ATIDESET/GPRO Male. 11816-8 Matr. 09510-9').
source_page('doc_ocs_170_2026',33,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 10.1. Serao observados os seguintes procedimentos referentes ao recebimento e pagamento pelos produtos e servigos contratados: 10.1.1.Apds a conclusao da etapa descrita no item 9.7, sera emitido o “Termo de Recebimento Provisorio”, em até 5 (cinco) dias Uteis, pela Comissao de Recebimento de Materiais e Servigos. 10.1.2.Apds a conclusdo da etapa descrita no item 9.8 sera emitido o “Termo de Recebimento da Instalagao”, em até 5 (cinco) dias Uteis e sera pago o valor do Servigo de Instalacao (item 2 da Planilha de Formagao de Pregos). 10.1.3.A partir da data de emissao do “Termo de Recebimento da Instalagao” a Comissao de Recebimento de Materiais e Servicos realizara os testes das funcionalidades implementadas com a configuragao dos equipamentos, devendo os testes serem concluidos em até 30 (trinta) dias corridos. 10.1.4. Uma vez aprovados os testes de funcionalidade pela Comissao de Recebimento de Materiais e Servicgos sera emitido o “Termo de Recebimento Definitivo” e pago o valor do fornecimento referente aos equipamentos e software da solugao ofertada (item 1 da Planilha de Formagao de Pregos). 10.1.5. A CONTRATADA devera solucionar, a partir da comunicagao formal do BNDES, quaisquer problemas detectados pela Comissao de Recebimento de Materiais e Servicgos, referentes ao funcionamento e as funcionalidades implementadas com a configuragao dos equipamentos, sem que isto venha a justificar qualquer dilagao nos prazos, aumento dos custos previstos e alteracao dos compromissos assumidos junto ao BNDES. 10.2. Serao observados os seguintes procedimentos relativos ao Servigo de Assisténcia Técnica (item 4 da Planilha de Formacao de Pregos): 10.2.1.0 inicio da prestagao do servigo de assisténcia técnica, a ser prestado pela CONTRATADA, de acordo com as caracteristicas e prazos descritos no item 12, e, consequentemente, a contagem da vigéncia contratual e do prazo para fins de pagamento, coincidiraé com a data de emissao do respectivo “"Termo de Recebimento da Instalagao” (item 10.1.2) 10.2.2.0 prazo da prestagao do servico de assisténcia técnica sera de 60 (sessenta) meses, contados a partir da emissao do “Termo de Recebimento da Instalagao”. 10.2.3.O pagamento da assisténcia técnica sera efetuado em 5 (cinco) parcelas anuais conforme descrito a seguir: 10.2.3.1. Primeiro ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao nos 12 primeiros meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES; 10.2.3.2. Segundo ano: Mediante comprovagao de que a contratada firmou o servigo junto a fabricante em favor do BNDES para prestagao do 13° ao 24° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES; Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo AT/DESET/GPRO Gerente ATIDESET/GPRO Male. 11816-8 Matr. 09510-9').
source_page('doc_ocs_170_2026',34,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 10.2.3.3. Terceiro ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao do 25° ao 36° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES; 10.2.3.4. Quarto ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao do 37° ao 48° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES; 10.2.3.5. Quinto ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao do 49° ao 60° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES; 10.2.4. Os pagamentos a serem efetuados em favor da CONTRATADA estarao sujeitos, no que couber, as retengdes de tributos, nos termos da legislagao tributaria e com base nas informagées prestadas pelo Contratada. 10.2.5.Além de outras hipdéteses previstas em lei ou no Contrato, o BNDES podera descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizagdes apuradas em processo administrativo, bem como qualquer obrigagado que decorra do descumprimento da legislagdo pela CONTRATADA. 10.2.6. O pagamento dos ajustes ou da multa estabelecida podera ser efetuado na fatura que corresponde a competéncia imediatamente posterior aquela da ocorréncia de violagao dos niveis de servico ou em faturas posteriores, a critério do BNDES, a excecao da cobran¢a referente a violagao ocorrida no Ultimo ano de vigéncia do Contrato de prestagao do servico, quando o desconto devera ser pago pela CONTRATADA por meio de ressarcimento financeiro. 10.2.7. As faturas serao analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisao, cabendo €a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou comprovar a ccorregao dos valores contestados pelo BNDES. 10.2.8.No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correcao dos valores, sera facultado ao Contratado emitir novo documento de cobranga com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 11. SERVICO DE INSTALAGAO 114.1. A instalagao constitui-se na execugao de todas as atividades necessarias a colocagao do equipamento em funcionamento, obedecendo as caracteristicas técnicas especificadas e configuracgdes fornecidas pelo BNDES; englobam esta operac¢ao, entre outras atividades: a desembalagem do equipamento; a movimentagao e fixagao no local adequado; a ativagao e configuracao ldgica; as conexdes de rede solicitadas, atualizag6es de softwares recomendadas e os testes operacionais. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo AT/DESET/GPRO Gerente ATIDESET/GPRO Male. 11816-8 Matr. 09510-9').
source_page('doc_ocs_170_2026',35,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 11.2. 11.3. 11.5. 11.6. 11.8. A CONTRATADA deve providenciar o transporte da solugaéo e de quaisquer componentes necessarios a sua instalagao, tal como bastidores, até as localidades dos CPDs do BNDES, que poderdo ser avaliados através de vistoria. A CONTRATADA devera se reunir com a equipe técnica do BNDES e elaborar um Plano de Instalagao, contendo as etapas, modelos, arquiteturas, funcionalidades e configuragdes do equipamento que serao implantadas durante a execugao dos servigos de instalagao e configuragao. Esse documento devera considerar os requisitos técnicos especificados nas segées anteriores, bem como devera conter, no minimo: 11.3.1. Diagrama(s) que ilustre(m) a topologia recomendada das ligagdes da solugao com os comutadores da rede LAN; 11.3.2. Lista de todos os equipamentos, componentes, pegas, acessorios, softwares e demais itens fornecidos com: quantidade, identificagao (part-number) e descrigao. A instalagao devera contemplar a movimentagao dos componentes fisicos da solugao (equipamentos), desde os locais de armazenamento até o local definitivo dentro das instalagdes dos CPDs do BNDES. A CONTRATADA devera providenciar a protecao adequada para 0 piso elevado em toda a extensao do deslocamento. A instalagao devera contemplar a verificagao da infraestrutura elétrica e ldgica existentes nos locais de instalagao. A instalagao devera ser realizada por pessoal técnico especializado da CONTRATADA. Todo o processo de instalagao devera ser acompanhado pelos técnicos do BNDES e a CONTRATADA devera, neste momento, repassar os conhecimentos de todos os componentes operacionais instalados. A instalagao devera contemplar todo o hardware da solugao. Todos os cabos de rede, fibras dticas, organizadores de cabos necessdarios para a interconexao dos equipamentos fornecidos com a rede do BNDES, além do que previsto nesta especificagao como responsabilidade do BNDES deverao ser fornecidos pela CONTRATADA. 11.8.1.Estes cabeamentos deverao atender as normas TIA/EIA 568 e 569 aplicaveis e deverao ser certificados com emissao dos respectivos relatérios comprobatorios. 11.9. 11.10. 11.11. A instalagao dos equipamentos e componentes de cada solugao devera levar em consideragao o ambiente e instalagdes existentes (espago fisico, sistema de refrigeragao e de fornecimento de energia elétrica, dutos, eletrocalhas, entre outros elementos). Os componentes fornecidos (equipamentos e acessdrios) deverao proporcionar condigées ideais de funcionamento no que diz respeito a disposicao fisica, evitando problemas de refrigeragao e de acesso fisico aos equipamentos. As instalagdes elétricas deverao atender as normas NBR aplicaveis. Os equipamentos deverao ser compativeis com os padrées de tomadas elétricas ja instaladas nos Data Centers do BNDES. Eventuais adaptagdes em plugues ou cabos existentes nos locais de instalagao serao de responsabilidade da CONTRATADA, sem onus para o BNDES. A CONTRATADA devera fornecer conjuntos de plugues méveis positivo (macho) e plugues méveis negativo (fémea tipo acoplamento), ambos com grau de protegao IP- 67, no Data Center Principal e no Data Center Alternativo. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo AT/DESET/GPRO Gerente ATIDESET/GPRO Male. 11816-8 Matr. 09510-9').
source_page('doc_ocs_170_2026',36,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 11.12. 11.13. 11.14. 11.15. 11.16. 11.17. 11.18. 11.19. Todas as partes metalicas deverao ser corretamente aterradas. Apoés a instalagao do equipamento, alimentacao elétrica e conexdes com a rede de dados, nao podera haver cabos sem protecao mecanica, soltos, por cima do piso elevado ou que obstruam a frente ou visibilidade do equipamento instalado. Cabos de dados e de energia nao poderdao passar juntos, devendo existir uma distancia ou separagao fisica entre eles. Cabos ou outros dispositivos nao deverao ser instalados de maneira a obstruir a ventilagao de ar refrigerado e exaustao de ar quente dos equipamentos. O conjunto fisico devera apresentar uma correta disposigao de seus componentes, seguranga fisica e estabilidade estrutural, devendo permitir um facil acesso ao equipamento e dispositivos instalados. Todos os softwares de geréncia da solucao deverao ser instalados nos seus respectivos recursos de hardware e configurados para ativagao de suas licengas e funcionalidades. A CONTRATADA devera realizar todas as configuragées légicas planejadas para a solugao de forma a implantar a solugao com todas as funcionalidades especificadas e conforme a arquitetura planejada junto com a equipe do BNDES. Qualquer dano causado ao CPD ou aos equipamentos nele existentes, durante o transporte e a montagem das solugdes e de quaisquer componentes necessarios a sua instalagao (tal como bastidores), deve ser reparado pela CONTRATADA conforme recomendagao do fabricante ou representante autorizado. 12. SERVICO DE ASSISTENCIA TECNICA 12.1. A prestagao do servico de assisténcia técnica abrangera todos os componentes, de software e de hardware, fornecidos como parte da solugao do equipamento. 12.2. Sao obrigagdes do servigo de assisténcia técnica: 12.2.1. Comunicar ao BNDES através de e-mail a descoberta de problemas, bugs, ou limitagdes em qualquer componente da solugao. 12.2.2. Disponibilizar e instalar todas as atualizagdes, correcdes (patches) e novas versdes de todos os firmwares que integrem a solucao ou outros softwares que somente possam ser instalados pelo fabricante. 12.2.3. Disponibilizar todas as atualizagdes, corregdes (patches) e novas versdes de todos os softwares que integrem a solugao e que nao sao abrangidos pelo item 12.2.2. 12.2.4. Instalar os softwares abrangidos no item 12.2.3 caso o BNDES nao consiga realizar tal instalagao. 12.2.5. Responder a duvidas e esclarecimentos relativos a utilizagao e configuragao das funcionalidades do ambiente, tanto dos hardwares quanto dos softwares fornecidos. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo ATIDESET/GPRO Gerente ATUDESETIGPRO Male. 11816-8 Matr. 09510-9').
source_page('doc_ocs_170_2026',37,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 12.3. 12.4. 12.5. 12.6. 12.7. 12.8. 12.9. 12.2.6. Resolver quaisquer problemas na solugao que limitem ou impecam o seu funcionamento. 12.2.7. Instalar, atualizar e substituir pecas, componentes e softwares da solugao quando da constatacao de falhas ou defeitos nestes itens. 12.2.8. Gerar, disponibilizar, atualizar e instalar modificagdes em arquivos de configuragao ou microcddigos do equipamento, quando necessario para implantagao de modificagées planejadas na solugao. 12.2.9. Solucionar os chamados automaticos efetuados pelo equipamento, propondo a substituigdo de pecas, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha. 12.2.10. Caso seja necessaria a substituigao do equipamento ou de algum de seus componentes, a CONTRATADA devera utilizar elementos de reposigao novos e originais, com caracteristicas iguais ou superiores, dentro do tempo de resposta estabelecido. O BNDES devera ser comunicado de cada lancamento de patch de corregao dos produtos. 12.3.1. O BNDES devera ter como opc¢ao, executar ou nao as atualizagdes de softwares disponibilizadas. A cada langamento de nova versao ou release, a CONTRATADA entregara ao BNDES, num prazo maximo de 30 (trinta) dias corridos, endereco para download via Internet, contendo a nova versao ou release do produto atualizado, sem 6nus adicional para o BNDES. 12.4.1. Cabera ao BNDES a decisao por migrar ou permanecer em determinada(s) versao(6es) de um ou mais dos softwares componentes da solugao. As midias entregues, caso estejam defeituosas, deverao ser substituidas em até 10 dias Uteis a partir da comunicagao do BNDES a CONTRATADA. O BNDES tera as licengas de uso dos softwares, por tempo indeterminado, na ultima versao disponivel ao final do prazo contratual da assisténcia técnica. O servigo de assisténcia técnica devera funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutengao, inclusive em feriados e fins de semana. O servico de assisténcia técnica devera ser on site, ou seja, deve ser possivel que um técnico da CONTRATADA seja deslocado as dependéncias do BNDES descritas no item 2 a fim de resolver o problema dentro do maximo prazo estipulado no nivel minimo de servico do item 13, a qualquer hora do dia. O BNDES podera, durante a vigéncia do contrato, realizar a movimentacao da solugao, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2.2 e seus subitens, sem que com isso haja qualquer descontinuidade dos servigos de assisténcia técnica da solucao. 12.9.1. O procedimento de movimentagao nao esta abrangido pelo objeto desta licitagao. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo AT/DESET/GPRO Gerente ATIDESET/GPRO Male. 11816-8 Matr. 09510-9').
source_page('doc_ocs_170_2026',38,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 12.9.2. O BNDES ira comunicar a movimentagao em questao a CONTRATADA com antecedéncia minima de 1 (uma) semana, a qual devera executar uma lista de verificagao das condigdes do equipamento antes e apds a movimentagao, de acordo com as recomendagées do fabricante, de forma a certificar sua integridade. 12.9.3. O procedimento de desligamento ldgico e fisico antes da desmontagem e movimentagao e posterior ligamento apds a movimentagao e remontagem devera ser realizado pela CONTRATADA. 12.9.4. Eventuais falhas apuradas na lista de verificagao, decorrentes da movimentagao do equipamento, serao tratadas pela empresa responsavel pelo processo de movimentagao. 12.9.5. A empresa deve fornecer todas as informagées necessarias nas fases de execucgao da movimentagao (anterior, durante e posterior), com o intuito da preservacao do estado dos equipamentos e conforme se encontravam no Data Center de origem. 12.10. ACONTRATADA devera fornecer lista de todos os dados necessarios para abertura de chamados técnicos, assim como um numero telefénico que permita ligagao local ou gratuito a partir do Rio de Janeiro, para a abertura dos chamados de assisténcia técnica. 12.11. Todos os chamados abertos como parte desse servigo deverao ser registrados pela CONTRATADA € enviados mensalmente ao BNDES em uma planilha onde conste no minimo: 12.11.1. Data e hora em que ocorreu o problema; 12.11.2. Data e hora da abertura do chamado; 12.11.3. Classificagao da gravidade do problema; 12.11.4. Descrigao do problema; 12.11.5. Componentes afetados (quantidade e descrigao); 12.11.6. Componentes trocados, se houver (quantidade e descri¢ao); 12.11.7. Data e hora da resolugao do problema (fechamento do chamado). 12.12. Essa planilha sera validada pelo BNDES. Caso haja divergéncias, o BNDES ira notificar a CONTRATADA para retificar a planilha. 12.13. Essa planilha sera utilizada para o acompanhamento dos niveis minimos de servico. 12.14. O servigo de Assisténcia técnica também sera utilizado de forma automatizada com recurso de call-home, conforme detalhado nos itens a seguir. 12.15. Devera ser disponibilizada a funcionalidade de acionamento automatico de assisténcia técnica (call home). Entende-se por solugao de call home a atuagao pré-ativa da equipe de assisténcia técnica em caso de falhas nas solugdes de armazenamento de dados. Esta atuagao engloba o envio de alertas de forma automatica e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificagao da assisténcia técnica para que a solugao seja providenciada. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo ATIDESETIGPRO Gerente ATIDESETIGPRO Male. 11816-8 Matr. 09510-9').
source_page('doc_ocs_170_2026',39,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 12.16. 12.17. 12.18. 12.19. 12.20. 12.21 12.22. 12.23. 12.24. Os chamados técnicos oriundos de acionamento automatico da assisténcia técnica deverao possuir um tempo de resolugao que garanta os niveis de servigo detalhados no item 13. A CONTRATADA sera responsavel pela atualizagao do software de gerenciamento e call home, durante o prazo de vigéncia do contrato. A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedéncia minima de 5 (cinco) dias Uteis, as seguintes agdes nos servidores em que sao executados os softwares de gerenciamento: 12.18.1. Operacionalizagao da atualizagao do Sistema Operacional (aplicagao de “patches”) e dos demais softwares instalados; 12.18.2. Verificagao e remogao de servicgos do Sistema Operacional desnecessarios para o call home; 12.18.3. Verificagao e remogao de usuarios do Sistema Operacional desnecessarios para o call home; 12.18.4. Configuragao, sob supervisao do BNDES, de todos os recursos de seguranga oferecidos pelo software de call home para auxilio na protegao da confidencialidade, integridade e disponibilidade do servigo; 12.18.5. Adequagao dos itens de software e hardware as demais normas de administragao e seguranga de sistemas de informagao do BNDES. O BNDES devera ser imediatamente comunicado sobre a descoberta de erros (bugs) nos softwares componentes da solugao de call home durante toda a vigéncia do contrato. A descrigao destes erros e seus possiveis impactos devem ser divulgados para o BNDES. A CONTRATADA cevera informar imediatamente ao BNDES qualquer acesso indevido aos computadores de gerenciamento. . O BNDES podera, a qualquer tempo, realizar auditorias no computador de gerenciamento e no sistema de call home com o intuito de detectar falhas de configuragao e uso indevido. ACONTRATADA devera corrigir as falhas indicadas. 12.21.1. Caso o BNDES verifique a ocorréncia de falhas, este abrira um chamado de assisténcia técnica de severidade média para a CONTRATADA solucionar 0(s) problema(s) indicado(s). O BNDES podera solicitar, com antecedéncia minima de 5 (cinco) dias Uteis, uma quantidade ilimitada de visitas durante a vigéncia do contrato para resolucao de problemas que impossibilitem o completo funcionamento do sistema de call home. A funcionalidade de acionamento automatico via call home devera ser prestada exclusivamente via Internet. A CONTRATADA devera fornecer ao BNDES um mecanismo de monitoragao remoto do funcionamento do sistema de call home. 12.25. Os chamados técnicos deverao atender aos Niveis Minimos de Servigo, consoante a Tabela disposta no item 13. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo ATIDESET/GPRO Gerente ATUDESETIGPRO Male. 11816-8 Matr. 09510-9').
source_page('doc_ocs_170_2026',40,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital BIBNDES tnissie cesta: sivaise de Acesso: Empresas do Sistema BNDES 12.26. A funcionalidade de acionamento automatico da assisténcia técnica devera ser prestada durante a vigéncia do contrato. Este servigo devera ser prestado em regime de 24 horas por dia, 7 dias por semana (24 x 7), inclusive em feriados e finais de semana. 13. ACORDO DE NiVEIS DE SERVIGO E AJUSTES DE PAGAMENTO 13.1. Na hipdtese do nao atendimento das metas estabelecidas no item 9 por fase ou demanda de execucao realizada pelo BNDES, ficam fixadas as seguintes regras de ajuste nos pagamentos: Periodo de descumprimento Ajuste no pagamento do fornecimento dos equipamentos e softwares, item 9.7 De 1(um) até 30 (trinta) dias corridos de atraso Reducao de 0,1% (um décimo por cento) do pagamento referente ao valor total do fornecimento por dia corrido de atraso. Superior a 30 (trinta) dias corridos de atraso Reducéo de 3% (trés por cento) do pagamento referente ao valor total do fornecimento, _relativamente aos 30 primeiros dias corridos de atraso e sujeicao de aplicacao das penalidades previstas no item 14. Periodo de descumprimento Ajuste no pagamento do servico de instalagao, item 9.8 De 1(um) até 30 (trinta) dias corridos de atraso Reducao de 0,5% (cinco décimos por cento) do pagamento referente ao valor total da instalagao por dia corrido de atraso. Superior a 30 (trinta) dias corridos de atraso Reducao de 15% (quinze por cento) do pagamento referente ao valor total da instalacao, relativamente aos 30 primeiros dias corridos de atraso, e sujeicao de aplicagao das penalidades previstas no item 14. 13.2. Os ajustes estabelecidos no item 13.1 seraéo comunicados € CONTRATADA pelo BNDES, juntamente com o(s) respectivo(s) Termo(s) de Recebimento, antes da emissao da respectiva fatura. 13.3. Os Niveis de Servigo para o servigo de assisténcia técnica, item 12, e demais demandas, apresentam faixas com referéncia a prioridade e ao tempo de atendimento do chamado. 13.4. Os critérios que serao utilizados pelo BNDES para a classificagao dos chamados, no instante de sua abertura, sao apresentados na tabela a seguir: Prioridade Descrigao “ Chamad0os referentes a falhas na solucao que resultem em indisponibilidade dos CRITICA . ~ servigos no ambiente de producao. Elaborado por: Gedir Fabiano de Moraes Goncalves Coordenador de Servigo AT/DESET/GPRO Male. 11816-8 Revisado por: David Silva Boechat Gerente ATIDESET/GPRO Matr. 09510-9 40').
source_page('doc_ocs_170_2026',41,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES Chamados referentes a falhas na solugao que resultem em degradagao ou risco ALTA eminente dos servicos no ambiente de producao. . Chamados referentes a falhas na solugao que nao resultem em indisponibilidade MEDIA ou degradacao dos servicos no ambiente de producao, mas que resultem em degradagao ou perda do sistema de alta disponibilidade da solugao. Chamados referentes a pedidos de informagées, implantagao de ajustes ou novas configuragdes na solugao nao relacionados a indisponibilidade ou BAIXA degradagao do desempenho do ambiente de produgao, chamados referentes aos ambientes de testes, bem como a ages administrativas ou demais solicitagdes sem prazo ou penalidade especificada. 13.5. A cada uma das faixas de prioridade elencadas no item 13.4 corresponde um tempo de resolugao do chamado realizado pelo BNDES, apresentado na tabela a seguir: Prioridade Resolugao do Chamado CRITICA Até 12 (doze) horas corridas da abertura do chamado Até 24 (vinte e quatro) horas corridas da abertura do ALTA chamado MEDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado 13.6. A coluna “Resolugao do Chamado” contém o tempo maximo tolerado para resolugao definitiva do evento que originou o chamado sem que ocorra penalidade. 13.7. Na abertura do chamado, o BNDES ira classifica-lo segundo os critérios previstos do item 13.4, sendo que a CONTRATADA nao podera questionar a classificagao inicial realizada, devendo observar o tempo de resolugao do chamado correspondente a faixa de prioridade determinada. 13.8. Os chamados de prioridade MEDIA e BAIXA, baseados em dias corridos, consideram que o prazo tera sua contagem iniciada no dia seguinte ao da abertura do chamado. 13.9. A contagem do tempo de Resolugao do Chamado podera ser interrompida com a anuéncia do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 13.10. A extensao do tempo de resolugao do chamado podera ser autorizada, a critério do BNDES, também apos justificativas formais da CONTRATADA. 13.11. O Gestor do Contrato também podera alterar o nivel de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o servigo nao se encontra degradado ou prejudicando as atividades do BNDES. 13.12. Na hipdtese do nao atendimento das metas estabelecidas no item 13.5 para o servigo de assisténcia técnica e demais demandas, ficam fixadas as seguintes regras de ajuste nos pagamentos: Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servico ATIDESET/GPRO Gerente ATIDESETIGPRO Mate, 11816-8 Matr. 09510-9 41').
source_page('doc_ocs_170_2026',42,'@)BNDES 13.12.1. Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital Restricao de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor anual do servigo de assisténcia técnica: Prioridade Periodo de|Ajuste no pagamento do servico de assisténcia descumprimento por|técnica por chamado com nivel de servigo nao chamado atendido CRITICA e ALTA Reducao de 0,6% (seis décimos por cento) do pagamento referente ao valor anual do servico por hora corrida de atraso ou fragao proporcional. Até 4 (quatro) horas corridas de atraso MEDIA Reducgao de 0,1% (um décimo por cento) do pagamento referente ao valor anual do servico por hora corrida de atraso ou fragao proporcional. Até 60 (sessenta) horas corridas de atraso BAIXA Reducao de 0,05% (cinco centésimos por cento) do pagamento referente ao valor anual do servico por hora corrida de atraso ou fragao proporcional. Até 300 (trezentas) horas corridas de atraso 13.12.2. 13.12.3. O somatdério dos percentuais de desconto relacionados ao servigo de assisténcia técnica esta limitado a 30% do valor anual da fatura/nota fiscal referente ao ano que tenham ocorrido os descumprimentos dos niveis de servigo. Caso os descumprimentos apurados ultrapassem o percentual maximo de desconto, além dos ajustes de pagamento, o BNDES podera instaurar processo administrativo punitivo em face da CONTRATADA, processo este que podera culminar, dentre outras penalidades, na aplicagao da multa prevista no item 14, que sera aplicada de acordo com a gravidade da infragao, considerando os seguintes fatores, individualmente ou em grupo: 13.12.2.1.Os prejuizos concretos que os descumprimentos tenham causado ao BNDES. 13.12.2.2.A CONTRATADA tenha, durante 3 (trés) anos consecutivos superado o desconto maximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de agao, aprovado pelo Gestor do Contrato, para ajustes do servico prestado. Os ajustes de pagamento estabelecidos poderao ser efetuados na fatura que corresponde a competéncia imediatamente posterior Aquela da ocorréncia de violagao ou em faturas posteriores, a critério do BNDES, a excecao da cobranga referente a violagao ocorrida no ultimo ano de vigéncia do Contrato de prestagao do servigo, quando o desconto devera ser pago pela CONTRATADA por meio de ressarcimento financeiro (pagamento de boleto bancario, transferéncia para conta ou outra forma que o BNDES informar). 14, PENALIDADES 14.1. Em caso de descumprimento das exigéncias expressamente formuladas pelo BNDES 14.1.1. 14.1.2. Elaborado por: ou inobservancia de quaisquer das demais obrigagées contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficara sujeita as seguintes penalidades: Adverténcia; Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo AT/DESET/GPRO Gerente ATIDESET/GPRO Male. 11816-8 Matr. 09510-9 42').
source_page('doc_ocs_170_2026',43,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 14.2. 14.3. 14.4. 14.5. prazos de nivel de servigo estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos; 14.1.3. | Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razao de qualquer descumprimento das demais obrigagdes contratuais, nao previstas nos itens acima; e 14.1.4. Suspensao temporaria de participagao em licitagao e impedimento de contratar com o BNDES, pelo prazo previsto na legislagao, apurado em razao da natureza e gravidade da infragao cometida. O valor da multa respectiva podera ser descontado da nota fiscal ou de crédito existente no BNDES em relacao a respectiva CONTRATADA. Caso 0 valor da multa seja superior ao crédito existente, a diferenga sera cobrada na forma da lei. Em qualquer hipdtese de aplicagao de penalidades, serao assegurados a CONTRATADA em questao 0 contraditdrio e a ampla defesa. O somatério de todas as penalidades aplicadas em razao do item 14.1 acima estara limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigéncia contratual. A aplicagao das sangées previstas nao impede a rescisao do CONTRATO pelo BNDES, nas hipdteses legalmente previstas e conforme estabelecido no mesmo. 15. PRAZO DE VIGENCIA DO CONTRATO 15.1. O Contrato a ser celebrado com a vencedora do certame devera ter a vigéncia a seguir: 15.1.1. | Até 12 (doze) meses contados da assinatura do Contrato, considerando-se o somatorio dos prazos referentes a aquisicao dos equipamentos, instalacao, conforme prazos estabelecidos no item 9, e uma margem de seguranga, encerrando-se com a emissao do Termo de Recebimento Definitivo do equipamento; 15.1.2. 60 (sessenta) meses contados da emissdo do “Termo de Recebimento da Instalagao”, no que se refere aos servicos de assisténcia técnica a solugao. 15.1.3. Apds os 60 (sessenta) meses de vigéncia do contrato, caso seja configurada a hipotese prevista no inciso II do art. 71 da Lei n° 13.303/2016, sem prejuizo de eventuais alteragdes legislativas posteriores, ou conforme a legislagao vigente a época da prorrogagao que venha a disciplinar a matéria, o BNDES podera, de forma devidamente justificada, prorrogar o contrato por até mais 60 (sessenta) meses, mediante a concordancia da CONTRATADA. 16. SUBCONTRATAGAO E CONSORCIO 16.1. Serao vedadas a subcontratacgao e consércios de qualquer parcela do objeto contratual. 17. REAJUSTE 17.1. O equilibrio econédmico-financeiro do contrato sera mantido, conforme o caso, pela revisao ou pelo reajuste, observados os limites e condigdes constantes da minuta de Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo ATIDESET/GPRO Gerente ATUDESETIGPRO Matr. 1816-8 Matr. 09610-9 43').
source_page('doc_ocs_170_2026',44,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES Contrato aprovada pelo BNDES. O reajuste estara limitado ao indice de Custo de Tecnologia da Informagao - ICTI, divulgado pelo Instituto de Pesquisa Econémica Aplicada — IPEA, ou outro indice que vier a substitui-lo. 18. VALOR ESTIMADO DA LICITACAO 18.1. O valor estimado maximo global, para aquisicao de 1 (um) equipamento fitoteca automatizada compativel com o modelo de fita IBM 3592 JC e os servigos de instalagao, configuragao, garantia e assisténcia técnica pelo prazo de 60 (sessenta) meses é R$ 3.818.140,40 (trés milhdes, oitocentos e dezoito mil, cento e quarenta reais e quarenta centavos). Sendo o valor maximo estimado por item: 18.1.1.R$ 2.098.985,17 (dois milhdes, noventa e oito mil, novecentos e oitenta e cinco reais e dezessete centavos) para o item Fitoteca; 18.1.2.R$ 107.493,33 (cento e sete mil, quatrocentos e noventa e trés reais e trinta e trés centavos) para o item Instalagao; 18.1.3.R$ 48.562,40 (quarenta e oito mil, quinhentos e sessenta e dois reais e quarenta centavos) para o item Fitas para Limpeza; e 18.1.4.R$ 1.563.099,50 (um milhdo, quinhentos e sessenta e trés mil, noventa e nove reais e cinquenta centavos) para o item Suporte e Assisténcia Técnica. 18.2. Cabe ressaltar que o valor global estimado constitui o maximo aceitavel pelo BNDES no procedimento licitatorio. 19. GARANTIA CONTRATUAL 19.1. ACONTRATADA devera prestar garantia contratual, no prazo de até 10 dias Uteis apds a convocacao pelo Gestor do Contrato, prorrogaveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1° da Lei n° 13.303/2016. 20. OBRIGACOES ESPECIAIS DA CONTRATADA Constituem obrigagdes especiais da CONTRATADA: 20.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, nao podendo, em qualquer hipotese, transferir a outras empresas a responsabilidade por problemas ocorridos na execugao do servigo. 20.2. Indicar um profissional para a fungao de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigagdes contratuais, e para participar de reunides de acompanhamento, sempre que solicitado pelo BNDES. 20.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais e demais informagdes, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, sendo vedada a divulgagao das informacées obtidas a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servico ATIDESET/GPRO Gerente ATIDESETIGPRO Mate, 11816-8 Matr. 09510-9 44').
source_page('doc_ocs_170_2026',45,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital 4) BNDES Resbicdo de Aces: Empresas do Sema BNDES 20.4. Apresentar, antes do inicio da prestagao dos servigos, Termo de Confidencialidade — Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais. 20.5. Apresentar, antes do inicio da prestagao dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade — Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais. 20.6. Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no item 20.5. 20.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES. 20.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagao no cumprimento do objeto contratado. 20.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execugao do objeto contratado. A fiscalizagd4o ou o acompanhamento do BNDES nao excluira ou reduzira essa responsabilidade da CONTRATADA. Elaborado por: Revisado por: Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo ATIDESET/GPRO Gerente ATUDESETIGPRO Matr. 1816-8 Matr. 09610-9').
source_page('doc_ocs_170_2026',46,'Telefone e WhatsApp: (41) 2118-7021 VS DATA © vsciata.com.br / governo@vsdata.com.br ig MATRIZ — Av. Silva Jardim, 2600 — CJ 204 — Curitiba/ PR 9g PROPOSTA COMERCIAL AO PREGAO ELETRONICO N° 008/2026 - BNDES Ao, BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES EDITAL DE PREGAO ELETRONICO N° 008/2026 - BNDES NOME: VS DATA COMERCIO & DISTRIBUICAO LTDA NPI: 07.268.152/0004-61 ENDEREGO: ROD. ANTONIO HEIL, 6250, KM 06 GALPAOC MODULO 38 BAIRRO: ITAIPAVA CIDADE / ESTADO: ITAJAI/SC CEP: 88.318-112 CONTATO: SETOR DE LICITACOES TELEFONE: 41 2118-7021 E-MAIL: governo@vsdata.com.br / —79©vsdata.com.br / TEA vscata.com.br Dados da autoridade competente que assinard o contrato: Nome: Leticya Hilario Raddi Mira Cargo: Diretora de Aliangas e Operagées Documento de Identidace: [a Cr Nacionalidade: DESCRIGAO DO OBJETO OFERTADO: Estamos ofertando 01 (um) equipamento de fitoteca automatizada IBM TS4500, tipo 3584, modelo L25 com 12 (doze) drives de fita IBM TS1160, tipo 3592, modelo 60F, compativel com o modelo de fita IBM 3592 JC, assim como as fitas de limpeza, na quantidade de até 40 (quarenta), os servigos de instalagdo, configuracao, garantia e assisténcia técnica, de acordo com o Edital do PREGAO ELETRONICO N° 013/2026. IBM TS4500 AVS DATA COMERCIO & DISTRIBUICAO LTDA informa que fica assegurado o direito da proponente quanto ao reestabelecimento do equilibrio econdmico-financeiro do contrato no caso de majoragio da carga tributdria efetiva suportada por ela em decorréncia do impacto da instituicgo do IBS (Imposto sobre Bens e Servigos) e da CBS (Contribuiggo Social sobre Bens e Servicos) pela Lei Complementar 214/2025 Nos precos mencionados esto inclusos todos os custos necessdrios para a fornecimento, bem como todos os tributos, custos financeiros, fretes e seguros Para sua referéncia, o Contrato de Licenca IBM para cédigos de maquina e mais instrugdes so explicadas no link abaixo: https://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Z125-5468-06_09-2015_pt_BR.pdf Partner Platinum Partner').
source_page('doc_ocs_170_2026',47,'Telefone e WhatsApp: (41) 2118-7021 VS DATA HERE © vsdata.com.br / governo@vsdata.com.br ig MATRIZ — Av. Silva Jardim, 2600 — CJ 204 — Curitiba/ PR 9g Todas as caracteristicas dos equipamentos utilizados estao comprovadas dentro da planilha Ponto a Ponto entregue junto com esta proposta, atendendo plenamente os requerimentos do Edital do PREGAO ELETRONICO N° 013/2026. Todos os equipamentos sao novos, originais, de primeiro uso, assim como as fitas de limpeza serao entregues acondicionadas em embalagem original de fabrica, lacrada e plenamente compativeis com drives de fita padrao IBM TS1160/ TS1150, que atendem integralmente as recomendagoes técnicas do fabricante dos drives quanto ao processo de limpeza automatica. Todos os equipamentos possuem garantia/manutengao de 60 (sessenta meses), com atendimento 24x7 (vinte quatro horas, sete dias por semana), com tempo de solugdo de até 12 (doze) horas, de acordo com os requerimentos do Edital do PREGAO ELETRONICO N° 013/2026. Para consultas dos catélogos e manuais dos equipamentos ofertados, os seguintes sites poderdo ser consultados: https://www.ibm.com/products/ts4500 https://www.ibm.com/downloads/documents/us-en/10¢31775c6d400a0 https://www.ibm.com/docs/en/announcements/ts4500-tape-library-l55d55s55125d25s25tr1 ?region=LA https://www.ibm.com/docs/en/announcements/archive/ENUSLG14-0101 https://www.ibm.com/docs/en/ts4500-tape-library/1.12.2?topic=overview https://www.redbooks.ibm.com/redbooks/pdfs/sg248235.pdf https://www.ibm.com/products/3592-tape-cartridge https://www.ibm.com/downloads/documents/us-en/10a99803d9afd75f Item Objeto Valor Unitario Valor Total Fitoteca IBM TS4500 3584-L25 com 1 12 drives de fita IBM TS1160 3592- 1 R$ 2.091.877,11 R$ 2.091.877,11 60F 2 Instalagao 1 R$ 107.493,33 R$ 107.493,33 3 Fitas para limpeza 18P7535 40 R$ 792,79 R$ 31.711,60 Total (A) ==> R$ 2.231.082,04 Quantidade (ANOS) Valor Anual Valor Total Suporte e Assisténcia Técnica R$ 302.619,90 R$ 1.513.099,50 Total (B) ==> R$ 1.513.099,50 Valor global (A+B)==> RS 3.744.181,54 AVS DATA COMERCIO & DISTRIBUICAO LTDA informa que fica assegurado o direito da proponente quanto ao reestabelecimento do equilibrio econdmico-financeiro do contrato no caso de majoragio da carga tributdria efetiva suportada por ela em decorréncia do impacto da instituicgo do IBS (Imposto sobre Bens e Servigos) e da CBS (Contribuiggo Social sobre Bens e Servicos) pela Lei Complementar 214/2025 Nos precos mencionados esto inclusos todos os custos necessdrios para a fornecimento, bem como todos os tributos, custos financeiros, fretes e seguros Para sua referéncia, o Contrato de Licenca IBM para cédigos de maquina e mais instrugdes so explicadas no link abaixo: https://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Z125-5468-06_09-2015_pt_BR.pdf Partner Platinum Partner').
source_page('doc_ocs_170_2026',48,'Telefone e WhatsApp: (41) 2118-7021 VS DATA HEE © vsdata.com.br / governo@vsdata.com.br ig MATRIZ — Av. Silva Jardim, 2600 — CJ 204 — Curitiba/ pr@ Olicitante VS DATA COMERCIO & DISTRIBUIGAO LTDA declara ter ciéncia e aceitar todas as exigéncias do Edital do Prego em referéncia, bem como todas as condigdes de execugao do objeto, propondo sua execucao pelo valor global de R$ 3.744.181,54 (trés milhdes, setecentos e quarenta e quatro mil, cento e oitenta e um reais e cinquenta e quatro centavos) observado(s) 0(s) valor(es) unitario(s)cotado(s) na(s) planitha(s) acima. Declara ainda, conforme disposto no Anexo | da Instrugao Normativa SGD/ME n° 01/2019, baseada no Acérdao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em atengao a garantia dos principios da isonomia e da selecdo da proposta mais vantajosa. Declara também que esta autorizada pelo fabricante para comercializar os equipamentos e assisténcia técnica descritos nestas Especificagdes Técnicas. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuigées, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Declara que a proposta comercial atende a todos os prazos, requisitos e especificagdes técnicas; Declara que esta autorizada pelo fabricante para comercializar os equipamentos e assisténcia técnica descritos nestas Especificagées Técnicas, e que nao obteve vantagens comerciais junto ao fabricante (registro de oportunidade). Declara que os produtos sdo novos e sem uso, sem reforma ou recondicionado e que nao hé previsdo de ser descontinuado, durante a vigéncia prevista para 0 Contrato. Por fim, o licitante VS DATA COMERCIO & DISTRIBUICAO LTDA informa que a validade da presente proposta 6 de 60 (sessenta) dias. Itajai/SC, 12 de maio de 2026. LETICYA HILARIO RADDI Assinado de forma digital por LETICVA HILARIO RADI MIRA Rs Dados: 2026.05.12 17:14:16 -034 VS DATA COMERCIO & DISTRIBUIGAO LTDA CNPJ 07.268.152/0004-61 Leticya Hilario Raddi Mira | CP Diretora de Aliangas e Operagées Procuradora AVS DATA COMERCIO & DISTRIBUICAO LTDA informa que fica assegurado o direito da proponente quanto ao reestabelecimento do equilibrio econdmico-financeiro do contrato no caso de majoragio da carga tributdria efetiva suportada por ela em decorréncia do impacto da instituicgo do IBS (Imposto sobre Bens e Servigos) e da CBS (Contribuiggo Social sobre Bens e Servicos) pela Lei Complementar 214/2025 Nos precos mencionados esto inclusos todos os custos necessdrios para a fornecimento, bem como todos os tributos, custos financeiros, fretes e seguros Para sua referéncia, o Contrato de Licenca IBM para cédigos de maquina e mais instrugdes so explicadas no link abaixo: https://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Z125-546 15 _pt_BR.pdf').
source_page('doc_ocs_170_2026',49,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Descrição Consequência Alocação do Risco Risco Mitigadoras Atraso na execução Possibilidade Diligência da Contratada. do objeto contratual de período empresa por culpa da sem cobertura contratada na Contratada. dos serviços execução contratuais contratual. previstos e aplicação de penalidades. Fatos retardadores Possibilidade Planejamento Contratada. ou impeditivos da de período empresarial. execução do sem cobertura Contrato próprios dos serviços do risco ordinário da contratuais atividade previstos e empresarial ou da orientação execução. técnica. Atraso na execução Possibilidade Cumprimento BNDES. do objeto contratual de Período pelo BNDES das por culpa do sem cobertura atividades BNDES. dos serviços necessárias a Risco Atinente ao contratuais regular execução Tempo da previstos. contratual. Execução Fatos retardadores Aumento do Revisão de BNDES. ou impeditivos da custo do preço. execução do produto e/ou Contrato que não do serviço. estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. ATI/DESET Página 49 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves David S. Boechat Coordenador ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matrícula 118168 Matrícula 95109').
source_page('doc_ocs_170_2026',50,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Categoria do Medidas Descrição Consequência Alocação do Risco Risco Mitigadoras Alteração de Aumento ou Planejamento Contratada. enquadramento diminuição do tributário. tributário, em razão lucro da do resultado ou de Contratada. mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da Aumento ou Previsão de BNDES, até o inflação. diminuição do reajuste anual. índice de custo do reajuste; produto e/ou Contratada, se do serviço. acima do índice de reajuste. Variação da taxa de Aumento ou Instrumentos Contratada. câmbio. diminuição do financeiros de custo do proteção cambial produto e/ou (hedge). do serviço. Risco da Atividade Elevação dos Aumento do Reajuste anual BNDES. Empresarial custos operacionais custo do de preço. para o produto e/ou desenvolvimento da do serviço. atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviços e mão de obra. Elevação de custos Aumento do Planejamento Contratada. operacionais custo do empresarial. definidos na linha produto e/ou anterior, quando do serviço. superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato. ATI/DESET Página 50 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves David S. Boechat Coordenador ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matrícula 118168 Matrícula 95109').
source_page('doc_ocs_170_2026',51,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Categoria do Medidas Descrição Consequência Alocação do Risco Risco Mitigadoras Impossibilidade Problemas na Mapeamento de BNDES. instalação de operação do customizações e atualização e/ou software. planejamento na correção fornecida implementação nos termos dos de melhorias do Risco Técnico software. serviços de suporte, e/ou em decorrência de Operacional customização realizada pelo BNDES e/ou terceiro a seu serviço. Responsabilização Débito ou Ressarcimento, Contratada. do crédito pelo BNDES por tributário Contratado, ou recolhimento ou fiscal (não retenção de indevido tributário). pagamento e em valor menor ou compensação Risco Tributário e maior que o com valores a Fiscal (não necessário, ou este devidos, da tributário). ainda quantia de ausência de despendida pelo recolhimento, BNDES. quando devido, sem que haja culpa do BNDES. Majoração de Aumento do Reequilíbrio BNDES. alíquotas dos valor total do contratual. tributos incidentes contrato. sobre a prestação dos serviços objeto do contrato. Risco Tributário e Fiscal ATI/DESET Página 51 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves David S. Boechat Coordenador ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matrícula 118168 Matrícula 95109').
source_page('doc_ocs_170_2026',52,'ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL VS DATA COMERCIO & DISTRIBUICAO LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 170/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 52').
source_page('doc_ocs_170_2026',53,'II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 170/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 170/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 170/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria 53').
source_page('doc_ocs_170_2026',54,'sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 170/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: 54').
source_page('doc_ocs_170_2026',55,'a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. 55').
source_page('doc_ocs_170_2026',56,'CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 170/2026. DE ACORDO, RESPONSÁVEL 56').
source_page('doc_ocs_170_2026',57,'ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 170/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: 57').
source_page('doc_ocs_170_2026',58,'I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 170/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 170/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. 58').
source_page('doc_ocs_170_2026',59,'CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 170/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 170/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados 59').
source_page('doc_ocs_170_2026',60,'pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 170/2026, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 60').
source_page('doc_ocs_170_2026',61,'Lista de Assinaturas Sistema SMD / Trâmite: 217423').
source_page_extraction_method('doc_ocs_170_2026',23,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',24,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',25,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',26,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',27,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',28,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',29,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',30,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',31,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',32,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',33,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',34,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',35,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',36,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',37,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',38,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',39,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',40,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',41,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',42,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',43,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',44,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',45,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',46,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',47,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_170_2026',48,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_170_2026','legal_service_agreement').
instance_of('c170_2026_provider','agent').
instance_of('c170_2026_customer','agent').
contract('contrato_ocs_170_2026').
plays_role('c170_2026_provider','hired_service_provider_role','contrato_ocs_170_2026').
plays_role('c170_2026_customer','service_customer_role','contrato_ocs_170_2026').
contract_metadata('contrato_ocs_170_2026','numero_ocs','170/2026').
contract_metadata_source('contrato_ocs_170_2026','numero_ocs','doc_ocs_170_2026',1).
contract_metadata('contrato_ocs_170_2026','numero_sap','4400006996').
contract_metadata_source('contrato_ocs_170_2026','numero_sap','doc_ocs_170_2026',1).
contract_metadata('contrato_ocs_170_2026','contratado','VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_metadata_source('contrato_ocs_170_2026','contratado','doc_ocs_170_2026',1).
contract_metadata('contrato_ocs_170_2026','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_170_2026','contratante','doc_ocs_170_2026',1).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00001','Preambulo','CONTRATO SAP Nº 4400006996').
clause_of('c170_2026_main_00001','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',1,'Preambulo','CONTRATO SAP Nº 4400006996').
contract_source_location('doc_ocs_170_2026',1,pages([1])).
contract_provenance('c170_2026_main_00001','doc_ocs_170_2026',paragraphs([1])).
contract_provenance_page('c170_2026_main_00001','doc_ocs_170_2026',pages([1])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMERCIO & DISTRIBUICAO LTDA, NA FORMA ABAIXO:').
clause_of('c170_2026_main_00002','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMERCIO & DISTRIBUICAO LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_170_2026',2,pages([1])).
contract_provenance('c170_2026_main_00002','doc_ocs_170_2026',paragraphs([2])).
contract_provenance_page('c170_2026_main_00002','doc_ocs_170_2026',pages([1])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMERCIO & DISTRIBUICAO LTDA, com sede na Avenida Silva Jardim, 2600, conjunto 204, condomínio New Zealand Empresarial, bairro Água Verde, Curitiba, Paraná, CEP 80.240-020, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19, e FILIAL na Rodovia Antônio Heil, 6250, Km 6, Galpão C, Módulo 38, Bairro Itaipava, CEP 88.318-112, Município de Itajaí, Estado de Santa Catarina, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004- 61, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 013/2026 - BNDES, autorizado em 17/04/2026, por intermédio da IP ATI/DESET nº 13/2026, de 15/04/2026, conforme previsão orçamentária sob as rubricas n° 1750100071, 3101700040, 3101600011 e 3101700010, centro de custos nº ATI/DESET - BN30005000 e CC TI1 - BN0004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c170_2026_main_00003','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMERCIO & DISTRIBUICAO LTDA, com sede na Avenida Silva Jardim, 2600, conjunto 204, condomínio New Zealand Empresarial, bairro Água Verde, Curitiba, Paraná, CEP 80.240-020, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19, e FILIAL na Rodovia Antônio Heil, 6250, Km 6, Galpão C, Módulo 38, Bairro Itaipava, CEP 88.318-112, Município de Itajaí, Estado de Santa Catarina, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004- 61, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 013/2026 - BNDES, autorizado em 17/04/2026, por intermédio da IP ATI/DESET nº 13/2026, de 15/04/2026, conforme previsão orçamentária sob as rubricas n° 1750100071, 3101700040, 3101600011 e 3101700010, centro de custos nº ATI/DESET - BN30005000 e CC TI1 - BN0004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_170_2026',3,pages([1])).
contract_provenance('c170_2026_main_00003','doc_ocs_170_2026',paragraphs([3])).
contract_provenance_page('c170_2026_main_00003','doc_ocs_170_2026',pages([1])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de 1 (um) equipamento fitoteca automatizada compatível com o modelo de fita IBM 3592 JC, fitas de limpeza e os serviços de instalação, configuração, garantia e assistência técnica, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c170_2026_main_00004','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de 1 (um) equipamento fitoteca automatizada compatível com o modelo de fita IBM 3592 JC, fitas de limpeza e os serviços de instalação, configuração, garantia e assistência técnica, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_170_2026',4,pages([1])).
contract_provenance('c170_2026_main_00004','doc_ocs_170_2026',paragraphs([4])).
contract_provenance_page('c170_2026_main_00004','doc_ocs_170_2026',pages([1])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de:').
clause_of('c170_2026_main_00005','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de:').
contract_source_location('doc_ocs_170_2026',5,pages([1])).
contract_provenance('c170_2026_main_00005','doc_ocs_170_2026',paragraphs([5])).
contract_provenance_page('c170_2026_main_00005','doc_ocs_170_2026',pages([1])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','a) Até 12 (doze) meses contados da assinatura do Contrato, considerando-se o somatório dos prazos referentes à aquisição dos equipamentos, instalação, conforme prazos estabelecidos no item Erro! Fonte de referência não encontrada. do Termo de Referência, e uma margem de segurança, encerrando-se com a emissão do Termo de Recebimento Definitivo do equipamento; b) 60 (sessenta) meses contados da emissão do “Termo de Recebimento da Instalação”, no que se refere aos serviços de assistência técnica à solução, com possibilidade de prorrogação por até mais 60 (sessenta) meses.').
clause_of('c170_2026_main_00006','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','a) Até 12 (doze) meses contados da assinatura do Contrato, considerando-se o somatório dos prazos referentes à aquisição dos equipamentos, instalação, conforme prazos estabelecidos no item Erro! Fonte de referência não encontrada. do Termo de Referência, e uma margem de segurança, encerrando-se com a emissão do Termo de Recebimento Definitivo do equipamento; b) 60 (sessenta) meses contados da emissão do “Termo de Recebimento da Instalação”, no que se refere aos serviços de assistência técnica à solução, com possibilidade de prorrogação por até mais 60 (sessenta) meses.').
contract_source_location('doc_ocs_170_2026',6,pages([2])).
contract_provenance('c170_2026_main_00006','doc_ocs_170_2026',paragraphs([6])).
contract_provenance_page('c170_2026_main_00006','doc_ocs_170_2026',pages([2])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c170_2026_main_00007','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_170_2026',7,pages([2])).
contract_provenance('c170_2026_main_00007','doc_ocs_170_2026',paragraphs([7])).
contract_provenance_page('c170_2026_main_00007','doc_ocs_170_2026',pages([2])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c170_2026_main_00008','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_170_2026',8,pages([2])).
contract_provenance('c170_2026_main_00008','doc_ocs_170_2026',paragraphs([8])).
contract_provenance_page('c170_2026_main_00008','doc_ocs_170_2026',pages([2])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
clause_of('c170_2026_main_00009','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_170_2026',9,pages([2])).
contract_provenance('c170_2026_main_00009','doc_ocs_170_2026',paragraphs([9])).
contract_provenance_page('c170_2026_main_00009','doc_ocs_170_2026',pages([2])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00010','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c170_2026_main_00010','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',10,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_170_2026',10,pages([2])).
contract_provenance('c170_2026_main_00010','doc_ocs_170_2026',paragraphs([10])).
contract_provenance_page('c170_2026_main_00010','doc_ocs_170_2026',pages([2])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00011','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c170_2026_main_00011','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',11,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_170_2026',11,pages([2])).
contract_provenance('c170_2026_main_00011','doc_ocs_170_2026',paragraphs([11])).
contract_provenance_page('c170_2026_main_00011','doc_ocs_170_2026',pages([2])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c170_2026_main_00012','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_170_2026',12,pages([2])).
contract_provenance('c170_2026_main_00012','doc_ocs_170_2026',paragraphs([12])).
contract_provenance_page('c170_2026_main_00012','doc_ocs_170_2026',pages([2])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00013','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c170_2026_main_00013','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',13,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_170_2026',13,pages([2])).
contract_provenance('c170_2026_main_00013','doc_ocs_170_2026',paragraphs([13])).
contract_provenance_page('c170_2026_main_00013','doc_ocs_170_2026',pages([2])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00014','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c170_2026_main_00014','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',14,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_170_2026',14,pages([3])).
contract_provenance('c170_2026_main_00014','doc_ocs_170_2026',paragraphs([14])).
contract_provenance_page('c170_2026_main_00014','doc_ocs_170_2026',pages([3])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00015','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 3.744.181,54 (três milhões, setecentos e quarenta e quatro mil, cento e oitenta e um reais e cinquenta e quatro centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c170_2026_main_00015','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',15,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 3.744.181,54 (três milhões, setecentos e quarenta e quatro mil, cento e oitenta e um reais e cinquenta e quatro centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_170_2026',15,pages([3])).
contract_provenance('c170_2026_main_00015','doc_ocs_170_2026',paragraphs([15])).
contract_provenance_page('c170_2026_main_00015','doc_ocs_170_2026',pages([3])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c170_2026_main_00016','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_170_2026',16,pages([3])).
contract_provenance('c170_2026_main_00016','doc_ocs_170_2026',paragraphs([16])).
contract_provenance_page('c170_2026_main_00016','doc_ocs_170_2026',pages([3])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00017','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c170_2026_main_00017','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',17,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_170_2026',17,pages([3])).
contract_provenance('c170_2026_main_00017','doc_ocs_170_2026',paragraphs([17])).
contract_provenance_page('c170_2026_main_00017','doc_ocs_170_2026',pages([3])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c170_2026_main_00018','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_170_2026',18,pages([3])).
contract_provenance('c170_2026_main_00018','doc_ocs_170_2026',paragraphs([18])).
contract_provenance_page('c170_2026_main_00018','doc_ocs_170_2026',pages([3])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00019','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c170_2026_main_00019','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',19,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_170_2026',19,pages([3])).
contract_provenance('c170_2026_main_00019','doc_ocs_170_2026',paragraphs([19])).
contract_provenance_page('c170_2026_main_00019','doc_ocs_170_2026',pages([3])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, na forma prevista nas Especificações Técnicas, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa desta: fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c170_2026_main_00020','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',20,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, na forma prevista nas Especificações Técnicas, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa desta: fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_170_2026',20,pages([3])).
contract_provenance('c170_2026_main_00020','doc_ocs_170_2026',paragraphs([20])).
contract_provenance_page('c170_2026_main_00020','doc_ocs_170_2026',pages([3])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento dos tributos, se a legislação tributária assim exigir –').
clause_of('c170_2026_main_00021','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento dos tributos, se a legislação tributária assim exigir –').
contract_source_location('doc_ocs_170_2026',21,pages([3])).
contract_provenance('c170_2026_main_00021','doc_ocs_170_2026',paragraphs([21])).
contract_provenance_page('c170_2026_main_00021','doc_ocs_170_2026',pages([3])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c170_2026_main_00022','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',22,'CLÁUSULA SÉTIMA – PAGAMENTO','possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_170_2026',22,pages([4])).
contract_provenance('c170_2026_main_00022','doc_ocs_170_2026',paragraphs([22])).
contract_provenance_page('c170_2026_main_00022','doc_ocs_170_2026',pages([4])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c170_2026_main_00023','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_170_2026',23,pages([4])).
contract_provenance('c170_2026_main_00023','doc_ocs_170_2026',paragraphs([23])).
contract_provenance_page('c170_2026_main_00023','doc_ocs_170_2026',pages([4])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c170_2026_main_00024','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_170_2026',24,pages([4])).
contract_provenance('c170_2026_main_00024','doc_ocs_170_2026',paragraphs([24])).
contract_provenance_page('c170_2026_main_00024','doc_ocs_170_2026',pages([4])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c170_2026_main_00025','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_170_2026',25,pages([4])).
contract_provenance('c170_2026_main_00025','doc_ocs_170_2026',paragraphs([25])).
contract_provenance_page('c170_2026_main_00025','doc_ocs_170_2026',pages([4])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato.').
clause_of('c170_2026_main_00026','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',26,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato.').
contract_source_location('doc_ocs_170_2026',26,pages([4])).
contract_provenance('c170_2026_main_00026','doc_ocs_170_2026',paragraphs([26])).
contract_provenance_page('c170_2026_main_00026','doc_ocs_170_2026',pages([4])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c170_2026_main_00027','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',27,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_170_2026',27,pages([4])).
contract_provenance('c170_2026_main_00027','doc_ocs_170_2026',paragraphs([27])).
contract_provenance_page('c170_2026_main_00027','doc_ocs_170_2026',pages([4])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato;').
clause_of('c170_2026_main_00028','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',28,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato;').
contract_source_location('doc_ocs_170_2026',28,pages([4])).
contract_provenance('c170_2026_main_00028','doc_ocs_170_2026',paragraphs([28])).
contract_provenance_page('c170_2026_main_00028','doc_ocs_170_2026',pages([4])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','II. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c170_2026_main_00029','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',29,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_170_2026',29,pages([4])).
contract_provenance('c170_2026_main_00029','doc_ocs_170_2026',paragraphs([29])).
contract_provenance_page('c170_2026_main_00029','doc_ocs_170_2026',pages([4])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','III. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c170_2026_main_00030','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',30,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_170_2026',30,pages([4])).
contract_provenance('c170_2026_main_00030','doc_ocs_170_2026',paragraphs([30])).
contract_provenance_page('c170_2026_main_00030','doc_ocs_170_2026',pages([4])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','IV. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c170_2026_main_00031','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',31,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_170_2026',31,pages([4])).
contract_provenance('c170_2026_main_00031','doc_ocs_170_2026',paragraphs([31])).
contract_provenance_page('c170_2026_main_00031','doc_ocs_170_2026',pages([4])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','V. período de referência da execução do objeto;').
clause_of('c170_2026_main_00032','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',32,'CLÁUSULA SÉTIMA – PAGAMENTO','V. período de referência da execução do objeto;').
contract_source_location('doc_ocs_170_2026',32,pages([5])).
contract_provenance('c170_2026_main_00032','doc_ocs_170_2026',paragraphs([32])).
contract_provenance_page('c170_2026_main_00032','doc_ocs_170_2026',pages([5])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c170_2026_main_00033','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',33,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_170_2026',33,pages([5])).
contract_provenance('c170_2026_main_00033','doc_ocs_170_2026',paragraphs([33])).
contract_provenance_page('c170_2026_main_00033','doc_ocs_170_2026',pages([5])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c170_2026_main_00034','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',34,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_170_2026',34,pages([5])).
contract_provenance('c170_2026_main_00034','doc_ocs_170_2026',paragraphs([34])).
contract_provenance_page('c170_2026_main_00034','doc_ocs_170_2026',pages([5])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c170_2026_main_00035','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',35,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_170_2026',35,pages([5])).
contract_provenance('c170_2026_main_00035','doc_ocs_170_2026',paragraphs([35])).
contract_provenance_page('c170_2026_main_00035','doc_ocs_170_2026',pages([5])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','IX. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c170_2026_main_00036','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',36,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_170_2026',36,pages([5])).
contract_provenance('c170_2026_main_00036','doc_ocs_170_2026',paragraphs([36])).
contract_provenance_page('c170_2026_main_00036','doc_ocs_170_2026',pages([5])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c170_2026_main_00037','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',37,'CLÁUSULA SÉTIMA – PAGAMENTO','X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_170_2026',37,pages([5])).
contract_provenance('c170_2026_main_00037','doc_ocs_170_2026',paragraphs([37])).
contract_provenance_page('c170_2026_main_00037','doc_ocs_170_2026',pages([5])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XI. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c170_2026_main_00038','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_170_2026',38,pages([5])).
contract_provenance('c170_2026_main_00038','doc_ocs_170_2026',paragraphs([38])).
contract_provenance_page('c170_2026_main_00038','doc_ocs_170_2026',pages([5])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c170_2026_main_00039','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_170_2026',39,pages([5])).
contract_provenance('c170_2026_main_00039','doc_ocs_170_2026',paragraphs([39])).
contract_provenance_page('c170_2026_main_00039','doc_ocs_170_2026',pages([5])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c170_2026_main_00040','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',40,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_170_2026',40,pages([5])).
contract_provenance('c170_2026_main_00040','doc_ocs_170_2026',paragraphs([40])).
contract_provenance_page('c170_2026_main_00040','doc_ocs_170_2026',pages([5])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c170_2026_main_00041','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',41,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_170_2026',41,pages([5])).
contract_provenance('c170_2026_main_00041','doc_ocs_170_2026',paragraphs([41])).
contract_provenance_page('c170_2026_main_00041','doc_ocs_170_2026',pages([5])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c170_2026_main_00042','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_170_2026',42,pages([5])).
contract_provenance('c170_2026_main_00042','doc_ocs_170_2026',paragraphs([42])).
contract_provenance_page('c170_2026_main_00042','doc_ocs_170_2026',pages([5])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c170_2026_main_00043','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',43,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_170_2026',43,pages([5])).
contract_provenance('c170_2026_main_00043','doc_ocs_170_2026',paragraphs([43])).
contract_provenance_page('c170_2026_main_00043','doc_ocs_170_2026',pages([5])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c170_2026_main_00044','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',44,'CLÁUSULA SÉTIMA – PAGAMENTO','I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_170_2026',44,pages([5])).
contract_provenance('c170_2026_main_00044','doc_ocs_170_2026',paragraphs([44])).
contract_provenance_page('c170_2026_main_00044','doc_ocs_170_2026',pages([5])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c170_2026_main_00045','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',45,'CLÁUSULA SÉTIMA – PAGAMENTO','II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_170_2026',45,pages([5])).
contract_provenance('c170_2026_main_00045','doc_ocs_170_2026',paragraphs([45])).
contract_provenance_page('c170_2026_main_00045','doc_ocs_170_2026',pages([5])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c170_2026_main_00046','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',46,'CLÁUSULA SÉTIMA – PAGAMENTO','III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_170_2026',46,pages([6])).
contract_provenance('c170_2026_main_00046','doc_ocs_170_2026',paragraphs([46])).
contract_provenance_page('c170_2026_main_00046','doc_ocs_170_2026',pages([6])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c170_2026_main_00047','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',47,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_170_2026',47,pages([6])).
contract_provenance('c170_2026_main_00047','doc_ocs_170_2026',paragraphs([47])).
contract_provenance_page('c170_2026_main_00047','doc_ocs_170_2026',pages([6])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c170_2026_main_00048','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',48,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_170_2026',48,pages([6])).
contract_provenance('c170_2026_main_00048','doc_ocs_170_2026',paragraphs([48])).
contract_provenance_page('c170_2026_main_00048','doc_ocs_170_2026',pages([6])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c170_2026_main_00049','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',49,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_170_2026',49,pages([6])).
contract_provenance('c170_2026_main_00049','doc_ocs_170_2026',paragraphs([49])).
contract_provenance_page('c170_2026_main_00049','doc_ocs_170_2026',pages([6])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
clause_of('c170_2026_main_00050','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
contract_source_location('doc_ocs_170_2026',50,pages([6])).
contract_provenance('c170_2026_main_00050','doc_ocs_170_2026',paragraphs([50])).
contract_provenance_page('c170_2026_main_00050','doc_ocs_170_2026',pages([6])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c170_2026_main_00051','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',51,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_170_2026',51,pages([6])).
contract_provenance('c170_2026_main_00051','doc_ocs_170_2026',paragraphs([51])).
contract_provenance_page('c170_2026_main_00051','doc_ocs_170_2026',pages([6])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00052','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c170_2026_main_00052','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',52,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_170_2026',52,pages([6])).
contract_provenance('c170_2026_main_00052','doc_ocs_170_2026',paragraphs([52])).
contract_provenance_page('c170_2026_main_00052','doc_ocs_170_2026',pages([6])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 12/05/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa').
clause_of('c170_2026_main_00053','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 12/05/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa').
contract_source_location('doc_ocs_170_2026',53,pages([6])).
contract_provenance('c170_2026_main_00053','doc_ocs_170_2026',paragraphs([53])).
contract_provenance_page('c170_2026_main_00053','doc_ocs_170_2026',pages([6])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c170_2026_main_00054','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_170_2026',54,pages([7])).
contract_provenance('c170_2026_main_00054','doc_ocs_170_2026',paragraphs([54])).
contract_provenance_page('c170_2026_main_00054','doc_ocs_170_2026',pages([7])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c170_2026_main_00055','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_170_2026',55,pages([7])).
contract_provenance('c170_2026_main_00055','doc_ocs_170_2026',paragraphs([55])).
contract_provenance_page('c170_2026_main_00055','doc_ocs_170_2026',pages([7])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c170_2026_main_00056','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_170_2026',56,pages([7])).
contract_provenance('c170_2026_main_00056','doc_ocs_170_2026',paragraphs([56])).
contract_provenance_page('c170_2026_main_00056','doc_ocs_170_2026',pages([7])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c170_2026_main_00057','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_170_2026',57,pages([7])).
contract_provenance('c170_2026_main_00057','doc_ocs_170_2026',paragraphs([57])).
contract_provenance_page('c170_2026_main_00057','doc_ocs_170_2026',pages([7])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c170_2026_main_00058','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_170_2026',58,pages([7])).
contract_provenance('c170_2026_main_00058','doc_ocs_170_2026',paragraphs([58])).
contract_provenance_page('c170_2026_main_00058','doc_ocs_170_2026',pages([7])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c170_2026_main_00059','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_170_2026',59,pages([7])).
contract_provenance('c170_2026_main_00059','doc_ocs_170_2026',paragraphs([59])).
contract_provenance_page('c170_2026_main_00059','doc_ocs_170_2026',pages([7])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c170_2026_main_00060','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_170_2026',60,pages([7])).
contract_provenance('c170_2026_main_00060','doc_ocs_170_2026',paragraphs([60])).
contract_provenance_page('c170_2026_main_00060','doc_ocs_170_2026',pages([7])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c170_2026_main_00061','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_170_2026',61,pages([7])).
contract_provenance('c170_2026_main_00061','doc_ocs_170_2026',paragraphs([61])).
contract_provenance_page('c170_2026_main_00061','doc_ocs_170_2026',pages([7])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c170_2026_main_00062','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_170_2026',62,pages([7])).
contract_provenance('c170_2026_main_00062','doc_ocs_170_2026',paragraphs([62])).
contract_provenance_page('c170_2026_main_00062','doc_ocs_170_2026',pages([7])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c170_2026_main_00063','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_170_2026',63,pages([8])).
contract_provenance('c170_2026_main_00063','doc_ocs_170_2026',paragraphs([63])).
contract_provenance_page('c170_2026_main_00063','doc_ocs_170_2026',pages([8])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c170_2026_main_00064','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_170_2026',64,pages([8])).
contract_provenance('c170_2026_main_00064','doc_ocs_170_2026',paragraphs([64])).
contract_provenance_page('c170_2026_main_00064','doc_ocs_170_2026',pages([8])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c170_2026_main_00065','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_170_2026',65,pages([8])).
contract_provenance('c170_2026_main_00065','doc_ocs_170_2026',paragraphs([65])).
contract_provenance_page('c170_2026_main_00065','doc_ocs_170_2026',pages([8])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c170_2026_main_00066','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_170_2026',66,pages([8])).
contract_provenance('c170_2026_main_00066','doc_ocs_170_2026',paragraphs([66])).
contract_provenance_page('c170_2026_main_00066','doc_ocs_170_2026',pages([8])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c170_2026_main_00067','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_170_2026',67,pages([8])).
contract_provenance('c170_2026_main_00067','doc_ocs_170_2026',paragraphs([67])).
contract_provenance_page('c170_2026_main_00067','doc_ocs_170_2026',pages([8])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c170_2026_main_00068','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_170_2026',68,pages([8])).
contract_provenance('c170_2026_main_00068','doc_ocs_170_2026',paragraphs([68])).
contract_provenance_page('c170_2026_main_00068','doc_ocs_170_2026',pages([8])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00069','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c170_2026_main_00069','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',69,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_170_2026',69,pages([8])).
contract_provenance('c170_2026_main_00069','doc_ocs_170_2026',paragraphs([69])).
contract_provenance_page('c170_2026_main_00069','doc_ocs_170_2026',pages([8])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00070','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c170_2026_main_00070','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',70,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_170_2026',70,pages([8])).
contract_provenance('c170_2026_main_00070','doc_ocs_170_2026',paragraphs([70])).
contract_provenance_page('c170_2026_main_00070','doc_ocs_170_2026',pages([8])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00071','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c170_2026_main_00071','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',71,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_170_2026',71,pages([8])).
contract_provenance('c170_2026_main_00071','doc_ocs_170_2026',paragraphs([71])).
contract_provenance_page('c170_2026_main_00071','doc_ocs_170_2026',pages([8])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00072','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo,').
clause_of('c170_2026_main_00072','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',72,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo,').
contract_source_location('doc_ocs_170_2026',72,pages([8])).
contract_provenance('c170_2026_main_00072','doc_ocs_170_2026',paragraphs([72])).
contract_provenance_page('c170_2026_main_00072','doc_ocs_170_2026',pages([8])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00073','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','no valor de R$ 187.209,07 (cento e oitenta e sete mil, duzentos e nove reais e sete centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c170_2026_main_00073','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',73,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','no valor de R$ 187.209,07 (cento e oitenta e sete mil, duzentos e nove reais e sete centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_170_2026',73,pages([9])).
contract_provenance('c170_2026_main_00073','doc_ocs_170_2026',paragraphs([73])).
contract_provenance_page('c170_2026_main_00073','doc_ocs_170_2026',pages([9])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c170_2026_main_00074','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_170_2026',74,pages([9])).
contract_provenance('c170_2026_main_00074','doc_ocs_170_2026',paragraphs([74])).
contract_provenance_page('c170_2026_main_00074','doc_ocs_170_2026',pages([9])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c170_2026_main_00075','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_170_2026',75,pages([9])).
contract_provenance('c170_2026_main_00075','doc_ocs_170_2026',paragraphs([75])).
contract_provenance_page('c170_2026_main_00075','doc_ocs_170_2026',pages([9])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c170_2026_main_00076','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_170_2026',76,pages([9])).
contract_provenance('c170_2026_main_00076','doc_ocs_170_2026',paragraphs([76])).
contract_provenance_page('c170_2026_main_00076','doc_ocs_170_2026',pages([9])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c170_2026_main_00077','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_170_2026',77,pages([9])).
contract_provenance('c170_2026_main_00077','doc_ocs_170_2026',paragraphs([77])).
contract_provenance_page('c170_2026_main_00077','doc_ocs_170_2026',pages([9])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c170_2026_main_00078','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_170_2026',78,pages([9])).
contract_provenance('c170_2026_main_00078','doc_ocs_170_2026',paragraphs([78])).
contract_provenance_page('c170_2026_main_00078','doc_ocs_170_2026',pages([9])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c170_2026_main_00079','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_170_2026',79,pages([10])).
contract_provenance('c170_2026_main_00079','doc_ocs_170_2026',paragraphs([79])).
contract_provenance_page('c170_2026_main_00079','doc_ocs_170_2026',pages([10])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c170_2026_main_00080','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_170_2026',80,pages([10])).
contract_provenance('c170_2026_main_00080','doc_ocs_170_2026',paragraphs([80])).
contract_provenance_page('c170_2026_main_00080','doc_ocs_170_2026',pages([10])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of('c170_2026_main_00081','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_170_2026',81,pages([10])).
contract_provenance('c170_2026_main_00081','doc_ocs_170_2026',paragraphs([81])).
contract_provenance_page('c170_2026_main_00081','doc_ocs_170_2026',pages([10])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c170_2026_main_00082','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_170_2026',82,pages([10])).
contract_provenance('c170_2026_main_00082','doc_ocs_170_2026',paragraphs([82])).
contract_provenance_page('c170_2026_main_00082','doc_ocs_170_2026',pages([10])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c170_2026_main_00083','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_170_2026',83,pages([10])).
contract_provenance('c170_2026_main_00083','doc_ocs_170_2026',paragraphs([83])).
contract_provenance_page('c170_2026_main_00083','doc_ocs_170_2026',pages([10])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c170_2026_main_00084','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_170_2026',84,pages([10])).
contract_provenance('c170_2026_main_00084','doc_ocs_170_2026',paragraphs([84])).
contract_provenance_page('c170_2026_main_00084','doc_ocs_170_2026',pages([10])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00085','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c170_2026_main_00085','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',85,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_170_2026',85,pages([10])).
contract_provenance('c170_2026_main_00085','doc_ocs_170_2026',paragraphs([85])).
contract_provenance_page('c170_2026_main_00085','doc_ocs_170_2026',pages([10])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00086','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c170_2026_main_00086','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',86,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_170_2026',86,pages([10])).
contract_provenance('c170_2026_main_00086','doc_ocs_170_2026',paragraphs([86])).
contract_provenance_page('c170_2026_main_00086','doc_ocs_170_2026',pages([10])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00087','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c170_2026_main_00087','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',87,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_170_2026',87,pages([10])).
contract_provenance('c170_2026_main_00087','doc_ocs_170_2026',paragraphs([87])).
contract_provenance_page('c170_2026_main_00087','doc_ocs_170_2026',pages([10])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00088','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c170_2026_main_00088','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',88,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_170_2026',88,pages([10])).
contract_provenance('c170_2026_main_00088','doc_ocs_170_2026',paragraphs([88])).
contract_provenance_page('c170_2026_main_00088','doc_ocs_170_2026',pages([10])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00089','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c170_2026_main_00089','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',89,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_170_2026',89,pages([10])).
contract_provenance('c170_2026_main_00089','doc_ocs_170_2026',paragraphs([89])).
contract_provenance_page('c170_2026_main_00089','doc_ocs_170_2026',pages([10])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c170_2026_main_00090','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',90,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_170_2026',90,pages([10])).
contract_provenance('c170_2026_main_00090','doc_ocs_170_2026',paragraphs([90])).
contract_provenance_page('c170_2026_main_00090','doc_ocs_170_2026',pages([10])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c170_2026_main_00091','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',91,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_170_2026',91,pages([11])).
contract_provenance('c170_2026_main_00091','doc_ocs_170_2026',paragraphs([91])).
contract_provenance_page('c170_2026_main_00091','doc_ocs_170_2026',pages([11])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c170_2026_main_00092','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_170_2026',92,pages([11])).
contract_provenance('c170_2026_main_00092','doc_ocs_170_2026',paragraphs([92])).
contract_provenance_page('c170_2026_main_00092','doc_ocs_170_2026',pages([11])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c170_2026_main_00093','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_170_2026',93,pages([11])).
contract_provenance('c170_2026_main_00093','doc_ocs_170_2026',paragraphs([93])).
contract_provenance_page('c170_2026_main_00093','doc_ocs_170_2026',pages([11])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c170_2026_main_00094','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_170_2026',94,pages([11])).
contract_provenance('c170_2026_main_00094','doc_ocs_170_2026',paragraphs([94])).
contract_provenance_page('c170_2026_main_00094','doc_ocs_170_2026',pages([11])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c170_2026_main_00095','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_170_2026',95,pages([11])).
contract_provenance('c170_2026_main_00095','doc_ocs_170_2026',paragraphs([95])).
contract_provenance_page('c170_2026_main_00095','doc_ocs_170_2026',pages([11])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c170_2026_main_00096','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_170_2026',96,pages([11])).
contract_provenance('c170_2026_main_00096','doc_ocs_170_2026',paragraphs([96])).
contract_provenance_page('c170_2026_main_00096','doc_ocs_170_2026',pages([11])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c170_2026_main_00097','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_170_2026',97,pages([11])).
contract_provenance('c170_2026_main_00097','doc_ocs_170_2026',paragraphs([97])).
contract_provenance_page('c170_2026_main_00097','doc_ocs_170_2026',pages([11])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c170_2026_main_00098','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_170_2026',98,pages([11])).
contract_provenance('c170_2026_main_00098','doc_ocs_170_2026',paragraphs([98])).
contract_provenance_page('c170_2026_main_00098','doc_ocs_170_2026',pages([11])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c170_2026_main_00099','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_170_2026',99,pages([11])).
contract_provenance('c170_2026_main_00099','doc_ocs_170_2026',paragraphs([99])).
contract_provenance_page('c170_2026_main_00099','doc_ocs_170_2026',pages([11])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c170_2026_main_00100','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_170_2026',100,pages([11])).
contract_provenance('c170_2026_main_00100','doc_ocs_170_2026',paragraphs([100])).
contract_provenance_page('c170_2026_main_00100','doc_ocs_170_2026',pages([11])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
clause_of('c170_2026_main_00101','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
contract_source_location('doc_ocs_170_2026',101,pages([11])).
contract_provenance('c170_2026_main_00101','doc_ocs_170_2026',paragraphs([101])).
contract_provenance_page('c170_2026_main_00101','doc_ocs_170_2026',pages([11])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c170_2026_main_00102','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_170_2026',102,pages([11])).
contract_provenance('c170_2026_main_00102','doc_ocs_170_2026',paragraphs([102])).
contract_provenance_page('c170_2026_main_00102','doc_ocs_170_2026',pages([11])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00103','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c170_2026_main_00103','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',103,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_170_2026',103,pages([12])).
contract_provenance('c170_2026_main_00103','doc_ocs_170_2026',paragraphs([103])).
contract_provenance_page('c170_2026_main_00103','doc_ocs_170_2026',pages([12])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00104','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c170_2026_main_00104','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',104,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_170_2026',104,pages([12])).
contract_provenance('c170_2026_main_00104','doc_ocs_170_2026',paragraphs([104])).
contract_provenance_page('c170_2026_main_00104','doc_ocs_170_2026',pages([12])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00105','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c170_2026_main_00105','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',105,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_170_2026',105,pages([12])).
contract_provenance('c170_2026_main_00105','doc_ocs_170_2026',paragraphs([105])).
contract_provenance_page('c170_2026_main_00105','doc_ocs_170_2026',pages([12])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00106','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c170_2026_main_00106','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',106,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_170_2026',106,pages([12])).
contract_provenance('c170_2026_main_00106','doc_ocs_170_2026',paragraphs([106])).
contract_provenance_page('c170_2026_main_00106','doc_ocs_170_2026',pages([12])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00107','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c170_2026_main_00107','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',107,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_170_2026',107,pages([12])).
contract_provenance('c170_2026_main_00107','doc_ocs_170_2026',paragraphs([107])).
contract_provenance_page('c170_2026_main_00107','doc_ocs_170_2026',pages([12])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00108','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c170_2026_main_00108','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',108,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_170_2026',108,pages([12])).
contract_provenance('c170_2026_main_00108','doc_ocs_170_2026',paragraphs([108])).
contract_provenance_page('c170_2026_main_00108','doc_ocs_170_2026',pages([12])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00109','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c170_2026_main_00109','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',109,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_170_2026',109,pages([12])).
contract_provenance('c170_2026_main_00109','doc_ocs_170_2026',paragraphs([109])).
contract_provenance_page('c170_2026_main_00109','doc_ocs_170_2026',pages([12])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00110','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c170_2026_main_00110','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',110,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_170_2026',110,pages([12])).
contract_provenance('c170_2026_main_00110','doc_ocs_170_2026',paragraphs([110])).
contract_provenance_page('c170_2026_main_00110','doc_ocs_170_2026',pages([12])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00111','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c170_2026_main_00111','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',111,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_170_2026',111,pages([12])).
contract_provenance('c170_2026_main_00111','doc_ocs_170_2026',paragraphs([111])).
contract_provenance_page('c170_2026_main_00111','doc_ocs_170_2026',pages([12])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00112','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c170_2026_main_00112','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',112,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_170_2026',112,pages([12])).
contract_provenance('c170_2026_main_00112','doc_ocs_170_2026',paragraphs([112])).
contract_provenance_page('c170_2026_main_00112','doc_ocs_170_2026',pages([12])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00113','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c170_2026_main_00113','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',113,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_170_2026',113,pages([13])).
contract_provenance('c170_2026_main_00113','doc_ocs_170_2026',paragraphs([113])).
contract_provenance_page('c170_2026_main_00113','doc_ocs_170_2026',pages([13])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00114','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c170_2026_main_00114','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',114,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_170_2026',114,pages([13])).
contract_provenance('c170_2026_main_00114','doc_ocs_170_2026',paragraphs([114])).
contract_provenance_page('c170_2026_main_00114','doc_ocs_170_2026',pages([13])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00115','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c170_2026_main_00115','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',115,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_170_2026',115,pages([13])).
contract_provenance('c170_2026_main_00115','doc_ocs_170_2026',paragraphs([115])).
contract_provenance_page('c170_2026_main_00115','doc_ocs_170_2026',pages([13])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00116','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c170_2026_main_00116','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',116,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_170_2026',116,pages([13])).
contract_provenance('c170_2026_main_00116','doc_ocs_170_2026',paragraphs([116])).
contract_provenance_page('c170_2026_main_00116','doc_ocs_170_2026',pages([13])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00117','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c170_2026_main_00117','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',117,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_170_2026',117,pages([13])).
contract_provenance('c170_2026_main_00117','doc_ocs_170_2026',paragraphs([117])).
contract_provenance_page('c170_2026_main_00117','doc_ocs_170_2026',pages([13])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00118','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c170_2026_main_00118','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',118,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_170_2026',118,pages([13])).
contract_provenance('c170_2026_main_00118','doc_ocs_170_2026',paragraphs([118])).
contract_provenance_page('c170_2026_main_00118','doc_ocs_170_2026',pages([13])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00119','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c170_2026_main_00119','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',119,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_170_2026',119,pages([13])).
contract_provenance('c170_2026_main_00119','doc_ocs_170_2026',paragraphs([119])).
contract_provenance_page('c170_2026_main_00119','doc_ocs_170_2026',pages([13])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00120','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob').
clause_of('c170_2026_main_00120','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',120,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob').
contract_source_location('doc_ocs_170_2026',120,pages([13])).
contract_provenance('c170_2026_main_00120','doc_ocs_170_2026',paragraphs([120])).
contract_provenance_page('c170_2026_main_00120','doc_ocs_170_2026',pages([13])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00121','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c170_2026_main_00121','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',121,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_170_2026',121,pages([14])).
contract_provenance('c170_2026_main_00121','doc_ocs_170_2026',paragraphs([121])).
contract_provenance_page('c170_2026_main_00121','doc_ocs_170_2026',pages([14])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00122','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c170_2026_main_00122','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',122,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_170_2026',122,pages([14])).
contract_provenance('c170_2026_main_00122','doc_ocs_170_2026',paragraphs([122])).
contract_provenance_page('c170_2026_main_00122','doc_ocs_170_2026',pages([14])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00123','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c170_2026_main_00123','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',123,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_170_2026',123,pages([14])).
contract_provenance('c170_2026_main_00123','doc_ocs_170_2026',paragraphs([123])).
contract_provenance_page('c170_2026_main_00123','doc_ocs_170_2026',pages([14])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00124','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
clause_of('c170_2026_main_00124','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',124,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
contract_source_location('doc_ocs_170_2026',124,pages([14])).
contract_provenance('c170_2026_main_00124','doc_ocs_170_2026',paragraphs([124])).
contract_provenance_page('c170_2026_main_00124','doc_ocs_170_2026',pages([14])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00125','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c170_2026_main_00125','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',125,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_170_2026',125,pages([14])).
contract_provenance('c170_2026_main_00125','doc_ocs_170_2026',paragraphs([125])).
contract_provenance_page('c170_2026_main_00125','doc_ocs_170_2026',pages([14])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00126','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c170_2026_main_00126','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',126,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_170_2026',126,pages([14])).
contract_provenance('c170_2026_main_00126','doc_ocs_170_2026',paragraphs([126])).
contract_provenance_page('c170_2026_main_00126','doc_ocs_170_2026',pages([14])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00127','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c170_2026_main_00127','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',127,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_170_2026',127,pages([14])).
contract_provenance('c170_2026_main_00127','doc_ocs_170_2026',paragraphs([127])).
contract_provenance_page('c170_2026_main_00127','doc_ocs_170_2026',pages([14])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00128','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
clause_of('c170_2026_main_00128','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',128,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
contract_source_location('doc_ocs_170_2026',128,pages([14])).
contract_provenance('c170_2026_main_00128','doc_ocs_170_2026',paragraphs([128])).
contract_provenance_page('c170_2026_main_00128','doc_ocs_170_2026',pages([14])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00129','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c170_2026_main_00129','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',129,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_170_2026',129,pages([14])).
contract_provenance('c170_2026_main_00129','doc_ocs_170_2026',paragraphs([129])).
contract_provenance_page('c170_2026_main_00129','doc_ocs_170_2026',pages([14])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00130','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas').
clause_of('c170_2026_main_00130','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',130,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas').
contract_source_location('doc_ocs_170_2026',130,pages([14])).
contract_provenance('c170_2026_main_00130','doc_ocs_170_2026',paragraphs([130])).
contract_provenance_page('c170_2026_main_00130','doc_ocs_170_2026',pages([14])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00131','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c170_2026_main_00131','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',131,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_170_2026',131,pages([15])).
contract_provenance('c170_2026_main_00131','doc_ocs_170_2026',paragraphs([131])).
contract_provenance_page('c170_2026_main_00131','doc_ocs_170_2026',pages([15])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00132','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c170_2026_main_00132','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',132,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_170_2026',132,pages([15])).
contract_provenance('c170_2026_main_00132','doc_ocs_170_2026',paragraphs([132])).
contract_provenance_page('c170_2026_main_00132','doc_ocs_170_2026',pages([15])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00133','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c170_2026_main_00133','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',133,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_170_2026',133,pages([15])).
contract_provenance('c170_2026_main_00133','doc_ocs_170_2026',paragraphs([133])).
contract_provenance_page('c170_2026_main_00133','doc_ocs_170_2026',pages([15])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00134','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c170_2026_main_00134','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',134,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_170_2026',134,pages([15])).
contract_provenance('c170_2026_main_00134','doc_ocs_170_2026',paragraphs([134])).
contract_provenance_page('c170_2026_main_00134','doc_ocs_170_2026',pages([15])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00135','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c170_2026_main_00135','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',135,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_170_2026',135,pages([15])).
contract_provenance('c170_2026_main_00135','doc_ocs_170_2026',paragraphs([135])).
contract_provenance_page('c170_2026_main_00135','doc_ocs_170_2026',pages([15])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00136','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c170_2026_main_00136','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',136,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_170_2026',136,pages([15])).
contract_provenance('c170_2026_main_00136','doc_ocs_170_2026',paragraphs([136])).
contract_provenance_page('c170_2026_main_00136','doc_ocs_170_2026',pages([15])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00137','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c170_2026_main_00137','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',137,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_170_2026',137,pages([15])).
contract_provenance('c170_2026_main_00137','doc_ocs_170_2026',paragraphs([137])).
contract_provenance_page('c170_2026_main_00137','doc_ocs_170_2026',pages([15])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00138','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c170_2026_main_00138','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',138,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_170_2026',138,pages([15])).
contract_provenance('c170_2026_main_00138','doc_ocs_170_2026',paragraphs([138])).
contract_provenance_page('c170_2026_main_00138','doc_ocs_170_2026',pages([15])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00139','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c170_2026_main_00139','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',139,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_170_2026',139,pages([15])).
contract_provenance('c170_2026_main_00139','doc_ocs_170_2026',paragraphs([139])).
contract_provenance_page('c170_2026_main_00139','doc_ocs_170_2026',pages([15])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00140','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c170_2026_main_00140','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',140,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_170_2026',140,pages([16])).
contract_provenance('c170_2026_main_00140','doc_ocs_170_2026',paragraphs([140])).
contract_provenance_page('c170_2026_main_00140','doc_ocs_170_2026',pages([16])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00141','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c170_2026_main_00141','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',141,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_170_2026',141,pages([16])).
contract_provenance('c170_2026_main_00141','doc_ocs_170_2026',paragraphs([141])).
contract_provenance_page('c170_2026_main_00141','doc_ocs_170_2026',pages([16])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00142','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c170_2026_main_00142','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',142,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_170_2026',142,pages([16])).
contract_provenance('c170_2026_main_00142','doc_ocs_170_2026',paragraphs([142])).
contract_provenance_page('c170_2026_main_00142','doc_ocs_170_2026',pages([16])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00143','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c170_2026_main_00143','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',143,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_170_2026',143,pages([16])).
contract_provenance('c170_2026_main_00143','doc_ocs_170_2026',paragraphs([143])).
contract_provenance_page('c170_2026_main_00143','doc_ocs_170_2026',pages([16])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00144','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c170_2026_main_00144','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',144,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_170_2026',144,pages([16])).
contract_provenance('c170_2026_main_00144','doc_ocs_170_2026',paragraphs([144])).
contract_provenance_page('c170_2026_main_00144','doc_ocs_170_2026',pages([16])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00145','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c170_2026_main_00145','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',145,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_170_2026',145,pages([16])).
contract_provenance('c170_2026_main_00145','doc_ocs_170_2026',paragraphs([145])).
contract_provenance_page('c170_2026_main_00145','doc_ocs_170_2026',pages([16])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00146','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c170_2026_main_00146','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',146,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_170_2026',146,pages([17])).
contract_provenance('c170_2026_main_00146','doc_ocs_170_2026',paragraphs([146])).
contract_provenance_page('c170_2026_main_00146','doc_ocs_170_2026',pages([17])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00147','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c170_2026_main_00147','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',147,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_170_2026',147,pages([17])).
contract_provenance('c170_2026_main_00147','doc_ocs_170_2026',paragraphs([147])).
contract_provenance_page('c170_2026_main_00147','doc_ocs_170_2026',pages([17])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00148','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Gedir Fabiano de Moraes Gonçalves, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c170_2026_main_00148','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',148,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Gedir Fabiano de Moraes Gonçalves, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_170_2026',148,pages([17])).
contract_provenance('c170_2026_main_00148','doc_ocs_170_2026',paragraphs([148])).
contract_provenance_page('c170_2026_main_00148','doc_ocs_170_2026',pages([17])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00149','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Leonardo Ferreira Moura e Felipe Belsholff Pina, que atualmente exerce estão lotados na ATI/DESET/GPRO;').
clause_of('c170_2026_main_00149','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',149,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Leonardo Ferreira Moura e Felipe Belsholff Pina, que atualmente exerce estão lotados na ATI/DESET/GPRO;').
contract_source_location('doc_ocs_170_2026',149,pages([17])).
contract_provenance('c170_2026_main_00149','doc_ocs_170_2026',paragraphs([149])).
contract_provenance_page('c170_2026_main_00149','doc_ocs_170_2026',pages([17])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00150','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c170_2026_main_00150','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',150,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_170_2026',150,pages([17])).
contract_provenance('c170_2026_main_00150','doc_ocs_170_2026',paragraphs([150])).
contract_provenance_page('c170_2026_main_00150','doc_ocs_170_2026',pages([17])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00151','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c170_2026_main_00151','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',151,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_170_2026',151,pages([17])).
contract_provenance('c170_2026_main_00151','doc_ocs_170_2026',paragraphs([151])).
contract_provenance_page('c170_2026_main_00151','doc_ocs_170_2026',pages([17])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00152','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c170_2026_main_00152','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',152,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_170_2026',152,pages([17])).
contract_provenance('c170_2026_main_00152','doc_ocs_170_2026',paragraphs([152])).
contract_provenance_page('c170_2026_main_00152','doc_ocs_170_2026',pages([17])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00153','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c170_2026_main_00153','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',153,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_170_2026',153,pages([17])).
contract_provenance('c170_2026_main_00153','doc_ocs_170_2026',paragraphs([153])).
contract_provenance_page('c170_2026_main_00153','doc_ocs_170_2026',pages([17])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00154','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c170_2026_main_00154','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',154,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_170_2026',154,pages([17])).
contract_provenance('c170_2026_main_00154','doc_ocs_170_2026',paragraphs([154])).
contract_provenance_page('c170_2026_main_00154','doc_ocs_170_2026',pages([17])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00155','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c170_2026_main_00155','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',155,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_170_2026',155,pages([17])).
contract_provenance('c170_2026_main_00155','doc_ocs_170_2026',paragraphs([155])).
contract_provenance_page('c170_2026_main_00155','doc_ocs_170_2026',pages([17])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00156','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher,').
clause_of('c170_2026_main_00156','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',156,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher,').
contract_source_location('doc_ocs_170_2026',156,pages([17])).
contract_provenance('c170_2026_main_00156','doc_ocs_170_2026',paragraphs([156])).
contract_provenance_page('c170_2026_main_00156','doc_ocs_170_2026',pages([17])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00157','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
clause_of('c170_2026_main_00157','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',157,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
contract_source_location('doc_ocs_170_2026',157,pages([18])).
contract_provenance('c170_2026_main_00157','doc_ocs_170_2026',paragraphs([157])).
contract_provenance_page('c170_2026_main_00157','doc_ocs_170_2026',pages([18])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00158','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c170_2026_main_00158','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',158,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_170_2026',158,pages([18])).
contract_provenance('c170_2026_main_00158','doc_ocs_170_2026',paragraphs([158])).
contract_provenance_page('c170_2026_main_00158','doc_ocs_170_2026',pages([18])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00159','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c170_2026_main_00159','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',159,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_170_2026',159,pages([18])).
contract_provenance('c170_2026_main_00159','doc_ocs_170_2026',paragraphs([159])).
contract_provenance_page('c170_2026_main_00159','doc_ocs_170_2026',pages([18])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00160','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c170_2026_main_00160','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',160,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_170_2026',160,pages([18])).
contract_provenance('c170_2026_main_00160','doc_ocs_170_2026',paragraphs([160])).
contract_provenance_page('c170_2026_main_00160','doc_ocs_170_2026',pages([18])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00161','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c170_2026_main_00161','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',161,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_170_2026',161,pages([18])).
contract_provenance('c170_2026_main_00161','doc_ocs_170_2026',paragraphs([161])).
contract_provenance_page('c170_2026_main_00161','doc_ocs_170_2026',pages([18])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00162','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c170_2026_main_00162','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',162,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_170_2026',162,pages([18])).
contract_provenance('c170_2026_main_00162','doc_ocs_170_2026',paragraphs([162])).
contract_provenance_page('c170_2026_main_00162','doc_ocs_170_2026',pages([18])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00163','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c170_2026_main_00163','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',163,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_170_2026',163,pages([18])).
contract_provenance('c170_2026_main_00163','doc_ocs_170_2026',paragraphs([163])).
contract_provenance_page('c170_2026_main_00163','doc_ocs_170_2026',pages([18])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00164','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c170_2026_main_00164','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',164,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_170_2026',164,pages([18])).
contract_provenance('c170_2026_main_00164','doc_ocs_170_2026',paragraphs([164])).
contract_provenance_page('c170_2026_main_00164','doc_ocs_170_2026',pages([18])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00165','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c170_2026_main_00165','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',165,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_170_2026',165,pages([18])).
contract_provenance('c170_2026_main_00165','doc_ocs_170_2026',paragraphs([165])).
contract_provenance_page('c170_2026_main_00165','doc_ocs_170_2026',pages([18])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00166','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c170_2026_main_00166','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',166,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_170_2026',166,pages([18])).
contract_provenance('c170_2026_main_00166','doc_ocs_170_2026',paragraphs([166])).
contract_provenance_page('c170_2026_main_00166','doc_ocs_170_2026',pages([18])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00167','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
clause_of('c170_2026_main_00167','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',167,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_170_2026',167,pages([19])).
contract_provenance('c170_2026_main_00167','doc_ocs_170_2026',paragraphs([167])).
contract_provenance_page('c170_2026_main_00167','doc_ocs_170_2026',pages([19])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00168','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c170_2026_main_00168','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',168,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_170_2026',168,pages([19])).
contract_provenance('c170_2026_main_00168','doc_ocs_170_2026',paragraphs([168])).
contract_provenance_page('c170_2026_main_00168','doc_ocs_170_2026',pages([19])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00169','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c170_2026_main_00169','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',169,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_170_2026',169,pages([19])).
contract_provenance('c170_2026_main_00169','doc_ocs_170_2026',paragraphs([169])).
contract_provenance_page('c170_2026_main_00169','doc_ocs_170_2026',pages([19])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00170','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c170_2026_main_00170','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',170,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_170_2026',170,pages([19])).
contract_provenance('c170_2026_main_00170','doc_ocs_170_2026',paragraphs([170])).
contract_provenance_page('c170_2026_main_00170','doc_ocs_170_2026',pages([19])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00171','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c170_2026_main_00171','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',171,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_170_2026',171,pages([19])).
contract_provenance('c170_2026_main_00171','doc_ocs_170_2026',paragraphs([171])).
contract_provenance_page('c170_2026_main_00171','doc_ocs_170_2026',pages([19])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00172','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c170_2026_main_00172','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',172,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_170_2026',172,pages([19])).
contract_provenance('c170_2026_main_00172','doc_ocs_170_2026',paragraphs([172])).
contract_provenance_page('c170_2026_main_00172','doc_ocs_170_2026',pages([19])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00173','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c170_2026_main_00173','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',173,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_170_2026',173,pages([19])).
contract_provenance('c170_2026_main_00173','doc_ocs_170_2026',paragraphs([173])).
contract_provenance_page('c170_2026_main_00173','doc_ocs_170_2026',pages([19])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00174','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c170_2026_main_00174','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',174,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_170_2026',174,pages([19])).
contract_provenance('c170_2026_main_00174','doc_ocs_170_2026',paragraphs([174])).
contract_provenance_page('c170_2026_main_00174','doc_ocs_170_2026',pages([19])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00175','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c170_2026_main_00175','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',175,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_170_2026',175,pages([19])).
contract_provenance('c170_2026_main_00175','doc_ocs_170_2026',paragraphs([175])).
contract_provenance_page('c170_2026_main_00175','doc_ocs_170_2026',pages([19])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00176','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c170_2026_main_00176','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',176,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_170_2026',176,pages([19])).
contract_provenance('c170_2026_main_00176','doc_ocs_170_2026',paragraphs([176])).
contract_provenance_page('c170_2026_main_00176','doc_ocs_170_2026',pages([19])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00177','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c170_2026_main_00177','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',177,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_170_2026',177,pages([19])).
contract_provenance('c170_2026_main_00177','doc_ocs_170_2026',paragraphs([177])).
contract_provenance_page('c170_2026_main_00177','doc_ocs_170_2026',pages([19])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00178','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c170_2026_main_00178','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',178,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_170_2026',178,pages([19])).
contract_provenance('c170_2026_main_00178','doc_ocs_170_2026',paragraphs([178])).
contract_provenance_page('c170_2026_main_00178','doc_ocs_170_2026',pages([19])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00179','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c170_2026_main_00179','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',179,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_170_2026',179,pages([19])).
contract_provenance('c170_2026_main_00179','doc_ocs_170_2026',paragraphs([179])).
contract_provenance_page('c170_2026_main_00179','doc_ocs_170_2026',pages([19])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00180','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos').
clause_of('c170_2026_main_00180','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',180,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos').
contract_source_location('doc_ocs_170_2026',180,pages([19])).
contract_provenance('c170_2026_main_00180','doc_ocs_170_2026',paragraphs([180])).
contract_provenance_page('c170_2026_main_00180','doc_ocs_170_2026',pages([19])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00181','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','ilícitos praticados.').
clause_of('c170_2026_main_00181','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',181,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','ilícitos praticados.').
contract_source_location('doc_ocs_170_2026',181,pages([20])).
contract_provenance('c170_2026_main_00181','doc_ocs_170_2026',paragraphs([181])).
contract_provenance_page('c170_2026_main_00181','doc_ocs_170_2026',pages([20])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00182','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c170_2026_main_00182','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',182,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_170_2026',182,pages([20])).
contract_provenance('c170_2026_main_00182','doc_ocs_170_2026',paragraphs([182])).
contract_provenance_page('c170_2026_main_00182','doc_ocs_170_2026',pages([20])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00183','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c170_2026_main_00183','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',183,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_170_2026',183,pages([20])).
contract_provenance('c170_2026_main_00183','doc_ocs_170_2026',paragraphs([183])).
contract_provenance_page('c170_2026_main_00183','doc_ocs_170_2026',pages([20])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00184','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c170_2026_main_00184','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',184,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_170_2026',184,pages([20])).
contract_provenance('c170_2026_main_00184','doc_ocs_170_2026',paragraphs([184])).
contract_provenance_page('c170_2026_main_00184','doc_ocs_170_2026',pages([20])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00185','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c170_2026_main_00185','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',185,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_170_2026',185,pages([20])).
contract_provenance('c170_2026_main_00185','doc_ocs_170_2026',paragraphs([185])).
contract_provenance_page('c170_2026_main_00185','doc_ocs_170_2026',pages([20])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00186','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c170_2026_main_00186','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',186,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_170_2026',186,pages([20])).
contract_provenance('c170_2026_main_00186','doc_ocs_170_2026',paragraphs([186])).
contract_provenance_page('c170_2026_main_00186','doc_ocs_170_2026',pages([20])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00187','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c170_2026_main_00187','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',187,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_170_2026',187,pages([20])).
contract_provenance('c170_2026_main_00187','doc_ocs_170_2026',paragraphs([187])).
contract_provenance_page('c170_2026_main_00187','doc_ocs_170_2026',pages([20])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00188','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c170_2026_main_00188','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',188,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_170_2026',188,pages([20])).
contract_provenance('c170_2026_main_00188','doc_ocs_170_2026',paragraphs([188])).
contract_provenance_page('c170_2026_main_00188','doc_ocs_170_2026',pages([20])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00189','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c170_2026_main_00189','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',189,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_170_2026',189,pages([20])).
contract_provenance('c170_2026_main_00189','doc_ocs_170_2026',paragraphs([189])).
contract_provenance_page('c170_2026_main_00189','doc_ocs_170_2026',pages([20])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00190','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c170_2026_main_00190','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',190,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_170_2026',190,pages([20])).
contract_provenance('c170_2026_main_00190','doc_ocs_170_2026',paragraphs([190])).
contract_provenance_page('c170_2026_main_00190','doc_ocs_170_2026',pages([20])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00191','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c170_2026_main_00191','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',191,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_170_2026',191,pages([20])).
contract_provenance('c170_2026_main_00191','doc_ocs_170_2026',paragraphs([191])).
contract_provenance_page('c170_2026_main_00191','doc_ocs_170_2026',pages([20])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00192','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que').
clause_of('c170_2026_main_00192','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',192,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que').
contract_source_location('doc_ocs_170_2026',192,pages([20])).
contract_provenance('c170_2026_main_00192','doc_ocs_170_2026',paragraphs([192])).
contract_provenance_page('c170_2026_main_00192','doc_ocs_170_2026',pages([20])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00193','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','totalizem o mesmo prazo;').
clause_of('c170_2026_main_00193','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',193,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','totalizem o mesmo prazo;').
contract_source_location('doc_ocs_170_2026',193,pages([21])).
contract_provenance('c170_2026_main_00193','doc_ocs_170_2026',paragraphs([193])).
contract_provenance_page('c170_2026_main_00193','doc_ocs_170_2026',pages([21])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00194','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c170_2026_main_00194','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',194,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_170_2026',194,pages([21])).
contract_provenance('c170_2026_main_00194','doc_ocs_170_2026',paragraphs([194])).
contract_provenance_page('c170_2026_main_00194','doc_ocs_170_2026',pages([21])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00195','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c170_2026_main_00195','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',195,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_170_2026',195,pages([21])).
contract_provenance('c170_2026_main_00195','doc_ocs_170_2026',paragraphs([195])).
contract_provenance_page('c170_2026_main_00195','doc_ocs_170_2026',pages([21])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00196','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c170_2026_main_00196','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',196,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_170_2026',196,pages([21])).
contract_provenance('c170_2026_main_00196','doc_ocs_170_2026',paragraphs([196])).
contract_provenance_page('c170_2026_main_00196','doc_ocs_170_2026',pages([21])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00197','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c170_2026_main_00197','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',197,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_170_2026',197,pages([21])).
contract_provenance('c170_2026_main_00197','doc_ocs_170_2026',paragraphs([197])).
contract_provenance_page('c170_2026_main_00197','doc_ocs_170_2026',pages([21])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00198','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c170_2026_main_00198','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',198,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_170_2026',198,pages([21])).
contract_provenance('c170_2026_main_00198','doc_ocs_170_2026',paragraphs([198])).
contract_provenance_page('c170_2026_main_00198','doc_ocs_170_2026',pages([21])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00199','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c170_2026_main_00199','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',199,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_170_2026',199,pages([21])).
contract_provenance('c170_2026_main_00199','doc_ocs_170_2026',paragraphs([199])).
contract_provenance_page('c170_2026_main_00199','doc_ocs_170_2026',pages([21])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00200','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO; e').
clause_of('c170_2026_main_00200','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',200,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO; e').
contract_source_location('doc_ocs_170_2026',200,pages([21])).
contract_provenance('c170_2026_main_00200','doc_ocs_170_2026',paragraphs([200])).
contract_provenance_page('c170_2026_main_00200','doc_ocs_170_2026',pages([21])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00201','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c170_2026_main_00201','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',201,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_170_2026',201,pages([21])).
contract_provenance('c170_2026_main_00201','doc_ocs_170_2026',paragraphs([201])).
contract_provenance_page('c170_2026_main_00201','doc_ocs_170_2026',pages([21])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00202','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c170_2026_main_00202','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',202,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_170_2026',202,pages([21])).
contract_provenance('c170_2026_main_00202','doc_ocs_170_2026',paragraphs([202])).
contract_provenance_page('c170_2026_main_00202','doc_ocs_170_2026',pages([21])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00203','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c170_2026_main_00203','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',203,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_170_2026',203,pages([21])).
contract_provenance('c170_2026_main_00203','doc_ocs_170_2026',paragraphs([203])).
contract_provenance_page('c170_2026_main_00203','doc_ocs_170_2026',pages([21])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00204','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c170_2026_main_00204','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',204,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_170_2026',204,pages([21])).
contract_provenance('c170_2026_main_00204','doc_ocs_170_2026',paragraphs([204])).
contract_provenance_page('c170_2026_main_00204','doc_ocs_170_2026',pages([21])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00205','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 013/2026 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c170_2026_main_00205','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',205,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 013/2026 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_170_2026',205,pages([21])).
contract_provenance('c170_2026_main_00205','doc_ocs_170_2026',paragraphs([205])).
contract_provenance_page('c170_2026_main_00205','doc_ocs_170_2026',pages([21])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00206','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c170_2026_main_00206','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',206,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_170_2026',206,pages([21])).
contract_provenance('c170_2026_main_00206','doc_ocs_170_2026',paragraphs([206])).
contract_provenance_page('c170_2026_main_00206','doc_ocs_170_2026',pages([21])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00207','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c170_2026_main_00207','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',207,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_170_2026',207,pages([22])).
contract_provenance('c170_2026_main_00207','doc_ocs_170_2026',paragraphs([207])).
contract_provenance_page('c170_2026_main_00207','doc_ocs_170_2026',pages([22])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00208','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c170_2026_main_00208','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',208,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_170_2026',208,pages([22])).
contract_provenance('c170_2026_main_00208','doc_ocs_170_2026',paragraphs([208])).
contract_provenance_page('c170_2026_main_00208','doc_ocs_170_2026',pages([22])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00209','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c170_2026_main_00209','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',209,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_170_2026',209,pages([22])).
contract_provenance('c170_2026_main_00209','doc_ocs_170_2026',paragraphs([209])).
contract_provenance_page('c170_2026_main_00209','doc_ocs_170_2026',pages([22])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00210','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c170_2026_main_00210','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',210,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_170_2026',210,pages([22])).
contract_provenance('c170_2026_main_00210','doc_ocs_170_2026',paragraphs([210])).
contract_provenance_page('c170_2026_main_00210','doc_ocs_170_2026',pages([22])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00211','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ VS DATA COMERCIO & DISTRIBUICAO LTDA').
clause_of('c170_2026_main_00211','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',211,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ VS DATA COMERCIO & DISTRIBUICAO LTDA').
contract_source_location('doc_ocs_170_2026',211,pages([22])).
contract_provenance('c170_2026_main_00211','doc_ocs_170_2026',paragraphs([211])).
contract_provenance_page('c170_2026_main_00211','doc_ocs_170_2026',pages([22])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00212','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
clause_of('c170_2026_main_00212','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',212,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
contract_source_location('doc_ocs_170_2026',212,pages([22])).
contract_provenance('c170_2026_main_00212','doc_ocs_170_2026',paragraphs([212])).
contract_provenance_page('c170_2026_main_00212','doc_ocs_170_2026',pages([22])).
contract_clause('contrato_ocs_170_2026','c170_2026_main_00213','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','___________________________________ _________________________________').
clause_of('c170_2026_main_00213','contrato_ocs_170_2026').
contract_source_unit('doc_ocs_170_2026',213,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','___________________________________ _________________________________').
contract_source_location('doc_ocs_170_2026',213,pages([22])).
contract_provenance('c170_2026_main_00213','doc_ocs_170_2026',paragraphs([213])).
contract_provenance_page('c170_2026_main_00213','doc_ocs_170_2026',pages([22])).
contract_clause('contrato_ocs_170_2026','c170_2026_et_00001','Preambulo','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00001','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',1,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',1,'pagina_23').
et_source_location('et_ocs_170_2026',1,pages([23])).
et_specification('et_ocs_170_2026',1,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00001','et_ocs_170_2026',paragraphs([1])).
et_provenance_page('c170_2026_et_00001','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00001','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00002','Preambulo','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00002','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',2,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',2,'pagina_23').
et_source_location('et_ocs_170_2026',2,pages([23])).
et_specification('et_ocs_170_2026',2,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00002','et_ocs_170_2026',paragraphs([2])).
et_provenance_page('c170_2026_et_00002','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00002','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00003','Preambulo','ANEXO | - TERMO DE REFERENCIA').
clause_of('c170_2026_et_00003','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',3,'ANEXO | - TERMO DE REFERENCIA').
et_source_item('et_ocs_170_2026',3,'pagina_23').
et_source_location('et_ocs_170_2026',3,pages([23])).
et_specification('et_ocs_170_2026',3,'automated_tape_library','documented_item','ANEXO | - TERMO DE REFERENCIA').
et_provenance('c170_2026_et_00003','et_ocs_170_2026',paragraphs([3])).
et_provenance_page('c170_2026_et_00003','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00003','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00004','ET 1','1. OBJETO').
clause_of('c170_2026_et_00004','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',4,'1. OBJETO').
et_source_item('et_ocs_170_2026',4,'1').
et_source_location('et_ocs_170_2026',4,pages([23])).
et_specification('et_ocs_170_2026',4,'automated_tape_library','documented_item','1. OBJETO').
et_provenance('c170_2026_et_00004','et_ocs_170_2026',paragraphs([4])).
et_provenance_page('c170_2026_et_00004','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00004','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00005','ET 1.1','1.1. Contratagao de 1 (um) equipamento fitoteca automatizada compativel com o modelo de fita IBM 3592 JC, fitas de limpeza e os servigos de instalagao, configuragao, garantia e assisténcia técnica pelo prazo de 60 (sessenta) meses de acordo com as seguintes especificagdes técnicas.').
clause_of('c170_2026_et_00005','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',5,'1.1. Contratagao de 1 (um) equipamento fitoteca automatizada compativel com o modelo de fita IBM 3592 JC, fitas de limpeza e os servigos de instalagao, configuragao, garantia e assisténcia técnica pelo prazo de 60 (sessenta) meses de acordo com as seguintes especificagdes técnicas.').
et_source_item('et_ocs_170_2026',5,'1.1').
et_source_location('et_ocs_170_2026',5,pages([23])).
et_specification('et_ocs_170_2026',5,'automated_tape_library','documented_item','1.1. Contratagao de 1 (um) equipamento fitoteca automatizada compativel com o modelo de fita IBM 3592 JC, fitas de limpeza e os servigos de instalagao, configuragao, garantia e assisténcia técnica pelo prazo de 60 (sessenta) meses de acordo com as seguintes especificagdes técnicas.').
et_provenance('c170_2026_et_00005','et_ocs_170_2026',paragraphs([5])).
et_provenance_page('c170_2026_et_00005','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00005','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00006','ET 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c170_2026_et_00006','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',6,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_170_2026',6,'2').
et_source_location('et_ocs_170_2026',6,pages([23])).
et_specification('et_ocs_170_2026',6,'automated_tape_library','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_provenance('c170_2026_et_00006','et_ocs_170_2026',paragraphs([6])).
et_provenance_page('c170_2026_et_00006','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00006','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00007','ET 2.1','2.1. Os escrit6rios do BNDES listados na tabela abaixo serao denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
clause_of('c170_2026_et_00007','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',7,'2.1. Os escrit6rios do BNDES listados na tabela abaixo serao denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
et_source_item('et_ocs_170_2026',7,'2.1').
et_source_location('et_ocs_170_2026',7,pages([23])).
et_specification('et_ocs_170_2026',7,'automated_tape_library','documented_item','2.1. Os escrit6rios do BNDES listados na tabela abaixo serao denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
et_provenance('c170_2026_et_00007','et_ocs_170_2026',paragraphs([7])).
et_provenance_page('c170_2026_et_00007','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00007','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00008','ET 2.1','ades Funcionais').
clause_of('c170_2026_et_00008','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',8,'ades Funcionais').
et_source_item('et_ocs_170_2026',8,'pagina_23').
et_source_location('et_ocs_170_2026',8,pages([23])).
et_specification('et_ocs_170_2026',8,'automated_tape_library','documented_item','ades Funcionais').
et_provenance('c170_2026_et_00008','et_ocs_170_2026',paragraphs([8])).
et_provenance_page('c170_2026_et_00008','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00008','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00009','ET 2.1','A. Rio de Janeiro (Data Center principal e prédio administrativo) DC1 - Data Center principal do BNDES').
clause_of('c170_2026_et_00009','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',9,'A. Rio de Janeiro (Data Center principal e prédio administrativo) DC1 - Data Center principal do BNDES').
et_source_item('et_ocs_170_2026',9,'pagina_23').
et_source_location('et_ocs_170_2026',9,pages([23])).
et_specification('et_ocs_170_2026',9,'automated_tape_library','documented_item','A. Rio de Janeiro (Data Center principal e prédio administrativo) DC1 - Data Center principal do BNDES').
et_provenance('c170_2026_et_00009','et_ocs_170_2026',paragraphs([9])).
et_provenance_page('c170_2026_et_00009','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00009','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00010','ET 2.1','EDSERJ - Edificio de Servigos do BNDES').
clause_of('c170_2026_et_00010','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',10,'EDSERJ - Edificio de Servigos do BNDES').
et_source_item('et_ocs_170_2026',10,'pagina_23').
et_source_location('et_ocs_170_2026',10,pages([23])).
et_specification('et_ocs_170_2026',10,'automated_tape_library','documented_item','EDSERJ - Edificio de Servigos do BNDES').
et_provenance('c170_2026_et_00010','et_ocs_170_2026',paragraphs([10])).
et_provenance_page('c170_2026_et_00010','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00010','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00011','ET 2.1','Avenida Republica do Chile, 100').
clause_of('c170_2026_et_00011','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',11,'Avenida Republica do Chile, 100').
et_source_item('et_ocs_170_2026',11,'pagina_23').
et_source_location('et_ocs_170_2026',11,pages([23])).
et_specification('et_ocs_170_2026',11,'automated_tape_library','documented_item','Avenida Republica do Chile, 100').
et_provenance('c170_2026_et_00011','et_ocs_170_2026',paragraphs([11])).
et_provenance_page('c170_2026_et_00011','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00011','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00012','ET 2.1','Centro - CEP: 20031-917 - Rio de Janeiro - RJ').
clause_of('c170_2026_et_00012','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',12,'Centro - CEP: 20031-917 - Rio de Janeiro - RJ').
et_source_item('et_ocs_170_2026',12,'pagina_23').
et_source_location('et_ocs_170_2026',12,pages([23])).
et_specification('et_ocs_170_2026',12,'automated_tape_library','documented_item','Centro - CEP: 20031-917 - Rio de Janeiro - RJ').
et_provenance('c170_2026_et_00012','et_ocs_170_2026',paragraphs([12])).
et_provenance_page('c170_2026_et_00012','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00012','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00013','ET 2.1','B. Rio de Janeiro (Data Center alternativo e sala de operacdes) DC2 - Data Center alternativo do BNDES').
clause_of('c170_2026_et_00013','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',13,'B. Rio de Janeiro (Data Center alternativo e sala de operacdes) DC2 - Data Center alternativo do BNDES').
et_source_item('et_ocs_170_2026',13,'pagina_23').
et_source_location('et_ocs_170_2026',13,pages([23])).
et_specification('et_ocs_170_2026',13,'automated_tape_library','documented_item','B. Rio de Janeiro (Data Center alternativo e sala de operacdes) DC2 - Data Center alternativo do BNDES').
et_provenance('c170_2026_et_00013','et_ocs_170_2026',paragraphs([13])).
et_provenance_page('c170_2026_et_00013','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00013','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00014','ET 2.1','Estrada dos Bandeirantes, 10.916').
clause_of('c170_2026_et_00014','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',14,'Estrada dos Bandeirantes, 10.916').
et_source_item('et_ocs_170_2026',14,'pagina_23').
et_source_location('et_ocs_170_2026',14,pages([23])).
et_specification('et_ocs_170_2026',14,'automated_tape_library','documented_item','Estrada dos Bandeirantes, 10.916').
et_provenance('c170_2026_et_00014','et_ocs_170_2026',paragraphs([14])).
et_provenance_page('c170_2026_et_00014','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00014','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00015','ET 2.1','Vargem Pequena - Rio de Janeiro - RJ').
clause_of('c170_2026_et_00015','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',15,'Vargem Pequena - Rio de Janeiro - RJ').
et_source_item('et_ocs_170_2026',15,'pagina_23').
et_source_location('et_ocs_170_2026',15,pages([23])).
et_specification('et_ocs_170_2026',15,'automated_tape_library','documented_item','Vargem Pequena - Rio de Janeiro - RJ').
et_provenance('c170_2026_et_00015','et_ocs_170_2026',paragraphs([15])).
et_provenance_page('c170_2026_et_00015','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00015','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00016','ET 2.1','CEP: 22783-111').
clause_of('c170_2026_et_00016','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',16,'CEP: 22783-111').
et_source_item('et_ocs_170_2026',16,'pagina_23').
et_source_location('et_ocs_170_2026',16,pages([23])).
et_specification('et_ocs_170_2026',16,'automated_tape_library','documented_item','CEP: 22783-111').
et_provenance('c170_2026_et_00016','et_ocs_170_2026',paragraphs([16])).
et_provenance_page('c170_2026_et_00016','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00016','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00017','ET 2.2','2.2. Durante a vigéncia do CONTRATO o BNDES podera mover os componentes da solugao entre as suas unidades sem prejuizo ao servigo de garantia e assisténcia técnica prestado pela CONTRATADA.').
clause_of('c170_2026_et_00017','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',17,'2.2. Durante a vigéncia do CONTRATO o BNDES podera mover os componentes da solugao entre as suas unidades sem prejuizo ao servigo de garantia e assisténcia técnica prestado pela CONTRATADA.').
et_source_item('et_ocs_170_2026',17,'2.2').
et_source_location('et_ocs_170_2026',17,pages([23])).
et_specification('et_ocs_170_2026',17,'automated_tape_library','documented_item','2.2. Durante a vigéncia do CONTRATO o BNDES podera mover os componentes da solugao entre as suas unidades sem prejuizo ao servigo de garantia e assisténcia técnica prestado pela CONTRATADA.').
et_provenance('c170_2026_et_00017','et_ocs_170_2026',paragraphs([17])).
et_provenance_page('c170_2026_et_00017','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00017','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00018','ET 2.2.1','2.2.1. Em relagao as localidades listadas no item 2.1, podera haver alteracao de enderego durante a vigéncia do CONTRATO, devendo ser mantidas as obrigagcdes da CONTRATADA listadas nestas especificagdes técnicas, sem custos adicionais para o BNDES. O novo enderego estara localizado dentro de um raio de até 100 km (cem quilémetros) da localidade A (EDSERv).').
clause_of('c170_2026_et_00018','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',18,'2.2.1. Em relagao as localidades listadas no item 2.1, podera haver alteracao de enderego durante a vigéncia do CONTRATO, devendo ser mantidas as obrigagcdes da CONTRATADA listadas nestas especificagdes técnicas, sem custos adicionais para o BNDES. O novo enderego estara localizado dentro de um raio de até 100 km (cem quilémetros) da localidade A (EDSERv).').
et_source_item('et_ocs_170_2026',18,'2.2.1').
et_source_location('et_ocs_170_2026',18,pages([23])).
et_specification('et_ocs_170_2026',18,'automated_tape_library','documented_item','2.2.1. Em relagao as localidades listadas no item 2.1, podera haver alteracao de enderego durante a vigéncia do CONTRATO, devendo ser mantidas as obrigagcdes da CONTRATADA listadas nestas especificagdes técnicas, sem custos adicionais para o BNDES. O novo enderego estara localizado dentro de um raio de até 100 km (cem quilémetros) da localidade A (EDSERv).').
et_provenance('c170_2026_et_00018','et_ocs_170_2026',paragraphs([18])).
et_provenance_page('c170_2026_et_00018','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00018','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00019','ET 3','3. CONDIGOES GERAIS.').
clause_of('c170_2026_et_00019','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',19,'3. CONDIGOES GERAIS.').
et_source_item('et_ocs_170_2026',19,'3').
et_source_location('et_ocs_170_2026',19,pages([23])).
et_specification('et_ocs_170_2026',19,'automated_tape_library','documented_item','3. CONDIGOES GERAIS.').
et_provenance('c170_2026_et_00019','et_ocs_170_2026',paragraphs([19])).
et_provenance_page('c170_2026_et_00019','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00019','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00020','ET 3.1','3.1. Todos os componentes das solucées, sejam eles hardware ou software deverao fazer parte da linha de produgao do respectivo fabricante na data da sessao de abertura das propostas e nao devem possuir data de fim de comercializagado e/ou assisténcia técnica anunciada. Para aferir esta informacao, a equipe técnica do BNDES fara a consulta ao site do fabricante na Internet, onde devera constar 0 produto e/ou material como em produgao.').
clause_of('c170_2026_et_00020','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',20,'3.1. Todos os componentes das solucées, sejam eles hardware ou software deverao fazer parte da linha de produgao do respectivo fabricante na data da sessao de abertura das propostas e nao devem possuir data de fim de comercializagado e/ou assisténcia técnica anunciada. Para aferir esta informacao, a equipe técnica do BNDES fara a consulta ao site do fabricante na Internet, onde devera constar 0 produto e/ou material como em produgao.').
et_source_item('et_ocs_170_2026',20,'3.1').
et_source_location('et_ocs_170_2026',20,pages([23])).
et_specification('et_ocs_170_2026',20,'automated_tape_library','documented_item','3.1. Todos os componentes das solucées, sejam eles hardware ou software deverao fazer parte da linha de produgao do respectivo fabricante na data da sessao de abertura das propostas e nao devem possuir data de fim de comercializagado e/ou assisténcia técnica anunciada. Para aferir esta informacao, a equipe técnica do BNDES fara a consulta ao site do fabricante na Internet, onde devera constar 0 produto e/ou material como em produgao.').
et_provenance('c170_2026_et_00020','et_ocs_170_2026',paragraphs([20])).
et_provenance_page('c170_2026_et_00020','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00020','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00021','ET 3.1.1','3.1.1. Eventualmente na condigao do site do fabricante nao possuir a informagao ou estiver indisponivel, sera aceita declaragao timbrada, em lingua portuguesa (ou tradugao juramentada junto a original em lingua estrangeira) e assinada pelo setor comercial do fabricante. Nela, devem constar informagdes que possam identificar o(s) equipamento(s) a serem fornecido(s) ao BNDES, as informacdes acerca da linha de produgao, do fim da comercializagao e do fim da assisténcia técnica.').
clause_of('c170_2026_et_00021','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',21,'3.1.1. Eventualmente na condigao do site do fabricante nao possuir a informagao ou estiver indisponivel, sera aceita declaragao timbrada, em lingua portuguesa (ou tradugao juramentada junto a original em lingua estrangeira) e assinada pelo setor comercial do fabricante. Nela, devem constar informagdes que possam identificar o(s) equipamento(s) a serem fornecido(s) ao BNDES, as informacdes acerca da linha de produgao, do fim da comercializagao e do fim da assisténcia técnica.').
et_source_item('et_ocs_170_2026',21,'3.1.1').
et_source_location('et_ocs_170_2026',21,pages([23])).
et_specification('et_ocs_170_2026',21,'automated_tape_library','documented_item','3.1.1. Eventualmente na condigao do site do fabricante nao possuir a informagao ou estiver indisponivel, sera aceita declaragao timbrada, em lingua portuguesa (ou tradugao juramentada junto a original em lingua estrangeira) e assinada pelo setor comercial do fabricante. Nela, devem constar informagdes que possam identificar o(s) equipamento(s) a serem fornecido(s) ao BNDES, as informacdes acerca da linha de produgao, do fim da comercializagao e do fim da assisténcia técnica.').
et_provenance('c170_2026_et_00021','et_ocs_170_2026',paragraphs([21])).
et_provenance_page('c170_2026_et_00021','et_ocs_170_2026',pages([23])).
et_clause_scope('c170_2026_et_00021','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00022','ET 3.1.1','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00022','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',22,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',22,'pagina_24').
et_source_location('et_ocs_170_2026',22,pages([24])).
et_specification('et_ocs_170_2026',22,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00022','et_ocs_170_2026',paragraphs([22])).
et_provenance_page('c170_2026_et_00022','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00022','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00023','ET 3.1.1','BIBNDES vriisie cess arvotser MS').
clause_of('c170_2026_et_00023','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',23,'BIBNDES vriisie cess arvotser MS').
et_source_item('et_ocs_170_2026',23,'pagina_24').
et_source_location('et_ocs_170_2026',23,pages([24])).
et_specification('et_ocs_170_2026',23,'automated_tape_library','documented_item','BIBNDES vriisie cess arvotser MS').
et_provenance('c170_2026_et_00023','et_ocs_170_2026',paragraphs([23])).
et_provenance_page('c170_2026_et_00023','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00023','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00024','ET 3.1.2','3.1.2. Os documentos, fisicos ou digitais, devem ser passiveis de verificagéo de autenticidade.').
clause_of('c170_2026_et_00024','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',24,'3.1.2. Os documentos, fisicos ou digitais, devem ser passiveis de verificagéo de autenticidade.').
et_source_item('et_ocs_170_2026',24,'3.1.2').
et_source_location('et_ocs_170_2026',24,pages([24])).
et_specification('et_ocs_170_2026',24,'automated_tape_library','documented_item','3.1.2. Os documentos, fisicos ou digitais, devem ser passiveis de verificagéo de autenticidade.').
et_provenance('c170_2026_et_00024','et_ocs_170_2026',paragraphs([24])).
et_provenance_page('c170_2026_et_00024','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00024','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00025','ET 3.2','3.2. Todos os equipamentos fornecidos deverao ser novos e acondicionados em suas embalagens originais de fabrica, e virem acompanhados dos manuais de instalagao em portugués do Brasil ou em inglés podendo ser impressos ou em midia digital.').
clause_of('c170_2026_et_00025','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',25,'3.2. Todos os equipamentos fornecidos deverao ser novos e acondicionados em suas embalagens originais de fabrica, e virem acompanhados dos manuais de instalagao em portugués do Brasil ou em inglés podendo ser impressos ou em midia digital.').
et_source_item('et_ocs_170_2026',25,'3.2').
et_source_location('et_ocs_170_2026',25,pages([24])).
et_specification('et_ocs_170_2026',25,'automated_tape_library','documented_item','3.2. Todos os equipamentos fornecidos deverao ser novos e acondicionados em suas embalagens originais de fabrica, e virem acompanhados dos manuais de instalagao em portugués do Brasil ou em inglés podendo ser impressos ou em midia digital.').
et_provenance('c170_2026_et_00025','et_ocs_170_2026',paragraphs([25])).
et_provenance_page('c170_2026_et_00025','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00025','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00026','ET 3.3','3.3. Deverao ser fornecidos em conjunto com a solugao ofertada, todos os acessorios, softwares, licengas de uso e opcionais necessarios para atendimento as caracteristicas definidas no escopo destas especificagdes.').
clause_of('c170_2026_et_00026','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',26,'3.3. Deverao ser fornecidos em conjunto com a solugao ofertada, todos os acessorios, softwares, licengas de uso e opcionais necessarios para atendimento as caracteristicas definidas no escopo destas especificagdes.').
et_source_item('et_ocs_170_2026',26,'3.3').
et_source_location('et_ocs_170_2026',26,pages([24])).
et_specification('et_ocs_170_2026',26,'automated_tape_library','documented_item','3.3. Deverao ser fornecidos em conjunto com a solugao ofertada, todos os acessorios, softwares, licengas de uso e opcionais necessarios para atendimento as caracteristicas definidas no escopo destas especificagdes.').
et_provenance('c170_2026_et_00026','et_ocs_170_2026',paragraphs([26])).
et_provenance_page('c170_2026_et_00026','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00026','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00027','ET 3.4','3.4. Todos os softwares integrantes da solugao ofertada devem ser fornecidos na versao mais nova comercializada na data da abertura das propostas.').
clause_of('c170_2026_et_00027','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',27,'3.4. Todos os softwares integrantes da solugao ofertada devem ser fornecidos na versao mais nova comercializada na data da abertura das propostas.').
et_source_item('et_ocs_170_2026',27,'3.4').
et_source_location('et_ocs_170_2026',27,pages([24])).
et_specification('et_ocs_170_2026',27,'automated_tape_library','documented_item','3.4. Todos os softwares integrantes da solugao ofertada devem ser fornecidos na versao mais nova comercializada na data da abertura das propostas.').
et_provenance('c170_2026_et_00027','et_ocs_170_2026',paragraphs([27])).
et_provenance_page('c170_2026_et_00027','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00027','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00028','ET 3.5','3.5. As caracteristicas técnicas descritas para todos os equipamentos, dispositivos, materiais, softwares e servicos solicitados neste documento sao as caracteristicas minimas que devem ser atendidas pelos LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compativeis com os requisitos destas especificagdes.').
clause_of('c170_2026_et_00028','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',28,'3.5. As caracteristicas técnicas descritas para todos os equipamentos, dispositivos, materiais, softwares e servicos solicitados neste documento sao as caracteristicas minimas que devem ser atendidas pelos LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compativeis com os requisitos destas especificagdes.').
et_source_item('et_ocs_170_2026',28,'3.5').
et_source_location('et_ocs_170_2026',28,pages([24])).
et_specification('et_ocs_170_2026',28,'automated_tape_library','documented_item','3.5. As caracteristicas técnicas descritas para todos os equipamentos, dispositivos, materiais, softwares e servicos solicitados neste documento sao as caracteristicas minimas que devem ser atendidas pelos LICITANTES. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compativeis com os requisitos destas especificagdes.').
et_provenance('c170_2026_et_00028','et_ocs_170_2026',paragraphs([28])).
et_provenance_page('c170_2026_et_00028','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00028','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00029','ET 3.6','3.6. A equipe técnica que dara suporte a licitagao podera, sempre que julgar necessario, realizar consultas com 0 objetivo de esclarecer duvidas quanto ao atendimento dos requisitos técnicos minimos exigidos.').
clause_of('c170_2026_et_00029','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',29,'3.6. A equipe técnica que dara suporte a licitagao podera, sempre que julgar necessario, realizar consultas com 0 objetivo de esclarecer duvidas quanto ao atendimento dos requisitos técnicos minimos exigidos.').
et_source_item('et_ocs_170_2026',29,'3.6').
et_source_location('et_ocs_170_2026',29,pages([24])).
et_specification('et_ocs_170_2026',29,'automated_tape_library','documented_item','3.6. A equipe técnica que dara suporte a licitagao podera, sempre que julgar necessario, realizar consultas com 0 objetivo de esclarecer duvidas quanto ao atendimento dos requisitos técnicos minimos exigidos.').
et_provenance('c170_2026_et_00029','et_ocs_170_2026',paragraphs([29])).
et_provenance_page('c170_2026_et_00029','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00029','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00030','ET 4','4. VISTORIA').
clause_of('c170_2026_et_00030','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',30,'4. VISTORIA').
et_source_item('et_ocs_170_2026',30,'4').
et_source_location('et_ocs_170_2026',30,pages([24])).
et_specification('et_ocs_170_2026',30,'automated_tape_library','documented_item','4. VISTORIA').
et_provenance('c170_2026_et_00030','et_ocs_170_2026',paragraphs([30])).
et_provenance_page('c170_2026_et_00030','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00030','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00031','ET 4.1','4.1. Os LICITANTES terdo direito, a seu critério, de visitar as dependéncias do BNDES para fins de vistoria, com o objetivo de avaliar as condigdes dos servigos a serem realizados, em dias e horarios previamente acordados.').
clause_of('c170_2026_et_00031','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',31,'4.1. Os LICITANTES terdo direito, a seu critério, de visitar as dependéncias do BNDES para fins de vistoria, com o objetivo de avaliar as condigdes dos servigos a serem realizados, em dias e horarios previamente acordados.').
et_source_item('et_ocs_170_2026',31,'4.1').
et_source_location('et_ocs_170_2026',31,pages([24])).
et_specification('et_ocs_170_2026',31,'automated_tape_library','documented_item','4.1. Os LICITANTES terdo direito, a seu critério, de visitar as dependéncias do BNDES para fins de vistoria, com o objetivo de avaliar as condigdes dos servigos a serem realizados, em dias e horarios previamente acordados.').
et_provenance('c170_2026_et_00031','et_ocs_170_2026',paragraphs([31])).
et_provenance_page('c170_2026_et_00031','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00031','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00032','ET 4.2','4.2. O LICITANTE que nao realizar a vistoria nao podera alegar qualquer desconhecimento das condigdes para a perfeita compreensao do objeto e integral execugao contratual nos termos previstos nas Especificagées Técnicas.').
clause_of('c170_2026_et_00032','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',32,'4.2. O LICITANTE que nao realizar a vistoria nao podera alegar qualquer desconhecimento das condigdes para a perfeita compreensao do objeto e integral execugao contratual nos termos previstos nas Especificagées Técnicas.').
et_source_item('et_ocs_170_2026',32,'4.2').
et_source_location('et_ocs_170_2026',32,pages([24])).
et_specification('et_ocs_170_2026',32,'automated_tape_library','documented_item','4.2. O LICITANTE que nao realizar a vistoria nao podera alegar qualquer desconhecimento das condigdes para a perfeita compreensao do objeto e integral execugao contratual nos termos previstos nas Especificagées Técnicas.').
et_provenance('c170_2026_et_00032','et_ocs_170_2026',paragraphs([32])).
et_provenance_page('c170_2026_et_00032','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00032','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00033','ET 4.3','4.3. Durante a vistoria, as empresas interessadas serao acompanhadas por um representante do BNDES, devendo marcar previamente a visita pelo e-mail licitacoes.infra@bndes.gov.br.').
clause_of('c170_2026_et_00033','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',33,'4.3. Durante a vistoria, as empresas interessadas serao acompanhadas por um representante do BNDES, devendo marcar previamente a visita pelo e-mail licitacoes.infra@bndes.gov.br.').
et_source_item('et_ocs_170_2026',33,'4.3').
et_source_location('et_ocs_170_2026',33,pages([24])).
et_specification('et_ocs_170_2026',33,'automated_tape_library','documented_item','4.3. Durante a vistoria, as empresas interessadas serao acompanhadas por um representante do BNDES, devendo marcar previamente a visita pelo e-mail licitacoes.infra@bndes.gov.br.').
et_provenance('c170_2026_et_00033','et_ocs_170_2026',paragraphs([33])).
et_provenance_page('c170_2026_et_00033','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00033','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00034','ET 4.4','4.4. Todas as vistorias deverao ocorrer em até 2 (dois) dias Uteis antes da data de abertura das propostas.').
clause_of('c170_2026_et_00034','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',34,'4.4. Todas as vistorias deverao ocorrer em até 2 (dois) dias Uteis antes da data de abertura das propostas.').
et_source_item('et_ocs_170_2026',34,'4.4').
et_source_location('et_ocs_170_2026',34,pages([24])).
et_specification('et_ocs_170_2026',34,'automated_tape_library','documented_item','4.4. Todas as vistorias deverao ocorrer em até 2 (dois) dias Uteis antes da data de abertura das propostas.').
et_provenance('c170_2026_et_00034','et_ocs_170_2026',paragraphs([34])).
et_provenance_page('c170_2026_et_00034','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00034','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00035','ET 4.5','4.5. As vistorias serao realizadas em dias Uteis no horario local entre 10:00h e 18:00h.').
clause_of('c170_2026_et_00035','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',35,'4.5. As vistorias serao realizadas em dias Uteis no horario local entre 10:00h e 18:00h.').
et_source_item('et_ocs_170_2026',35,'4.5').
et_source_location('et_ocs_170_2026',35,pages([24])).
et_specification('et_ocs_170_2026',35,'automated_tape_library','documented_item','4.5. As vistorias serao realizadas em dias Uteis no horario local entre 10:00h e 18:00h.').
et_provenance('c170_2026_et_00035','et_ocs_170_2026',paragraphs([35])).
et_provenance_page('c170_2026_et_00035','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00035','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00036','ET 4.6','4.6. A vistoria podera ser utilizada pelos LICITANTES para aferir as condigdes gerais dos servigos a serem executados, tais como:').
clause_of('c170_2026_et_00036','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',36,'4.6. A vistoria podera ser utilizada pelos LICITANTES para aferir as condigdes gerais dos servigos a serem executados, tais como:').
et_source_item('et_ocs_170_2026',36,'4.6').
et_source_location('et_ocs_170_2026',36,pages([24])).
et_specification('et_ocs_170_2026',36,'automated_tape_library','documented_item','4.6. A vistoria podera ser utilizada pelos LICITANTES para aferir as condigdes gerais dos servigos a serem executados, tais como:').
et_provenance('c170_2026_et_00036','et_ocs_170_2026',paragraphs([36])).
et_provenance_page('c170_2026_et_00036','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00036','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00037','ET 4.6.1','4.6.1. A viabilidade e forma de transporte dos equipamentos para o CPD e para o local, dentro do CPD, designado para a instalacao.').
clause_of('c170_2026_et_00037','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',37,'4.6.1. A viabilidade e forma de transporte dos equipamentos para o CPD e para o local, dentro do CPD, designado para a instalacao.').
et_source_item('et_ocs_170_2026',37,'4.6.1').
et_source_location('et_ocs_170_2026',37,pages([24])).
et_specification('et_ocs_170_2026',37,'automated_tape_library','documented_item','4.6.1. A viabilidade e forma de transporte dos equipamentos para o CPD e para o local, dentro do CPD, designado para a instalacao.').
et_provenance('c170_2026_et_00037','et_ocs_170_2026',paragraphs([37])).
et_provenance_page('c170_2026_et_00037','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00037','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00038','ET 4.6.2','4.6.2. A viabilidade e forma de uso da infraestrutura elétrica ja existente no local designado do CPD para instalagao dos equipamentos, tal como: a quantidade e tipo de plugs, de tomadas, de disjuntores e de cabos, a disponibilidade de circuitos elétricos bifasicos, a tensao elétrica e as demais caracteristicas técnicas necessarias para o pleno funcionamento da solugao.').
clause_of('c170_2026_et_00038','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',38,'4.6.2. A viabilidade e forma de uso da infraestrutura elétrica ja existente no local designado do CPD para instalagao dos equipamentos, tal como: a quantidade e tipo de plugs, de tomadas, de disjuntores e de cabos, a disponibilidade de circuitos elétricos bifasicos, a tensao elétrica e as demais caracteristicas técnicas necessarias para o pleno funcionamento da solugao.').
et_source_item('et_ocs_170_2026',38,'4.6.2').
et_source_location('et_ocs_170_2026',38,pages([24])).
et_specification('et_ocs_170_2026',38,'automated_tape_library','documented_item','4.6.2. A viabilidade e forma de uso da infraestrutura elétrica ja existente no local designado do CPD para instalagao dos equipamentos, tal como: a quantidade e tipo de plugs, de tomadas, de disjuntores e de cabos, a disponibilidade de circuitos elétricos bifasicos, a tensao elétrica e as demais caracteristicas técnicas necessarias para o pleno funcionamento da solugao.').
et_provenance('c170_2026_et_00038','et_ocs_170_2026',paragraphs([38])).
et_provenance_page('c170_2026_et_00038','et_ocs_170_2026',pages([24])).
et_clause_scope('c170_2026_et_00038','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00039','ET 4.6.2','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00039','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',39,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',39,'pagina_25').
et_source_location('et_ocs_170_2026',39,pages([25])).
et_specification('et_ocs_170_2026',39,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00039','et_ocs_170_2026',paragraphs([39])).
et_provenance_page('c170_2026_et_00039','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00039','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00040','ET 4.6.2','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00040','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',40,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',40,'pagina_25').
et_source_location('et_ocs_170_2026',40,pages([25])).
et_specification('et_ocs_170_2026',40,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00040','et_ocs_170_2026',paragraphs([40])).
et_provenance_page('c170_2026_et_00040','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00040','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00041','ET 4.6.3','4.6.3. A viabilidade e forma de uso da infraestrutura de cabeamento estruturado ja existente no local designado do CPD para instalagao dos equipamentos, tal como: compatibilidade e existéncia da infraestrutura para conectar o(s) equipamento(s) e as demais caracteristicas téecnicas necessarias para o pleno funcionamento destes.').
clause_of('c170_2026_et_00041','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',41,'4.6.3. A viabilidade e forma de uso da infraestrutura de cabeamento estruturado ja existente no local designado do CPD para instalagao dos equipamentos, tal como: compatibilidade e existéncia da infraestrutura para conectar o(s) equipamento(s) e as demais caracteristicas téecnicas necessarias para o pleno funcionamento destes.').
et_source_item('et_ocs_170_2026',41,'4.6.3').
et_source_location('et_ocs_170_2026',41,pages([25])).
et_specification('et_ocs_170_2026',41,'automated_tape_library','documented_item','4.6.3. A viabilidade e forma de uso da infraestrutura de cabeamento estruturado ja existente no local designado do CPD para instalagao dos equipamentos, tal como: compatibilidade e existéncia da infraestrutura para conectar o(s) equipamento(s) e as demais caracteristicas téecnicas necessarias para o pleno funcionamento destes.').
et_provenance('c170_2026_et_00041','et_ocs_170_2026',paragraphs([41])).
et_provenance_page('c170_2026_et_00041','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00041','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00042','ET 4.6.4','4.6.4. A viabilidade e forma de posicionar as saidas de ventilagao dos equipamentos de forma a respeitar 0 conceito de corredor quente e corredor frio do CPD.').
clause_of('c170_2026_et_00042','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',42,'4.6.4. A viabilidade e forma de posicionar as saidas de ventilagao dos equipamentos de forma a respeitar 0 conceito de corredor quente e corredor frio do CPD.').
et_source_item('et_ocs_170_2026',42,'4.6.4').
et_source_location('et_ocs_170_2026',42,pages([25])).
et_specification('et_ocs_170_2026',42,'automated_tape_library','documented_item','4.6.4. A viabilidade e forma de posicionar as saidas de ventilagao dos equipamentos de forma a respeitar 0 conceito de corredor quente e corredor frio do CPD.').
et_provenance('c170_2026_et_00042','et_ocs_170_2026',paragraphs([42])).
et_provenance_page('c170_2026_et_00042','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00042','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00043','ET 4.6.5','4.6.5. A viabilidade e forma de instalagéo dos equipamentos no espaco fisico designado pelo BNDES no CPD.').
clause_of('c170_2026_et_00043','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',43,'4.6.5. A viabilidade e forma de instalagéo dos equipamentos no espaco fisico designado pelo BNDES no CPD.').
et_source_item('et_ocs_170_2026',43,'4.6.5').
et_source_location('et_ocs_170_2026',43,pages([25])).
et_specification('et_ocs_170_2026',43,'automated_tape_library','documented_item','4.6.5. A viabilidade e forma de instalagéo dos equipamentos no espaco fisico designado pelo BNDES no CPD.').
et_provenance('c170_2026_et_00043','et_ocs_170_2026',paragraphs([43])).
et_provenance_page('c170_2026_et_00043','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00043','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00044','ET 4.6.6','4.6.6. Durante a vistoria, nas dependéncias do CPD, nao sera permitido o porte de imas, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicagao de voz e de dados de qualquer tipo, de cameras fotograficas e de video, de alimentos, de liquidos ou de quaisquer outros elementos estranhos as atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES.').
clause_of('c170_2026_et_00044','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',44,'4.6.6. Durante a vistoria, nas dependéncias do CPD, nao sera permitido o porte de imas, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicagao de voz e de dados de qualquer tipo, de cameras fotograficas e de video, de alimentos, de liquidos ou de quaisquer outros elementos estranhos as atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES.').
et_source_item('et_ocs_170_2026',44,'4.6.6').
et_source_location('et_ocs_170_2026',44,pages([25])).
et_specification('et_ocs_170_2026',44,'automated_tape_library','documented_item','4.6.6. Durante a vistoria, nas dependéncias do CPD, nao sera permitido o porte de imas, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicagao de voz e de dados de qualquer tipo, de cameras fotograficas e de video, de alimentos, de liquidos ou de quaisquer outros elementos estranhos as atividades realizadas no CPD, a menos que seja autorizado formalmente pelo BNDES.').
et_provenance('c170_2026_et_00044','et_ocs_170_2026',paragraphs([44])).
et_provenance_page('c170_2026_et_00044','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00044','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00045','ET 4.7','4.7. Nesta vistoria, as empresas interessadas podem verificar as condigdes e o grau de dificuldade para realizagao dos servigos, podendo ser efetuados os exames e as medigdes necessarias.').
clause_of('c170_2026_et_00045','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',45,'4.7. Nesta vistoria, as empresas interessadas podem verificar as condigdes e o grau de dificuldade para realizagao dos servigos, podendo ser efetuados os exames e as medigdes necessarias.').
et_source_item('et_ocs_170_2026',45,'4.7').
et_source_location('et_ocs_170_2026',45,pages([25])).
et_specification('et_ocs_170_2026',45,'automated_tape_library','documented_item','4.7. Nesta vistoria, as empresas interessadas podem verificar as condigdes e o grau de dificuldade para realizagao dos servigos, podendo ser efetuados os exames e as medigdes necessarias.').
et_provenance('c170_2026_et_00045','et_ocs_170_2026',paragraphs([45])).
et_provenance_page('c170_2026_et_00045','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00045','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00046','ET 4.8','4.8. A vistoria podera ser realizada quantas vezes a empresa interessada julgar necessario para a elaboracao de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessarios para o total conhecimento de todas as').
clause_of('c170_2026_et_00046','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',46,'4.8. A vistoria podera ser realizada quantas vezes a empresa interessada julgar necessario para a elaboracao de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessarios para o total conhecimento de todas as').
et_source_item('et_ocs_170_2026',46,'4.8').
et_source_location('et_ocs_170_2026',46,pages([25])).
et_specification('et_ocs_170_2026',46,'automated_tape_library','documented_item','4.8. A vistoria podera ser realizada quantas vezes a empresa interessada julgar necessario para a elaboracao de sua proposta, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessarios para o total conhecimento de todas as').
et_provenance('c170_2026_et_00046','et_ocs_170_2026',paragraphs([46])).
et_provenance_page('c170_2026_et_00046','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00046','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00047','ET 4.8','particularidades dos servigos, nao sendo aceitas, para efeitos legais, posteriores alegagdes de desconhecimento, decorrente de erros ou impericias no levantamento executado.').
clause_of('c170_2026_et_00047','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',47,'particularidades dos servigos, nao sendo aceitas, para efeitos legais, posteriores alegagdes de desconhecimento, decorrente de erros ou impericias no levantamento executado.').
et_source_item('et_ocs_170_2026',47,'pagina_25').
et_source_location('et_ocs_170_2026',47,pages([25])).
et_specification('et_ocs_170_2026',47,'automated_tape_library','documented_item','particularidades dos servigos, nao sendo aceitas, para efeitos legais, posteriores alegagdes de desconhecimento, decorrente de erros ou impericias no levantamento executado.').
et_provenance('c170_2026_et_00047','et_ocs_170_2026',paragraphs([47])).
et_provenance_page('c170_2026_et_00047','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00047','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00048','ET 5','5. PROPOSTA DE PRECOS').
clause_of('c170_2026_et_00048','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',48,'5. PROPOSTA DE PRECOS').
et_source_item('et_ocs_170_2026',48,'5').
et_source_location('et_ocs_170_2026',48,pages([25])).
et_specification('et_ocs_170_2026',48,'automated_tape_library','documented_item','5. PROPOSTA DE PRECOS').
et_provenance('c170_2026_et_00048','et_ocs_170_2026',paragraphs([48])).
et_provenance_page('c170_2026_et_00048','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00048','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00049','ET 5.1','5.1. O LICITANTE devera cotar em valores unitarios e globais, para o fornecimento do equipamento fitoteca, das fitas de limpeza, instalagao e demais servigos do objeto da licitagao, acrescidos de todos os componentes, acessorios, software, licen¢as de uso e opcionais necessarios a operacao plena do conjunto, de acordo com as exigéncias do edital e seus anexos.').
clause_of('c170_2026_et_00049','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',49,'5.1. O LICITANTE devera cotar em valores unitarios e globais, para o fornecimento do equipamento fitoteca, das fitas de limpeza, instalagao e demais servigos do objeto da licitagao, acrescidos de todos os componentes, acessorios, software, licen¢as de uso e opcionais necessarios a operacao plena do conjunto, de acordo com as exigéncias do edital e seus anexos.').
et_source_item('et_ocs_170_2026',49,'5.1').
et_source_location('et_ocs_170_2026',49,pages([25])).
et_specification('et_ocs_170_2026',49,'automated_tape_library','documented_item','5.1. O LICITANTE devera cotar em valores unitarios e globais, para o fornecimento do equipamento fitoteca, das fitas de limpeza, instalagao e demais servigos do objeto da licitagao, acrescidos de todos os componentes, acessorios, software, licen¢as de uso e opcionais necessarios a operacao plena do conjunto, de acordo com as exigéncias do edital e seus anexos.').
et_provenance('c170_2026_et_00049','et_ocs_170_2026',paragraphs([49])).
et_provenance_page('c170_2026_et_00049','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00049','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00050','ET 5.2','5.2. A Proposta de Pregos devera conter obrigatoriamente os seguintes itens abaixo relacionados:').
clause_of('c170_2026_et_00050','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',50,'5.2. A Proposta de Pregos devera conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_source_item('et_ocs_170_2026',50,'5.2').
et_source_location('et_ocs_170_2026',50,pages([25])).
et_specification('et_ocs_170_2026',50,'automated_tape_library','documented_item','5.2. A Proposta de Pregos devera conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_provenance('c170_2026_et_00050','et_ocs_170_2026',paragraphs([50])).
et_provenance_page('c170_2026_et_00050','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00050','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00051','ET 5.2.1','5.2.1. Descrigao do OBJETO.').
clause_of('c170_2026_et_00051','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',51,'5.2.1. Descrigao do OBJETO.').
et_source_item('et_ocs_170_2026',51,'5.2.1').
et_source_location('et_ocs_170_2026',51,pages([25])).
et_specification('et_ocs_170_2026',51,'automated_tape_library','documented_item','5.2.1. Descrigao do OBJETO.').
et_provenance('c170_2026_et_00051','et_ocs_170_2026',paragraphs([51])).
et_provenance_page('c170_2026_et_00051','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00051','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00052','ET 5.2.2','5.2.2. Identificagao do LICITANTE: nome, enderego completo, CEP e CNPu.').
clause_of('c170_2026_et_00052','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',52,'5.2.2. Identificagao do LICITANTE: nome, enderego completo, CEP e CNPu.').
et_source_item('et_ocs_170_2026',52,'5.2.2').
et_source_location('et_ocs_170_2026',52,pages([25])).
et_specification('et_ocs_170_2026',52,'automated_tape_library','documented_item','5.2.2. Identificagao do LICITANTE: nome, enderego completo, CEP e CNPu.').
et_provenance('c170_2026_et_00052','et_ocs_170_2026',paragraphs([52])).
et_provenance_page('c170_2026_et_00052','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00052','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00053','ET 5.2.3','5.2.3. Identificagao do responsavel, com seu CPF e e-mail.').
clause_of('c170_2026_et_00053','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',53,'5.2.3. Identificagao do responsavel, com seu CPF e e-mail.').
et_source_item('et_ocs_170_2026',53,'5.2.3').
et_source_location('et_ocs_170_2026',53,pages([25])).
et_specification('et_ocs_170_2026',53,'automated_tape_library','documented_item','5.2.3. Identificagao do responsavel, com seu CPF e e-mail.').
et_provenance('c170_2026_et_00053','et_ocs_170_2026',paragraphs([53])).
et_provenance_page('c170_2026_et_00053','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00053','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00054','ET 5.2.4','5.2.4. Data e assinatura do responsavel.').
clause_of('c170_2026_et_00054','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',54,'5.2.4. Data e assinatura do responsavel.').
et_source_item('et_ocs_170_2026',54,'5.2.4').
et_source_location('et_ocs_170_2026',54,pages([25])).
et_specification('et_ocs_170_2026',54,'automated_tape_library','documented_item','5.2.4. Data e assinatura do responsavel.').
et_provenance('c170_2026_et_00054','et_ocs_170_2026',paragraphs([54])).
et_provenance_page('c170_2026_et_00054','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00054','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00055','ET 5.2.5','5.2.5. Prazo de validade da proposta.').
clause_of('c170_2026_et_00055','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',55,'5.2.5. Prazo de validade da proposta.').
et_source_item('et_ocs_170_2026',55,'5.2.5').
et_source_location('et_ocs_170_2026',55,pages([25])).
et_specification('et_ocs_170_2026',55,'automated_tape_library','documented_item','5.2.5. Prazo de validade da proposta.').
et_provenance('c170_2026_et_00055','et_ocs_170_2026',paragraphs([55])).
et_provenance_page('c170_2026_et_00055','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00055','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00056','ET 5.2.6','5.2.6. Descrigao das caracteristicas dos equipamentos que serao utilizados.').
clause_of('c170_2026_et_00056','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',56,'5.2.6. Descrigao das caracteristicas dos equipamentos que serao utilizados.').
et_source_item('et_ocs_170_2026',56,'5.2.6').
et_source_location('et_ocs_170_2026',56,pages([25])).
et_specification('et_ocs_170_2026',56,'automated_tape_library','documented_item','5.2.6. Descrigao das caracteristicas dos equipamentos que serao utilizados.').
et_provenance('c170_2026_et_00056','et_ocs_170_2026',paragraphs([56])).
et_provenance_page('c170_2026_et_00056','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00056','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00057','ET 5.2.7','5.2.7. Planilhas com as cotagdes, conforme modelo em formato Excel disponibilizado junto ao edital.').
clause_of('c170_2026_et_00057','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',57,'5.2.7. Planilhas com as cotagdes, conforme modelo em formato Excel disponibilizado junto ao edital.').
et_source_item('et_ocs_170_2026',57,'5.2.7').
et_source_location('et_ocs_170_2026',57,pages([25])).
et_specification('et_ocs_170_2026',57,'automated_tape_library','documented_item','5.2.7. Planilhas com as cotagdes, conforme modelo em formato Excel disponibilizado junto ao edital.').
et_provenance('c170_2026_et_00057','et_ocs_170_2026',paragraphs([57])).
et_provenance_page('c170_2026_et_00057','et_ocs_170_2026',pages([25])).
et_clause_scope('c170_2026_et_00057','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00058','ET 5.2.7','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00058','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',58,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',58,'pagina_26').
et_source_location('et_ocs_170_2026',58,pages([26])).
et_specification('et_ocs_170_2026',58,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00058','et_ocs_170_2026',paragraphs([58])).
et_provenance_page('c170_2026_et_00058','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00058','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00059','ET 5.2.7','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00059','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',59,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',59,'pagina_26').
et_source_location('et_ocs_170_2026',59,pages([26])).
et_specification('et_ocs_170_2026',59,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00059','et_ocs_170_2026',paragraphs([59])).
et_provenance_page('c170_2026_et_00059','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00059','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00060','ET 5.3','5.3. Os precgos deverao ser preenchidos conforme o respectivo modelo de planilha disponibilizado, cabendo a equipe do BNDES, responsavel pela andalise técnica das propostas, a validagao dos resultados dos calculos apresentados pelo LICITANTE.').
clause_of('c170_2026_et_00060','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',60,'5.3. Os precgos deverao ser preenchidos conforme o respectivo modelo de planilha disponibilizado, cabendo a equipe do BNDES, responsavel pela andalise técnica das propostas, a validagao dos resultados dos calculos apresentados pelo LICITANTE.').
et_source_item('et_ocs_170_2026',60,'5.3').
et_source_location('et_ocs_170_2026',60,pages([26])).
et_specification('et_ocs_170_2026',60,'automated_tape_library','documented_item','5.3. Os precgos deverao ser preenchidos conforme o respectivo modelo de planilha disponibilizado, cabendo a equipe do BNDES, responsavel pela andalise técnica das propostas, a validagao dos resultados dos calculos apresentados pelo LICITANTE.').
et_provenance('c170_2026_et_00060','et_ocs_170_2026',paragraphs([60])).
et_provenance_page('c170_2026_et_00060','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00060','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00061','ET 5.4','5.4. As descrigdes constantes nos modelos de planilhas de precos, estao apresentadas sob forma resumida, sendo obrigatéria, portanto, a consulta as respectivas especificagdes neste documento, para a correta definigao do material, equipamentos e servigos a serem fornecidos.').
clause_of('c170_2026_et_00061','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',61,'5.4. As descrigdes constantes nos modelos de planilhas de precos, estao apresentadas sob forma resumida, sendo obrigatéria, portanto, a consulta as respectivas especificagdes neste documento, para a correta definigao do material, equipamentos e servigos a serem fornecidos.').
et_source_item('et_ocs_170_2026',61,'5.4').
et_source_location('et_ocs_170_2026',61,pages([26])).
et_specification('et_ocs_170_2026',61,'automated_tape_library','documented_item','5.4. As descrigdes constantes nos modelos de planilhas de precos, estao apresentadas sob forma resumida, sendo obrigatéria, portanto, a consulta as respectivas especificagdes neste documento, para a correta definigao do material, equipamentos e servigos a serem fornecidos.').
et_provenance('c170_2026_et_00061','et_ocs_170_2026',paragraphs([61])).
et_provenance_page('c170_2026_et_00061','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00061','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00062','ET 5.5','5.5. Nos precos cotados deverao estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis.').
clause_of('c170_2026_et_00062','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',62,'5.5. Nos precos cotados deverao estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis.').
et_source_item('et_ocs_170_2026',62,'5.5').
et_source_location('et_ocs_170_2026',62,pages([26])).
et_specification('et_ocs_170_2026',62,'automated_tape_library','documented_item','5.5. Nos precos cotados deverao estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis.').
et_provenance('c170_2026_et_00062','et_ocs_170_2026',paragraphs([62])).
et_provenance_page('c170_2026_et_00062','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00062','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00063','ET 5.6','5.6. A Proposta de Prego devera ser redigida em lingua portuguesa, salvo quanto as expresses técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de precos ou qualquer outra condigao que induza o julgamento a ter mais de um resultado, com todos os pregos expressos em Reais (R$).').
clause_of('c170_2026_et_00063','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',63,'5.6. A Proposta de Prego devera ser redigida em lingua portuguesa, salvo quanto as expresses técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de precos ou qualquer outra condigao que induza o julgamento a ter mais de um resultado, com todos os pregos expressos em Reais (R$).').
et_source_item('et_ocs_170_2026',63,'5.6').
et_source_location('et_ocs_170_2026',63,pages([26])).
et_specification('et_ocs_170_2026',63,'automated_tape_library','documented_item','5.6. A Proposta de Prego devera ser redigida em lingua portuguesa, salvo quanto as expresses técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de precos ou qualquer outra condigao que induza o julgamento a ter mais de um resultado, com todos os pregos expressos em Reais (R$).').
et_provenance('c170_2026_et_00063','et_ocs_170_2026',paragraphs([63])).
et_provenance_page('c170_2026_et_00063','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00063','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00064','ET 5.7','5.7. A Proposta devera ter prazo de validade nao inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas.').
clause_of('c170_2026_et_00064','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',64,'5.7. A Proposta devera ter prazo de validade nao inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas.').
et_source_item('et_ocs_170_2026',64,'5.7').
et_source_location('et_ocs_170_2026',64,pages([26])).
et_specification('et_ocs_170_2026',64,'automated_tape_library','documented_item','5.7. A Proposta devera ter prazo de validade nao inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas.').
et_provenance('c170_2026_et_00064','et_ocs_170_2026',paragraphs([64])).
et_provenance_page('c170_2026_et_00064','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00064','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00065','ET 5.8','5.8. O valor global da proposta comercial correspondera ao somatorio dos precos globais de aquisigao dos equipamentos, softwares e acessérios, em conjunto com o prego dos servicos, além do valor correspondente a 60 (sessenta) meses do servico de assisténcia técnica, conforme a Planilha de Formagao de Pregos disponibilizada em arquivo digital no formato Excel.').
clause_of('c170_2026_et_00065','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',65,'5.8. O valor global da proposta comercial correspondera ao somatorio dos precos globais de aquisigao dos equipamentos, softwares e acessérios, em conjunto com o prego dos servicos, além do valor correspondente a 60 (sessenta) meses do servico de assisténcia técnica, conforme a Planilha de Formagao de Pregos disponibilizada em arquivo digital no formato Excel.').
et_source_item('et_ocs_170_2026',65,'5.8').
et_source_location('et_ocs_170_2026',65,pages([26])).
et_specification('et_ocs_170_2026',65,'automated_tape_library','documented_item','5.8. O valor global da proposta comercial correspondera ao somatorio dos precos globais de aquisigao dos equipamentos, softwares e acessérios, em conjunto com o prego dos servicos, além do valor correspondente a 60 (sessenta) meses do servico de assisténcia técnica, conforme a Planilha de Formagao de Pregos disponibilizada em arquivo digital no formato Excel.').
et_provenance('c170_2026_et_00065','et_ocs_170_2026',paragraphs([65])).
et_provenance_page('c170_2026_et_00065','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00065','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00066','ET 5.9','5.9. Os LICITANTES nao poderd@o alterar a estrutura das planilhas de formagao de precos.').
clause_of('c170_2026_et_00066','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',66,'5.9. Os LICITANTES nao poderd@o alterar a estrutura das planilhas de formagao de precos.').
et_source_item('et_ocs_170_2026',66,'5.9').
et_source_location('et_ocs_170_2026',66,pages([26])).
et_specification('et_ocs_170_2026',66,'automated_tape_library','documented_item','5.9. Os LICITANTES nao poderd@o alterar a estrutura das planilhas de formagao de precos.').
et_provenance('c170_2026_et_00066','et_ocs_170_2026',paragraphs([66])).
et_provenance_page('c170_2026_et_00066','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00066','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00067','ET 6','6. REQUISITOS PARA HABILITAGAO').
clause_of('c170_2026_et_00067','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',67,'6. REQUISITOS PARA HABILITAGAO').
et_source_item('et_ocs_170_2026',67,'6').
et_source_location('et_ocs_170_2026',67,pages([26])).
et_specification('et_ocs_170_2026',67,'automated_tape_library','documented_item','6. REQUISITOS PARA HABILITAGAO').
et_provenance('c170_2026_et_00067','et_ocs_170_2026',paragraphs([67])).
et_provenance_page('c170_2026_et_00067','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00067','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00068','ET 6.1','6.1. Deverao ser apresentados atestado(s) de capacidade técnica, expedido(s) por pessoa(s) juridica(s) de direito publico ou privado, que comprove(m) que o LICITANTE executou ou executa, de maneira satisfatoria, objeto da mesma natureza ou similar ao respectivo item da presente licitagao.').
clause_of('c170_2026_et_00068','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',68,'6.1. Deverao ser apresentados atestado(s) de capacidade técnica, expedido(s) por pessoa(s) juridica(s) de direito publico ou privado, que comprove(m) que o LICITANTE executou ou executa, de maneira satisfatoria, objeto da mesma natureza ou similar ao respectivo item da presente licitagao.').
et_source_item('et_ocs_170_2026',68,'6.1').
et_source_location('et_ocs_170_2026',68,pages([26])).
et_specification('et_ocs_170_2026',68,'automated_tape_library','documented_item','6.1. Deverao ser apresentados atestado(s) de capacidade técnica, expedido(s) por pessoa(s) juridica(s) de direito publico ou privado, que comprove(m) que o LICITANTE executou ou executa, de maneira satisfatoria, objeto da mesma natureza ou similar ao respectivo item da presente licitagao.').
et_provenance('c170_2026_et_00068','et_ocs_170_2026',paragraphs([68])).
et_provenance_page('c170_2026_et_00068','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00068','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00069','ET 6.2','6.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitagao o fornecimento, instalagao e prestagao de servicos de assisténcia técnica por, pelo menos, 12 (doze) meses consecutivos, de um equipamento fitoteca.').
clause_of('c170_2026_et_00069','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',69,'6.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitagao o fornecimento, instalagao e prestagao de servicos de assisténcia técnica por, pelo menos, 12 (doze) meses consecutivos, de um equipamento fitoteca.').
et_source_item('et_ocs_170_2026',69,'6.2').
et_source_location('et_ocs_170_2026',69,pages([26])).
et_specification('et_ocs_170_2026',69,'automated_tape_library','documented_item','6.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitagao o fornecimento, instalagao e prestagao de servicos de assisténcia técnica por, pelo menos, 12 (doze) meses consecutivos, de um equipamento fitoteca.').
et_provenance('c170_2026_et_00069','et_ocs_170_2026',paragraphs([69])).
et_provenance_page('c170_2026_et_00069','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00069','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00070','ET 6.3','6.3. Nao sera aceito somatdrio de atestados para a comprovagao da capacidade técnica.').
clause_of('c170_2026_et_00070','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',70,'6.3. Nao sera aceito somatdrio de atestados para a comprovagao da capacidade técnica.').
et_source_item('et_ocs_170_2026',70,'6.3').
et_source_location('et_ocs_170_2026',70,pages([26])).
et_specification('et_ocs_170_2026',70,'automated_tape_library','documented_item','6.3. Nao sera aceito somatdrio de atestados para a comprovagao da capacidade técnica.').
et_provenance('c170_2026_et_00070','et_ocs_170_2026',paragraphs([70])).
et_provenance_page('c170_2026_et_00070','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00070','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00071','ET 6.4','6.4. O(s) atestado(s) devera(ao) conter as seguintes informagdes minimas:').
clause_of('c170_2026_et_00071','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',71,'6.4. O(s) atestado(s) devera(ao) conter as seguintes informagdes minimas:').
et_source_item('et_ocs_170_2026',71,'6.4').
et_source_location('et_ocs_170_2026',71,pages([26])).
et_specification('et_ocs_170_2026',71,'automated_tape_library','documented_item','6.4. O(s) atestado(s) devera(ao) conter as seguintes informagdes minimas:').
et_provenance('c170_2026_et_00071','et_ocs_170_2026',paragraphs([71])).
et_provenance_page('c170_2026_et_00071','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00071','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00072','ET 6.4.1','6.4.1. Nome comercial da(s) sociedade(s) atestante(s);').
clause_of('c170_2026_et_00072','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',72,'6.4.1. Nome comercial da(s) sociedade(s) atestante(s);').
et_source_item('et_ocs_170_2026',72,'6.4.1').
et_source_location('et_ocs_170_2026',72,pages([26])).
et_specification('et_ocs_170_2026',72,'automated_tape_library','documented_item','6.4.1. Nome comercial da(s) sociedade(s) atestante(s);').
et_provenance('c170_2026_et_00072','et_ocs_170_2026',paragraphs([72])).
et_provenance_page('c170_2026_et_00072','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00072','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00073','ET 6.4.2','6.4.2. O periodo de execugao do servigo;').
clause_of('c170_2026_et_00073','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',73,'6.4.2. O periodo de execugao do servigo;').
et_source_item('et_ocs_170_2026',73,'6.4.2').
et_source_location('et_ocs_170_2026',73,pages([26])).
et_specification('et_ocs_170_2026',73,'automated_tape_library','documented_item','6.4.2. O periodo de execugao do servigo;').
et_provenance('c170_2026_et_00073','et_ocs_170_2026',paragraphs([73])).
et_provenance_page('c170_2026_et_00073','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00073','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00074','ET 6.4.3','6.4.3. Nome, cargo/fungao e contato corporativo do(s) representante(s) da(s) sociedade(s) atestante(s) que vier(em) a assinar 0(s) atestado(s);').
clause_of('c170_2026_et_00074','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',74,'6.4.3. Nome, cargo/fungao e contato corporativo do(s) representante(s) da(s) sociedade(s) atestante(s) que vier(em) a assinar 0(s) atestado(s);').
et_source_item('et_ocs_170_2026',74,'6.4.3').
et_source_location('et_ocs_170_2026',74,pages([26])).
et_specification('et_ocs_170_2026',74,'automated_tape_library','documented_item','6.4.3. Nome, cargo/fungao e contato corporativo do(s) representante(s) da(s) sociedade(s) atestante(s) que vier(em) a assinar 0(s) atestado(s);').
et_provenance('c170_2026_et_00074','et_ocs_170_2026',paragraphs([74])).
et_provenance_page('c170_2026_et_00074','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00074','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00075','ET 6.4.4','6.4.4. Descrigao do objeto atestado, contendo dados que permitam a aferigao de sua similaridade com o objeto licitado;').
clause_of('c170_2026_et_00075','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',75,'6.4.4. Descrigao do objeto atestado, contendo dados que permitam a aferigao de sua similaridade com o objeto licitado;').
et_source_item('et_ocs_170_2026',75,'6.4.4').
et_source_location('et_ocs_170_2026',75,pages([26])).
et_specification('et_ocs_170_2026',75,'automated_tape_library','documented_item','6.4.4. Descrigao do objeto atestado, contendo dados que permitam a aferigao de sua similaridade com o objeto licitado;').
et_provenance('c170_2026_et_00075','et_ocs_170_2026',paragraphs([75])).
et_provenance_page('c170_2026_et_00075','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00075','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00076','ET 6.4.5','6.4.5. Data da emiss&o do(s) atestado(s).').
clause_of('c170_2026_et_00076','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',76,'6.4.5. Data da emiss&o do(s) atestado(s).').
et_source_item('et_ocs_170_2026',76,'6.4.5').
et_source_location('et_ocs_170_2026',76,pages([26])).
et_specification('et_ocs_170_2026',76,'automated_tape_library','documented_item','6.4.5. Data da emiss&o do(s) atestado(s).').
et_provenance('c170_2026_et_00076','et_ocs_170_2026',paragraphs([76])).
et_provenance_page('c170_2026_et_00076','et_ocs_170_2026',pages([26])).
et_clause_scope('c170_2026_et_00076','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00077','ET 6.4.5','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00077','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',77,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',77,'pagina_27').
et_source_location('et_ocs_170_2026',77,pages([27])).
et_specification('et_ocs_170_2026',77,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00077','et_ocs_170_2026',paragraphs([77])).
et_provenance_page('c170_2026_et_00077','et_ocs_170_2026',pages([27])).
et_clause_scope('c170_2026_et_00077','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00078','ET 6.4.5','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00078','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',78,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',78,'pagina_27').
et_source_location('et_ocs_170_2026',78,pages([27])).
et_specification('et_ocs_170_2026',78,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00078','et_ocs_170_2026',paragraphs([78])).
et_provenance_page('c170_2026_et_00078','et_ocs_170_2026',pages([27])).
et_clause_scope('c170_2026_et_00078','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00079','ET 6.5','6.5. | Considerando a relevancia dos servicgos para o BNDES, serao exigidos os indices econdmico-financeiros usualmente adotados no ambito das contratagdes publicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvéncia Geral (SG), observando-se que, caso os indices apresentem resultado inferior a 1, o LICITANTE devera comprovar que possui patriménio liquido ou capital social de, no minimo, 10% (dez por cento) do valor global da contratagao.').
clause_of('c170_2026_et_00079','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',79,'6.5. | Considerando a relevancia dos servicgos para o BNDES, serao exigidos os indices econdmico-financeiros usualmente adotados no ambito das contratagdes publicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvéncia Geral (SG), observando-se que, caso os indices apresentem resultado inferior a 1, o LICITANTE devera comprovar que possui patriménio liquido ou capital social de, no minimo, 10% (dez por cento) do valor global da contratagao.').
et_source_item('et_ocs_170_2026',79,'6.5').
et_source_location('et_ocs_170_2026',79,pages([27])).
et_specification('et_ocs_170_2026',79,'automated_tape_library','documented_item','6.5. | Considerando a relevancia dos servicgos para o BNDES, serao exigidos os indices econdmico-financeiros usualmente adotados no ambito das contratagdes publicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvéncia Geral (SG), observando-se que, caso os indices apresentem resultado inferior a 1, o LICITANTE devera comprovar que possui patriménio liquido ou capital social de, no minimo, 10% (dez por cento) do valor global da contratagao.').
et_provenance('c170_2026_et_00079','et_ocs_170_2026',paragraphs([79])).
et_provenance_page('c170_2026_et_00079','et_ocs_170_2026',pages([27])).
et_clause_scope('c170_2026_et_00079','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00080','ET 7','7. REQUISITOS PARA ACEITAGAO DA PROPOSTA').
clause_of('c170_2026_et_00080','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',80,'7. REQUISITOS PARA ACEITAGAO DA PROPOSTA').
et_source_item('et_ocs_170_2026',80,'7').
et_source_location('et_ocs_170_2026',80,pages([27])).
et_specification('et_ocs_170_2026',80,'automated_tape_library','documented_item','7. REQUISITOS PARA ACEITAGAO DA PROPOSTA').
et_provenance('c170_2026_et_00080','et_ocs_170_2026',paragraphs([80])).
et_provenance_page('c170_2026_et_00080','et_ocs_170_2026',pages([27])).
et_clause_scope('c170_2026_et_00080','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00081','ET 7.1','7.1. Serao exigidos, para aceitagao da proposta, os seguintes requisitos:').
clause_of('c170_2026_et_00081','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',81,'7.1. Serao exigidos, para aceitagao da proposta, os seguintes requisitos:').
et_source_item('et_ocs_170_2026',81,'7.1').
et_source_location('et_ocs_170_2026',81,pages([27])).
et_specification('et_ocs_170_2026',81,'automated_tape_library','documented_item','7.1. Serao exigidos, para aceitagao da proposta, os seguintes requisitos:').
et_provenance('c170_2026_et_00081','et_ocs_170_2026',paragraphs([81])).
et_provenance_page('c170_2026_et_00081','et_ocs_170_2026',pages([27])).
et_clause_scope('c170_2026_et_00081','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00082','ET 7.1.1','7.1.1. Planilha de pregos, conforme requisitos do item 5 deste Anexo e arquivo digital em formato Excel disponibilizado.').
clause_of('c170_2026_et_00082','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',82,'7.1.1. Planilha de pregos, conforme requisitos do item 5 deste Anexo e arquivo digital em formato Excel disponibilizado.').
et_source_item('et_ocs_170_2026',82,'7.1.1').
et_source_location('et_ocs_170_2026',82,pages([27])).
et_specification('et_ocs_170_2026',82,'automated_tape_library','documented_item','7.1.1. Planilha de pregos, conforme requisitos do item 5 deste Anexo e arquivo digital em formato Excel disponibilizado.').
et_provenance('c170_2026_et_00082','et_ocs_170_2026',paragraphs([82])).
et_provenance_page('c170_2026_et_00082','et_ocs_170_2026',pages([27])).
et_clause_scope('c170_2026_et_00082','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00083','ET 7.1.2','7.1.2. Declaragao de que a proposta comercial atende a todos os prazos, requisitos e especificagdes técnicas, conforme modelo definido no Edital.').
clause_of('c170_2026_et_00083','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',83,'7.1.2. Declaragao de que a proposta comercial atende a todos os prazos, requisitos e especificagdes técnicas, conforme modelo definido no Edital.').
et_source_item('et_ocs_170_2026',83,'7.1.2').
et_source_location('et_ocs_170_2026',83,pages([27])).
et_specification('et_ocs_170_2026',83,'automated_tape_library','documented_item','7.1.2. Declaragao de que a proposta comercial atende a todos os prazos, requisitos e especificagdes técnicas, conforme modelo definido no Edital.').
et_provenance('c170_2026_et_00083','et_ocs_170_2026',paragraphs([83])).
et_provenance_page('c170_2026_et_00083','et_ocs_170_2026',pages([27])).
et_clause_scope('c170_2026_et_00083','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00084','ET 7.1.2.1','7.1.2.1. A declaragao devera conter uma comprovagao ponto a ponto, do atendimento aos requisitos e caracteristicas técnicas exigidas neste documento, por meio de referéncia a documento oficial do fabricante, incluindo pagina e paragrafo onde pode ser encontrada a mengao expressa ao atendimento da funcionalidade.').
clause_of('c170_2026_et_00084','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',84,'7.1.2.1. A declaragao devera conter uma comprovagao ponto a ponto, do atendimento aos requisitos e caracteristicas técnicas exigidas neste documento, por meio de referéncia a documento oficial do fabricante, incluindo pagina e paragrafo onde pode ser encontrada a mengao expressa ao atendimento da funcionalidade.').
et_source_item('et_ocs_170_2026',84,'7.1.2.1').
et_source_location('et_ocs_170_2026',84,pages([27])).
et_specification('et_ocs_170_2026',84,'automated_tape_library','documented_item','7.1.2.1. A declaragao devera conter uma comprovagao ponto a ponto, do atendimento aos requisitos e caracteristicas técnicas exigidas neste documento, por meio de referéncia a documento oficial do fabricante, incluindo pagina e paragrafo onde pode ser encontrada a mengao expressa ao atendimento da funcionalidade.').
et_provenance('c170_2026_et_00084','et_ocs_170_2026',paragraphs([84])).
et_provenance_page('c170_2026_et_00084','et_ocs_170_2026',pages([27])).
et_clause_scope('c170_2026_et_00084','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00085','ET 7.1.3','7.1.3. Caso o LICITANTE nAo seja o proprio fabricante da solugao, declaracao do proprio LICITANTE de que a garantia e o servico de assisténcia técnica serao contratados pelo LICITANTE junto ao fabricante da solugao ofertada, para todo o material e equipamentos fornecidos durante toda a vigéncia do servico de assisténcia técnica, conforme modelo definido no Edital.').
clause_of('c170_2026_et_00085','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',85,'7.1.3. Caso o LICITANTE nAo seja o proprio fabricante da solugao, declaracao do proprio LICITANTE de que a garantia e o servico de assisténcia técnica serao contratados pelo LICITANTE junto ao fabricante da solugao ofertada, para todo o material e equipamentos fornecidos durante toda a vigéncia do servico de assisténcia técnica, conforme modelo definido no Edital.').
et_source_item('et_ocs_170_2026',85,'7.1.3').
et_source_location('et_ocs_170_2026',85,pages([27])).
et_specification('et_ocs_170_2026',85,'automated_tape_library','documented_item','7.1.3. Caso o LICITANTE nAo seja o proprio fabricante da solugao, declaracao do proprio LICITANTE de que a garantia e o servico de assisténcia técnica serao contratados pelo LICITANTE junto ao fabricante da solugao ofertada, para todo o material e equipamentos fornecidos durante toda a vigéncia do servico de assisténcia técnica, conforme modelo definido no Edital.').
et_provenance('c170_2026_et_00085','et_ocs_170_2026',paragraphs([85])).
et_provenance_page('c170_2026_et_00085','et_ocs_170_2026',pages([27])).
et_clause_scope('c170_2026_et_00085','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00086','ET 7.1.4','7.1.4. Documento contendo, obrigatoriamente, a descrig¢aéo detalhada com cédigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitagao.').
clause_of('c170_2026_et_00086','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',86,'7.1.4. Documento contendo, obrigatoriamente, a descrig¢aéo detalhada com cédigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitagao.').
et_source_item('et_ocs_170_2026',86,'7.1.4').
et_source_location('et_ocs_170_2026',86,pages([27])).
et_specification('et_ocs_170_2026',86,'automated_tape_library','documented_item','7.1.4. Documento contendo, obrigatoriamente, a descrig¢aéo detalhada com cédigos do fabricante e quantidade de todos os itens ofertados em atendimento ao objeto da licitagao.').
et_provenance('c170_2026_et_00086','et_ocs_170_2026',paragraphs([86])).
et_provenance_page('c170_2026_et_00086','et_ocs_170_2026',pages([27])).
et_clause_scope('c170_2026_et_00086','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00087','ET 7.1.5','7.1.5. _Documentagao complementar, se requisitada pela Equipe Técnica de apoio ao Pregoeiro ou a Comissao, tais como catalogos, manuais, pagina impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento as especificagées.').
clause_of('c170_2026_et_00087','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',87,'7.1.5. _Documentagao complementar, se requisitada pela Equipe Técnica de apoio ao Pregoeiro ou a Comissao, tais como catalogos, manuais, pagina impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento as especificagées.').
et_source_item('et_ocs_170_2026',87,'7.1.5').
et_source_location('et_ocs_170_2026',87,pages([27])).
et_specification('et_ocs_170_2026',87,'automated_tape_library','documented_item','7.1.5. _Documentagao complementar, se requisitada pela Equipe Técnica de apoio ao Pregoeiro ou a Comissao, tais como catalogos, manuais, pagina impressa do site do fabricante na Internet, laudos da ABNT ou de outra entidade técnica pertinente ou quaisquer outros documentos que comprovem o atendimento as especificagées.').
et_provenance('c170_2026_et_00087','et_ocs_170_2026',paragraphs([87])).
et_provenance_page('c170_2026_et_00087','et_ocs_170_2026',pages([27])).
et_clause_scope('c170_2026_et_00087','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00088','ET 7.1.5.1','7.1.5.1. Caso nao seja possivel comprovar a adequagao as especificagdes técnicas através dos documentos acima citados, sera aceita a apresentagao de “Declaragao do Fabricante” assinada pelo seu representante legal ou por empregados ou prepostos aos quais tenham sido outorgados poderes para esse fim, comprovando o atendimento da exigencia.').
clause_of('c170_2026_et_00088','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',88,'7.1.5.1. Caso nao seja possivel comprovar a adequagao as especificagdes técnicas através dos documentos acima citados, sera aceita a apresentagao de “Declaragao do Fabricante” assinada pelo seu representante legal ou por empregados ou prepostos aos quais tenham sido outorgados poderes para esse fim, comprovando o atendimento da exigencia.').
et_source_item('et_ocs_170_2026',88,'7.1.5.1').
et_source_location('et_ocs_170_2026',88,pages([27])).
et_specification('et_ocs_170_2026',88,'automated_tape_library','documented_item','7.1.5.1. Caso nao seja possivel comprovar a adequagao as especificagdes técnicas através dos documentos acima citados, sera aceita a apresentagao de “Declaragao do Fabricante” assinada pelo seu representante legal ou por empregados ou prepostos aos quais tenham sido outorgados poderes para esse fim, comprovando o atendimento da exigencia.').
et_provenance('c170_2026_et_00088','et_ocs_170_2026',paragraphs([88])).
et_provenance_page('c170_2026_et_00088','et_ocs_170_2026',pages([27])).
et_clause_scope('c170_2026_et_00088','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00089','ET 7.1.5.2','7.1.5.2. Na hipdtese de conflito entre a informagao sobre atendimento a requisito técnico que consta na documentagao complementar e a que consta na “Declaragao do Fabricante”, prevalecera, para fins de analise por parte do BNDES, 0 disposto na documentagao complementar apresentada.').
clause_of('c170_2026_et_00089','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',89,'7.1.5.2. Na hipdtese de conflito entre a informagao sobre atendimento a requisito técnico que consta na documentagao complementar e a que consta na “Declaragao do Fabricante”, prevalecera, para fins de analise por parte do BNDES, 0 disposto na documentagao complementar apresentada.').
et_source_item('et_ocs_170_2026',89,'7.1.5.2').
et_source_location('et_ocs_170_2026',89,pages([27])).
et_specification('et_ocs_170_2026',89,'automated_tape_library','documented_item','7.1.5.2. Na hipdtese de conflito entre a informagao sobre atendimento a requisito técnico que consta na documentagao complementar e a que consta na “Declaragao do Fabricante”, prevalecera, para fins de analise por parte do BNDES, 0 disposto na documentagao complementar apresentada.').
et_provenance('c170_2026_et_00089','et_ocs_170_2026',paragraphs([89])).
et_provenance_page('c170_2026_et_00089','et_ocs_170_2026',pages([27])).
et_clause_scope('c170_2026_et_00089','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00090','ET 7.2','7.2. A LICITANTE devera apresentar declaragao que possui autorizagao formal do fabricante para comercializar 0 equipamento e servicos objeto desta contratagao.').
clause_of('c170_2026_et_00090','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',90,'7.2. A LICITANTE devera apresentar declaragao que possui autorizagao formal do fabricante para comercializar 0 equipamento e servicos objeto desta contratagao.').
et_source_item('et_ocs_170_2026',90,'7.2').
et_source_location('et_ocs_170_2026',90,pages([27])).
et_specification('et_ocs_170_2026',90,'automated_tape_library','documented_item','7.2. A LICITANTE devera apresentar declaragao que possui autorizagao formal do fabricante para comercializar 0 equipamento e servicos objeto desta contratagao.').
et_provenance('c170_2026_et_00090','et_ocs_170_2026',paragraphs([90])).
et_provenance_page('c170_2026_et_00090','et_ocs_170_2026',pages([27])).
et_clause_scope('c170_2026_et_00090','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00091','ET 7.2','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00091','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',91,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',91,'pagina_28').
et_source_location('et_ocs_170_2026',91,pages([28])).
et_specification('et_ocs_170_2026',91,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00091','et_ocs_170_2026',paragraphs([91])).
et_provenance_page('c170_2026_et_00091','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00091','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00092','ET 7.2','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00092','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',92,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',92,'pagina_28').
et_source_location('et_ocs_170_2026',92,pages([28])).
et_specification('et_ocs_170_2026',92,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00092','et_ocs_170_2026',paragraphs([92])).
et_provenance_page('c170_2026_et_00092','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00092','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00093','ET 7.3','7.3. Como condigao para aceitagao da proposta, a equipe técnica que dara suporte a licitagao podera, sempre que julgar necessario, realizar diligéncia com vistas a comprovagao das caracteristicas técnicas exigidas para os equipamentos e softwares.').
clause_of('c170_2026_et_00093','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',93,'7.3. Como condigao para aceitagao da proposta, a equipe técnica que dara suporte a licitagao podera, sempre que julgar necessario, realizar diligéncia com vistas a comprovagao das caracteristicas técnicas exigidas para os equipamentos e softwares.').
et_source_item('et_ocs_170_2026',93,'7.3').
et_source_location('et_ocs_170_2026',93,pages([28])).
et_specification('et_ocs_170_2026',93,'automated_tape_library','documented_item','7.3. Como condigao para aceitagao da proposta, a equipe técnica que dara suporte a licitagao podera, sempre que julgar necessario, realizar diligéncia com vistas a comprovagao das caracteristicas técnicas exigidas para os equipamentos e softwares.').
et_provenance('c170_2026_et_00093','et_ocs_170_2026',paragraphs([93])).
et_provenance_page('c170_2026_et_00093','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00093','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00094','ET 8','8. ESPECIFICAGOES TECNICAS').
clause_of('c170_2026_et_00094','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',94,'8. ESPECIFICAGOES TECNICAS').
et_source_item('et_ocs_170_2026',94,'8').
et_source_location('et_ocs_170_2026',94,pages([28])).
et_specification('et_ocs_170_2026',94,'automated_tape_library','documented_item','8. ESPECIFICAGOES TECNICAS').
et_provenance('c170_2026_et_00094','et_ocs_170_2026',paragraphs([94])).
et_provenance_page('c170_2026_et_00094','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00094','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00095','ET 8.1','8.1. No ambito deste documento, a partir deste ponto, o termo “solugao” passa a designar o conjunto integrado de hardware e software, enquanto o termo “equipamento” refere-se exclusivamente ao componente de hardware.').
clause_of('c170_2026_et_00095','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',95,'8.1. No ambito deste documento, a partir deste ponto, o termo “solugao” passa a designar o conjunto integrado de hardware e software, enquanto o termo “equipamento” refere-se exclusivamente ao componente de hardware.').
et_source_item('et_ocs_170_2026',95,'8.1').
et_source_location('et_ocs_170_2026',95,pages([28])).
et_specification('et_ocs_170_2026',95,'automated_tape_library','documented_item','8.1. No ambito deste documento, a partir deste ponto, o termo “solugao” passa a designar o conjunto integrado de hardware e software, enquanto o termo “equipamento” refere-se exclusivamente ao componente de hardware.').
et_provenance('c170_2026_et_00095','et_ocs_170_2026',paragraphs([95])).
et_provenance_page('c170_2026_et_00095','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00095','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00096','ET 8.2','8.2. A CONTRATADA devera fornecer 1 (uma) solucao para gerenciamento de fitas magnéticas tipo 3592 JC.').
clause_of('c170_2026_et_00096','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',96,'8.2. A CONTRATADA devera fornecer 1 (uma) solucao para gerenciamento de fitas magnéticas tipo 3592 JC.').
et_source_item('et_ocs_170_2026',96,'8.2').
et_source_location('et_ocs_170_2026',96,pages([28])).
et_specification('et_ocs_170_2026',96,'automated_tape_library','documented_item','8.2. A CONTRATADA devera fornecer 1 (uma) solucao para gerenciamento de fitas magnéticas tipo 3592 JC.').
et_provenance('c170_2026_et_00096','et_ocs_170_2026',paragraphs([96])).
et_provenance_page('c170_2026_et_00096','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00096','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00097','ET 8.3','8.3. FITOTECA').
clause_of('c170_2026_et_00097','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',97,'8.3. FITOTECA').
et_source_item('et_ocs_170_2026',97,'8.3').
et_source_location('et_ocs_170_2026',97,pages([28])).
et_specification('et_ocs_170_2026',97,'automated_tape_library','documented_item','8.3. FITOTECA').
et_provenance('c170_2026_et_00097','et_ocs_170_2026',paragraphs([97])).
et_provenance_page('c170_2026_et_00097','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00097','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00098','ET 8.3.1','8.3.1. O equipamento devera ser do tipo biblioteca de fitas (fitoteca) automatizada, nova e de primeiro uso, com capacidade interna para pelo menos 550 (quinhentos e cinquenta) slots para fitas modelo 3592 JC, plenamente acessiveis e gerenciaveis pelo sistema de controle da biblioteca.').
clause_of('c170_2026_et_00098','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',98,'8.3.1. O equipamento devera ser do tipo biblioteca de fitas (fitoteca) automatizada, nova e de primeiro uso, com capacidade interna para pelo menos 550 (quinhentos e cinquenta) slots para fitas modelo 3592 JC, plenamente acessiveis e gerenciaveis pelo sistema de controle da biblioteca.').
et_source_item('et_ocs_170_2026',98,'8.3.1').
et_source_location('et_ocs_170_2026',98,pages([28])).
et_specification('et_ocs_170_2026',98,'automated_tape_library','documented_item','8.3.1. O equipamento devera ser do tipo biblioteca de fitas (fitoteca) automatizada, nova e de primeiro uso, com capacidade interna para pelo menos 550 (quinhentos e cinquenta) slots para fitas modelo 3592 JC, plenamente acessiveis e gerenciaveis pelo sistema de controle da biblioteca.').
et_provenance('c170_2026_et_00098','et_ocs_170_2026',paragraphs([98])).
et_provenance_page('c170_2026_et_00098','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00098','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00099','ET 8.3.2','8.3.2. O equipamento devera possuir no minimo 12 (doze) drives modelo 3592, compativeis com as fitas modelo IBM 3592JC para leitura e gravagao, cada um com velocidade nativa de leitura e gravagao de, pelo menos, 300 GBps (trezentos gigaBytes por segundo).').
clause_of('c170_2026_et_00099','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',99,'8.3.2. O equipamento devera possuir no minimo 12 (doze) drives modelo 3592, compativeis com as fitas modelo IBM 3592JC para leitura e gravagao, cada um com velocidade nativa de leitura e gravagao de, pelo menos, 300 GBps (trezentos gigaBytes por segundo).').
et_source_item('et_ocs_170_2026',99,'8.3.2').
et_source_location('et_ocs_170_2026',99,pages([28])).
et_specification('et_ocs_170_2026',99,'automated_tape_library','documented_item','8.3.2. O equipamento devera possuir no minimo 12 (doze) drives modelo 3592, compativeis com as fitas modelo IBM 3592JC para leitura e gravagao, cada um com velocidade nativa de leitura e gravagao de, pelo menos, 300 GBps (trezentos gigaBytes por segundo).').
et_provenance('c170_2026_et_00099','et_ocs_170_2026',paragraphs([99])).
et_provenance_page('c170_2026_et_00099','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00099','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00100','ET 8.3.3','8.3.3. Cada drive de fita deve possuir 2 (duas) portas fibre channel de 8 Gbps (oito giga bits por segundo).').
clause_of('c170_2026_et_00100','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',100,'8.3.3. Cada drive de fita deve possuir 2 (duas) portas fibre channel de 8 Gbps (oito giga bits por segundo).').
et_source_item('et_ocs_170_2026',100,'8.3.3').
et_source_location('et_ocs_170_2026',100,pages([28])).
et_specification('et_ocs_170_2026',100,'automated_tape_library','documented_item','8.3.3. Cada drive de fita deve possuir 2 (duas) portas fibre channel de 8 Gbps (oito giga bits por segundo).').
et_provenance('c170_2026_et_00100','et_ocs_170_2026',paragraphs([100])).
et_provenance_page('c170_2026_et_00100','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00100','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00101','ET 8.3.4','8.3.4. A solugao devera suportar operacao simultanea de multiplos drives.').
clause_of('c170_2026_et_00101','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',101,'8.3.4. A solugao devera suportar operacao simultanea de multiplos drives.').
et_source_item('et_ocs_170_2026',101,'8.3.4').
et_source_location('et_ocs_170_2026',101,pages([28])).
et_specification('et_ocs_170_2026',101,'automated_tape_library','documented_item','8.3.4. A solugao devera suportar operacao simultanea de multiplos drives.').
et_provenance('c170_2026_et_00101','et_ocs_170_2026',paragraphs([101])).
et_provenance_page('c170_2026_et_00101','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00101','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00102','ET 8.3.5','8.3.5. A solugao deve suportar a automacao completa de movimentagao das fitas gerenciavel pelo sistema operacional Windows Server versao 2019 e superiores.').
clause_of('c170_2026_et_00102','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',102,'8.3.5. A solugao deve suportar a automacao completa de movimentagao das fitas gerenciavel pelo sistema operacional Windows Server versao 2019 e superiores.').
et_source_item('et_ocs_170_2026',102,'8.3.5').
et_source_location('et_ocs_170_2026',102,pages([28])).
et_specification('et_ocs_170_2026',102,'automated_tape_library','documented_item','8.3.5. A solugao deve suportar a automacao completa de movimentagao das fitas gerenciavel pelo sistema operacional Windows Server versao 2019 e superiores.').
et_provenance('c170_2026_et_00102','et_ocs_170_2026',paragraphs([102])).
et_provenance_page('c170_2026_et_00102','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00102','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00103','ET 8.3.6','8.3.6. A solucao deve ser plenamente compativel com softwares de backup IBM Storage Protect (antigo TSM).').
clause_of('c170_2026_et_00103','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',103,'8.3.6. A solucao deve ser plenamente compativel com softwares de backup IBM Storage Protect (antigo TSM).').
et_source_item('et_ocs_170_2026',103,'8.3.6').
et_source_location('et_ocs_170_2026',103,pages([28])).
et_specification('et_ocs_170_2026',103,'automated_tape_library','documented_item','8.3.6. A solucao deve ser plenamente compativel com softwares de backup IBM Storage Protect (antigo TSM).').
et_provenance('c170_2026_et_00103','et_ocs_170_2026',paragraphs([103])).
et_provenance_page('c170_2026_et_00103','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00103','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00104','ET 8.3.7','8.3.7. O equipamento devera incluir recursos de gerenciamento, monitoramento, logs de operacao, redundancia de componentes criticos, exceto para o brago robotico, e estar apto a operar em regime 24x7, atendendo a ambiente de missao critica.').
clause_of('c170_2026_et_00104','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',104,'8.3.7. O equipamento devera incluir recursos de gerenciamento, monitoramento, logs de operacao, redundancia de componentes criticos, exceto para o brago robotico, e estar apto a operar em regime 24x7, atendendo a ambiente de missao critica.').
et_source_item('et_ocs_170_2026',104,'8.3.7').
et_source_location('et_ocs_170_2026',104,pages([28])).
et_specification('et_ocs_170_2026',104,'automated_tape_library','documented_item','8.3.7. O equipamento devera incluir recursos de gerenciamento, monitoramento, logs de operacao, redundancia de componentes criticos, exceto para o brago robotico, e estar apto a operar em regime 24x7, atendendo a ambiente de missao critica.').
et_provenance('c170_2026_et_00104','et_ocs_170_2026',paragraphs([104])).
et_provenance_page('c170_2026_et_00104','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00104','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00105','ET 8.3.8','8.3.8. O equipamento deve possuir ao menos 2 (duas) portas de rede Ethernet 1000BASE- T (par trangado RJ-45), 1000BASE-SX multimodo ou 10GBASE-SR multimodo, com seus respectivos transceivers compativeis e respectivos conectores LC para configuragao e administragao do equipamento.').
clause_of('c170_2026_et_00105','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',105,'8.3.8. O equipamento deve possuir ao menos 2 (duas) portas de rede Ethernet 1000BASE- T (par trangado RJ-45), 1000BASE-SX multimodo ou 10GBASE-SR multimodo, com seus respectivos transceivers compativeis e respectivos conectores LC para configuragao e administragao do equipamento.').
et_source_item('et_ocs_170_2026',105,'8.3.8').
et_source_location('et_ocs_170_2026',105,pages([28])).
et_specification('et_ocs_170_2026',105,'automated_tape_library','documented_item','8.3.8. O equipamento deve possuir ao menos 2 (duas) portas de rede Ethernet 1000BASE- T (par trangado RJ-45), 1000BASE-SX multimodo ou 10GBASE-SR multimodo, com seus respectivos transceivers compativeis e respectivos conectores LC para configuragao e administragao do equipamento.').
et_provenance('c170_2026_et_00105','et_ocs_170_2026',paragraphs([105])).
et_provenance_page('c170_2026_et_00105','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00105','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00106','ET 8.4','8.4. FITAS DE LIMPEZA').
clause_of('c170_2026_et_00106','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',106,'8.4. FITAS DE LIMPEZA').
et_source_item('et_ocs_170_2026',106,'8.4').
et_source_location('et_ocs_170_2026',106,pages([28])).
et_specification('et_ocs_170_2026',106,'automated_tape_library','documented_item','8.4. FITAS DE LIMPEZA').
et_provenance('c170_2026_et_00106','et_ocs_170_2026',paragraphs([106])).
et_provenance_page('c170_2026_et_00106','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00106','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00107','ET 8.4.1','8.4.1. Até 40 (quarenta) fitas de limpeza.').
clause_of('c170_2026_et_00107','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',107,'8.4.1. Até 40 (quarenta) fitas de limpeza.').
et_source_item('et_ocs_170_2026',107,'8.4.1').
et_source_location('et_ocs_170_2026',107,pages([28])).
et_specification('et_ocs_170_2026',107,'automated_tape_library','documented_item','8.4.1. Até 40 (quarenta) fitas de limpeza.').
et_provenance('c170_2026_et_00107','et_ocs_170_2026',paragraphs([107])).
et_provenance_page('c170_2026_et_00107','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00107','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00108','ET 8.4.2','8.4.2. As fitas de limpeza deverao ser novas, originais, de primeiro uso, acondicionado em embalagem original de fabrica, lacrada e plenamente compativeis com drives de fita padrao').
clause_of('c170_2026_et_00108','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',108,'8.4.2. As fitas de limpeza deverao ser novas, originais, de primeiro uso, acondicionado em embalagem original de fabrica, lacrada e plenamente compativeis com drives de fita padrao').
et_source_item('et_ocs_170_2026',108,'8.4.2').
et_source_location('et_ocs_170_2026',108,pages([28])).
et_specification('et_ocs_170_2026',108,'automated_tape_library','documented_item','8.4.2. As fitas de limpeza deverao ser novas, originais, de primeiro uso, acondicionado em embalagem original de fabrica, lacrada e plenamente compativeis com drives de fita padrao').
et_provenance('c170_2026_et_00108','et_ocs_170_2026',paragraphs([108])).
et_provenance_page('c170_2026_et_00108','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00108','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00109','ET 8.4.2','IBM TS1160/1150, devendo atender integralmente as recomendagdes técnicas do fabricante dos drives quanto ao processo de limpeza automatica.').
clause_of('c170_2026_et_00109','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',109,'IBM TS1160/1150, devendo atender integralmente as recomendagdes técnicas do fabricante dos drives quanto ao processo de limpeza automatica.').
et_source_item('et_ocs_170_2026',109,'pagina_28').
et_source_location('et_ocs_170_2026',109,pages([28])).
et_specification('et_ocs_170_2026',109,'automated_tape_library','documented_item','IBM TS1160/1150, devendo atender integralmente as recomendagdes técnicas do fabricante dos drives quanto ao processo de limpeza automatica.').
et_provenance('c170_2026_et_00109','et_ocs_170_2026',paragraphs([109])).
et_provenance_page('c170_2026_et_00109','et_ocs_170_2026',pages([28])).
et_clause_scope('c170_2026_et_00109','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00110','ET 8.4.2','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00110','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',110,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',110,'pagina_29').
et_source_location('et_ocs_170_2026',110,pages([29])).
et_specification('et_ocs_170_2026',110,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00110','et_ocs_170_2026',paragraphs([110])).
et_provenance_page('c170_2026_et_00110','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00110','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00111','ET 8.4.2','BIBNDES rises tcreesingmes Sons exes').
clause_of('c170_2026_et_00111','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',111,'BIBNDES rises tcreesingmes Sons exes').
et_source_item('et_ocs_170_2026',111,'pagina_29').
et_source_location('et_ocs_170_2026',111,pages([29])).
et_specification('et_ocs_170_2026',111,'automated_tape_library','documented_item','BIBNDES rises tcreesingmes Sons exes').
et_provenance('c170_2026_et_00111','et_ocs_170_2026',paragraphs([111])).
et_provenance_page('c170_2026_et_00111','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00111','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00112','ET 8.4.3','8.4.3. Capacidade de limpeza da fita de 50 usos.').
clause_of('c170_2026_et_00112','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',112,'8.4.3. Capacidade de limpeza da fita de 50 usos.').
et_source_item('et_ocs_170_2026',112,'8.4.3').
et_source_location('et_ocs_170_2026',112,pages([29])).
et_specification('et_ocs_170_2026',112,'automated_tape_library','documented_item','8.4.3. Capacidade de limpeza da fita de 50 usos.').
et_provenance('c170_2026_et_00112','et_ocs_170_2026',paragraphs([112])).
et_provenance_page('c170_2026_et_00112','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00112','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00113','ET 8.4.4','8.4.4. Fitas de limpeza Part number 18P7535.').
clause_of('c170_2026_et_00113','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',113,'8.4.4. Fitas de limpeza Part number 18P7535.').
et_source_item('et_ocs_170_2026',113,'8.4.4').
et_source_location('et_ocs_170_2026',113,pages([29])).
et_specification('et_ocs_170_2026',113,'automated_tape_library','documented_item','8.4.4. Fitas de limpeza Part number 18P7535.').
et_provenance('c170_2026_et_00113','et_ocs_170_2026',paragraphs([113])).
et_provenance_page('c170_2026_et_00113','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00113','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00114','ET 8.4.5','8.4.5. Cada fita de limpeza devera possuir identificagao eletrénica (memory chip) compativel com os drives 3592, permitindo o controle automatico de uso e a inibigado do cartucho apés 0 atingimento do numero maximo de ciclos de limpeza suportados, conforme especificagao do fabricante.').
clause_of('c170_2026_et_00114','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',114,'8.4.5. Cada fita de limpeza devera possuir identificagao eletrénica (memory chip) compativel com os drives 3592, permitindo o controle automatico de uso e a inibigado do cartucho apés 0 atingimento do numero maximo de ciclos de limpeza suportados, conforme especificagao do fabricante.').
et_source_item('et_ocs_170_2026',114,'8.4.5').
et_source_location('et_ocs_170_2026',114,pages([29])).
et_specification('et_ocs_170_2026',114,'automated_tape_library','documented_item','8.4.5. Cada fita de limpeza devera possuir identificagao eletrénica (memory chip) compativel com os drives 3592, permitindo o controle automatico de uso e a inibigado do cartucho apés 0 atingimento do numero maximo de ciclos de limpeza suportados, conforme especificagao do fabricante.').
et_provenance('c170_2026_et_00114','et_ocs_170_2026',paragraphs([114])).
et_provenance_page('c170_2026_et_00114','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00114','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00115','ET 8.4.6','8.4.6. As fitas de limpeza deverao ser compativeis com operagao em bibliotecas de fitas automatizadas (fitotecas), incluindo movimentagao robotica, reconhecimento automatico pelo drive e execugao segura do procedimento de limpeza, sem necessidade de intervengao manual adicional.').
clause_of('c170_2026_et_00115','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',115,'8.4.6. As fitas de limpeza deverao ser compativeis com operagao em bibliotecas de fitas automatizadas (fitotecas), incluindo movimentagao robotica, reconhecimento automatico pelo drive e execugao segura do procedimento de limpeza, sem necessidade de intervengao manual adicional.').
et_source_item('et_ocs_170_2026',115,'8.4.6').
et_source_location('et_ocs_170_2026',115,pages([29])).
et_specification('et_ocs_170_2026',115,'automated_tape_library','documented_item','8.4.6. As fitas de limpeza deverao ser compativeis com operagao em bibliotecas de fitas automatizadas (fitotecas), incluindo movimentagao robotica, reconhecimento automatico pelo drive e execugao segura do procedimento de limpeza, sem necessidade de intervengao manual adicional.').
et_provenance('c170_2026_et_00115','et_ocs_170_2026',paragraphs([115])).
et_provenance_page('c170_2026_et_00115','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00115','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00116','ET 8.4.7','8.4.7. Por fim, as fitas de limpeza deverao possuir garantia contra defeitos de fabricagao, assegurando a confiabilidade do processo de manutengao preventiva da fitoteca corporativa.').
clause_of('c170_2026_et_00116','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',116,'8.4.7. Por fim, as fitas de limpeza deverao possuir garantia contra defeitos de fabricagao, assegurando a confiabilidade do processo de manutengao preventiva da fitoteca corporativa.').
et_source_item('et_ocs_170_2026',116,'8.4.7').
et_source_location('et_ocs_170_2026',116,pages([29])).
et_specification('et_ocs_170_2026',116,'automated_tape_library','documented_item','8.4.7. Por fim, as fitas de limpeza deverao possuir garantia contra defeitos de fabricagao, assegurando a confiabilidade do processo de manutengao preventiva da fitoteca corporativa.').
et_provenance('c170_2026_et_00116','et_ocs_170_2026',paragraphs([116])).
et_provenance_page('c170_2026_et_00116','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00116','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00117','ET 8.4.8','8.4.8. O quantitativo de fitas magnéticas indicado neste Termo de Referéncia é estimativo e destinado exclusivamente ao planejamento da contratagao, nao implicando compromisso do BNDES quanto a aquisicao ou ao consumo total ou parcial das quantidades previstas, que estarao condicionadas as necessidades efetivas e a formalizagao do respectivo instrumento contratual.').
clause_of('c170_2026_et_00117','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',117,'8.4.8. O quantitativo de fitas magnéticas indicado neste Termo de Referéncia é estimativo e destinado exclusivamente ao planejamento da contratagao, nao implicando compromisso do BNDES quanto a aquisicao ou ao consumo total ou parcial das quantidades previstas, que estarao condicionadas as necessidades efetivas e a formalizagao do respectivo instrumento contratual.').
et_source_item('et_ocs_170_2026',117,'8.4.8').
et_source_location('et_ocs_170_2026',117,pages([29])).
et_specification('et_ocs_170_2026',117,'automated_tape_library','documented_item','8.4.8. O quantitativo de fitas magnéticas indicado neste Termo de Referéncia é estimativo e destinado exclusivamente ao planejamento da contratagao, nao implicando compromisso do BNDES quanto a aquisicao ou ao consumo total ou parcial das quantidades previstas, que estarao condicionadas as necessidades efetivas e a formalizagao do respectivo instrumento contratual.').
et_provenance('c170_2026_et_00117','et_ocs_170_2026',paragraphs([117])).
et_provenance_page('c170_2026_et_00117','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00117','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00118','ET 8.5','8.5. INFRAESTRUTURA').
clause_of('c170_2026_et_00118','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',118,'8.5. INFRAESTRUTURA').
et_source_item('et_ocs_170_2026',118,'8.5').
et_source_location('et_ocs_170_2026',118,pages([29])).
et_specification('et_ocs_170_2026',118,'automated_tape_library','documented_item','8.5. INFRAESTRUTURA').
et_provenance('c170_2026_et_00118','et_ocs_170_2026',paragraphs([118])).
et_provenance_page('c170_2026_et_00118','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00118','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00119','ET 8.5.1','8.5.1. O BNDES ira prover 0 cabeamento de rede dptico e metalico conforme os padrées e quantitativos definidos a seguir:').
clause_of('c170_2026_et_00119','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',119,'8.5.1. O BNDES ira prover 0 cabeamento de rede dptico e metalico conforme os padrées e quantitativos definidos a seguir:').
et_source_item('et_ocs_170_2026',119,'8.5.1').
et_source_location('et_ocs_170_2026',119,pages([29])).
et_specification('et_ocs_170_2026',119,'automated_tape_library','documented_item','8.5.1. O BNDES ira prover 0 cabeamento de rede dptico e metalico conforme os padrées e quantitativos definidos a seguir:').
et_provenance('c170_2026_et_00119','et_ocs_170_2026',paragraphs([119])).
et_provenance_page('c170_2026_et_00119','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00119','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00120','ET 8.5.1.1','8.5.1.1. Optico (multimodo OM3 e monomodo OS1, OS2 ou ITU-T G.652.D): cassetes MPO (traseira) x LC duplex (frontal), distribuidores internos épticos (DIO) modulares de alta densidade 1U (para encaixe de, no minimo, 3 cassetes de 24 fibras) e cabos dpticos trunk MPO.').
clause_of('c170_2026_et_00120','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',120,'8.5.1.1. Optico (multimodo OM3 e monomodo OS1, OS2 ou ITU-T G.652.D): cassetes MPO (traseira) x LC duplex (frontal), distribuidores internos épticos (DIO) modulares de alta densidade 1U (para encaixe de, no minimo, 3 cassetes de 24 fibras) e cabos dpticos trunk MPO.').
et_source_item('et_ocs_170_2026',120,'8.5.1.1').
et_source_location('et_ocs_170_2026',120,pages([29])).
et_specification('et_ocs_170_2026',120,'automated_tape_library','documented_item','8.5.1.1. Optico (multimodo OM3 e monomodo OS1, OS2 ou ITU-T G.652.D): cassetes MPO (traseira) x LC duplex (frontal), distribuidores internos épticos (DIO) modulares de alta densidade 1U (para encaixe de, no minimo, 3 cassetes de 24 fibras) e cabos dpticos trunk MPO.').
et_provenance('c170_2026_et_00120','et_ocs_170_2026',paragraphs([120])).
et_provenance_page('c170_2026_et_00120','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00120','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00121','ET 8.5.1.2','8.5.1.2. Metalico (blindado): tomadas fémeas RJ45 (para encaixe nos pontos de consolidagao e nos patch panels), pontos de consolidagao, cabo blindado categoria 6A e patch panels angulares descarregados 1U 48 (quarenta e oito) portas.').
clause_of('c170_2026_et_00121','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',121,'8.5.1.2. Metalico (blindado): tomadas fémeas RJ45 (para encaixe nos pontos de consolidagao e nos patch panels), pontos de consolidagao, cabo blindado categoria 6A e patch panels angulares descarregados 1U 48 (quarenta e oito) portas.').
et_source_item('et_ocs_170_2026',121,'8.5.1.2').
et_source_location('et_ocs_170_2026',121,pages([29])).
et_specification('et_ocs_170_2026',121,'automated_tape_library','documented_item','8.5.1.2. Metalico (blindado): tomadas fémeas RJ45 (para encaixe nos pontos de consolidagao e nos patch panels), pontos de consolidagao, cabo blindado categoria 6A e patch panels angulares descarregados 1U 48 (quarenta e oito) portas.').
et_provenance('c170_2026_et_00121','et_ocs_170_2026',paragraphs([121])).
et_provenance_page('c170_2026_et_00121','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00121','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00122','ET 8.5.1.3','8.5.1.3. Serao disponibilizados até 24 (vinte e quatro) enlaces dpticos (portas e cabeamentos) para a interligagao do equipamento com os switches SAN do BNDES').
clause_of('c170_2026_et_00122','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',122,'8.5.1.3. Serao disponibilizados até 24 (vinte e quatro) enlaces dpticos (portas e cabeamentos) para a interligagao do equipamento com os switches SAN do BNDES').
et_source_item('et_ocs_170_2026',122,'8.5.1.3').
et_source_location('et_ocs_170_2026',122,pages([29])).
et_specification('et_ocs_170_2026',122,'automated_tape_library','documented_item','8.5.1.3. Serao disponibilizados até 24 (vinte e quatro) enlaces dpticos (portas e cabeamentos) para a interligagao do equipamento com os switches SAN do BNDES').
et_provenance('c170_2026_et_00122','et_ocs_170_2026',paragraphs([122])).
et_provenance_page('c170_2026_et_00122','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00122','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00123','ET 8.5.1.4','8.5.1.4. Serao disponibilizados até 4 (quatro) enlaces dpticos (portas e cabeamentos) ou até 4 (quatro) enlaces metalicos (portas e cabeamentos) para a interligacao do equipamento com os switches LAN do BNDES.').
clause_of('c170_2026_et_00123','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',123,'8.5.1.4. Serao disponibilizados até 4 (quatro) enlaces dpticos (portas e cabeamentos) ou até 4 (quatro) enlaces metalicos (portas e cabeamentos) para a interligacao do equipamento com os switches LAN do BNDES.').
et_source_item('et_ocs_170_2026',123,'8.5.1.4').
et_source_location('et_ocs_170_2026',123,pages([29])).
et_specification('et_ocs_170_2026',123,'automated_tape_library','documented_item','8.5.1.4. Serao disponibilizados até 4 (quatro) enlaces dpticos (portas e cabeamentos) ou até 4 (quatro) enlaces metalicos (portas e cabeamentos) para a interligacao do equipamento com os switches LAN do BNDES.').
et_provenance('c170_2026_et_00123','et_ocs_170_2026',paragraphs([123])).
et_provenance_page('c170_2026_et_00123','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00123','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00124','ET 8.5.1.5','8.5.1.5. | Para cada enlace fornecido, sera disponibilizado um par de cordées (patches cords) conforme especificagao a seguir:').
clause_of('c170_2026_et_00124','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',124,'8.5.1.5. | Para cada enlace fornecido, sera disponibilizado um par de cordées (patches cords) conforme especificagao a seguir:').
et_source_item('et_ocs_170_2026',124,'8.5.1.5').
et_source_location('et_ocs_170_2026',124,pages([29])).
et_specification('et_ocs_170_2026',124,'automated_tape_library','documented_item','8.5.1.5. | Para cada enlace fornecido, sera disponibilizado um par de cordées (patches cords) conforme especificagao a seguir:').
et_provenance('c170_2026_et_00124','et_ocs_170_2026',paragraphs([124])).
et_provenance_page('c170_2026_et_00124','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00124','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00125','ET 8.5.1.6','8.5.1.6. Optico: cordao de 3 (trés) metros de fibras multimodo OM3 com conectores LC duplex.').
clause_of('c170_2026_et_00125','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',125,'8.5.1.6. Optico: cordao de 3 (trés) metros de fibras multimodo OM3 com conectores LC duplex.').
et_source_item('et_ocs_170_2026',125,'8.5.1.6').
et_source_location('et_ocs_170_2026',125,pages([29])).
et_specification('et_ocs_170_2026',125,'automated_tape_library','documented_item','8.5.1.6. Optico: cordao de 3 (trés) metros de fibras multimodo OM3 com conectores LC duplex.').
et_provenance('c170_2026_et_00125','et_ocs_170_2026',paragraphs([125])).
et_provenance_page('c170_2026_et_00125','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00125','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00126','ET 8.5.1.7','8.5.1.7. Metalico: cordao de 3 (trés) metros de pares metalicos blindados categoria 6A com conectores RJ45.').
clause_of('c170_2026_et_00126','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',126,'8.5.1.7. Metalico: cordao de 3 (trés) metros de pares metalicos blindados categoria 6A com conectores RJ45.').
et_source_item('et_ocs_170_2026',126,'8.5.1.7').
et_source_location('et_ocs_170_2026',126,pages([29])).
et_specification('et_ocs_170_2026',126,'automated_tape_library','documented_item','8.5.1.7. Metalico: cordao de 3 (trés) metros de pares metalicos blindados categoria 6A com conectores RJ45.').
et_provenance('c170_2026_et_00126','et_ocs_170_2026',paragraphs([126])).
et_provenance_page('c170_2026_et_00126','et_ocs_170_2026',pages([29])).
et_clause_scope('c170_2026_et_00126','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00127','ET 8.5.1.7','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00127','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',127,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',127,'pagina_30').
et_source_location('et_ocs_170_2026',127,pages([30])).
et_specification('et_ocs_170_2026',127,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00127','et_ocs_170_2026',paragraphs([127])).
et_provenance_page('c170_2026_et_00127','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00127','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00128','ET 8.5.1.7','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00128','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',128,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',128,'pagina_30').
et_source_location('et_ocs_170_2026',128,pages([30])).
et_specification('et_ocs_170_2026',128,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00128','et_ocs_170_2026',paragraphs([128])).
et_provenance_page('c170_2026_et_00128','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00128','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00129','ET 8.5.2','8.5.2. Caso a infraestrutura do Data Center alternativo do BNDES nao tenha capacidade ou nao seja compativel para conectar todas as portas da solugao a ser fornecida, a CONTRATADA devera fornecer, instalar e manter suporte em uma infraestrutura adicional para atender a este propésito, que ira compor a solugao.').
clause_of('c170_2026_et_00129','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',129,'8.5.2. Caso a infraestrutura do Data Center alternativo do BNDES nao tenha capacidade ou nao seja compativel para conectar todas as portas da solugao a ser fornecida, a CONTRATADA devera fornecer, instalar e manter suporte em uma infraestrutura adicional para atender a este propésito, que ira compor a solugao.').
et_source_item('et_ocs_170_2026',129,'8.5.2').
et_source_location('et_ocs_170_2026',129,pages([30])).
et_specification('et_ocs_170_2026',129,'automated_tape_library','documented_item','8.5.2. Caso a infraestrutura do Data Center alternativo do BNDES nao tenha capacidade ou nao seja compativel para conectar todas as portas da solugao a ser fornecida, a CONTRATADA devera fornecer, instalar e manter suporte em uma infraestrutura adicional para atender a este propésito, que ira compor a solugao.').
et_provenance('c170_2026_et_00129','et_ocs_170_2026',paragraphs([129])).
et_provenance_page('c170_2026_et_00129','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00129','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00130','ET 8.5.3','8.5.3. O gerenciamento de toda a solugao devera ser realizado por meio de interface grafica acessivel via web, com controle de acesso seguro via Hypertext Transfer Protocol Secure (HTTPS), bem como interface Command Line Interface (CLI) com controle de acesso seguro via Transport Layer Security (TLS) ou Secure Socket Layer (SSL).').
clause_of('c170_2026_et_00130','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',130,'8.5.3. O gerenciamento de toda a solugao devera ser realizado por meio de interface grafica acessivel via web, com controle de acesso seguro via Hypertext Transfer Protocol Secure (HTTPS), bem como interface Command Line Interface (CLI) com controle de acesso seguro via Transport Layer Security (TLS) ou Secure Socket Layer (SSL).').
et_source_item('et_ocs_170_2026',130,'8.5.3').
et_source_location('et_ocs_170_2026',130,pages([30])).
et_specification('et_ocs_170_2026',130,'automated_tape_library','documented_item','8.5.3. O gerenciamento de toda a solugao devera ser realizado por meio de interface grafica acessivel via web, com controle de acesso seguro via Hypertext Transfer Protocol Secure (HTTPS), bem como interface Command Line Interface (CLI) com controle de acesso seguro via Transport Layer Security (TLS) ou Secure Socket Layer (SSL).').
et_provenance('c170_2026_et_00130','et_ocs_170_2026',paragraphs([130])).
et_provenance_page('c170_2026_et_00130','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00130','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00131','ET 8.6','8.6. GERENCIAMENTO').
clause_of('c170_2026_et_00131','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',131,'8.6. GERENCIAMENTO').
et_source_item('et_ocs_170_2026',131,'8.6').
et_source_location('et_ocs_170_2026',131,pages([30])).
et_specification('et_ocs_170_2026',131,'automated_tape_library','documented_item','8.6. GERENCIAMENTO').
et_provenance('c170_2026_et_00131','et_ocs_170_2026',paragraphs([131])).
et_provenance_page('c170_2026_et_00131','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00131','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00132','ET 8.6.1','8.6.1. A solucao devera possibilitar a identificagao de problemas e monitoramento do uso do equipamento.').
clause_of('c170_2026_et_00132','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',132,'8.6.1. A solucao devera possibilitar a identificagao de problemas e monitoramento do uso do equipamento.').
et_source_item('et_ocs_170_2026',132,'8.6.1').
et_source_location('et_ocs_170_2026',132,pages([30])).
et_specification('et_ocs_170_2026',132,'automated_tape_library','documented_item','8.6.1. A solucao devera possibilitar a identificagao de problemas e monitoramento do uso do equipamento.').
et_provenance('c170_2026_et_00132','et_ocs_170_2026',paragraphs([132])).
et_provenance_page('c170_2026_et_00132','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00132','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00133','ET 8.6.2','8.6.2. Devera permitir monitoramento proativo por meio de uma conex€o via Internet, auma central de assisténcia técnica do fabricante ou de um representante autorizado, que opere em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana. Esse monitoramento deve permitir a abertura automatica de chamados de assisténcia técnica para reposicao de componentes defeituosos ou de componentes que apresentem indicios de falha iminente.').
clause_of('c170_2026_et_00133','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',133,'8.6.2. Devera permitir monitoramento proativo por meio de uma conex€o via Internet, auma central de assisténcia técnica do fabricante ou de um representante autorizado, que opere em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana. Esse monitoramento deve permitir a abertura automatica de chamados de assisténcia técnica para reposicao de componentes defeituosos ou de componentes que apresentem indicios de falha iminente.').
et_source_item('et_ocs_170_2026',133,'8.6.2').
et_source_location('et_ocs_170_2026',133,pages([30])).
et_specification('et_ocs_170_2026',133,'automated_tape_library','documented_item','8.6.2. Devera permitir monitoramento proativo por meio de uma conex€o via Internet, auma central de assisténcia técnica do fabricante ou de um representante autorizado, que opere em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana. Esse monitoramento deve permitir a abertura automatica de chamados de assisténcia técnica para reposicao de componentes defeituosos ou de componentes que apresentem indicios de falha iminente.').
et_provenance('c170_2026_et_00133','et_ocs_170_2026',paragraphs([133])).
et_provenance_page('c170_2026_et_00133','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00133','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00134','ET 8.6.3','8.6.3. O monitoramento remoto devera permitir a sua ativagao e desativacao a qualquer momento pelo BNDES.').
clause_of('c170_2026_et_00134','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',134,'8.6.3. O monitoramento remoto devera permitir a sua ativagao e desativacao a qualquer momento pelo BNDES.').
et_source_item('et_ocs_170_2026',134,'8.6.3').
et_source_location('et_ocs_170_2026',134,pages([30])).
et_specification('et_ocs_170_2026',134,'automated_tape_library','documented_item','8.6.3. O monitoramento remoto devera permitir a sua ativagao e desativacao a qualquer momento pelo BNDES.').
et_provenance('c170_2026_et_00134','et_ocs_170_2026',paragraphs([134])).
et_provenance_page('c170_2026_et_00134','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00134','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00135','ET 8.7','8.7. CARACTERISTICAS FISICAS E ELETRICAS').
clause_of('c170_2026_et_00135','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',135,'8.7. CARACTERISTICAS FISICAS E ELETRICAS').
et_source_item('et_ocs_170_2026',135,'8.7').
et_source_location('et_ocs_170_2026',135,pages([30])).
et_specification('et_ocs_170_2026',135,'automated_tape_library','documented_item','8.7. CARACTERISTICAS FISICAS E ELETRICAS').
et_provenance('c170_2026_et_00135','et_ocs_170_2026',paragraphs([135])).
et_provenance_page('c170_2026_et_00135','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00135','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00136','ET 8.7.1','8.7.1. Alimentagao redundante: Todos os equipamentos da solugao deverao utilizar 2 (duas) linhas de fornecimento de energia elétrica de forma que continue em operagao em caso de falha do fornecimento de energia em uma das linhas. Cada linha de alimentagao do Data Center ira fornecer, no maximo, 10 kW (dez Kilowatts), com configuragao de circuitos bifasicos (2 fases + neutro + terra) ou trifasicos (3 fases + neutro + terra), ambos com frequéncia de 60Hz (sessenta Hertz) e diferenga de tensao de 220V (duzentos e vinte Volts) entre fases.').
clause_of('c170_2026_et_00136','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',136,'8.7.1. Alimentagao redundante: Todos os equipamentos da solugao deverao utilizar 2 (duas) linhas de fornecimento de energia elétrica de forma que continue em operagao em caso de falha do fornecimento de energia em uma das linhas. Cada linha de alimentagao do Data Center ira fornecer, no maximo, 10 kW (dez Kilowatts), com configuragao de circuitos bifasicos (2 fases + neutro + terra) ou trifasicos (3 fases + neutro + terra), ambos com frequéncia de 60Hz (sessenta Hertz) e diferenga de tensao de 220V (duzentos e vinte Volts) entre fases.').
et_source_item('et_ocs_170_2026',136,'8.7.1').
et_source_location('et_ocs_170_2026',136,pages([30])).
et_specification('et_ocs_170_2026',136,'automated_tape_library','documented_item','8.7.1. Alimentagao redundante: Todos os equipamentos da solugao deverao utilizar 2 (duas) linhas de fornecimento de energia elétrica de forma que continue em operagao em caso de falha do fornecimento de energia em uma das linhas. Cada linha de alimentagao do Data Center ira fornecer, no maximo, 10 kW (dez Kilowatts), com configuragao de circuitos bifasicos (2 fases + neutro + terra) ou trifasicos (3 fases + neutro + terra), ambos com frequéncia de 60Hz (sessenta Hertz) e diferenga de tensao de 220V (duzentos e vinte Volts) entre fases.').
et_provenance('c170_2026_et_00136','et_ocs_170_2026',paragraphs([136])).
et_provenance_page('c170_2026_et_00136','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00136','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00137','ET 8.7.1.1','8.7.1.1. O funcionamento da alimentagao e da fonte redundante deve ser testada antes da solugao entrar em produgao.').
clause_of('c170_2026_et_00137','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',137,'8.7.1.1. O funcionamento da alimentagao e da fonte redundante deve ser testada antes da solugao entrar em produgao.').
et_source_item('et_ocs_170_2026',137,'8.7.1.1').
et_source_location('et_ocs_170_2026',137,pages([30])).
et_specification('et_ocs_170_2026',137,'automated_tape_library','documented_item','8.7.1.1. O funcionamento da alimentagao e da fonte redundante deve ser testada antes da solugao entrar em produgao.').
et_provenance('c170_2026_et_00137','et_ocs_170_2026',paragraphs([137])).
et_provenance_page('c170_2026_et_00137','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00137','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00138','ET 8.7.2','8.7.2. Consumo de energia: O consumo de cada rack nao podera ultrapassar 8 (oito) KW.').
clause_of('c170_2026_et_00138','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',138,'8.7.2. Consumo de energia: O consumo de cada rack nao podera ultrapassar 8 (oito) KW.').
et_source_item('et_ocs_170_2026',138,'8.7.2').
et_source_location('et_ocs_170_2026',138,pages([30])).
et_specification('et_ocs_170_2026',138,'automated_tape_library','documented_item','8.7.2. Consumo de energia: O consumo de cada rack nao podera ultrapassar 8 (oito) KW.').
et_provenance('c170_2026_et_00138','et_ocs_170_2026',paragraphs([138])).
et_provenance_page('c170_2026_et_00138','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00138','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00139','ET 8.7.3','8.7.3. Peso maximo: cada equipamento devera atender as restrigdes de carga do piso elevado conforme abaixo:').
clause_of('c170_2026_et_00139','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',139,'8.7.3. Peso maximo: cada equipamento devera atender as restrigdes de carga do piso elevado conforme abaixo:').
et_source_item('et_ocs_170_2026',139,'8.7.3').
et_source_location('et_ocs_170_2026',139,pages([30])).
et_specification('et_ocs_170_2026',139,'automated_tape_library','documented_item','8.7.3. Peso maximo: cada equipamento devera atender as restrigdes de carga do piso elevado conforme abaixo:').
et_provenance('c170_2026_et_00139','et_ocs_170_2026',paragraphs([139])).
et_provenance_page('c170_2026_et_00139','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00139','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00140','ET 8.7.3.1','8.7.3.1. Carga concentrada maxima de 500 kg (quinhentos quilos).').
clause_of('c170_2026_et_00140','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',140,'8.7.3.1. Carga concentrada maxima de 500 kg (quinhentos quilos).').
et_source_item('et_ocs_170_2026',140,'8.7.3.1').
et_source_location('et_ocs_170_2026',140,pages([30])).
et_specification('et_ocs_170_2026',140,'automated_tape_library','documented_item','8.7.3.1. Carga concentrada maxima de 500 kg (quinhentos quilos).').
et_provenance('c170_2026_et_00140','et_ocs_170_2026',paragraphs([140])).
et_provenance_page('c170_2026_et_00140','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00140','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00141','ET 8.7.3.2','8.7.3.2. Carga distribuida maxima de 1.400 kg/m? (mil e quatrocentros quilos por metro quadrado).').
clause_of('c170_2026_et_00141','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',141,'8.7.3.2. Carga distribuida maxima de 1.400 kg/m? (mil e quatrocentros quilos por metro quadrado).').
et_source_item('et_ocs_170_2026',141,'8.7.3.2').
et_source_location('et_ocs_170_2026',141,pages([30])).
et_specification('et_ocs_170_2026',141,'automated_tape_library','documented_item','8.7.3.2. Carga distribuida maxima de 1.400 kg/m? (mil e quatrocentros quilos por metro quadrado).').
et_provenance('c170_2026_et_00141','et_ocs_170_2026',paragraphs([141])).
et_provenance_page('c170_2026_et_00141','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00141','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00142','ET 8.7.3.3','8.7.3.3. Carga rolante maxima de 300 kg (trezentos quilos - roda de 3”).').
clause_of('c170_2026_et_00142','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',142,'8.7.3.3. Carga rolante maxima de 300 kg (trezentos quilos - roda de 3”).').
et_source_item('et_ocs_170_2026',142,'8.7.3.3').
et_source_location('et_ocs_170_2026',142,pages([30])).
et_specification('et_ocs_170_2026',142,'automated_tape_library','documented_item','8.7.3.3. Carga rolante maxima de 300 kg (trezentos quilos - roda de 3”).').
et_provenance('c170_2026_et_00142','et_ocs_170_2026',paragraphs([142])).
et_provenance_page('c170_2026_et_00142','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00142','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00143','ET 8.7.4','8.7.4. Refrigeracao a ar: deve ser totalmente refrigerado a ar e possuir exaustao do ar quente pela parte traseira ou pelo topo dos gabinetes (racks). Se a exaustao for feita pelo topo dos racks, devera ser fornecido e instalado pela CONTRATADA os rebatedores e acessorios necessarios para preserva a segregagao de corredores quentes e frios do CPD do BNDES.').
clause_of('c170_2026_et_00143','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',143,'8.7.4. Refrigeracao a ar: deve ser totalmente refrigerado a ar e possuir exaustao do ar quente pela parte traseira ou pelo topo dos gabinetes (racks). Se a exaustao for feita pelo topo dos racks, devera ser fornecido e instalado pela CONTRATADA os rebatedores e acessorios necessarios para preserva a segregagao de corredores quentes e frios do CPD do BNDES.').
et_source_item('et_ocs_170_2026',143,'8.7.4').
et_source_location('et_ocs_170_2026',143,pages([30])).
et_specification('et_ocs_170_2026',143,'automated_tape_library','documented_item','8.7.4. Refrigeracao a ar: deve ser totalmente refrigerado a ar e possuir exaustao do ar quente pela parte traseira ou pelo topo dos gabinetes (racks). Se a exaustao for feita pelo topo dos racks, devera ser fornecido e instalado pela CONTRATADA os rebatedores e acessorios necessarios para preserva a segregagao de corredores quentes e frios do CPD do BNDES.').
et_provenance('c170_2026_et_00143','et_ocs_170_2026',paragraphs([143])).
et_provenance_page('c170_2026_et_00143','et_ocs_170_2026',pages([30])).
et_clause_scope('c170_2026_et_00143','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00144','ET 8.7.4','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00144','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',144,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',144,'pagina_31').
et_source_location('et_ocs_170_2026',144,pages([31])).
et_specification('et_ocs_170_2026',144,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00144','et_ocs_170_2026',paragraphs([144])).
et_provenance_page('c170_2026_et_00144','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00144','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00145','ET 8.7.4','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00145','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',145,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',145,'pagina_31').
et_source_location('et_ocs_170_2026',145,pages([31])).
et_specification('et_ocs_170_2026',145,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00145','et_ocs_170_2026',paragraphs([145])).
et_provenance_page('c170_2026_et_00145','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00145','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00146','ET 8.7.5','8.7.5. A solugao deve ser capaz de operar entre 18°C e 32°C.').
clause_of('c170_2026_et_00146','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',146,'8.7.5. A solugao deve ser capaz de operar entre 18°C e 32°C.').
et_source_item('et_ocs_170_2026',146,'8.7.5').
et_source_location('et_ocs_170_2026',146,pages([31])).
et_specification('et_ocs_170_2026',146,'automated_tape_library','documented_item','8.7.5. A solugao deve ser capaz de operar entre 18°C e 32°C.').
et_provenance('c170_2026_et_00146','et_ocs_170_2026',paragraphs([146])).
et_provenance_page('c170_2026_et_00146','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00146','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00147','ET 8.7.6','8.7.6. Os equipamentos com dissipagao ativa deverao possuir ventiladores hot-pluggable, com redundancia N+1, ou seja, deve haver um ventilador adicional para redundancia, de forma que seja possivel substituir um ventilador defeituoso sem a necessidade de interromper o funcionamento do sistema e sem danos ao equipamento.').
clause_of('c170_2026_et_00147','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',147,'8.7.6. Os equipamentos com dissipagao ativa deverao possuir ventiladores hot-pluggable, com redundancia N+1, ou seja, deve haver um ventilador adicional para redundancia, de forma que seja possivel substituir um ventilador defeituoso sem a necessidade de interromper o funcionamento do sistema e sem danos ao equipamento.').
et_source_item('et_ocs_170_2026',147,'8.7.6').
et_source_location('et_ocs_170_2026',147,pages([31])).
et_specification('et_ocs_170_2026',147,'automated_tape_library','documented_item','8.7.6. Os equipamentos com dissipagao ativa deverao possuir ventiladores hot-pluggable, com redundancia N+1, ou seja, deve haver um ventilador adicional para redundancia, de forma que seja possivel substituir um ventilador defeituoso sem a necessidade de interromper o funcionamento do sistema e sem danos ao equipamento.').
et_provenance('c170_2026_et_00147','et_ocs_170_2026',paragraphs([147])).
et_provenance_page('c170_2026_et_00147','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00147','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00148','ET 8.7.7','8.7.7. A CONTRATADA devera observar que a solugao e quaisquer componentes necessarios a sua instalagao (tal como bastidores) devem passar pelas portas (externas e internas) dos CPDs do BNDES, cujas dimensées limite sao 1,95m (um virgula noventa e cinco metro) de altura e 0,9m (nove décimos de metro) de largura e deverao ser observados todos os espagos disponiveis para sua movimentagao até a localizacao definitiva dentro dos CPDs.').
clause_of('c170_2026_et_00148','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',148,'8.7.7. A CONTRATADA devera observar que a solugao e quaisquer componentes necessarios a sua instalagao (tal como bastidores) devem passar pelas portas (externas e internas) dos CPDs do BNDES, cujas dimensées limite sao 1,95m (um virgula noventa e cinco metro) de altura e 0,9m (nove décimos de metro) de largura e deverao ser observados todos os espagos disponiveis para sua movimentagao até a localizacao definitiva dentro dos CPDs.').
et_source_item('et_ocs_170_2026',148,'8.7.7').
et_source_location('et_ocs_170_2026',148,pages([31])).
et_specification('et_ocs_170_2026',148,'automated_tape_library','documented_item','8.7.7. A CONTRATADA devera observar que a solugao e quaisquer componentes necessarios a sua instalagao (tal como bastidores) devem passar pelas portas (externas e internas) dos CPDs do BNDES, cujas dimensées limite sao 1,95m (um virgula noventa e cinco metro) de altura e 0,9m (nove décimos de metro) de largura e deverao ser observados todos os espagos disponiveis para sua movimentagao até a localizacao definitiva dentro dos CPDs.').
et_provenance('c170_2026_et_00148','et_ocs_170_2026',paragraphs([148])).
et_provenance_page('c170_2026_et_00148','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00148','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00149','ET 8.7.7','PRAZOS E CONDIGOES DA ENTREGA DOS PRODUTOS E DA PRESTACAO DOS SERVICOS').
clause_of('c170_2026_et_00149','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',149,'PRAZOS E CONDIGOES DA ENTREGA DOS PRODUTOS E DA PRESTACAO DOS SERVICOS').
et_source_item('et_ocs_170_2026',149,'pagina_31').
et_source_location('et_ocs_170_2026',149,pages([31])).
et_specification('et_ocs_170_2026',149,'automated_tape_library','documented_item','PRAZOS E CONDIGOES DA ENTREGA DOS PRODUTOS E DA PRESTACAO DOS SERVICOS').
et_provenance('c170_2026_et_00149','et_ocs_170_2026',paragraphs([149])).
et_provenance_page('c170_2026_et_00149','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00149','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00150','ET 8.7.7','O BNDES encaminhara em até 90 (noventa) dias corridos da assinatura do contrato uma solicitagao formal de entrega autorizando a CONTRATADA a tomar as providéncias necessarias para a entrega dos materiais. Na ocasiao o BNDES ira definir a Unidade Funcional do BNDES onde sera a entrega, dentre as opcdes estabelecidas no item 2.').
clause_of('c170_2026_et_00150','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',150,'O BNDES encaminhara em até 90 (noventa) dias corridos da assinatura do contrato uma solicitagao formal de entrega autorizando a CONTRATADA a tomar as providéncias necessarias para a entrega dos materiais. Na ocasiao o BNDES ira definir a Unidade Funcional do BNDES onde sera a entrega, dentre as opcdes estabelecidas no item 2.').
et_source_item('et_ocs_170_2026',150,'pagina_31').
et_source_location('et_ocs_170_2026',150,pages([31])).
et_specification('et_ocs_170_2026',150,'automated_tape_library','documented_item','O BNDES encaminhara em até 90 (noventa) dias corridos da assinatura do contrato uma solicitagao formal de entrega autorizando a CONTRATADA a tomar as providéncias necessarias para a entrega dos materiais. Na ocasiao o BNDES ira definir a Unidade Funcional do BNDES onde sera a entrega, dentre as opcdes estabelecidas no item 2.').
et_provenance('c170_2026_et_00150','et_ocs_170_2026',paragraphs([150])).
et_provenance_page('c170_2026_et_00150','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00150','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00151','ET 8.7.7','A entrega devera ser comunicada ao Gestor do Contrato com antecedéncia prévia de 24 (vinte e quatro) horas. Nesta comunicagao, deverda ser enviada ao Gestor do Contrato arelacao dos materiais a serem entregues, identificados pelos respectivos part-numbers e numeros de série, dimensdes, peso e quantidade de volumes que serao entregues, bem como, cdpia das notas fiscais de remessa que acompanharao as mercadorias durante o transporte.').
clause_of('c170_2026_et_00151','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',151,'A entrega devera ser comunicada ao Gestor do Contrato com antecedéncia prévia de 24 (vinte e quatro) horas. Nesta comunicagao, deverda ser enviada ao Gestor do Contrato arelacao dos materiais a serem entregues, identificados pelos respectivos part-numbers e numeros de série, dimensdes, peso e quantidade de volumes que serao entregues, bem como, cdpia das notas fiscais de remessa que acompanharao as mercadorias durante o transporte.').
et_source_item('et_ocs_170_2026',151,'pagina_31').
et_source_location('et_ocs_170_2026',151,pages([31])).
et_specification('et_ocs_170_2026',151,'automated_tape_library','documented_item','A entrega devera ser comunicada ao Gestor do Contrato com antecedéncia prévia de 24 (vinte e quatro) horas. Nesta comunicagao, deverda ser enviada ao Gestor do Contrato arelacao dos materiais a serem entregues, identificados pelos respectivos part-numbers e numeros de série, dimensdes, peso e quantidade de volumes que serao entregues, bem como, cdpia das notas fiscais de remessa que acompanharao as mercadorias durante o transporte.').
et_provenance('c170_2026_et_00151','et_ocs_170_2026',paragraphs([151])).
et_provenance_page('c170_2026_et_00151','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00151','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00152','ET 8.7.7','A entrega devera ser realizada de segunda a sexta-feira, nos seguintes horarios: das 10h30min as 12h30min e das 13h30min as 16h30min. Entregas fora destes dias e horarios so poderao ser realizadas com a anuéncia do gestor do contrato.').
clause_of('c170_2026_et_00152','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',152,'A entrega devera ser realizada de segunda a sexta-feira, nos seguintes horarios: das 10h30min as 12h30min e das 13h30min as 16h30min. Entregas fora destes dias e horarios so poderao ser realizadas com a anuéncia do gestor do contrato.').
et_source_item('et_ocs_170_2026',152,'pagina_31').
et_source_location('et_ocs_170_2026',152,pages([31])).
et_specification('et_ocs_170_2026',152,'automated_tape_library','documented_item','A entrega devera ser realizada de segunda a sexta-feira, nos seguintes horarios: das 10h30min as 12h30min e das 13h30min as 16h30min. Entregas fora destes dias e horarios so poderao ser realizadas com a anuéncia do gestor do contrato.').
et_provenance('c170_2026_et_00152','et_ocs_170_2026',paragraphs([152])).
et_provenance_page('c170_2026_et_00152','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00152','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00153','ET 8.7.7','A CONTRATADA sera responsavel pela entrega das mercadorias nas areas e enderego indicados pelo BNDES, devendo prover a equipe, as ferramentas e os equipamentos necessarios para realizar o transporte.').
clause_of('c170_2026_et_00153','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',153,'A CONTRATADA sera responsavel pela entrega das mercadorias nas areas e enderego indicados pelo BNDES, devendo prover a equipe, as ferramentas e os equipamentos necessarios para realizar o transporte.').
et_source_item('et_ocs_170_2026',153,'pagina_31').
et_source_location('et_ocs_170_2026',153,pages([31])).
et_specification('et_ocs_170_2026',153,'automated_tape_library','documented_item','A CONTRATADA sera responsavel pela entrega das mercadorias nas areas e enderego indicados pelo BNDES, devendo prover a equipe, as ferramentas e os equipamentos necessarios para realizar o transporte.').
et_provenance('c170_2026_et_00153','et_ocs_170_2026',paragraphs([153])).
et_provenance_page('c170_2026_et_00153','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00153','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00154','ET 8.7.7','Caso o BNDES identifique, no momento da entrega das mercadorias, que a CONTRATADA nao apresenta os recursos necessarios para realizar o servigo de maneira adequada, a entrega podera ser cancelada, sem que isto venha a justificar qualquer dilagéo nos prazos, aumento dos custos previstos ou alteracao dos compromissos assumidos junto ao BNDES. A CONTRATADA devera corrigir as falhas apontadas pelo BNDES e reagendar o servigo de entrega.').
clause_of('c170_2026_et_00154','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',154,'Caso o BNDES identifique, no momento da entrega das mercadorias, que a CONTRATADA nao apresenta os recursos necessarios para realizar o servigo de maneira adequada, a entrega podera ser cancelada, sem que isto venha a justificar qualquer dilagéo nos prazos, aumento dos custos previstos ou alteracao dos compromissos assumidos junto ao BNDES. A CONTRATADA devera corrigir as falhas apontadas pelo BNDES e reagendar o servigo de entrega.').
et_source_item('et_ocs_170_2026',154,'pagina_31').
et_source_location('et_ocs_170_2026',154,pages([31])).
et_specification('et_ocs_170_2026',154,'automated_tape_library','documented_item','Caso o BNDES identifique, no momento da entrega das mercadorias, que a CONTRATADA nao apresenta os recursos necessarios para realizar o servigo de maneira adequada, a entrega podera ser cancelada, sem que isto venha a justificar qualquer dilagéo nos prazos, aumento dos custos previstos ou alteracao dos compromissos assumidos junto ao BNDES. A CONTRATADA devera corrigir as falhas apontadas pelo BNDES e reagendar o servigo de entrega.').
et_provenance('c170_2026_et_00154','et_ocs_170_2026',paragraphs([154])).
et_provenance_page('c170_2026_et_00154','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00154','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00155','ET 8.7.7','A CONTRATADA cevera cumprir em até 30 (trinta) dias corridos, contados a partir da solicitagao formal de entrega, emitida através de e-mail ou carta pelo Gestor do Contrato, os seguintes requisitos, como condigao para emissao dos “Termos de Recebimento Provisorio”:').
clause_of('c170_2026_et_00155','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',155,'A CONTRATADA cevera cumprir em até 30 (trinta) dias corridos, contados a partir da solicitagao formal de entrega, emitida através de e-mail ou carta pelo Gestor do Contrato, os seguintes requisitos, como condigao para emissao dos “Termos de Recebimento Provisorio”:').
et_source_item('et_ocs_170_2026',155,'pagina_31').
et_source_location('et_ocs_170_2026',155,pages([31])).
et_specification('et_ocs_170_2026',155,'automated_tape_library','documented_item','A CONTRATADA cevera cumprir em até 30 (trinta) dias corridos, contados a partir da solicitagao formal de entrega, emitida através de e-mail ou carta pelo Gestor do Contrato, os seguintes requisitos, como condigao para emissao dos “Termos de Recebimento Provisorio”:').
et_provenance('c170_2026_et_00155','et_ocs_170_2026',paragraphs([155])).
et_provenance_page('c170_2026_et_00155','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00155','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00156','ET 9.6.1','9.6.1. Realizar uma Reuniao de Abertura do Projeto com a equipe do BNDES, em uma das unidades funcionais listadas no item 2 ou através de videoconferéncia, onde serao apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execugao do projeto.').
clause_of('c170_2026_et_00156','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',156,'9.6.1. Realizar uma Reuniao de Abertura do Projeto com a equipe do BNDES, em uma das unidades funcionais listadas no item 2 ou através de videoconferéncia, onde serao apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execugao do projeto.').
et_source_item('et_ocs_170_2026',156,'9.6.1').
et_source_location('et_ocs_170_2026',156,pages([31])).
et_specification('et_ocs_170_2026',156,'automated_tape_library','documented_item','9.6.1. Realizar uma Reuniao de Abertura do Projeto com a equipe do BNDES, em uma das unidades funcionais listadas no item 2 ou através de videoconferéncia, onde serao apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execugao do projeto.').
et_provenance('c170_2026_et_00156','et_ocs_170_2026',paragraphs([156])).
et_provenance_page('c170_2026_et_00156','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00156','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00157','ET 9.6.1','borado por: Revisado por:').
clause_of('c170_2026_et_00157','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',157,'borado por: Revisado por:').
et_source_item('et_ocs_170_2026',157,'pagina_31').
et_source_location('et_ocs_170_2026',157,pages([31])).
et_specification('et_ocs_170_2026',157,'automated_tape_library','documented_item','borado por: Revisado por:').
et_provenance('c170_2026_et_00157','et_ocs_170_2026',paragraphs([157])).
et_provenance_page('c170_2026_et_00157','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00157','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00158','ET 9.6.1','Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo AT/DESET/GPRO Gerente ATIDESET/GPRO Male. 11816-8 Matr. 09510-9').
clause_of('c170_2026_et_00158','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',158,'Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo AT/DESET/GPRO Gerente ATIDESET/GPRO Male. 11816-8 Matr. 09510-9').
et_source_item('et_ocs_170_2026',158,'pagina_31').
et_source_location('et_ocs_170_2026',158,pages([31])).
et_specification('et_ocs_170_2026',158,'automated_tape_library','documented_item','Gedir Fabiano de Moraes Goncalves David Silva Boechat Coordenador de Servigo AT/DESET/GPRO Gerente ATIDESET/GPRO Male. 11816-8 Matr. 09510-9').
et_provenance('c170_2026_et_00158','et_ocs_170_2026',paragraphs([158])).
et_provenance_page('c170_2026_et_00158','et_ocs_170_2026',pages([31])).
et_clause_scope('c170_2026_et_00158','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00159','ET 9.6.1','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00159','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',159,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',159,'pagina_32').
et_source_location('et_ocs_170_2026',159,pages([32])).
et_specification('et_ocs_170_2026',159,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00159','et_ocs_170_2026',paragraphs([159])).
et_provenance_page('c170_2026_et_00159','et_ocs_170_2026',pages([32])).
et_clause_scope('c170_2026_et_00159','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00160','ET 9.6.1','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00160','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',160,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',160,'pagina_32').
et_source_location('et_ocs_170_2026',160,pages([32])).
et_specification('et_ocs_170_2026',160,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00160','et_ocs_170_2026',paragraphs([160])).
et_provenance_page('c170_2026_et_00160','et_ocs_170_2026',pages([32])).
et_clause_scope('c170_2026_et_00160','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00161','ET 9.6.2','9.6.2. Realizar a comprovacgao de vinculo juridico de um profissional Gerente de Projeto que sera responsavel pelo gerenciamento das atividades do projeto, por parte da CONTRATADA, durante as etapas de entrega e instalagao, até a emissao do “Termo de Recebimento Definitivo”.').
clause_of('c170_2026_et_00161','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',161,'9.6.2. Realizar a comprovacgao de vinculo juridico de um profissional Gerente de Projeto que sera responsavel pelo gerenciamento das atividades do projeto, por parte da CONTRATADA, durante as etapas de entrega e instalagao, até a emissao do “Termo de Recebimento Definitivo”.').
et_source_item('et_ocs_170_2026',161,'9.6.2').
et_source_location('et_ocs_170_2026',161,pages([32])).
et_specification('et_ocs_170_2026',161,'automated_tape_library','documented_item','9.6.2. Realizar a comprovacgao de vinculo juridico de um profissional Gerente de Projeto que sera responsavel pelo gerenciamento das atividades do projeto, por parte da CONTRATADA, durante as etapas de entrega e instalagao, até a emissao do “Termo de Recebimento Definitivo”.').
et_provenance('c170_2026_et_00161','et_ocs_170_2026',paragraphs([161])).
et_provenance_page('c170_2026_et_00161','et_ocs_170_2026',pages([32])).
et_clause_scope('c170_2026_et_00161','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00162','ET 9.6.3','9.6.3. Apresentar os Termos de Confidencialidade assinados pelos representantes legais da CONTRATADA e pelos profissionais a serem alocados no BNDES, conforme modelos constantes do Edital.').
clause_of('c170_2026_et_00162','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',162,'9.6.3. Apresentar os Termos de Confidencialidade assinados pelos representantes legais da CONTRATADA e pelos profissionais a serem alocados no BNDES, conforme modelos constantes do Edital.').
et_source_item('et_ocs_170_2026',162,'9.6.3').
et_source_location('et_ocs_170_2026',162,pages([32])).
et_specification('et_ocs_170_2026',162,'automated_tape_library','documented_item','9.6.3. Apresentar os Termos de Confidencialidade assinados pelos representantes legais da CONTRATADA e pelos profissionais a serem alocados no BNDES, conforme modelos constantes do Edital.').
et_provenance('c170_2026_et_00162','et_ocs_170_2026',paragraphs([162])).
et_provenance_page('c170_2026_et_00162','et_ocs_170_2026',pages([32])).
et_clause_scope('c170_2026_et_00162','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00163','ET 9.6.3','A CONTRATADA devera cumprir, em até 90 (noventa) dias corridos, contados a partir da solicitagao formal de entrega da solugao, emitida através de e-mail ou carta pelo Gestor do Contrato, os seguintes requisitos, como condigao para emissao do “Termo de Recebimento Provisorio”:').
clause_of('c170_2026_et_00163','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',163,'A CONTRATADA devera cumprir, em até 90 (noventa) dias corridos, contados a partir da solicitagao formal de entrega da solugao, emitida através de e-mail ou carta pelo Gestor do Contrato, os seguintes requisitos, como condigao para emissao do “Termo de Recebimento Provisorio”:').
et_source_item('et_ocs_170_2026',163,'pagina_32').
et_source_location('et_ocs_170_2026',163,pages([32])).
et_specification('et_ocs_170_2026',163,'automated_tape_library','documented_item','A CONTRATADA devera cumprir, em até 90 (noventa) dias corridos, contados a partir da solicitagao formal de entrega da solugao, emitida através de e-mail ou carta pelo Gestor do Contrato, os seguintes requisitos, como condigao para emissao do “Termo de Recebimento Provisorio”:').
et_provenance('c170_2026_et_00163','et_ocs_170_2026',paragraphs([163])).
et_provenance_page('c170_2026_et_00163','et_ocs_170_2026',pages([32])).
et_clause_scope('c170_2026_et_00163','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00164','ET 9.7.1','9.7.1. Realizar uma reuniao de planejamento da entrega, com a equipe do BNDES, onde serao apresentados os recursos, pessoas e procedimentos envolvidos com a entrega dos equipamentos e o transporte destes para dentro do CPD do BNDES.').
clause_of('c170_2026_et_00164','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',164,'9.7.1. Realizar uma reuniao de planejamento da entrega, com a equipe do BNDES, onde serao apresentados os recursos, pessoas e procedimentos envolvidos com a entrega dos equipamentos e o transporte destes para dentro do CPD do BNDES.').
et_source_item('et_ocs_170_2026',164,'9.7.1').
et_source_location('et_ocs_170_2026',164,pages([32])).
et_specification('et_ocs_170_2026',164,'automated_tape_library','documented_item','9.7.1. Realizar uma reuniao de planejamento da entrega, com a equipe do BNDES, onde serao apresentados os recursos, pessoas e procedimentos envolvidos com a entrega dos equipamentos e o transporte destes para dentro do CPD do BNDES.').
et_provenance('c170_2026_et_00164','et_ocs_170_2026',paragraphs([164])).
et_provenance_page('c170_2026_et_00164','et_ocs_170_2026',pages([32])).
et_clause_scope('c170_2026_et_00164','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00165','ET 9.7.2','9.7.2. Entregar todos os componentes da solugao ofertada.').
clause_of('c170_2026_et_00165','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',165,'9.7.2. Entregar todos os componentes da solugao ofertada.').
et_source_item('et_ocs_170_2026',165,'9.7.2').
et_source_location('et_ocs_170_2026',165,pages([32])).
et_specification('et_ocs_170_2026',165,'automated_tape_library','documented_item','9.7.2. Entregar todos os componentes da solugao ofertada.').
et_provenance('c170_2026_et_00165','et_ocs_170_2026',paragraphs([165])).
et_provenance_page('c170_2026_et_00165','et_ocs_170_2026',pages([32])).
et_clause_scope('c170_2026_et_00165','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00166','ET 9.7.3','9.7.3. Realizar prova de autenticidade dos equipamentos junto ao BNDES, por intermédio da apresentagao da nota fiscal, para equipamentos fabricados em territério nacional ou importados que tenham sido adquiridos diretamente pela representacao do fabricante dos equipamentos estabelecida em territério nacional. Para equipamentos fabricados no exterior que tenham sido importados diretamente pela CONTRATADA ou que nao tenham sido adquiridos junto a representacgao do fabricante dos equipamentos em territério nacional, sera obrigatério apresentar, também, a guia de importagao emitida pela alfandega brasileira, juntamente com a comprovagao da quitacao do tributo estadual correspondente (ICMS — importagao) ou documento equivalente.').
clause_of('c170_2026_et_00166','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',166,'9.7.3. Realizar prova de autenticidade dos equipamentos junto ao BNDES, por intermédio da apresentagao da nota fiscal, para equipamentos fabricados em territério nacional ou importados que tenham sido adquiridos diretamente pela representacao do fabricante dos equipamentos estabelecida em territério nacional. Para equipamentos fabricados no exterior que tenham sido importados diretamente pela CONTRATADA ou que nao tenham sido adquiridos junto a representacgao do fabricante dos equipamentos em territério nacional, sera obrigatério apresentar, também, a guia de importagao emitida pela alfandega brasileira, juntamente com a comprovagao da quitacao do tributo estadual correspondente (ICMS — importagao) ou documento equivalente.').
et_source_item('et_ocs_170_2026',166,'9.7.3').
et_source_location('et_ocs_170_2026',166,pages([32])).
et_specification('et_ocs_170_2026',166,'automated_tape_library','documented_item','9.7.3. Realizar prova de autenticidade dos equipamentos junto ao BNDES, por intermédio da apresentagao da nota fiscal, para equipamentos fabricados em territério nacional ou importados que tenham sido adquiridos diretamente pela representacao do fabricante dos equipamentos estabelecida em territério nacional. Para equipamentos fabricados no exterior que tenham sido importados diretamente pela CONTRATADA ou que nao tenham sido adquiridos junto a representacgao do fabricante dos equipamentos em territério nacional, sera obrigatério apresentar, também, a guia de importagao emitida pela alfandega brasileira, juntamente com a comprovagao da quitacao do tributo estadual correspondente (ICMS — importagao) ou documento equivalente.').
et_provenance('c170_2026_et_00166','et_ocs_170_2026',paragraphs([166])).
et_provenance_page('c170_2026_et_00166','et_ocs_170_2026',pages([32])).
et_clause_scope('c170_2026_et_00166','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00167','ET 9.7.4','9.7.4. Entregar declaragao do fabricante dos equipamentos ofertados que serao suportados durante toda a vigéncia do contrato.').
clause_of('c170_2026_et_00167','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',167,'9.7.4. Entregar declaragao do fabricante dos equipamentos ofertados que serao suportados durante toda a vigéncia do contrato.').
et_source_item('et_ocs_170_2026',167,'9.7.4').
et_source_location('et_ocs_170_2026',167,pages([32])).
et_specification('et_ocs_170_2026',167,'automated_tape_library','documented_item','9.7.4. Entregar declaragao do fabricante dos equipamentos ofertados que serao suportados durante toda a vigéncia do contrato.').
et_provenance('c170_2026_et_00167','et_ocs_170_2026',paragraphs([167])).
et_provenance_page('c170_2026_et_00167','et_ocs_170_2026',pages([32])).
et_clause_scope('c170_2026_et_00167','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00168','ET 9.7.5','9.7.5. Entregar documentagao comprobatoria da contratagao da garantia e da assisténcia técnica junto ao fabricante da solucao ofertada, pelo prazo previsto nestas Especificag6es Técnicas e conforme declaragaéo prestada para atendimento ao item 7.1.3 destas Especificagées.').
clause_of('c170_2026_et_00168','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',168,'9.7.5. Entregar documentagao comprobatoria da contratagao da garantia e da assisténcia técnica junto ao fabricante da solucao ofertada, pelo prazo previsto nestas Especificag6es Técnicas e conforme declaragaéo prestada para atendimento ao item 7.1.3 destas Especificagées.').
et_source_item('et_ocs_170_2026',168,'9.7.5').
et_source_location('et_ocs_170_2026',168,pages([32])).
et_specification('et_ocs_170_2026',168,'automated_tape_library','documented_item','9.7.5. Entregar documentagao comprobatoria da contratagao da garantia e da assisténcia técnica junto ao fabricante da solucao ofertada, pelo prazo previsto nestas Especificag6es Técnicas e conforme declaragaéo prestada para atendimento ao item 7.1.3 destas Especificagées.').
et_provenance('c170_2026_et_00168','et_ocs_170_2026',paragraphs([168])).
et_provenance_page('c170_2026_et_00168','et_ocs_170_2026',pages([32])).
et_clause_scope('c170_2026_et_00168','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00169','ET 9.7.5','A CONTRATADA devera concluir a prestagao do Servico de Instalagao da Solucao, conforme previsto no item 11 destas especificagées, em até 30 (trinta) dias corridos, contados a partir da solicitagao formal do BNDES que podera ser realizada em até 30 (dias) corridos da data de emissao do “Termo de Recebimento Provisorio” (ver item 10.1.1).').
clause_of('c170_2026_et_00169','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',169,'A CONTRATADA devera concluir a prestagao do Servico de Instalagao da Solucao, conforme previsto no item 11 destas especificagées, em até 30 (trinta) dias corridos, contados a partir da solicitagao formal do BNDES que podera ser realizada em até 30 (dias) corridos da data de emissao do “Termo de Recebimento Provisorio” (ver item 10.1.1).').
et_source_item('et_ocs_170_2026',169,'pagina_32').
et_source_location('et_ocs_170_2026',169,pages([32])).
et_specification('et_ocs_170_2026',169,'automated_tape_library','documented_item','A CONTRATADA devera concluir a prestagao do Servico de Instalagao da Solucao, conforme previsto no item 11 destas especificagées, em até 30 (trinta) dias corridos, contados a partir da solicitagao formal do BNDES que podera ser realizada em até 30 (dias) corridos da data de emissao do “Termo de Recebimento Provisorio” (ver item 10.1.1).').
et_provenance('c170_2026_et_00169','et_ocs_170_2026',paragraphs([169])).
et_provenance_page('c170_2026_et_00169','et_ocs_170_2026',pages([32])).
et_clause_scope('c170_2026_et_00169','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00170','ET 9.7.5','A CONTRATADA devera providenciar a substituigao proativa de qualquer um dos profissionais envolvidos com a instalagao e assisténcia técnica durante o periodo de testes, por outro profissional igualmente qualificado, por motivo de auséncia de qualquer natureza. A substituigao devera ocorrer em no maximo 24 horas do inicio da auséncia verificada.').
clause_of('c170_2026_et_00170','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',170,'A CONTRATADA devera providenciar a substituigao proativa de qualquer um dos profissionais envolvidos com a instalagao e assisténcia técnica durante o periodo de testes, por outro profissional igualmente qualificado, por motivo de auséncia de qualquer natureza. A substituigao devera ocorrer em no maximo 24 horas do inicio da auséncia verificada.').
et_source_item('et_ocs_170_2026',170,'pagina_32').
et_source_location('et_ocs_170_2026',170,pages([32])).
et_specification('et_ocs_170_2026',170,'automated_tape_library','documented_item','A CONTRATADA devera providenciar a substituigao proativa de qualquer um dos profissionais envolvidos com a instalagao e assisténcia técnica durante o periodo de testes, por outro profissional igualmente qualificado, por motivo de auséncia de qualquer natureza. A substituigao devera ocorrer em no maximo 24 horas do inicio da auséncia verificada.').
et_provenance('c170_2026_et_00170','et_ocs_170_2026',paragraphs([170])).
et_provenance_page('c170_2026_et_00170','et_ocs_170_2026',pages([32])).
et_clause_scope('c170_2026_et_00170','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00171','ET 10','10. CONDICGOES DE RECEBIMENTO E PAGAMENTO').
clause_of('c170_2026_et_00171','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',171,'10. CONDICGOES DE RECEBIMENTO E PAGAMENTO').
et_source_item('et_ocs_170_2026',171,'10').
et_source_location('et_ocs_170_2026',171,pages([32])).
et_specification('et_ocs_170_2026',171,'automated_tape_library','documented_item','10. CONDICGOES DE RECEBIMENTO E PAGAMENTO').
et_provenance('c170_2026_et_00171','et_ocs_170_2026',paragraphs([171])).
et_provenance_page('c170_2026_et_00171','et_ocs_170_2026',pages([32])).
et_clause_scope('c170_2026_et_00171','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00172','ET 10','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00172','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',172,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',172,'pagina_33').
et_source_location('et_ocs_170_2026',172,pages([33])).
et_specification('et_ocs_170_2026',172,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00172','et_ocs_170_2026',paragraphs([172])).
et_provenance_page('c170_2026_et_00172','et_ocs_170_2026',pages([33])).
et_clause_scope('c170_2026_et_00172','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00173','ET 10','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00173','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',173,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',173,'pagina_33').
et_source_location('et_ocs_170_2026',173,pages([33])).
et_specification('et_ocs_170_2026',173,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00173','et_ocs_170_2026',paragraphs([173])).
et_provenance_page('c170_2026_et_00173','et_ocs_170_2026',pages([33])).
et_clause_scope('c170_2026_et_00173','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00174','ET 10.1','10.1. Serao observados os seguintes procedimentos referentes ao recebimento e pagamento pelos produtos e servigos contratados:').
clause_of('c170_2026_et_00174','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',174,'10.1. Serao observados os seguintes procedimentos referentes ao recebimento e pagamento pelos produtos e servigos contratados:').
et_source_item('et_ocs_170_2026',174,'10.1').
et_source_location('et_ocs_170_2026',174,pages([33])).
et_specification('et_ocs_170_2026',174,'automated_tape_library','documented_item','10.1. Serao observados os seguintes procedimentos referentes ao recebimento e pagamento pelos produtos e servigos contratados:').
et_provenance('c170_2026_et_00174','et_ocs_170_2026',paragraphs([174])).
et_provenance_page('c170_2026_et_00174','et_ocs_170_2026',pages([33])).
et_clause_scope('c170_2026_et_00174','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00175','ET 10.1','10.1.1.Apds a conclusao da etapa descrita no item 9.7, sera emitido o “Termo de Recebimento Provisorio”, em até 5 (cinco) dias Uteis, pela Comissao de Recebimento de Materiais e Servigos.').
clause_of('c170_2026_et_00175','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',175,'10.1.1.Apds a conclusao da etapa descrita no item 9.7, sera emitido o “Termo de Recebimento Provisorio”, em até 5 (cinco) dias Uteis, pela Comissao de Recebimento de Materiais e Servigos.').
et_source_item('et_ocs_170_2026',175,'pagina_33').
et_source_location('et_ocs_170_2026',175,pages([33])).
et_specification('et_ocs_170_2026',175,'automated_tape_library','documented_item','10.1.1.Apds a conclusao da etapa descrita no item 9.7, sera emitido o “Termo de Recebimento Provisorio”, em até 5 (cinco) dias Uteis, pela Comissao de Recebimento de Materiais e Servigos.').
et_provenance('c170_2026_et_00175','et_ocs_170_2026',paragraphs([175])).
et_provenance_page('c170_2026_et_00175','et_ocs_170_2026',pages([33])).
et_clause_scope('c170_2026_et_00175','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00176','ET 10.1','10.1.2.Apds a conclusdo da etapa descrita no item 9.8 sera emitido o “Termo de Recebimento da Instalagao”, em até 5 (cinco) dias Uteis e sera pago o valor do Servigo de Instalacao (item 2 da Planilha de Formagao de Pregos).').
clause_of('c170_2026_et_00176','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',176,'10.1.2.Apds a conclusdo da etapa descrita no item 9.8 sera emitido o “Termo de Recebimento da Instalagao”, em até 5 (cinco) dias Uteis e sera pago o valor do Servigo de Instalacao (item 2 da Planilha de Formagao de Pregos).').
et_source_item('et_ocs_170_2026',176,'pagina_33').
et_source_location('et_ocs_170_2026',176,pages([33])).
et_specification('et_ocs_170_2026',176,'automated_tape_library','documented_item','10.1.2.Apds a conclusdo da etapa descrita no item 9.8 sera emitido o “Termo de Recebimento da Instalagao”, em até 5 (cinco) dias Uteis e sera pago o valor do Servigo de Instalacao (item 2 da Planilha de Formagao de Pregos).').
et_provenance('c170_2026_et_00176','et_ocs_170_2026',paragraphs([176])).
et_provenance_page('c170_2026_et_00176','et_ocs_170_2026',pages([33])).
et_clause_scope('c170_2026_et_00176','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00177','ET 10.1','10.1.3.A partir da data de emissao do “Termo de Recebimento da Instalagao” a Comissao de Recebimento de Materiais e Servicos realizara os testes das funcionalidades implementadas com a configuragao dos equipamentos, devendo os testes serem concluidos em até 30 (trinta) dias corridos.').
clause_of('c170_2026_et_00177','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',177,'10.1.3.A partir da data de emissao do “Termo de Recebimento da Instalagao” a Comissao de Recebimento de Materiais e Servicos realizara os testes das funcionalidades implementadas com a configuragao dos equipamentos, devendo os testes serem concluidos em até 30 (trinta) dias corridos.').
et_source_item('et_ocs_170_2026',177,'pagina_33').
et_source_location('et_ocs_170_2026',177,pages([33])).
et_specification('et_ocs_170_2026',177,'automated_tape_library','documented_item','10.1.3.A partir da data de emissao do “Termo de Recebimento da Instalagao” a Comissao de Recebimento de Materiais e Servicos realizara os testes das funcionalidades implementadas com a configuragao dos equipamentos, devendo os testes serem concluidos em até 30 (trinta) dias corridos.').
et_provenance('c170_2026_et_00177','et_ocs_170_2026',paragraphs([177])).
et_provenance_page('c170_2026_et_00177','et_ocs_170_2026',pages([33])).
et_clause_scope('c170_2026_et_00177','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00178','ET 10.1.4','10.1.4. Uma vez aprovados os testes de funcionalidade pela Comissao de Recebimento de Materiais e Servicgos sera emitido o “Termo de Recebimento Definitivo” e pago o valor do fornecimento referente aos equipamentos e software da solugao ofertada (item 1 da Planilha de Formagao de Pregos).').
clause_of('c170_2026_et_00178','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',178,'10.1.4. Uma vez aprovados os testes de funcionalidade pela Comissao de Recebimento de Materiais e Servicgos sera emitido o “Termo de Recebimento Definitivo” e pago o valor do fornecimento referente aos equipamentos e software da solugao ofertada (item 1 da Planilha de Formagao de Pregos).').
et_source_item('et_ocs_170_2026',178,'10.1.4').
et_source_location('et_ocs_170_2026',178,pages([33])).
et_specification('et_ocs_170_2026',178,'automated_tape_library','documented_item','10.1.4. Uma vez aprovados os testes de funcionalidade pela Comissao de Recebimento de Materiais e Servicgos sera emitido o “Termo de Recebimento Definitivo” e pago o valor do fornecimento referente aos equipamentos e software da solugao ofertada (item 1 da Planilha de Formagao de Pregos).').
et_provenance('c170_2026_et_00178','et_ocs_170_2026',paragraphs([178])).
et_provenance_page('c170_2026_et_00178','et_ocs_170_2026',pages([33])).
et_clause_scope('c170_2026_et_00178','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00179','ET 10.1.5','10.1.5. A CONTRATADA devera solucionar, a partir da comunicagao formal do BNDES, quaisquer problemas detectados pela Comissao de Recebimento de Materiais e Servicgos, referentes ao funcionamento e as funcionalidades implementadas com a configuragao dos equipamentos, sem que isto venha a justificar qualquer dilagao nos prazos, aumento dos custos previstos e alteracao dos compromissos assumidos junto ao BNDES.').
clause_of('c170_2026_et_00179','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',179,'10.1.5. A CONTRATADA devera solucionar, a partir da comunicagao formal do BNDES, quaisquer problemas detectados pela Comissao de Recebimento de Materiais e Servicgos, referentes ao funcionamento e as funcionalidades implementadas com a configuragao dos equipamentos, sem que isto venha a justificar qualquer dilagao nos prazos, aumento dos custos previstos e alteracao dos compromissos assumidos junto ao BNDES.').
et_source_item('et_ocs_170_2026',179,'10.1.5').
et_source_location('et_ocs_170_2026',179,pages([33])).
et_specification('et_ocs_170_2026',179,'automated_tape_library','documented_item','10.1.5. A CONTRATADA devera solucionar, a partir da comunicagao formal do BNDES, quaisquer problemas detectados pela Comissao de Recebimento de Materiais e Servicgos, referentes ao funcionamento e as funcionalidades implementadas com a configuragao dos equipamentos, sem que isto venha a justificar qualquer dilagao nos prazos, aumento dos custos previstos e alteracao dos compromissos assumidos junto ao BNDES.').
et_provenance('c170_2026_et_00179','et_ocs_170_2026',paragraphs([179])).
et_provenance_page('c170_2026_et_00179','et_ocs_170_2026',pages([33])).
et_clause_scope('c170_2026_et_00179','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00180','ET 10.2','10.2. Serao observados os seguintes procedimentos relativos ao Servigo de Assisténcia Técnica (item 4 da Planilha de Formacao de Pregos):').
clause_of('c170_2026_et_00180','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',180,'10.2. Serao observados os seguintes procedimentos relativos ao Servigo de Assisténcia Técnica (item 4 da Planilha de Formacao de Pregos):').
et_source_item('et_ocs_170_2026',180,'10.2').
et_source_location('et_ocs_170_2026',180,pages([33])).
et_specification('et_ocs_170_2026',180,'automated_tape_library','documented_item','10.2. Serao observados os seguintes procedimentos relativos ao Servigo de Assisténcia Técnica (item 4 da Planilha de Formacao de Pregos):').
et_provenance('c170_2026_et_00180','et_ocs_170_2026',paragraphs([180])).
et_provenance_page('c170_2026_et_00180','et_ocs_170_2026',pages([33])).
et_clause_scope('c170_2026_et_00180','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00181','ET 10.2.1.0','10.2.1.0 inicio da prestagao do servigo de assisténcia técnica, a ser prestado pela CONTRATADA, de acordo com as caracteristicas e prazos descritos no item 12, e, consequentemente, a contagem da vigéncia contratual e do prazo para fins de pagamento, coincidiraé com a data de emissao do respectivo “"Termo de Recebimento da Instalagao” (item 10.1.2)').
clause_of('c170_2026_et_00181','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',181,'10.2.1.0 inicio da prestagao do servigo de assisténcia técnica, a ser prestado pela CONTRATADA, de acordo com as caracteristicas e prazos descritos no item 12, e, consequentemente, a contagem da vigéncia contratual e do prazo para fins de pagamento, coincidiraé com a data de emissao do respectivo “"Termo de Recebimento da Instalagao” (item 10.1.2)').
et_source_item('et_ocs_170_2026',181,'10.2.1.0').
et_source_location('et_ocs_170_2026',181,pages([33])).
et_specification('et_ocs_170_2026',181,'automated_tape_library','documented_item','10.2.1.0 inicio da prestagao do servigo de assisténcia técnica, a ser prestado pela CONTRATADA, de acordo com as caracteristicas e prazos descritos no item 12, e, consequentemente, a contagem da vigéncia contratual e do prazo para fins de pagamento, coincidiraé com a data de emissao do respectivo “"Termo de Recebimento da Instalagao” (item 10.1.2)').
et_provenance('c170_2026_et_00181','et_ocs_170_2026',paragraphs([181])).
et_provenance_page('c170_2026_et_00181','et_ocs_170_2026',pages([33])).
et_clause_scope('c170_2026_et_00181','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00182','ET 10.2.2.0','10.2.2.0 prazo da prestagao do servico de assisténcia técnica sera de 60 (sessenta) meses, contados a partir da emissao do “Termo de Recebimento da Instalagao”.').
clause_of('c170_2026_et_00182','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',182,'10.2.2.0 prazo da prestagao do servico de assisténcia técnica sera de 60 (sessenta) meses, contados a partir da emissao do “Termo de Recebimento da Instalagao”.').
et_source_item('et_ocs_170_2026',182,'10.2.2.0').
et_source_location('et_ocs_170_2026',182,pages([33])).
et_specification('et_ocs_170_2026',182,'automated_tape_library','documented_item','10.2.2.0 prazo da prestagao do servico de assisténcia técnica sera de 60 (sessenta) meses, contados a partir da emissao do “Termo de Recebimento da Instalagao”.').
et_provenance('c170_2026_et_00182','et_ocs_170_2026',paragraphs([182])).
et_provenance_page('c170_2026_et_00182','et_ocs_170_2026',pages([33])).
et_clause_scope('c170_2026_et_00182','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00183','ET 10.2.2.0','10.2.3.O pagamento da assisténcia técnica sera efetuado em 5 (cinco) parcelas anuais conforme descrito a seguir:').
clause_of('c170_2026_et_00183','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',183,'10.2.3.O pagamento da assisténcia técnica sera efetuado em 5 (cinco) parcelas anuais conforme descrito a seguir:').
et_source_item('et_ocs_170_2026',183,'pagina_33').
et_source_location('et_ocs_170_2026',183,pages([33])).
et_specification('et_ocs_170_2026',183,'automated_tape_library','documented_item','10.2.3.O pagamento da assisténcia técnica sera efetuado em 5 (cinco) parcelas anuais conforme descrito a seguir:').
et_provenance('c170_2026_et_00183','et_ocs_170_2026',paragraphs([183])).
et_provenance_page('c170_2026_et_00183','et_ocs_170_2026',pages([33])).
et_clause_scope('c170_2026_et_00183','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00184','ET 10.2.3.1','10.2.3.1. Primeiro ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao nos 12 primeiros meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
clause_of('c170_2026_et_00184','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',184,'10.2.3.1. Primeiro ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao nos 12 primeiros meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
et_source_item('et_ocs_170_2026',184,'10.2.3.1').
et_source_location('et_ocs_170_2026',184,pages([33])).
et_specification('et_ocs_170_2026',184,'automated_tape_library','documented_item','10.2.3.1. Primeiro ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao nos 12 primeiros meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
et_provenance('c170_2026_et_00184','et_ocs_170_2026',paragraphs([184])).
et_provenance_page('c170_2026_et_00184','et_ocs_170_2026',pages([33])).
et_clause_scope('c170_2026_et_00184','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00185','ET 10.2.3.2','10.2.3.2. Segundo ano: Mediante comprovagao de que a contratada firmou o servigo junto a fabricante em favor do BNDES para prestagao do 13° ao 24° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
clause_of('c170_2026_et_00185','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',185,'10.2.3.2. Segundo ano: Mediante comprovagao de que a contratada firmou o servigo junto a fabricante em favor do BNDES para prestagao do 13° ao 24° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
et_source_item('et_ocs_170_2026',185,'10.2.3.2').
et_source_location('et_ocs_170_2026',185,pages([33])).
et_specification('et_ocs_170_2026',185,'automated_tape_library','documented_item','10.2.3.2. Segundo ano: Mediante comprovagao de que a contratada firmou o servigo junto a fabricante em favor do BNDES para prestagao do 13° ao 24° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
et_provenance('c170_2026_et_00185','et_ocs_170_2026',paragraphs([185])).
et_provenance_page('c170_2026_et_00185','et_ocs_170_2026',pages([33])).
et_clause_scope('c170_2026_et_00185','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00186','ET 10.2.3.2','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00186','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',186,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',186,'pagina_34').
et_source_location('et_ocs_170_2026',186,pages([34])).
et_specification('et_ocs_170_2026',186,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00186','et_ocs_170_2026',paragraphs([186])).
et_provenance_page('c170_2026_et_00186','et_ocs_170_2026',pages([34])).
et_clause_scope('c170_2026_et_00186','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00187','ET 10.2.3.2','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00187','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',187,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',187,'pagina_34').
et_source_location('et_ocs_170_2026',187,pages([34])).
et_specification('et_ocs_170_2026',187,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00187','et_ocs_170_2026',paragraphs([187])).
et_provenance_page('c170_2026_et_00187','et_ocs_170_2026',pages([34])).
et_clause_scope('c170_2026_et_00187','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00188','ET 10.2.3.3','10.2.3.3. Terceiro ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao do 25° ao 36° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
clause_of('c170_2026_et_00188','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',188,'10.2.3.3. Terceiro ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao do 25° ao 36° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
et_source_item('et_ocs_170_2026',188,'10.2.3.3').
et_source_location('et_ocs_170_2026',188,pages([34])).
et_specification('et_ocs_170_2026',188,'automated_tape_library','documented_item','10.2.3.3. Terceiro ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao do 25° ao 36° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
et_provenance('c170_2026_et_00188','et_ocs_170_2026',paragraphs([188])).
et_provenance_page('c170_2026_et_00188','et_ocs_170_2026',pages([34])).
et_clause_scope('c170_2026_et_00188','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00189','ET 10.2.3.4','10.2.3.4. Quarto ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao do 37° ao 48° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
clause_of('c170_2026_et_00189','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',189,'10.2.3.4. Quarto ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao do 37° ao 48° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
et_source_item('et_ocs_170_2026',189,'10.2.3.4').
et_source_location('et_ocs_170_2026',189,pages([34])).
et_specification('et_ocs_170_2026',189,'automated_tape_library','documented_item','10.2.3.4. Quarto ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao do 37° ao 48° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
et_provenance('c170_2026_et_00189','et_ocs_170_2026',paragraphs([189])).
et_provenance_page('c170_2026_et_00189','et_ocs_170_2026',pages([34])).
et_clause_scope('c170_2026_et_00189','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00190','ET 10.2.3.5','10.2.3.5. Quinto ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao do 49° ao 60° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
clause_of('c170_2026_et_00190','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',190,'10.2.3.5. Quinto ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao do 49° ao 60° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
et_source_item('et_ocs_170_2026',190,'10.2.3.5').
et_source_location('et_ocs_170_2026',190,pages([34])).
et_specification('et_ocs_170_2026',190,'automated_tape_library','documented_item','10.2.3.5. Quinto ano: Mediante comprovagao de que a contratada firmou o servico junto a fabricante em favor do BNDES para prestacao do 49° ao 60° meses de contrato, apds emissao de Termo de Recebimento emitido pelo BNDES;').
et_provenance('c170_2026_et_00190','et_ocs_170_2026',paragraphs([190])).
et_provenance_page('c170_2026_et_00190','et_ocs_170_2026',pages([34])).
et_clause_scope('c170_2026_et_00190','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00191','ET 10.2.4','10.2.4. Os pagamentos a serem efetuados em favor da CONTRATADA estarao sujeitos, no que couber, as retengdes de tributos, nos termos da legislagao tributaria e com base nas informagées prestadas pelo Contratada.').
clause_of('c170_2026_et_00191','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',191,'10.2.4. Os pagamentos a serem efetuados em favor da CONTRATADA estarao sujeitos, no que couber, as retengdes de tributos, nos termos da legislagao tributaria e com base nas informagées prestadas pelo Contratada.').
et_source_item('et_ocs_170_2026',191,'10.2.4').
et_source_location('et_ocs_170_2026',191,pages([34])).
et_specification('et_ocs_170_2026',191,'automated_tape_library','documented_item','10.2.4. Os pagamentos a serem efetuados em favor da CONTRATADA estarao sujeitos, no que couber, as retengdes de tributos, nos termos da legislagao tributaria e com base nas informagées prestadas pelo Contratada.').
et_provenance('c170_2026_et_00191','et_ocs_170_2026',paragraphs([191])).
et_provenance_page('c170_2026_et_00191','et_ocs_170_2026',pages([34])).
et_clause_scope('c170_2026_et_00191','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00192','ET 10.2.4','10.2.5.Além de outras hipdéteses previstas em lei ou no Contrato, o BNDES podera descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizagdes apuradas em processo administrativo, bem como qualquer obrigagado que decorra do descumprimento da legislagdo pela CONTRATADA.').
clause_of('c170_2026_et_00192','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',192,'10.2.5.Além de outras hipdéteses previstas em lei ou no Contrato, o BNDES podera descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizagdes apuradas em processo administrativo, bem como qualquer obrigagado que decorra do descumprimento da legislagdo pela CONTRATADA.').
et_source_item('et_ocs_170_2026',192,'pagina_34').
et_source_location('et_ocs_170_2026',192,pages([34])).
et_specification('et_ocs_170_2026',192,'automated_tape_library','documented_item','10.2.5.Além de outras hipdéteses previstas em lei ou no Contrato, o BNDES podera descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizagdes apuradas em processo administrativo, bem como qualquer obrigagado que decorra do descumprimento da legislagdo pela CONTRATADA.').
et_provenance('c170_2026_et_00192','et_ocs_170_2026',paragraphs([192])).
et_provenance_page('c170_2026_et_00192','et_ocs_170_2026',pages([34])).
et_clause_scope('c170_2026_et_00192','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00193','ET 10.2.6','10.2.6. O pagamento dos ajustes ou da multa estabelecida podera ser efetuado na fatura que corresponde a competéncia imediatamente posterior aquela da ocorréncia de violagao dos niveis de servico ou em faturas posteriores, a critério do BNDES, a excecao da cobran¢a referente a violagao ocorrida no Ultimo ano de vigéncia do Contrato de prestagao do servico, quando o desconto devera ser pago pela CONTRATADA por meio de ressarcimento financeiro.').
clause_of('c170_2026_et_00193','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',193,'10.2.6. O pagamento dos ajustes ou da multa estabelecida podera ser efetuado na fatura que corresponde a competéncia imediatamente posterior aquela da ocorréncia de violagao dos niveis de servico ou em faturas posteriores, a critério do BNDES, a excecao da cobran¢a referente a violagao ocorrida no Ultimo ano de vigéncia do Contrato de prestagao do servico, quando o desconto devera ser pago pela CONTRATADA por meio de ressarcimento financeiro.').
et_source_item('et_ocs_170_2026',193,'10.2.6').
et_source_location('et_ocs_170_2026',193,pages([34])).
et_specification('et_ocs_170_2026',193,'automated_tape_library','documented_item','10.2.6. O pagamento dos ajustes ou da multa estabelecida podera ser efetuado na fatura que corresponde a competéncia imediatamente posterior aquela da ocorréncia de violagao dos niveis de servico ou em faturas posteriores, a critério do BNDES, a excecao da cobran¢a referente a violagao ocorrida no Ultimo ano de vigéncia do Contrato de prestagao do servico, quando o desconto devera ser pago pela CONTRATADA por meio de ressarcimento financeiro.').
et_provenance('c170_2026_et_00193','et_ocs_170_2026',paragraphs([193])).
et_provenance_page('c170_2026_et_00193','et_ocs_170_2026',pages([34])).
et_clause_scope('c170_2026_et_00193','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00194','ET 10.2.7','10.2.7. As faturas serao analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisao, cabendo €a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou comprovar a ccorregao dos valores contestados pelo BNDES.').
clause_of('c170_2026_et_00194','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',194,'10.2.7. As faturas serao analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisao, cabendo €a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou comprovar a ccorregao dos valores contestados pelo BNDES.').
et_source_item('et_ocs_170_2026',194,'10.2.7').
et_source_location('et_ocs_170_2026',194,pages([34])).
et_specification('et_ocs_170_2026',194,'automated_tape_library','documented_item','10.2.7. As faturas serao analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisao, cabendo €a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou comprovar a ccorregao dos valores contestados pelo BNDES.').
et_provenance('c170_2026_et_00194','et_ocs_170_2026',paragraphs([194])).
et_provenance_page('c170_2026_et_00194','et_ocs_170_2026',pages([34])).
et_clause_scope('c170_2026_et_00194','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00195','ET 10.2.7','10.2.8.No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correcao dos valores, sera facultado ao Contratado emitir novo documento de cobranga com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c170_2026_et_00195','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',195,'10.2.8.No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correcao dos valores, sera facultado ao Contratado emitir novo documento de cobranga com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_170_2026',195,'pagina_34').
et_source_location('et_ocs_170_2026',195,pages([34])).
et_specification('et_ocs_170_2026',195,'automated_tape_library','documented_item','10.2.8.No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correcao dos valores, sera facultado ao Contratado emitir novo documento de cobranga com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_provenance('c170_2026_et_00195','et_ocs_170_2026',paragraphs([195])).
et_provenance_page('c170_2026_et_00195','et_ocs_170_2026',pages([34])).
et_clause_scope('c170_2026_et_00195','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00196','ET 11','11. SERVICO DE INSTALAGAO').
clause_of('c170_2026_et_00196','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',196,'11. SERVICO DE INSTALAGAO').
et_source_item('et_ocs_170_2026',196,'11').
et_source_location('et_ocs_170_2026',196,pages([34])).
et_specification('et_ocs_170_2026',196,'automated_tape_library','documented_item','11. SERVICO DE INSTALAGAO').
et_provenance('c170_2026_et_00196','et_ocs_170_2026',paragraphs([196])).
et_provenance_page('c170_2026_et_00196','et_ocs_170_2026',pages([34])).
et_clause_scope('c170_2026_et_00196','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00197','ET 11','A instalagao constitui-se na execugao de todas as atividades necessarias a colocagao do equipamento em funcionamento, obedecendo as caracteristicas técnicas especificadas e configuracgdes fornecidas pelo BNDES; englobam esta operac¢ao, entre outras atividades: a desembalagem do equipamento; a movimentagao e fixagao no local adequado; a ativagao e configuracao ldgica; as conexdes de rede solicitadas, atualizag6es de softwares recomendadas e os testes operacionais.').
clause_of('c170_2026_et_00197','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',197,'A instalagao constitui-se na execugao de todas as atividades necessarias a colocagao do equipamento em funcionamento, obedecendo as caracteristicas técnicas especificadas e configuracgdes fornecidas pelo BNDES; englobam esta operac¢ao, entre outras atividades: a desembalagem do equipamento; a movimentagao e fixagao no local adequado; a ativagao e configuracao ldgica; as conexdes de rede solicitadas, atualizag6es de softwares recomendadas e os testes operacionais.').
et_source_item('et_ocs_170_2026',197,'pagina_34').
et_source_location('et_ocs_170_2026',197,pages([34])).
et_specification('et_ocs_170_2026',197,'automated_tape_library','documented_item','A instalagao constitui-se na execugao de todas as atividades necessarias a colocagao do equipamento em funcionamento, obedecendo as caracteristicas técnicas especificadas e configuracgdes fornecidas pelo BNDES; englobam esta operac¢ao, entre outras atividades: a desembalagem do equipamento; a movimentagao e fixagao no local adequado; a ativagao e configuracao ldgica; as conexdes de rede solicitadas, atualizag6es de softwares recomendadas e os testes operacionais.').
et_provenance('c170_2026_et_00197','et_ocs_170_2026',paragraphs([197])).
et_provenance_page('c170_2026_et_00197','et_ocs_170_2026',pages([34])).
et_clause_scope('c170_2026_et_00197','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00198','ET 11','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00198','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',198,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',198,'pagina_35').
et_source_location('et_ocs_170_2026',198,pages([35])).
et_specification('et_ocs_170_2026',198,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00198','et_ocs_170_2026',paragraphs([198])).
et_provenance_page('c170_2026_et_00198','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00198','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00199','ET 11','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00199','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',199,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',199,'pagina_35').
et_source_location('et_ocs_170_2026',199,pages([35])).
et_specification('et_ocs_170_2026',199,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00199','et_ocs_170_2026',paragraphs([199])).
et_provenance_page('c170_2026_et_00199','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00199','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00200','ET 11.2','A CONTRATADA deve providenciar o transporte da solugaéo e de quaisquer componentes necessarios a sua instalagao, tal como bastidores, até as localidades dos CPDs do BNDES, que poderdo ser avaliados através de vistoria.').
clause_of('c170_2026_et_00200','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',200,'A CONTRATADA deve providenciar o transporte da solugaéo e de quaisquer componentes necessarios a sua instalagao, tal como bastidores, até as localidades dos CPDs do BNDES, que poderdo ser avaliados através de vistoria.').
et_source_item('et_ocs_170_2026',200,'11.2').
et_source_location('et_ocs_170_2026',200,pages([35])).
et_specification('et_ocs_170_2026',200,'automated_tape_library','documented_item','A CONTRATADA deve providenciar o transporte da solugaéo e de quaisquer componentes necessarios a sua instalagao, tal como bastidores, até as localidades dos CPDs do BNDES, que poderdo ser avaliados através de vistoria.').
et_provenance('c170_2026_et_00200','et_ocs_170_2026',paragraphs([200])).
et_provenance_page('c170_2026_et_00200','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00200','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00201','ET 11','A CONTRATADA devera se reunir com a equipe técnica do BNDES e elaborar um Plano de Instalagao, contendo as etapas, modelos, arquiteturas, funcionalidades e configuragdes do equipamento que serao implantadas durante a execugao dos servigos de instalagao e configuragao. Esse documento devera considerar os requisitos técnicos especificados nas segées anteriores, bem como devera conter, no minimo:').
clause_of('c170_2026_et_00201','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',201,'A CONTRATADA devera se reunir com a equipe técnica do BNDES e elaborar um Plano de Instalagao, contendo as etapas, modelos, arquiteturas, funcionalidades e configuragdes do equipamento que serao implantadas durante a execugao dos servigos de instalagao e configuragao. Esse documento devera considerar os requisitos técnicos especificados nas segées anteriores, bem como devera conter, no minimo:').
et_source_item('et_ocs_170_2026',201,'pagina_35').
et_source_location('et_ocs_170_2026',201,pages([35])).
et_specification('et_ocs_170_2026',201,'automated_tape_library','documented_item','A CONTRATADA devera se reunir com a equipe técnica do BNDES e elaborar um Plano de Instalagao, contendo as etapas, modelos, arquiteturas, funcionalidades e configuragdes do equipamento que serao implantadas durante a execugao dos servigos de instalagao e configuragao. Esse documento devera considerar os requisitos técnicos especificados nas segées anteriores, bem como devera conter, no minimo:').
et_provenance('c170_2026_et_00201','et_ocs_170_2026',paragraphs([201])).
et_provenance_page('c170_2026_et_00201','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00201','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00202','ET 11.3.1','11.3.1. Diagrama(s) que ilustre(m) a topologia recomendada das ligagdes da solugao com os comutadores da rede LAN;').
clause_of('c170_2026_et_00202','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',202,'11.3.1. Diagrama(s) que ilustre(m) a topologia recomendada das ligagdes da solugao com os comutadores da rede LAN;').
et_source_item('et_ocs_170_2026',202,'11.3.1').
et_source_location('et_ocs_170_2026',202,pages([35])).
et_specification('et_ocs_170_2026',202,'automated_tape_library','documented_item','11.3.1. Diagrama(s) que ilustre(m) a topologia recomendada das ligagdes da solugao com os comutadores da rede LAN;').
et_provenance('c170_2026_et_00202','et_ocs_170_2026',paragraphs([202])).
et_provenance_page('c170_2026_et_00202','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00202','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00203','ET 11.3.2','11.3.2. Lista de todos os equipamentos, componentes, pegas, acessorios, softwares e demais itens fornecidos com: quantidade, identificagao (part-number) e descrigao.').
clause_of('c170_2026_et_00203','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',203,'11.3.2. Lista de todos os equipamentos, componentes, pegas, acessorios, softwares e demais itens fornecidos com: quantidade, identificagao (part-number) e descrigao.').
et_source_item('et_ocs_170_2026',203,'11.3.2').
et_source_location('et_ocs_170_2026',203,pages([35])).
et_specification('et_ocs_170_2026',203,'automated_tape_library','documented_item','11.3.2. Lista de todos os equipamentos, componentes, pegas, acessorios, softwares e demais itens fornecidos com: quantidade, identificagao (part-number) e descrigao.').
et_provenance('c170_2026_et_00203','et_ocs_170_2026',paragraphs([203])).
et_provenance_page('c170_2026_et_00203','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00203','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00204','ET 11.4','A instalagao devera contemplar a movimentagao dos componentes fisicos da solugao (equipamentos), desde os locais de armazenamento até o local definitivo dentro das instalagdes dos CPDs do BNDES. A CONTRATADA devera providenciar a protecao adequada para 0 piso elevado em toda a extensao do deslocamento.').
clause_of('c170_2026_et_00204','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',204,'A instalagao devera contemplar a movimentagao dos componentes fisicos da solugao (equipamentos), desde os locais de armazenamento até o local definitivo dentro das instalagdes dos CPDs do BNDES. A CONTRATADA devera providenciar a protecao adequada para 0 piso elevado em toda a extensao do deslocamento.').
et_source_item('et_ocs_170_2026',204,'11.4').
et_source_location('et_ocs_170_2026',204,pages([35])).
et_specification('et_ocs_170_2026',204,'automated_tape_library','documented_item','A instalagao devera contemplar a movimentagao dos componentes fisicos da solugao (equipamentos), desde os locais de armazenamento até o local definitivo dentro das instalagdes dos CPDs do BNDES. A CONTRATADA devera providenciar a protecao adequada para 0 piso elevado em toda a extensao do deslocamento.').
et_provenance('c170_2026_et_00204','et_ocs_170_2026',paragraphs([204])).
et_provenance_page('c170_2026_et_00204','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00204','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00205','ET 11.3.2','A instalagao devera contemplar a verificagao da infraestrutura elétrica e ldgica existentes nos locais de instalagao.').
clause_of('c170_2026_et_00205','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',205,'A instalagao devera contemplar a verificagao da infraestrutura elétrica e ldgica existentes nos locais de instalagao.').
et_source_item('et_ocs_170_2026',205,'pagina_35').
et_source_location('et_ocs_170_2026',205,pages([35])).
et_specification('et_ocs_170_2026',205,'automated_tape_library','documented_item','A instalagao devera contemplar a verificagao da infraestrutura elétrica e ldgica existentes nos locais de instalagao.').
et_provenance('c170_2026_et_00205','et_ocs_170_2026',paragraphs([205])).
et_provenance_page('c170_2026_et_00205','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00205','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00206','ET 11.6','A instalagao devera ser realizada por pessoal técnico especializado da CONTRATADA.').
clause_of('c170_2026_et_00206','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',206,'A instalagao devera ser realizada por pessoal técnico especializado da CONTRATADA.').
et_source_item('et_ocs_170_2026',206,'11.6').
et_source_location('et_ocs_170_2026',206,pages([35])).
et_specification('et_ocs_170_2026',206,'automated_tape_library','documented_item','A instalagao devera ser realizada por pessoal técnico especializado da CONTRATADA.').
et_provenance('c170_2026_et_00206','et_ocs_170_2026',paragraphs([206])).
et_provenance_page('c170_2026_et_00206','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00206','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00207','ET 11.3.2','Todo o processo de instalagao devera ser acompanhado pelos técnicos do BNDES e a CONTRATADA devera, neste momento, repassar os conhecimentos de todos os componentes operacionais instalados.').
clause_of('c170_2026_et_00207','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',207,'Todo o processo de instalagao devera ser acompanhado pelos técnicos do BNDES e a CONTRATADA devera, neste momento, repassar os conhecimentos de todos os componentes operacionais instalados.').
et_source_item('et_ocs_170_2026',207,'pagina_35').
et_source_location('et_ocs_170_2026',207,pages([35])).
et_specification('et_ocs_170_2026',207,'automated_tape_library','documented_item','Todo o processo de instalagao devera ser acompanhado pelos técnicos do BNDES e a CONTRATADA devera, neste momento, repassar os conhecimentos de todos os componentes operacionais instalados.').
et_provenance('c170_2026_et_00207','et_ocs_170_2026',paragraphs([207])).
et_provenance_page('c170_2026_et_00207','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00207','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00208','ET 11.8','A instalagao devera contemplar todo o hardware da solugao. Todos os cabos de rede, fibras dticas, organizadores de cabos necessdarios para a interconexao dos equipamentos fornecidos com a rede do BNDES, além do que previsto nesta especificagao como responsabilidade do BNDES deverao ser fornecidos pela CONTRATADA.').
clause_of('c170_2026_et_00208','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',208,'A instalagao devera contemplar todo o hardware da solugao. Todos os cabos de rede, fibras dticas, organizadores de cabos necessdarios para a interconexao dos equipamentos fornecidos com a rede do BNDES, além do que previsto nesta especificagao como responsabilidade do BNDES deverao ser fornecidos pela CONTRATADA.').
et_source_item('et_ocs_170_2026',208,'11.8').
et_source_location('et_ocs_170_2026',208,pages([35])).
et_specification('et_ocs_170_2026',208,'automated_tape_library','documented_item','A instalagao devera contemplar todo o hardware da solugao. Todos os cabos de rede, fibras dticas, organizadores de cabos necessdarios para a interconexao dos equipamentos fornecidos com a rede do BNDES, além do que previsto nesta especificagao como responsabilidade do BNDES deverao ser fornecidos pela CONTRATADA.').
et_provenance('c170_2026_et_00208','et_ocs_170_2026',paragraphs([208])).
et_provenance_page('c170_2026_et_00208','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00208','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00209','ET 11.3.2','11.8.1.Estes cabeamentos deverao atender as normas TIA/EIA 568 e 569 aplicaveis e deverao ser certificados com emissao dos respectivos relatérios comprobatorios.').
clause_of('c170_2026_et_00209','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',209,'11.8.1.Estes cabeamentos deverao atender as normas TIA/EIA 568 e 569 aplicaveis e deverao ser certificados com emissao dos respectivos relatérios comprobatorios.').
et_source_item('et_ocs_170_2026',209,'pagina_35').
et_source_location('et_ocs_170_2026',209,pages([35])).
et_specification('et_ocs_170_2026',209,'automated_tape_library','documented_item','11.8.1.Estes cabeamentos deverao atender as normas TIA/EIA 568 e 569 aplicaveis e deverao ser certificados com emissao dos respectivos relatérios comprobatorios.').
et_provenance('c170_2026_et_00209','et_ocs_170_2026',paragraphs([209])).
et_provenance_page('c170_2026_et_00209','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00209','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00210','ET 11.3.2','A instalagao dos equipamentos e componentes de cada solugao devera levar em consideragao o ambiente e instalagdes existentes (espago fisico, sistema de refrigeragao e de fornecimento de energia elétrica, dutos, eletrocalhas, entre outros elementos). Os componentes fornecidos (equipamentos e acessdrios) deverao proporcionar condigées ideais de funcionamento no que diz respeito a disposicao fisica, evitando problemas de refrigeragao e de acesso fisico aos equipamentos.').
clause_of('c170_2026_et_00210','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',210,'A instalagao dos equipamentos e componentes de cada solugao devera levar em consideragao o ambiente e instalagdes existentes (espago fisico, sistema de refrigeragao e de fornecimento de energia elétrica, dutos, eletrocalhas, entre outros elementos). Os componentes fornecidos (equipamentos e acessdrios) deverao proporcionar condigées ideais de funcionamento no que diz respeito a disposicao fisica, evitando problemas de refrigeragao e de acesso fisico aos equipamentos.').
et_source_item('et_ocs_170_2026',210,'pagina_35').
et_source_location('et_ocs_170_2026',210,pages([35])).
et_specification('et_ocs_170_2026',210,'automated_tape_library','documented_item','A instalagao dos equipamentos e componentes de cada solugao devera levar em consideragao o ambiente e instalagdes existentes (espago fisico, sistema de refrigeragao e de fornecimento de energia elétrica, dutos, eletrocalhas, entre outros elementos). Os componentes fornecidos (equipamentos e acessdrios) deverao proporcionar condigées ideais de funcionamento no que diz respeito a disposicao fisica, evitando problemas de refrigeragao e de acesso fisico aos equipamentos.').
et_provenance('c170_2026_et_00210','et_ocs_170_2026',paragraphs([210])).
et_provenance_page('c170_2026_et_00210','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00210','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00211','ET 11.3.2','As instalagdes elétricas deverao atender as normas NBR aplicaveis. Os equipamentos deverao ser compativeis com os padrées de tomadas elétricas ja instaladas nos Data Centers do BNDES. Eventuais adaptagdes em plugues ou cabos existentes nos locais de instalagao serao de responsabilidade da CONTRATADA, sem onus para o BNDES.').
clause_of('c170_2026_et_00211','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',211,'As instalagdes elétricas deverao atender as normas NBR aplicaveis. Os equipamentos deverao ser compativeis com os padrées de tomadas elétricas ja instaladas nos Data Centers do BNDES. Eventuais adaptagdes em plugues ou cabos existentes nos locais de instalagao serao de responsabilidade da CONTRATADA, sem onus para o BNDES.').
et_source_item('et_ocs_170_2026',211,'pagina_35').
et_source_location('et_ocs_170_2026',211,pages([35])).
et_specification('et_ocs_170_2026',211,'automated_tape_library','documented_item','As instalagdes elétricas deverao atender as normas NBR aplicaveis. Os equipamentos deverao ser compativeis com os padrées de tomadas elétricas ja instaladas nos Data Centers do BNDES. Eventuais adaptagdes em plugues ou cabos existentes nos locais de instalagao serao de responsabilidade da CONTRATADA, sem onus para o BNDES.').
et_provenance('c170_2026_et_00211','et_ocs_170_2026',paragraphs([211])).
et_provenance_page('c170_2026_et_00211','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00211','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00212','ET 11.3.2','A CONTRATADA devera fornecer conjuntos de plugues méveis positivo (macho) e plugues méveis negativo (fémea tipo acoplamento), ambos com grau de protegao IP- 67, no Data Center Principal e no Data Center Alternativo.').
clause_of('c170_2026_et_00212','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',212,'A CONTRATADA devera fornecer conjuntos de plugues méveis positivo (macho) e plugues méveis negativo (fémea tipo acoplamento), ambos com grau de protegao IP- 67, no Data Center Principal e no Data Center Alternativo.').
et_source_item('et_ocs_170_2026',212,'pagina_35').
et_source_location('et_ocs_170_2026',212,pages([35])).
et_specification('et_ocs_170_2026',212,'automated_tape_library','documented_item','A CONTRATADA devera fornecer conjuntos de plugues méveis positivo (macho) e plugues méveis negativo (fémea tipo acoplamento), ambos com grau de protegao IP- 67, no Data Center Principal e no Data Center Alternativo.').
et_provenance('c170_2026_et_00212','et_ocs_170_2026',paragraphs([212])).
et_provenance_page('c170_2026_et_00212','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_et_00212','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00213','ET 11.3.2','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00213','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',213,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',213,'pagina_36').
et_source_location('et_ocs_170_2026',213,pages([36])).
et_specification('et_ocs_170_2026',213,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00213','et_ocs_170_2026',paragraphs([213])).
et_provenance_page('c170_2026_et_00213','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00213','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00214','ET 11.3.2','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00214','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',214,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',214,'pagina_36').
et_source_location('et_ocs_170_2026',214,pages([36])).
et_specification('et_ocs_170_2026',214,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00214','et_ocs_170_2026',paragraphs([214])).
et_provenance_page('c170_2026_et_00214','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00214','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00215','ET 11.3.2','Todas as partes metalicas deverao ser corretamente aterradas.').
clause_of('c170_2026_et_00215','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',215,'Todas as partes metalicas deverao ser corretamente aterradas.').
et_source_item('et_ocs_170_2026',215,'pagina_36').
et_source_location('et_ocs_170_2026',215,pages([36])).
et_specification('et_ocs_170_2026',215,'automated_tape_library','documented_item','Todas as partes metalicas deverao ser corretamente aterradas.').
et_provenance('c170_2026_et_00215','et_ocs_170_2026',paragraphs([215])).
et_provenance_page('c170_2026_et_00215','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00215','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00216','ET 11.3.2','Apoés a instalagao do equipamento, alimentacao elétrica e conexdes com a rede de dados, nao podera haver cabos sem protecao mecanica, soltos, por cima do piso elevado ou que obstruam a frente ou visibilidade do equipamento instalado.').
clause_of('c170_2026_et_00216','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',216,'Apoés a instalagao do equipamento, alimentacao elétrica e conexdes com a rede de dados, nao podera haver cabos sem protecao mecanica, soltos, por cima do piso elevado ou que obstruam a frente ou visibilidade do equipamento instalado.').
et_source_item('et_ocs_170_2026',216,'pagina_36').
et_source_location('et_ocs_170_2026',216,pages([36])).
et_specification('et_ocs_170_2026',216,'automated_tape_library','documented_item','Apoés a instalagao do equipamento, alimentacao elétrica e conexdes com a rede de dados, nao podera haver cabos sem protecao mecanica, soltos, por cima do piso elevado ou que obstruam a frente ou visibilidade do equipamento instalado.').
et_provenance('c170_2026_et_00216','et_ocs_170_2026',paragraphs([216])).
et_provenance_page('c170_2026_et_00216','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00216','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00217','ET 11.3.2','Cabos de dados e de energia nao poderdao passar juntos, devendo existir uma distancia ou separagao fisica entre eles.').
clause_of('c170_2026_et_00217','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',217,'Cabos de dados e de energia nao poderdao passar juntos, devendo existir uma distancia ou separagao fisica entre eles.').
et_source_item('et_ocs_170_2026',217,'pagina_36').
et_source_location('et_ocs_170_2026',217,pages([36])).
et_specification('et_ocs_170_2026',217,'automated_tape_library','documented_item','Cabos de dados e de energia nao poderdao passar juntos, devendo existir uma distancia ou separagao fisica entre eles.').
et_provenance('c170_2026_et_00217','et_ocs_170_2026',paragraphs([217])).
et_provenance_page('c170_2026_et_00217','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00217','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00218','ET 11.3.2','Cabos ou outros dispositivos nao deverao ser instalados de maneira a obstruir a ventilagao de ar refrigerado e exaustao de ar quente dos equipamentos.').
clause_of('c170_2026_et_00218','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',218,'Cabos ou outros dispositivos nao deverao ser instalados de maneira a obstruir a ventilagao de ar refrigerado e exaustao de ar quente dos equipamentos.').
et_source_item('et_ocs_170_2026',218,'pagina_36').
et_source_location('et_ocs_170_2026',218,pages([36])).
et_specification('et_ocs_170_2026',218,'automated_tape_library','documented_item','Cabos ou outros dispositivos nao deverao ser instalados de maneira a obstruir a ventilagao de ar refrigerado e exaustao de ar quente dos equipamentos.').
et_provenance('c170_2026_et_00218','et_ocs_170_2026',paragraphs([218])).
et_provenance_page('c170_2026_et_00218','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00218','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00219','ET 11.3.2','O conjunto fisico devera apresentar uma correta disposigao de seus componentes, seguranga fisica e estabilidade estrutural, devendo permitir um facil acesso ao equipamento e dispositivos instalados.').
clause_of('c170_2026_et_00219','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',219,'O conjunto fisico devera apresentar uma correta disposigao de seus componentes, seguranga fisica e estabilidade estrutural, devendo permitir um facil acesso ao equipamento e dispositivos instalados.').
et_source_item('et_ocs_170_2026',219,'pagina_36').
et_source_location('et_ocs_170_2026',219,pages([36])).
et_specification('et_ocs_170_2026',219,'automated_tape_library','documented_item','O conjunto fisico devera apresentar uma correta disposigao de seus componentes, seguranga fisica e estabilidade estrutural, devendo permitir um facil acesso ao equipamento e dispositivos instalados.').
et_provenance('c170_2026_et_00219','et_ocs_170_2026',paragraphs([219])).
et_provenance_page('c170_2026_et_00219','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00219','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00220','ET 11.3.2','Todos os softwares de geréncia da solucao deverao ser instalados nos seus respectivos recursos de hardware e configurados para ativagao de suas licengas e funcionalidades.').
clause_of('c170_2026_et_00220','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',220,'Todos os softwares de geréncia da solucao deverao ser instalados nos seus respectivos recursos de hardware e configurados para ativagao de suas licengas e funcionalidades.').
et_source_item('et_ocs_170_2026',220,'pagina_36').
et_source_location('et_ocs_170_2026',220,pages([36])).
et_specification('et_ocs_170_2026',220,'automated_tape_library','documented_item','Todos os softwares de geréncia da solucao deverao ser instalados nos seus respectivos recursos de hardware e configurados para ativagao de suas licengas e funcionalidades.').
et_provenance('c170_2026_et_00220','et_ocs_170_2026',paragraphs([220])).
et_provenance_page('c170_2026_et_00220','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00220','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00221','ET 11.3.2','A CONTRATADA devera realizar todas as configuragées légicas planejadas para a solugao de forma a implantar a solugao com todas as funcionalidades especificadas e conforme a arquitetura planejada junto com a equipe do BNDES.').
clause_of('c170_2026_et_00221','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',221,'A CONTRATADA devera realizar todas as configuragées légicas planejadas para a solugao de forma a implantar a solugao com todas as funcionalidades especificadas e conforme a arquitetura planejada junto com a equipe do BNDES.').
et_source_item('et_ocs_170_2026',221,'pagina_36').
et_source_location('et_ocs_170_2026',221,pages([36])).
et_specification('et_ocs_170_2026',221,'automated_tape_library','documented_item','A CONTRATADA devera realizar todas as configuragées légicas planejadas para a solugao de forma a implantar a solugao com todas as funcionalidades especificadas e conforme a arquitetura planejada junto com a equipe do BNDES.').
et_provenance('c170_2026_et_00221','et_ocs_170_2026',paragraphs([221])).
et_provenance_page('c170_2026_et_00221','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00221','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00222','ET 11.3.2','Qualquer dano causado ao CPD ou aos equipamentos nele existentes, durante o transporte e a montagem das solugdes e de quaisquer componentes necessarios a sua instalagao (tal como bastidores), deve ser reparado pela CONTRATADA conforme recomendagao do fabricante ou representante autorizado.').
clause_of('c170_2026_et_00222','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',222,'Qualquer dano causado ao CPD ou aos equipamentos nele existentes, durante o transporte e a montagem das solugdes e de quaisquer componentes necessarios a sua instalagao (tal como bastidores), deve ser reparado pela CONTRATADA conforme recomendagao do fabricante ou representante autorizado.').
et_source_item('et_ocs_170_2026',222,'pagina_36').
et_source_location('et_ocs_170_2026',222,pages([36])).
et_specification('et_ocs_170_2026',222,'automated_tape_library','documented_item','Qualquer dano causado ao CPD ou aos equipamentos nele existentes, durante o transporte e a montagem das solugdes e de quaisquer componentes necessarios a sua instalagao (tal como bastidores), deve ser reparado pela CONTRATADA conforme recomendagao do fabricante ou representante autorizado.').
et_provenance('c170_2026_et_00222','et_ocs_170_2026',paragraphs([222])).
et_provenance_page('c170_2026_et_00222','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00222','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00223','ET 12','12. SERVICO DE ASSISTENCIA TECNICA').
clause_of('c170_2026_et_00223','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',223,'12. SERVICO DE ASSISTENCIA TECNICA').
et_source_item('et_ocs_170_2026',223,'12').
et_source_location('et_ocs_170_2026',223,pages([36])).
et_specification('et_ocs_170_2026',223,'automated_tape_library','documented_item','12. SERVICO DE ASSISTENCIA TECNICA').
et_provenance('c170_2026_et_00223','et_ocs_170_2026',paragraphs([223])).
et_provenance_page('c170_2026_et_00223','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00223','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00224','ET 12.1','12.1. A prestagao do servico de assisténcia técnica abrangera todos os componentes, de software e de hardware, fornecidos como parte da solugao do equipamento.').
clause_of('c170_2026_et_00224','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',224,'12.1. A prestagao do servico de assisténcia técnica abrangera todos os componentes, de software e de hardware, fornecidos como parte da solugao do equipamento.').
et_source_item('et_ocs_170_2026',224,'12.1').
et_source_location('et_ocs_170_2026',224,pages([36])).
et_specification('et_ocs_170_2026',224,'automated_tape_library','documented_item','12.1. A prestagao do servico de assisténcia técnica abrangera todos os componentes, de software e de hardware, fornecidos como parte da solugao do equipamento.').
et_provenance('c170_2026_et_00224','et_ocs_170_2026',paragraphs([224])).
et_provenance_page('c170_2026_et_00224','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00224','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00225','ET 12.2','12.2. Sao obrigagdes do servigo de assisténcia técnica:').
clause_of('c170_2026_et_00225','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',225,'12.2. Sao obrigagdes do servigo de assisténcia técnica:').
et_source_item('et_ocs_170_2026',225,'12.2').
et_source_location('et_ocs_170_2026',225,pages([36])).
et_specification('et_ocs_170_2026',225,'automated_tape_library','documented_item','12.2. Sao obrigagdes do servigo de assisténcia técnica:').
et_provenance('c170_2026_et_00225','et_ocs_170_2026',paragraphs([225])).
et_provenance_page('c170_2026_et_00225','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00225','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00226','ET 12.2.1','12.2.1. Comunicar ao BNDES através de e-mail a descoberta de problemas, bugs, ou limitagdes em qualquer componente da solugao.').
clause_of('c170_2026_et_00226','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',226,'12.2.1. Comunicar ao BNDES através de e-mail a descoberta de problemas, bugs, ou limitagdes em qualquer componente da solugao.').
et_source_item('et_ocs_170_2026',226,'12.2.1').
et_source_location('et_ocs_170_2026',226,pages([36])).
et_specification('et_ocs_170_2026',226,'automated_tape_library','documented_item','12.2.1. Comunicar ao BNDES através de e-mail a descoberta de problemas, bugs, ou limitagdes em qualquer componente da solugao.').
et_provenance('c170_2026_et_00226','et_ocs_170_2026',paragraphs([226])).
et_provenance_page('c170_2026_et_00226','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00226','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00227','ET 12.2.2','12.2.2. Disponibilizar e instalar todas as atualizagdes, correcdes (patches) e novas versdes de todos os firmwares que integrem a solucao ou outros softwares que somente possam ser instalados pelo fabricante.').
clause_of('c170_2026_et_00227','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',227,'12.2.2. Disponibilizar e instalar todas as atualizagdes, correcdes (patches) e novas versdes de todos os firmwares que integrem a solucao ou outros softwares que somente possam ser instalados pelo fabricante.').
et_source_item('et_ocs_170_2026',227,'12.2.2').
et_source_location('et_ocs_170_2026',227,pages([36])).
et_specification('et_ocs_170_2026',227,'automated_tape_library','documented_item','12.2.2. Disponibilizar e instalar todas as atualizagdes, correcdes (patches) e novas versdes de todos os firmwares que integrem a solucao ou outros softwares que somente possam ser instalados pelo fabricante.').
et_provenance('c170_2026_et_00227','et_ocs_170_2026',paragraphs([227])).
et_provenance_page('c170_2026_et_00227','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00227','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00228','ET 12.2.3','12.2.3. Disponibilizar todas as atualizagdes, corregdes (patches) e novas versdes de todos os softwares que integrem a solugao e que nao sao abrangidos pelo item').
clause_of('c170_2026_et_00228','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',228,'12.2.3. Disponibilizar todas as atualizagdes, corregdes (patches) e novas versdes de todos os softwares que integrem a solugao e que nao sao abrangidos pelo item').
et_source_item('et_ocs_170_2026',228,'12.2.3').
et_source_location('et_ocs_170_2026',228,pages([36])).
et_specification('et_ocs_170_2026',228,'automated_tape_library','documented_item','12.2.3. Disponibilizar todas as atualizagdes, corregdes (patches) e novas versdes de todos os softwares que integrem a solugao e que nao sao abrangidos pelo item').
et_provenance('c170_2026_et_00228','et_ocs_170_2026',paragraphs([228])).
et_provenance_page('c170_2026_et_00228','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00228','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00229','ET 12.2.4','12.2.4. Instalar os softwares abrangidos no item 12.2.3 caso o BNDES nao consiga realizar tal instalagao.').
clause_of('c170_2026_et_00229','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',229,'12.2.4. Instalar os softwares abrangidos no item 12.2.3 caso o BNDES nao consiga realizar tal instalagao.').
et_source_item('et_ocs_170_2026',229,'12.2.4').
et_source_location('et_ocs_170_2026',229,pages([36])).
et_specification('et_ocs_170_2026',229,'automated_tape_library','documented_item','12.2.4. Instalar os softwares abrangidos no item 12.2.3 caso o BNDES nao consiga realizar tal instalagao.').
et_provenance('c170_2026_et_00229','et_ocs_170_2026',paragraphs([229])).
et_provenance_page('c170_2026_et_00229','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00229','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00230','ET 12.2.5','12.2.5. Responder a duvidas e esclarecimentos relativos a utilizagao e configuragao das funcionalidades do ambiente, tanto dos hardwares quanto dos softwares fornecidos.').
clause_of('c170_2026_et_00230','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',230,'12.2.5. Responder a duvidas e esclarecimentos relativos a utilizagao e configuragao das funcionalidades do ambiente, tanto dos hardwares quanto dos softwares fornecidos.').
et_source_item('et_ocs_170_2026',230,'12.2.5').
et_source_location('et_ocs_170_2026',230,pages([36])).
et_specification('et_ocs_170_2026',230,'automated_tape_library','documented_item','12.2.5. Responder a duvidas e esclarecimentos relativos a utilizagao e configuragao das funcionalidades do ambiente, tanto dos hardwares quanto dos softwares fornecidos.').
et_provenance('c170_2026_et_00230','et_ocs_170_2026',paragraphs([230])).
et_provenance_page('c170_2026_et_00230','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_et_00230','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00231','ET 12.2.5','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00231','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',231,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',231,'pagina_37').
et_source_location('et_ocs_170_2026',231,pages([37])).
et_specification('et_ocs_170_2026',231,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00231','et_ocs_170_2026',paragraphs([231])).
et_provenance_page('c170_2026_et_00231','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00231','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00232','ET 12.2.5','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00232','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',232,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',232,'pagina_37').
et_source_location('et_ocs_170_2026',232,pages([37])).
et_specification('et_ocs_170_2026',232,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00232','et_ocs_170_2026',paragraphs([232])).
et_provenance_page('c170_2026_et_00232','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00232','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00233','ET 12.2.6','12.2.6. Resolver quaisquer problemas na solugao que limitem ou impecam o seu funcionamento.').
clause_of('c170_2026_et_00233','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',233,'12.2.6. Resolver quaisquer problemas na solugao que limitem ou impecam o seu funcionamento.').
et_source_item('et_ocs_170_2026',233,'12.2.6').
et_source_location('et_ocs_170_2026',233,pages([37])).
et_specification('et_ocs_170_2026',233,'automated_tape_library','documented_item','12.2.6. Resolver quaisquer problemas na solugao que limitem ou impecam o seu funcionamento.').
et_provenance('c170_2026_et_00233','et_ocs_170_2026',paragraphs([233])).
et_provenance_page('c170_2026_et_00233','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00233','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00234','ET 12.2.7','12.2.7. Instalar, atualizar e substituir pecas, componentes e softwares da solugao quando da constatacao de falhas ou defeitos nestes itens.').
clause_of('c170_2026_et_00234','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',234,'12.2.7. Instalar, atualizar e substituir pecas, componentes e softwares da solugao quando da constatacao de falhas ou defeitos nestes itens.').
et_source_item('et_ocs_170_2026',234,'12.2.7').
et_source_location('et_ocs_170_2026',234,pages([37])).
et_specification('et_ocs_170_2026',234,'automated_tape_library','documented_item','12.2.7. Instalar, atualizar e substituir pecas, componentes e softwares da solugao quando da constatacao de falhas ou defeitos nestes itens.').
et_provenance('c170_2026_et_00234','et_ocs_170_2026',paragraphs([234])).
et_provenance_page('c170_2026_et_00234','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00234','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00235','ET 12.2.8','12.2.8. Gerar, disponibilizar, atualizar e instalar modificagdes em arquivos de configuragao ou microcddigos do equipamento, quando necessario para implantagao de modificagées planejadas na solugao.').
clause_of('c170_2026_et_00235','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',235,'12.2.8. Gerar, disponibilizar, atualizar e instalar modificagdes em arquivos de configuragao ou microcddigos do equipamento, quando necessario para implantagao de modificagées planejadas na solugao.').
et_source_item('et_ocs_170_2026',235,'12.2.8').
et_source_location('et_ocs_170_2026',235,pages([37])).
et_specification('et_ocs_170_2026',235,'automated_tape_library','documented_item','12.2.8. Gerar, disponibilizar, atualizar e instalar modificagdes em arquivos de configuragao ou microcddigos do equipamento, quando necessario para implantagao de modificagées planejadas na solugao.').
et_provenance('c170_2026_et_00235','et_ocs_170_2026',paragraphs([235])).
et_provenance_page('c170_2026_et_00235','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00235','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00236','ET 12.2.9','12.2.9. Solucionar os chamados automaticos efetuados pelo equipamento, propondo a substituigdo de pecas, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha.').
clause_of('c170_2026_et_00236','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',236,'12.2.9. Solucionar os chamados automaticos efetuados pelo equipamento, propondo a substituigdo de pecas, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha.').
et_source_item('et_ocs_170_2026',236,'12.2.9').
et_source_location('et_ocs_170_2026',236,pages([37])).
et_specification('et_ocs_170_2026',236,'automated_tape_library','documented_item','12.2.9. Solucionar os chamados automaticos efetuados pelo equipamento, propondo a substituigdo de pecas, componentes e equipamentos que estejam defeituosos ou que apresentem risco de falha.').
et_provenance('c170_2026_et_00236','et_ocs_170_2026',paragraphs([236])).
et_provenance_page('c170_2026_et_00236','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00236','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00237','ET 12.2.10','12.2.10. Caso seja necessaria a substituigao do equipamento ou de algum de seus componentes, a CONTRATADA devera utilizar elementos de reposigao novos e originais, com caracteristicas iguais ou superiores, dentro do tempo de resposta estabelecido.').
clause_of('c170_2026_et_00237','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',237,'12.2.10. Caso seja necessaria a substituigao do equipamento ou de algum de seus componentes, a CONTRATADA devera utilizar elementos de reposigao novos e originais, com caracteristicas iguais ou superiores, dentro do tempo de resposta estabelecido.').
et_source_item('et_ocs_170_2026',237,'12.2.10').
et_source_location('et_ocs_170_2026',237,pages([37])).
et_specification('et_ocs_170_2026',237,'automated_tape_library','documented_item','12.2.10. Caso seja necessaria a substituigao do equipamento ou de algum de seus componentes, a CONTRATADA devera utilizar elementos de reposigao novos e originais, com caracteristicas iguais ou superiores, dentro do tempo de resposta estabelecido.').
et_provenance('c170_2026_et_00237','et_ocs_170_2026',paragraphs([237])).
et_provenance_page('c170_2026_et_00237','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00237','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00238','ET 12.2.10','O BNDES devera ser comunicado de cada lancamento de patch de corregao dos produtos.').
clause_of('c170_2026_et_00238','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',238,'O BNDES devera ser comunicado de cada lancamento de patch de corregao dos produtos.').
et_source_item('et_ocs_170_2026',238,'pagina_37').
et_source_location('et_ocs_170_2026',238,pages([37])).
et_specification('et_ocs_170_2026',238,'automated_tape_library','documented_item','O BNDES devera ser comunicado de cada lancamento de patch de corregao dos produtos.').
et_provenance('c170_2026_et_00238','et_ocs_170_2026',paragraphs([238])).
et_provenance_page('c170_2026_et_00238','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00238','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00239','ET 12.3.1','12.3.1. O BNDES devera ter como opc¢ao, executar ou nao as atualizagdes de softwares disponibilizadas.').
clause_of('c170_2026_et_00239','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',239,'12.3.1. O BNDES devera ter como opc¢ao, executar ou nao as atualizagdes de softwares disponibilizadas.').
et_source_item('et_ocs_170_2026',239,'12.3.1').
et_source_location('et_ocs_170_2026',239,pages([37])).
et_specification('et_ocs_170_2026',239,'automated_tape_library','documented_item','12.3.1. O BNDES devera ter como opc¢ao, executar ou nao as atualizagdes de softwares disponibilizadas.').
et_provenance('c170_2026_et_00239','et_ocs_170_2026',paragraphs([239])).
et_provenance_page('c170_2026_et_00239','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00239','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00240','ET 12.3.1','A cada langamento de nova versao ou release, a CONTRATADA entregara ao BNDES, num prazo maximo de 30 (trinta) dias corridos, endereco para download via Internet, contendo a nova versao ou release do produto atualizado, sem 6nus adicional para o BNDES.').
clause_of('c170_2026_et_00240','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',240,'A cada langamento de nova versao ou release, a CONTRATADA entregara ao BNDES, num prazo maximo de 30 (trinta) dias corridos, endereco para download via Internet, contendo a nova versao ou release do produto atualizado, sem 6nus adicional para o BNDES.').
et_source_item('et_ocs_170_2026',240,'pagina_37').
et_source_location('et_ocs_170_2026',240,pages([37])).
et_specification('et_ocs_170_2026',240,'automated_tape_library','documented_item','A cada langamento de nova versao ou release, a CONTRATADA entregara ao BNDES, num prazo maximo de 30 (trinta) dias corridos, endereco para download via Internet, contendo a nova versao ou release do produto atualizado, sem 6nus adicional para o BNDES.').
et_provenance('c170_2026_et_00240','et_ocs_170_2026',paragraphs([240])).
et_provenance_page('c170_2026_et_00240','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00240','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00241','ET 12.4.1','12.4.1. Cabera ao BNDES a decisao por migrar ou permanecer em determinada(s) versao(6es) de um ou mais dos softwares componentes da solugao.').
clause_of('c170_2026_et_00241','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',241,'12.4.1. Cabera ao BNDES a decisao por migrar ou permanecer em determinada(s) versao(6es) de um ou mais dos softwares componentes da solugao.').
et_source_item('et_ocs_170_2026',241,'12.4.1').
et_source_location('et_ocs_170_2026',241,pages([37])).
et_specification('et_ocs_170_2026',241,'automated_tape_library','documented_item','12.4.1. Cabera ao BNDES a decisao por migrar ou permanecer em determinada(s) versao(6es) de um ou mais dos softwares componentes da solugao.').
et_provenance('c170_2026_et_00241','et_ocs_170_2026',paragraphs([241])).
et_provenance_page('c170_2026_et_00241','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00241','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00242','ET 12.4.1','As midias entregues, caso estejam defeituosas, deverao ser substituidas em até 10 dias Uteis a partir da comunicagao do BNDES a CONTRATADA.').
clause_of('c170_2026_et_00242','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',242,'As midias entregues, caso estejam defeituosas, deverao ser substituidas em até 10 dias Uteis a partir da comunicagao do BNDES a CONTRATADA.').
et_source_item('et_ocs_170_2026',242,'pagina_37').
et_source_location('et_ocs_170_2026',242,pages([37])).
et_specification('et_ocs_170_2026',242,'automated_tape_library','documented_item','As midias entregues, caso estejam defeituosas, deverao ser substituidas em até 10 dias Uteis a partir da comunicagao do BNDES a CONTRATADA.').
et_provenance('c170_2026_et_00242','et_ocs_170_2026',paragraphs([242])).
et_provenance_page('c170_2026_et_00242','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00242','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00243','ET 12.4.1','O BNDES tera as licengas de uso dos softwares, por tempo indeterminado, na ultima versao disponivel ao final do prazo contratual da assisténcia técnica.').
clause_of('c170_2026_et_00243','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',243,'O BNDES tera as licengas de uso dos softwares, por tempo indeterminado, na ultima versao disponivel ao final do prazo contratual da assisténcia técnica.').
et_source_item('et_ocs_170_2026',243,'pagina_37').
et_source_location('et_ocs_170_2026',243,pages([37])).
et_specification('et_ocs_170_2026',243,'automated_tape_library','documented_item','O BNDES tera as licengas de uso dos softwares, por tempo indeterminado, na ultima versao disponivel ao final do prazo contratual da assisténcia técnica.').
et_provenance('c170_2026_et_00243','et_ocs_170_2026',paragraphs([243])).
et_provenance_page('c170_2026_et_00243','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00243','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00244','ET 12.4.1','O servigo de assisténcia técnica devera funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutengao, inclusive em feriados e fins de semana.').
clause_of('c170_2026_et_00244','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',244,'O servigo de assisténcia técnica devera funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutengao, inclusive em feriados e fins de semana.').
et_source_item('et_ocs_170_2026',244,'pagina_37').
et_source_location('et_ocs_170_2026',244,pages([37])).
et_specification('et_ocs_170_2026',244,'automated_tape_library','documented_item','O servigo de assisténcia técnica devera funcionar em regime de 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana (24 x 7) para chamadas de manutengao, inclusive em feriados e fins de semana.').
et_provenance('c170_2026_et_00244','et_ocs_170_2026',paragraphs([244])).
et_provenance_page('c170_2026_et_00244','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00244','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00245','ET 12.8','O servico de assisténcia técnica devera ser on site, ou seja, deve ser possivel que um técnico da CONTRATADA seja deslocado as dependéncias do BNDES descritas no item 2 a fim de resolver o problema dentro do maximo prazo estipulado no nivel minimo de servico do item 13, a qualquer hora do dia.').
clause_of('c170_2026_et_00245','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',245,'O servico de assisténcia técnica devera ser on site, ou seja, deve ser possivel que um técnico da CONTRATADA seja deslocado as dependéncias do BNDES descritas no item 2 a fim de resolver o problema dentro do maximo prazo estipulado no nivel minimo de servico do item 13, a qualquer hora do dia.').
et_source_item('et_ocs_170_2026',245,'12.8').
et_source_location('et_ocs_170_2026',245,pages([37])).
et_specification('et_ocs_170_2026',245,'automated_tape_library','documented_item','O servico de assisténcia técnica devera ser on site, ou seja, deve ser possivel que um técnico da CONTRATADA seja deslocado as dependéncias do BNDES descritas no item 2 a fim de resolver o problema dentro do maximo prazo estipulado no nivel minimo de servico do item 13, a qualquer hora do dia.').
et_provenance('c170_2026_et_00245','et_ocs_170_2026',paragraphs([245])).
et_provenance_page('c170_2026_et_00245','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00245','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00246','ET 12.4.1','O BNDES podera, durante a vigéncia do contrato, realizar a movimentacao da solugao, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2.2 e seus subitens, sem que com isso haja qualquer descontinuidade dos servigos de assisténcia técnica da solucao.').
clause_of('c170_2026_et_00246','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',246,'O BNDES podera, durante a vigéncia do contrato, realizar a movimentacao da solugao, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2.2 e seus subitens, sem que com isso haja qualquer descontinuidade dos servigos de assisténcia técnica da solucao.').
et_source_item('et_ocs_170_2026',246,'pagina_37').
et_source_location('et_ocs_170_2026',246,pages([37])).
et_specification('et_ocs_170_2026',246,'automated_tape_library','documented_item','O BNDES podera, durante a vigéncia do contrato, realizar a movimentacao da solugao, parcialmente ou em sua totalidade, para outra localidade conforme previsto no item 2.2 e seus subitens, sem que com isso haja qualquer descontinuidade dos servigos de assisténcia técnica da solucao.').
et_provenance('c170_2026_et_00246','et_ocs_170_2026',paragraphs([246])).
et_provenance_page('c170_2026_et_00246','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00246','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00247','ET 12.9.1','12.9.1. O procedimento de movimentagao nao esta abrangido pelo objeto desta licitagao.').
clause_of('c170_2026_et_00247','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',247,'12.9.1. O procedimento de movimentagao nao esta abrangido pelo objeto desta licitagao.').
et_source_item('et_ocs_170_2026',247,'12.9.1').
et_source_location('et_ocs_170_2026',247,pages([37])).
et_specification('et_ocs_170_2026',247,'automated_tape_library','documented_item','12.9.1. O procedimento de movimentagao nao esta abrangido pelo objeto desta licitagao.').
et_provenance('c170_2026_et_00247','et_ocs_170_2026',paragraphs([247])).
et_provenance_page('c170_2026_et_00247','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_et_00247','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00248','ET 12.9.1','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00248','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',248,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',248,'pagina_38').
et_source_location('et_ocs_170_2026',248,pages([38])).
et_specification('et_ocs_170_2026',248,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00248','et_ocs_170_2026',paragraphs([248])).
et_provenance_page('c170_2026_et_00248','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00248','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00249','ET 12.9.1','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00249','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',249,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',249,'pagina_38').
et_source_location('et_ocs_170_2026',249,pages([38])).
et_specification('et_ocs_170_2026',249,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00249','et_ocs_170_2026',paragraphs([249])).
et_provenance_page('c170_2026_et_00249','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00249','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00250','ET 12.9.2','12.9.2. O BNDES ira comunicar a movimentagao em questao a CONTRATADA com antecedéncia minima de 1 (uma) semana, a qual devera executar uma lista de verificagao das condigdes do equipamento antes e apds a movimentagao, de acordo com as recomendagées do fabricante, de forma a certificar sua integridade.').
clause_of('c170_2026_et_00250','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',250,'12.9.2. O BNDES ira comunicar a movimentagao em questao a CONTRATADA com antecedéncia minima de 1 (uma) semana, a qual devera executar uma lista de verificagao das condigdes do equipamento antes e apds a movimentagao, de acordo com as recomendagées do fabricante, de forma a certificar sua integridade.').
et_source_item('et_ocs_170_2026',250,'12.9.2').
et_source_location('et_ocs_170_2026',250,pages([38])).
et_specification('et_ocs_170_2026',250,'automated_tape_library','documented_item','12.9.2. O BNDES ira comunicar a movimentagao em questao a CONTRATADA com antecedéncia minima de 1 (uma) semana, a qual devera executar uma lista de verificagao das condigdes do equipamento antes e apds a movimentagao, de acordo com as recomendagées do fabricante, de forma a certificar sua integridade.').
et_provenance('c170_2026_et_00250','et_ocs_170_2026',paragraphs([250])).
et_provenance_page('c170_2026_et_00250','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00250','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00251','ET 12.9.3','12.9.3. O procedimento de desligamento ldgico e fisico antes da desmontagem e movimentagao e posterior ligamento apds a movimentagao e remontagem devera ser realizado pela CONTRATADA.').
clause_of('c170_2026_et_00251','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',251,'12.9.3. O procedimento de desligamento ldgico e fisico antes da desmontagem e movimentagao e posterior ligamento apds a movimentagao e remontagem devera ser realizado pela CONTRATADA.').
et_source_item('et_ocs_170_2026',251,'12.9.3').
et_source_location('et_ocs_170_2026',251,pages([38])).
et_specification('et_ocs_170_2026',251,'automated_tape_library','documented_item','12.9.3. O procedimento de desligamento ldgico e fisico antes da desmontagem e movimentagao e posterior ligamento apds a movimentagao e remontagem devera ser realizado pela CONTRATADA.').
et_provenance('c170_2026_et_00251','et_ocs_170_2026',paragraphs([251])).
et_provenance_page('c170_2026_et_00251','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00251','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00252','ET 12.9.4','12.9.4. Eventuais falhas apuradas na lista de verificagao, decorrentes da movimentagao do equipamento, serao tratadas pela empresa responsavel pelo processo de movimentagao.').
clause_of('c170_2026_et_00252','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',252,'12.9.4. Eventuais falhas apuradas na lista de verificagao, decorrentes da movimentagao do equipamento, serao tratadas pela empresa responsavel pelo processo de movimentagao.').
et_source_item('et_ocs_170_2026',252,'12.9.4').
et_source_location('et_ocs_170_2026',252,pages([38])).
et_specification('et_ocs_170_2026',252,'automated_tape_library','documented_item','12.9.4. Eventuais falhas apuradas na lista de verificagao, decorrentes da movimentagao do equipamento, serao tratadas pela empresa responsavel pelo processo de movimentagao.').
et_provenance('c170_2026_et_00252','et_ocs_170_2026',paragraphs([252])).
et_provenance_page('c170_2026_et_00252','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00252','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00253','ET 12.9.5','12.9.5. A empresa deve fornecer todas as informagées necessarias nas fases de execucgao da movimentagao (anterior, durante e posterior), com o intuito da preservacao do estado dos equipamentos e conforme se encontravam no Data Center de origem.').
clause_of('c170_2026_et_00253','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',253,'12.9.5. A empresa deve fornecer todas as informagées necessarias nas fases de execucgao da movimentagao (anterior, durante e posterior), com o intuito da preservacao do estado dos equipamentos e conforme se encontravam no Data Center de origem.').
et_source_item('et_ocs_170_2026',253,'12.9.5').
et_source_location('et_ocs_170_2026',253,pages([38])).
et_specification('et_ocs_170_2026',253,'automated_tape_library','documented_item','12.9.5. A empresa deve fornecer todas as informagées necessarias nas fases de execucgao da movimentagao (anterior, durante e posterior), com o intuito da preservacao do estado dos equipamentos e conforme se encontravam no Data Center de origem.').
et_provenance('c170_2026_et_00253','et_ocs_170_2026',paragraphs([253])).
et_provenance_page('c170_2026_et_00253','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00253','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00254','ET 12.10','12.10. ACONTRATADA devera fornecer lista de todos os dados necessarios para abertura de chamados técnicos, assim como um numero telefénico que permita ligagao local ou gratuito a partir do Rio de Janeiro, para a abertura dos chamados de assisténcia técnica.').
clause_of('c170_2026_et_00254','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',254,'12.10. ACONTRATADA devera fornecer lista de todos os dados necessarios para abertura de chamados técnicos, assim como um numero telefénico que permita ligagao local ou gratuito a partir do Rio de Janeiro, para a abertura dos chamados de assisténcia técnica.').
et_source_item('et_ocs_170_2026',254,'12.10').
et_source_location('et_ocs_170_2026',254,pages([38])).
et_specification('et_ocs_170_2026',254,'automated_tape_library','documented_item','12.10. ACONTRATADA devera fornecer lista de todos os dados necessarios para abertura de chamados técnicos, assim como um numero telefénico que permita ligagao local ou gratuito a partir do Rio de Janeiro, para a abertura dos chamados de assisténcia técnica.').
et_provenance('c170_2026_et_00254','et_ocs_170_2026',paragraphs([254])).
et_provenance_page('c170_2026_et_00254','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00254','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00255','ET 12.11','12.11. Todos os chamados abertos como parte desse servigo deverao ser registrados pela CONTRATADA € enviados mensalmente ao BNDES em uma planilha onde conste no minimo:').
clause_of('c170_2026_et_00255','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',255,'12.11. Todos os chamados abertos como parte desse servigo deverao ser registrados pela CONTRATADA € enviados mensalmente ao BNDES em uma planilha onde conste no minimo:').
et_source_item('et_ocs_170_2026',255,'12.11').
et_source_location('et_ocs_170_2026',255,pages([38])).
et_specification('et_ocs_170_2026',255,'automated_tape_library','documented_item','12.11. Todos os chamados abertos como parte desse servigo deverao ser registrados pela CONTRATADA € enviados mensalmente ao BNDES em uma planilha onde conste no minimo:').
et_provenance('c170_2026_et_00255','et_ocs_170_2026',paragraphs([255])).
et_provenance_page('c170_2026_et_00255','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00255','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00256','ET 12.11.1','12.11.1. Data e hora em que ocorreu o problema;').
clause_of('c170_2026_et_00256','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',256,'12.11.1. Data e hora em que ocorreu o problema;').
et_source_item('et_ocs_170_2026',256,'12.11.1').
et_source_location('et_ocs_170_2026',256,pages([38])).
et_specification('et_ocs_170_2026',256,'automated_tape_library','documented_item','12.11.1. Data e hora em que ocorreu o problema;').
et_provenance('c170_2026_et_00256','et_ocs_170_2026',paragraphs([256])).
et_provenance_page('c170_2026_et_00256','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00256','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00257','ET 12.11.2','12.11.2. Data e hora da abertura do chamado;').
clause_of('c170_2026_et_00257','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',257,'12.11.2. Data e hora da abertura do chamado;').
et_source_item('et_ocs_170_2026',257,'12.11.2').
et_source_location('et_ocs_170_2026',257,pages([38])).
et_specification('et_ocs_170_2026',257,'automated_tape_library','documented_item','12.11.2. Data e hora da abertura do chamado;').
et_provenance('c170_2026_et_00257','et_ocs_170_2026',paragraphs([257])).
et_provenance_page('c170_2026_et_00257','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00257','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00258','ET 12.11.3','12.11.3. Classificagao da gravidade do problema;').
clause_of('c170_2026_et_00258','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',258,'12.11.3. Classificagao da gravidade do problema;').
et_source_item('et_ocs_170_2026',258,'12.11.3').
et_source_location('et_ocs_170_2026',258,pages([38])).
et_specification('et_ocs_170_2026',258,'automated_tape_library','documented_item','12.11.3. Classificagao da gravidade do problema;').
et_provenance('c170_2026_et_00258','et_ocs_170_2026',paragraphs([258])).
et_provenance_page('c170_2026_et_00258','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00258','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00259','ET 12.11.4','12.11.4. Descrigao do problema;').
clause_of('c170_2026_et_00259','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',259,'12.11.4. Descrigao do problema;').
et_source_item('et_ocs_170_2026',259,'12.11.4').
et_source_location('et_ocs_170_2026',259,pages([38])).
et_specification('et_ocs_170_2026',259,'automated_tape_library','documented_item','12.11.4. Descrigao do problema;').
et_provenance('c170_2026_et_00259','et_ocs_170_2026',paragraphs([259])).
et_provenance_page('c170_2026_et_00259','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00259','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00260','ET 12.11.5','12.11.5. Componentes afetados (quantidade e descrigao);').
clause_of('c170_2026_et_00260','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',260,'12.11.5. Componentes afetados (quantidade e descrigao);').
et_source_item('et_ocs_170_2026',260,'12.11.5').
et_source_location('et_ocs_170_2026',260,pages([38])).
et_specification('et_ocs_170_2026',260,'automated_tape_library','documented_item','12.11.5. Componentes afetados (quantidade e descrigao);').
et_provenance('c170_2026_et_00260','et_ocs_170_2026',paragraphs([260])).
et_provenance_page('c170_2026_et_00260','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00260','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00261','ET 12.11.6','12.11.6. Componentes trocados, se houver (quantidade e descri¢ao);').
clause_of('c170_2026_et_00261','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',261,'12.11.6. Componentes trocados, se houver (quantidade e descri¢ao);').
et_source_item('et_ocs_170_2026',261,'12.11.6').
et_source_location('et_ocs_170_2026',261,pages([38])).
et_specification('et_ocs_170_2026',261,'automated_tape_library','documented_item','12.11.6. Componentes trocados, se houver (quantidade e descri¢ao);').
et_provenance('c170_2026_et_00261','et_ocs_170_2026',paragraphs([261])).
et_provenance_page('c170_2026_et_00261','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00261','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00262','ET 12.11.7','12.11.7. Data e hora da resolugao do problema (fechamento do chamado).').
clause_of('c170_2026_et_00262','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',262,'12.11.7. Data e hora da resolugao do problema (fechamento do chamado).').
et_source_item('et_ocs_170_2026',262,'12.11.7').
et_source_location('et_ocs_170_2026',262,pages([38])).
et_specification('et_ocs_170_2026',262,'automated_tape_library','documented_item','12.11.7. Data e hora da resolugao do problema (fechamento do chamado).').
et_provenance('c170_2026_et_00262','et_ocs_170_2026',paragraphs([262])).
et_provenance_page('c170_2026_et_00262','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00262','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00263','ET 12.12','12.12. Essa planilha sera validada pelo BNDES. Caso haja divergéncias, o BNDES ira notificar a CONTRATADA para retificar a planilha.').
clause_of('c170_2026_et_00263','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',263,'12.12. Essa planilha sera validada pelo BNDES. Caso haja divergéncias, o BNDES ira notificar a CONTRATADA para retificar a planilha.').
et_source_item('et_ocs_170_2026',263,'12.12').
et_source_location('et_ocs_170_2026',263,pages([38])).
et_specification('et_ocs_170_2026',263,'automated_tape_library','documented_item','12.12. Essa planilha sera validada pelo BNDES. Caso haja divergéncias, o BNDES ira notificar a CONTRATADA para retificar a planilha.').
et_provenance('c170_2026_et_00263','et_ocs_170_2026',paragraphs([263])).
et_provenance_page('c170_2026_et_00263','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00263','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00264','ET 12.13','12.13. Essa planilha sera utilizada para o acompanhamento dos niveis minimos de servico.').
clause_of('c170_2026_et_00264','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',264,'12.13. Essa planilha sera utilizada para o acompanhamento dos niveis minimos de servico.').
et_source_item('et_ocs_170_2026',264,'12.13').
et_source_location('et_ocs_170_2026',264,pages([38])).
et_specification('et_ocs_170_2026',264,'automated_tape_library','documented_item','12.13. Essa planilha sera utilizada para o acompanhamento dos niveis minimos de servico.').
et_provenance('c170_2026_et_00264','et_ocs_170_2026',paragraphs([264])).
et_provenance_page('c170_2026_et_00264','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00264','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00265','ET 12.14','12.14. O servigo de Assisténcia técnica também sera utilizado de forma automatizada com recurso de call-home, conforme detalhado nos itens a seguir.').
clause_of('c170_2026_et_00265','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',265,'12.14. O servigo de Assisténcia técnica também sera utilizado de forma automatizada com recurso de call-home, conforme detalhado nos itens a seguir.').
et_source_item('et_ocs_170_2026',265,'12.14').
et_source_location('et_ocs_170_2026',265,pages([38])).
et_specification('et_ocs_170_2026',265,'automated_tape_library','documented_item','12.14. O servigo de Assisténcia técnica também sera utilizado de forma automatizada com recurso de call-home, conforme detalhado nos itens a seguir.').
et_provenance('c170_2026_et_00265','et_ocs_170_2026',paragraphs([265])).
et_provenance_page('c170_2026_et_00265','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00265','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00266','ET 12.15','12.15. Devera ser disponibilizada a funcionalidade de acionamento automatico de assisténcia técnica (call home). Entende-se por solugao de call home a atuagao pré-ativa da equipe de assisténcia técnica em caso de falhas nas solugdes de armazenamento de dados. Esta atuagao engloba o envio de alertas de forma automatica e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificagao da assisténcia técnica para que a solugao seja providenciada.').
clause_of('c170_2026_et_00266','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',266,'12.15. Devera ser disponibilizada a funcionalidade de acionamento automatico de assisténcia técnica (call home). Entende-se por solugao de call home a atuagao pré-ativa da equipe de assisténcia técnica em caso de falhas nas solugdes de armazenamento de dados. Esta atuagao engloba o envio de alertas de forma automatica e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificagao da assisténcia técnica para que a solugao seja providenciada.').
et_source_item('et_ocs_170_2026',266,'12.15').
et_source_location('et_ocs_170_2026',266,pages([38])).
et_specification('et_ocs_170_2026',266,'automated_tape_library','documented_item','12.15. Devera ser disponibilizada a funcionalidade de acionamento automatico de assisténcia técnica (call home). Entende-se por solugao de call home a atuagao pré-ativa da equipe de assisténcia técnica em caso de falhas nas solugdes de armazenamento de dados. Esta atuagao engloba o envio de alertas de forma automatica e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificagao da assisténcia técnica para que a solugao seja providenciada.').
et_provenance('c170_2026_et_00266','et_ocs_170_2026',paragraphs([266])).
et_provenance_page('c170_2026_et_00266','et_ocs_170_2026',pages([38])).
et_clause_scope('c170_2026_et_00266','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00267','ET 12.15','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00267','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',267,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',267,'pagina_39').
et_source_location('et_ocs_170_2026',267,pages([39])).
et_specification('et_ocs_170_2026',267,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00267','et_ocs_170_2026',paragraphs([267])).
et_provenance_page('c170_2026_et_00267','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00267','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00268','ET 12.15','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00268','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',268,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',268,'pagina_39').
et_source_location('et_ocs_170_2026',268,pages([39])).
et_specification('et_ocs_170_2026',268,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00268','et_ocs_170_2026',paragraphs([268])).
et_provenance_page('c170_2026_et_00268','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00268','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00269','ET 12.15','Os chamados técnicos oriundos de acionamento automatico da assisténcia técnica deverao possuir um tempo de resolugao que garanta os niveis de servigo detalhados no item 13.').
clause_of('c170_2026_et_00269','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',269,'Os chamados técnicos oriundos de acionamento automatico da assisténcia técnica deverao possuir um tempo de resolugao que garanta os niveis de servigo detalhados no item 13.').
et_source_item('et_ocs_170_2026',269,'pagina_39').
et_source_location('et_ocs_170_2026',269,pages([39])).
et_specification('et_ocs_170_2026',269,'automated_tape_library','documented_item','Os chamados técnicos oriundos de acionamento automatico da assisténcia técnica deverao possuir um tempo de resolugao que garanta os niveis de servigo detalhados no item 13.').
et_provenance('c170_2026_et_00269','et_ocs_170_2026',paragraphs([269])).
et_provenance_page('c170_2026_et_00269','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00269','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00270','ET 12.17','A CONTRATADA sera responsavel pela atualizagao do software de gerenciamento e call home, durante o prazo de vigéncia do contrato.').
clause_of('c170_2026_et_00270','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',270,'A CONTRATADA sera responsavel pela atualizagao do software de gerenciamento e call home, durante o prazo de vigéncia do contrato.').
et_source_item('et_ocs_170_2026',270,'12.17').
et_source_location('et_ocs_170_2026',270,pages([39])).
et_specification('et_ocs_170_2026',270,'automated_tape_library','documented_item','A CONTRATADA sera responsavel pela atualizagao do software de gerenciamento e call home, durante o prazo de vigéncia do contrato.').
et_provenance('c170_2026_et_00270','et_ocs_170_2026',paragraphs([270])).
et_provenance_page('c170_2026_et_00270','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00270','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00271','ET 12.18','A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedéncia minima de 5 (cinco) dias Uteis, as seguintes agdes nos servidores em que sao executados os softwares de gerenciamento:').
clause_of('c170_2026_et_00271','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',271,'A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedéncia minima de 5 (cinco) dias Uteis, as seguintes agdes nos servidores em que sao executados os softwares de gerenciamento:').
et_source_item('et_ocs_170_2026',271,'12.18').
et_source_location('et_ocs_170_2026',271,pages([39])).
et_specification('et_ocs_170_2026',271,'automated_tape_library','documented_item','A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedéncia minima de 5 (cinco) dias Uteis, as seguintes agdes nos servidores em que sao executados os softwares de gerenciamento:').
et_provenance('c170_2026_et_00271','et_ocs_170_2026',paragraphs([271])).
et_provenance_page('c170_2026_et_00271','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00271','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00272','ET 12.18.1','12.18.1. Operacionalizagao da atualizagao do Sistema Operacional (aplicagao de “patches”) e dos demais softwares instalados;').
clause_of('c170_2026_et_00272','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',272,'12.18.1. Operacionalizagao da atualizagao do Sistema Operacional (aplicagao de “patches”) e dos demais softwares instalados;').
et_source_item('et_ocs_170_2026',272,'12.18.1').
et_source_location('et_ocs_170_2026',272,pages([39])).
et_specification('et_ocs_170_2026',272,'automated_tape_library','documented_item','12.18.1. Operacionalizagao da atualizagao do Sistema Operacional (aplicagao de “patches”) e dos demais softwares instalados;').
et_provenance('c170_2026_et_00272','et_ocs_170_2026',paragraphs([272])).
et_provenance_page('c170_2026_et_00272','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00272','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00273','ET 12.18.2','12.18.2. Verificagao e remogao de servicgos do Sistema Operacional desnecessarios para o call home;').
clause_of('c170_2026_et_00273','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',273,'12.18.2. Verificagao e remogao de servicgos do Sistema Operacional desnecessarios para o call home;').
et_source_item('et_ocs_170_2026',273,'12.18.2').
et_source_location('et_ocs_170_2026',273,pages([39])).
et_specification('et_ocs_170_2026',273,'automated_tape_library','documented_item','12.18.2. Verificagao e remogao de servicgos do Sistema Operacional desnecessarios para o call home;').
et_provenance('c170_2026_et_00273','et_ocs_170_2026',paragraphs([273])).
et_provenance_page('c170_2026_et_00273','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00273','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00274','ET 12.18.3','12.18.3. Verificagao e remogao de usuarios do Sistema Operacional desnecessarios para o call home;').
clause_of('c170_2026_et_00274','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',274,'12.18.3. Verificagao e remogao de usuarios do Sistema Operacional desnecessarios para o call home;').
et_source_item('et_ocs_170_2026',274,'12.18.3').
et_source_location('et_ocs_170_2026',274,pages([39])).
et_specification('et_ocs_170_2026',274,'automated_tape_library','documented_item','12.18.3. Verificagao e remogao de usuarios do Sistema Operacional desnecessarios para o call home;').
et_provenance('c170_2026_et_00274','et_ocs_170_2026',paragraphs([274])).
et_provenance_page('c170_2026_et_00274','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00274','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00275','ET 12.18.4','12.18.4. Configuragao, sob supervisao do BNDES, de todos os recursos de seguranga oferecidos pelo software de call home para auxilio na protegao da confidencialidade, integridade e disponibilidade do servigo;').
clause_of('c170_2026_et_00275','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',275,'12.18.4. Configuragao, sob supervisao do BNDES, de todos os recursos de seguranga oferecidos pelo software de call home para auxilio na protegao da confidencialidade, integridade e disponibilidade do servigo;').
et_source_item('et_ocs_170_2026',275,'12.18.4').
et_source_location('et_ocs_170_2026',275,pages([39])).
et_specification('et_ocs_170_2026',275,'automated_tape_library','documented_item','12.18.4. Configuragao, sob supervisao do BNDES, de todos os recursos de seguranga oferecidos pelo software de call home para auxilio na protegao da confidencialidade, integridade e disponibilidade do servigo;').
et_provenance('c170_2026_et_00275','et_ocs_170_2026',paragraphs([275])).
et_provenance_page('c170_2026_et_00275','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00275','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00276','ET 12.18.5','12.18.5. Adequagao dos itens de software e hardware as demais normas de administragao e seguranga de sistemas de informagao do BNDES.').
clause_of('c170_2026_et_00276','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',276,'12.18.5. Adequagao dos itens de software e hardware as demais normas de administragao e seguranga de sistemas de informagao do BNDES.').
et_source_item('et_ocs_170_2026',276,'12.18.5').
et_source_location('et_ocs_170_2026',276,pages([39])).
et_specification('et_ocs_170_2026',276,'automated_tape_library','documented_item','12.18.5. Adequagao dos itens de software e hardware as demais normas de administragao e seguranga de sistemas de informagao do BNDES.').
et_provenance('c170_2026_et_00276','et_ocs_170_2026',paragraphs([276])).
et_provenance_page('c170_2026_et_00276','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00276','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00277','ET 12.18.5','O BNDES devera ser imediatamente comunicado sobre a descoberta de erros (bugs) nos softwares componentes da solugao de call home durante toda a vigéncia do contrato. A descrigao destes erros e seus possiveis impactos devem ser divulgados para o BNDES.').
clause_of('c170_2026_et_00277','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',277,'O BNDES devera ser imediatamente comunicado sobre a descoberta de erros (bugs) nos softwares componentes da solugao de call home durante toda a vigéncia do contrato. A descrigao destes erros e seus possiveis impactos devem ser divulgados para o BNDES.').
et_source_item('et_ocs_170_2026',277,'pagina_39').
et_source_location('et_ocs_170_2026',277,pages([39])).
et_specification('et_ocs_170_2026',277,'automated_tape_library','documented_item','O BNDES devera ser imediatamente comunicado sobre a descoberta de erros (bugs) nos softwares componentes da solugao de call home durante toda a vigéncia do contrato. A descrigao destes erros e seus possiveis impactos devem ser divulgados para o BNDES.').
et_provenance('c170_2026_et_00277','et_ocs_170_2026',paragraphs([277])).
et_provenance_page('c170_2026_et_00277','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00277','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00278','ET 12.20','A CONTRATADA cevera informar imediatamente ao BNDES qualquer acesso indevido aos computadores de gerenciamento.').
clause_of('c170_2026_et_00278','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',278,'A CONTRATADA cevera informar imediatamente ao BNDES qualquer acesso indevido aos computadores de gerenciamento.').
et_source_item('et_ocs_170_2026',278,'12.20').
et_source_location('et_ocs_170_2026',278,pages([39])).
et_specification('et_ocs_170_2026',278,'automated_tape_library','documented_item','A CONTRATADA cevera informar imediatamente ao BNDES qualquer acesso indevido aos computadores de gerenciamento.').
et_provenance('c170_2026_et_00278','et_ocs_170_2026',paragraphs([278])).
et_provenance_page('c170_2026_et_00278','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00278','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00279','ET 12.21','. O BNDES podera, a qualquer tempo, realizar auditorias no computador de').
clause_of('c170_2026_et_00279','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',279,'. O BNDES podera, a qualquer tempo, realizar auditorias no computador de').
et_source_item('et_ocs_170_2026',279,'12.21').
et_source_location('et_ocs_170_2026',279,pages([39])).
et_specification('et_ocs_170_2026',279,'automated_tape_library','documented_item','. O BNDES podera, a qualquer tempo, realizar auditorias no computador de').
et_provenance('c170_2026_et_00279','et_ocs_170_2026',paragraphs([279])).
et_provenance_page('c170_2026_et_00279','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00279','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00280','ET 12.21','gerenciamento e no sistema de call home com o intuito de detectar falhas de configuragao e uso indevido. ACONTRATADA devera corrigir as falhas indicadas.').
clause_of('c170_2026_et_00280','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',280,'gerenciamento e no sistema de call home com o intuito de detectar falhas de configuragao e uso indevido. ACONTRATADA devera corrigir as falhas indicadas.').
et_source_item('et_ocs_170_2026',280,'12.21').
et_source_location('et_ocs_170_2026',280,pages([39])).
et_specification('et_ocs_170_2026',280,'automated_tape_library','documented_item','gerenciamento e no sistema de call home com o intuito de detectar falhas de configuragao e uso indevido. ACONTRATADA devera corrigir as falhas indicadas.').
et_provenance('c170_2026_et_00280','et_ocs_170_2026',paragraphs([280])).
et_provenance_page('c170_2026_et_00280','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00280','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00281','ET 12.21.1','12.21.1. Caso o BNDES verifique a ocorréncia de falhas, este abrira um chamado de assisténcia técnica de severidade média para a CONTRATADA solucionar 0(s) problema(s) indicado(s).').
clause_of('c170_2026_et_00281','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',281,'12.21.1. Caso o BNDES verifique a ocorréncia de falhas, este abrira um chamado de assisténcia técnica de severidade média para a CONTRATADA solucionar 0(s) problema(s) indicado(s).').
et_source_item('et_ocs_170_2026',281,'12.21.1').
et_source_location('et_ocs_170_2026',281,pages([39])).
et_specification('et_ocs_170_2026',281,'automated_tape_library','documented_item','12.21.1. Caso o BNDES verifique a ocorréncia de falhas, este abrira um chamado de assisténcia técnica de severidade média para a CONTRATADA solucionar 0(s) problema(s) indicado(s).').
et_provenance('c170_2026_et_00281','et_ocs_170_2026',paragraphs([281])).
et_provenance_page('c170_2026_et_00281','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00281','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00282','ET 12.21.1','O BNDES podera solicitar, com antecedéncia minima de 5 (cinco) dias Uteis, uma quantidade ilimitada de visitas durante a vigéncia do contrato para resolucao de problemas que impossibilitem o completo funcionamento do sistema de call home.').
clause_of('c170_2026_et_00282','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',282,'O BNDES podera solicitar, com antecedéncia minima de 5 (cinco) dias Uteis, uma quantidade ilimitada de visitas durante a vigéncia do contrato para resolucao de problemas que impossibilitem o completo funcionamento do sistema de call home.').
et_source_item('et_ocs_170_2026',282,'pagina_39').
et_source_location('et_ocs_170_2026',282,pages([39])).
et_specification('et_ocs_170_2026',282,'automated_tape_library','documented_item','O BNDES podera solicitar, com antecedéncia minima de 5 (cinco) dias Uteis, uma quantidade ilimitada de visitas durante a vigéncia do contrato para resolucao de problemas que impossibilitem o completo funcionamento do sistema de call home.').
et_provenance('c170_2026_et_00282','et_ocs_170_2026',paragraphs([282])).
et_provenance_page('c170_2026_et_00282','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00282','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00283','ET 12.21.1','A funcionalidade de acionamento automatico via call home devera ser prestada exclusivamente via Internet.').
clause_of('c170_2026_et_00283','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',283,'A funcionalidade de acionamento automatico via call home devera ser prestada exclusivamente via Internet.').
et_source_item('et_ocs_170_2026',283,'pagina_39').
et_source_location('et_ocs_170_2026',283,pages([39])).
et_specification('et_ocs_170_2026',283,'automated_tape_library','documented_item','A funcionalidade de acionamento automatico via call home devera ser prestada exclusivamente via Internet.').
et_provenance('c170_2026_et_00283','et_ocs_170_2026',paragraphs([283])).
et_provenance_page('c170_2026_et_00283','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00283','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00284','ET 12.21.1','A CONTRATADA devera fornecer ao BNDES um mecanismo de monitoragao remoto do funcionamento do sistema de call home.').
clause_of('c170_2026_et_00284','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',284,'A CONTRATADA devera fornecer ao BNDES um mecanismo de monitoragao remoto do funcionamento do sistema de call home.').
et_source_item('et_ocs_170_2026',284,'pagina_39').
et_source_location('et_ocs_170_2026',284,pages([39])).
et_specification('et_ocs_170_2026',284,'automated_tape_library','documented_item','A CONTRATADA devera fornecer ao BNDES um mecanismo de monitoragao remoto do funcionamento do sistema de call home.').
et_provenance('c170_2026_et_00284','et_ocs_170_2026',paragraphs([284])).
et_provenance_page('c170_2026_et_00284','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00284','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00285','ET 12.25','12.25. Os chamados técnicos deverao atender aos Niveis Minimos de Servigo, consoante a Tabela disposta no item 13.').
clause_of('c170_2026_et_00285','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',285,'12.25. Os chamados técnicos deverao atender aos Niveis Minimos de Servigo, consoante a Tabela disposta no item 13.').
et_source_item('et_ocs_170_2026',285,'12.25').
et_source_location('et_ocs_170_2026',285,pages([39])).
et_specification('et_ocs_170_2026',285,'automated_tape_library','documented_item','12.25. Os chamados técnicos deverao atender aos Niveis Minimos de Servigo, consoante a Tabela disposta no item 13.').
et_provenance('c170_2026_et_00285','et_ocs_170_2026',paragraphs([285])).
et_provenance_page('c170_2026_et_00285','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_et_00285','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00286','ET 12.25','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00286','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',286,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',286,'pagina_40').
et_source_location('et_ocs_170_2026',286,pages([40])).
et_specification('et_ocs_170_2026',286,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00286','et_ocs_170_2026',paragraphs([286])).
et_provenance_page('c170_2026_et_00286','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00286','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00287','ET 12.25','BIBNDES tnissie cesta: sivaise').
clause_of('c170_2026_et_00287','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',287,'BIBNDES tnissie cesta: sivaise').
et_source_item('et_ocs_170_2026',287,'pagina_40').
et_source_location('et_ocs_170_2026',287,pages([40])).
et_specification('et_ocs_170_2026',287,'automated_tape_library','documented_item','BIBNDES tnissie cesta: sivaise').
et_provenance('c170_2026_et_00287','et_ocs_170_2026',paragraphs([287])).
et_provenance_page('c170_2026_et_00287','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00287','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00288','ET 12.25','de Acesso: Empresas do Sistema BNDES').
clause_of('c170_2026_et_00288','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',288,'de Acesso: Empresas do Sistema BNDES').
et_source_item('et_ocs_170_2026',288,'pagina_40').
et_source_location('et_ocs_170_2026',288,pages([40])).
et_specification('et_ocs_170_2026',288,'automated_tape_library','documented_item','de Acesso: Empresas do Sistema BNDES').
et_provenance('c170_2026_et_00288','et_ocs_170_2026',paragraphs([288])).
et_provenance_page('c170_2026_et_00288','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00288','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00289','ET 12.26','12.26. A funcionalidade de acionamento automatico da assisténcia técnica devera ser prestada durante a vigéncia do contrato. Este servigo devera ser prestado em regime de 24 horas').
clause_of('c170_2026_et_00289','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',289,'12.26. A funcionalidade de acionamento automatico da assisténcia técnica devera ser prestada durante a vigéncia do contrato. Este servigo devera ser prestado em regime de 24 horas').
et_source_item('et_ocs_170_2026',289,'12.26').
et_source_location('et_ocs_170_2026',289,pages([40])).
et_specification('et_ocs_170_2026',289,'automated_tape_library','documented_item','12.26. A funcionalidade de acionamento automatico da assisténcia técnica devera ser prestada durante a vigéncia do contrato. Este servigo devera ser prestado em regime de 24 horas').
et_provenance('c170_2026_et_00289','et_ocs_170_2026',paragraphs([289])).
et_provenance_page('c170_2026_et_00289','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00289','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00290','ET 12.26','por dia, 7 dias por semana (24 x 7), inclusive em feriados e finais de semana.').
clause_of('c170_2026_et_00290','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',290,'por dia, 7 dias por semana (24 x 7), inclusive em feriados e finais de semana.').
et_source_item('et_ocs_170_2026',290,'pagina_40').
et_source_location('et_ocs_170_2026',290,pages([40])).
et_specification('et_ocs_170_2026',290,'automated_tape_library','documented_item','por dia, 7 dias por semana (24 x 7), inclusive em feriados e finais de semana.').
et_provenance('c170_2026_et_00290','et_ocs_170_2026',paragraphs([290])).
et_provenance_page('c170_2026_et_00290','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00290','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00291','ET 13','13. ACORDO DE NiVEIS DE SERVIGO E AJUSTES DE PAGAMENTO').
clause_of('c170_2026_et_00291','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',291,'13. ACORDO DE NiVEIS DE SERVIGO E AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_170_2026',291,'13').
et_source_location('et_ocs_170_2026',291,pages([40])).
et_specification('et_ocs_170_2026',291,'automated_tape_library','documented_item','13. ACORDO DE NiVEIS DE SERVIGO E AJUSTES DE PAGAMENTO').
et_provenance('c170_2026_et_00291','et_ocs_170_2026',paragraphs([291])).
et_provenance_page('c170_2026_et_00291','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00291','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00292','ET 13.1','13.1. Na hipdtese do nao atendimento das metas estabelecidas no item 9 por fase ou demanda de execucao realizada pelo BNDES, ficam fixadas as seguintes regras de ajuste nos pagamentos:').
clause_of('c170_2026_et_00292','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',292,'13.1. Na hipdtese do nao atendimento das metas estabelecidas no item 9 por fase ou demanda de execucao realizada pelo BNDES, ficam fixadas as seguintes regras de ajuste nos pagamentos:').
et_source_item('et_ocs_170_2026',292,'13.1').
et_source_location('et_ocs_170_2026',292,pages([40])).
et_specification('et_ocs_170_2026',292,'automated_tape_library','documented_item','13.1. Na hipdtese do nao atendimento das metas estabelecidas no item 9 por fase ou demanda de execucao realizada pelo BNDES, ficam fixadas as seguintes regras de ajuste nos pagamentos:').
et_provenance('c170_2026_et_00292','et_ocs_170_2026',paragraphs([292])).
et_provenance_page('c170_2026_et_00292','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00292','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00293','ET 13.1','Periodo de descumprimento').
clause_of('c170_2026_et_00293','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',293,'Periodo de descumprimento').
et_source_item('et_ocs_170_2026',293,'pagina_40').
et_source_location('et_ocs_170_2026',293,pages([40])).
et_specification('et_ocs_170_2026',293,'automated_tape_library','documented_item','Periodo de descumprimento').
et_provenance('c170_2026_et_00293','et_ocs_170_2026',paragraphs([293])).
et_provenance_page('c170_2026_et_00293','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00293','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00294','ET 13.1','Ajuste no pagamento do fornecimento dos equipamentos e softwares, item 9.7').
clause_of('c170_2026_et_00294','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',294,'Ajuste no pagamento do fornecimento dos equipamentos e softwares, item 9.7').
et_source_item('et_ocs_170_2026',294,'pagina_40').
et_source_location('et_ocs_170_2026',294,pages([40])).
et_specification('et_ocs_170_2026',294,'automated_tape_library','documented_item','Ajuste no pagamento do fornecimento dos equipamentos e softwares, item 9.7').
et_provenance('c170_2026_et_00294','et_ocs_170_2026',paragraphs([294])).
et_provenance_page('c170_2026_et_00294','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00294','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00295','ET 13.1','De 1(um) até 30 (trinta) dias corridos de atraso').
clause_of('c170_2026_et_00295','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',295,'De 1(um) até 30 (trinta) dias corridos de atraso').
et_source_item('et_ocs_170_2026',295,'pagina_40').
et_source_location('et_ocs_170_2026',295,pages([40])).
et_specification('et_ocs_170_2026',295,'automated_tape_library','documented_item','De 1(um) até 30 (trinta) dias corridos de atraso').
et_provenance('c170_2026_et_00295','et_ocs_170_2026',paragraphs([295])).
et_provenance_page('c170_2026_et_00295','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00295','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00296','ET 13.1','Reducao de 0,1% (um décimo por cento) do pagamento referente ao valor total do fornecimento por dia corrido de atraso.').
clause_of('c170_2026_et_00296','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',296,'Reducao de 0,1% (um décimo por cento) do pagamento referente ao valor total do fornecimento por dia corrido de atraso.').
et_source_item('et_ocs_170_2026',296,'pagina_40').
et_source_location('et_ocs_170_2026',296,pages([40])).
et_specification('et_ocs_170_2026',296,'automated_tape_library','documented_item','Reducao de 0,1% (um décimo por cento) do pagamento referente ao valor total do fornecimento por dia corrido de atraso.').
et_provenance('c170_2026_et_00296','et_ocs_170_2026',paragraphs([296])).
et_provenance_page('c170_2026_et_00296','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00296','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00297','ET 13.1','Superior a 30 (trinta) dias corridos de atraso').
clause_of('c170_2026_et_00297','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',297,'Superior a 30 (trinta) dias corridos de atraso').
et_source_item('et_ocs_170_2026',297,'pagina_40').
et_source_location('et_ocs_170_2026',297,pages([40])).
et_specification('et_ocs_170_2026',297,'automated_tape_library','documented_item','Superior a 30 (trinta) dias corridos de atraso').
et_provenance('c170_2026_et_00297','et_ocs_170_2026',paragraphs([297])).
et_provenance_page('c170_2026_et_00297','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00297','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00298','ET 13.1','Reducéo de 3% (trés por cento) do pagamento referente ao valor total do fornecimento, _relativamente aos 30 primeiros dias corridos de atraso e sujeicao de aplicacao das penalidades previstas no item 14.').
clause_of('c170_2026_et_00298','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',298,'Reducéo de 3% (trés por cento) do pagamento referente ao valor total do fornecimento, _relativamente aos 30 primeiros dias corridos de atraso e sujeicao de aplicacao das penalidades previstas no item 14.').
et_source_item('et_ocs_170_2026',298,'pagina_40').
et_source_location('et_ocs_170_2026',298,pages([40])).
et_specification('et_ocs_170_2026',298,'automated_tape_library','documented_item','Reducéo de 3% (trés por cento) do pagamento referente ao valor total do fornecimento, _relativamente aos 30 primeiros dias corridos de atraso e sujeicao de aplicacao das penalidades previstas no item 14.').
et_provenance('c170_2026_et_00298','et_ocs_170_2026',paragraphs([298])).
et_provenance_page('c170_2026_et_00298','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00298','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00299','ET 13.1','Periodo de descumprimento').
clause_of('c170_2026_et_00299','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',299,'Periodo de descumprimento').
et_source_item('et_ocs_170_2026',299,'pagina_40').
et_source_location('et_ocs_170_2026',299,pages([40])).
et_specification('et_ocs_170_2026',299,'automated_tape_library','documented_item','Periodo de descumprimento').
et_provenance('c170_2026_et_00299','et_ocs_170_2026',paragraphs([299])).
et_provenance_page('c170_2026_et_00299','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00299','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00300','ET 13.1','Ajuste no pagamento do servico de instalagao, item 9.8').
clause_of('c170_2026_et_00300','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',300,'Ajuste no pagamento do servico de instalagao, item 9.8').
et_source_item('et_ocs_170_2026',300,'pagina_40').
et_source_location('et_ocs_170_2026',300,pages([40])).
et_specification('et_ocs_170_2026',300,'automated_tape_library','documented_item','Ajuste no pagamento do servico de instalagao, item 9.8').
et_provenance('c170_2026_et_00300','et_ocs_170_2026',paragraphs([300])).
et_provenance_page('c170_2026_et_00300','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00300','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00301','ET 13.1','De 1(um) até 30 (trinta) dias corridos de atraso').
clause_of('c170_2026_et_00301','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',301,'De 1(um) até 30 (trinta) dias corridos de atraso').
et_source_item('et_ocs_170_2026',301,'pagina_40').
et_source_location('et_ocs_170_2026',301,pages([40])).
et_specification('et_ocs_170_2026',301,'automated_tape_library','documented_item','De 1(um) até 30 (trinta) dias corridos de atraso').
et_provenance('c170_2026_et_00301','et_ocs_170_2026',paragraphs([301])).
et_provenance_page('c170_2026_et_00301','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00301','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00302','ET 13.1','Reducao de 0,5% (cinco décimos por cento) do pagamento referente ao valor total da instalagao por dia corrido de atraso.').
clause_of('c170_2026_et_00302','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',302,'Reducao de 0,5% (cinco décimos por cento) do pagamento referente ao valor total da instalagao por dia corrido de atraso.').
et_source_item('et_ocs_170_2026',302,'pagina_40').
et_source_location('et_ocs_170_2026',302,pages([40])).
et_specification('et_ocs_170_2026',302,'automated_tape_library','documented_item','Reducao de 0,5% (cinco décimos por cento) do pagamento referente ao valor total da instalagao por dia corrido de atraso.').
et_provenance('c170_2026_et_00302','et_ocs_170_2026',paragraphs([302])).
et_provenance_page('c170_2026_et_00302','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00302','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00303','ET 13.1','Superior a 30 (trinta) dias corridos de atraso').
clause_of('c170_2026_et_00303','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',303,'Superior a 30 (trinta) dias corridos de atraso').
et_source_item('et_ocs_170_2026',303,'pagina_40').
et_source_location('et_ocs_170_2026',303,pages([40])).
et_specification('et_ocs_170_2026',303,'automated_tape_library','documented_item','Superior a 30 (trinta) dias corridos de atraso').
et_provenance('c170_2026_et_00303','et_ocs_170_2026',paragraphs([303])).
et_provenance_page('c170_2026_et_00303','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00303','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00304','ET 13.1','Reducao de 15% (quinze por cento) do pagamento referente ao valor total da instalacao, relativamente aos 30 primeiros dias corridos de atraso, e sujeicao de aplicagao das penalidades previstas no item').
clause_of('c170_2026_et_00304','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',304,'Reducao de 15% (quinze por cento) do pagamento referente ao valor total da instalacao, relativamente aos 30 primeiros dias corridos de atraso, e sujeicao de aplicagao das penalidades previstas no item').
et_source_item('et_ocs_170_2026',304,'pagina_40').
et_source_location('et_ocs_170_2026',304,pages([40])).
et_specification('et_ocs_170_2026',304,'automated_tape_library','documented_item','Reducao de 15% (quinze por cento) do pagamento referente ao valor total da instalacao, relativamente aos 30 primeiros dias corridos de atraso, e sujeicao de aplicagao das penalidades previstas no item').
et_provenance('c170_2026_et_00304','et_ocs_170_2026',paragraphs([304])).
et_provenance_page('c170_2026_et_00304','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00304','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00305','ET 13.2','13.2. Os ajustes estabelecidos no item 13.1 seraéo comunicados € CONTRATADA pelo BNDES, juntamente com o(s) respectivo(s) Termo(s) de Recebimento, antes da emissao da respectiva fatura.').
clause_of('c170_2026_et_00305','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',305,'13.2. Os ajustes estabelecidos no item 13.1 seraéo comunicados € CONTRATADA pelo BNDES, juntamente com o(s) respectivo(s) Termo(s) de Recebimento, antes da emissao da respectiva fatura.').
et_source_item('et_ocs_170_2026',305,'13.2').
et_source_location('et_ocs_170_2026',305,pages([40])).
et_specification('et_ocs_170_2026',305,'automated_tape_library','documented_item','13.2. Os ajustes estabelecidos no item 13.1 seraéo comunicados € CONTRATADA pelo BNDES, juntamente com o(s) respectivo(s) Termo(s) de Recebimento, antes da emissao da respectiva fatura.').
et_provenance('c170_2026_et_00305','et_ocs_170_2026',paragraphs([305])).
et_provenance_page('c170_2026_et_00305','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00305','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00306','ET 13.3','13.3. Os Niveis de Servigo para o servigo de assisténcia técnica, item 12, e demais demandas, apresentam faixas com referéncia a prioridade e ao tempo de atendimento do chamado.').
clause_of('c170_2026_et_00306','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',306,'13.3. Os Niveis de Servigo para o servigo de assisténcia técnica, item 12, e demais demandas, apresentam faixas com referéncia a prioridade e ao tempo de atendimento do chamado.').
et_source_item('et_ocs_170_2026',306,'13.3').
et_source_location('et_ocs_170_2026',306,pages([40])).
et_specification('et_ocs_170_2026',306,'automated_tape_library','documented_item','13.3. Os Niveis de Servigo para o servigo de assisténcia técnica, item 12, e demais demandas, apresentam faixas com referéncia a prioridade e ao tempo de atendimento do chamado.').
et_provenance('c170_2026_et_00306','et_ocs_170_2026',paragraphs([306])).
et_provenance_page('c170_2026_et_00306','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00306','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00307','ET 13.4','13.4. Os critérios que serao utilizados pelo BNDES para a classificagao dos chamados, no instante de sua abertura, sao apresentados na tabela a seguir:').
clause_of('c170_2026_et_00307','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',307,'13.4. Os critérios que serao utilizados pelo BNDES para a classificagao dos chamados, no instante de sua abertura, sao apresentados na tabela a seguir:').
et_source_item('et_ocs_170_2026',307,'13.4').
et_source_location('et_ocs_170_2026',307,pages([40])).
et_specification('et_ocs_170_2026',307,'automated_tape_library','documented_item','13.4. Os critérios que serao utilizados pelo BNDES para a classificagao dos chamados, no instante de sua abertura, sao apresentados na tabela a seguir:').
et_provenance('c170_2026_et_00307','et_ocs_170_2026',paragraphs([307])).
et_provenance_page('c170_2026_et_00307','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00307','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00308','ET 13.4','Prioridade Descrigao “ Chamad0os referentes a falhas na solucao que resultem em indisponibilidade dos CRITICA . ~ servigos no ambiente de producao.').
clause_of('c170_2026_et_00308','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',308,'Prioridade Descrigao “ Chamad0os referentes a falhas na solucao que resultem em indisponibilidade dos CRITICA . ~ servigos no ambiente de producao.').
et_source_item('et_ocs_170_2026',308,'pagina_40').
et_source_location('et_ocs_170_2026',308,pages([40])).
et_specification('et_ocs_170_2026',308,'automated_tape_library','documented_item','Prioridade Descrigao “ Chamad0os referentes a falhas na solucao que resultem em indisponibilidade dos CRITICA . ~ servigos no ambiente de producao.').
et_provenance('c170_2026_et_00308','et_ocs_170_2026',paragraphs([308])).
et_provenance_page('c170_2026_et_00308','et_ocs_170_2026',pages([40])).
et_clause_scope('c170_2026_et_00308','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00309','ET 13.4','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00309','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',309,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',309,'pagina_41').
et_source_location('et_ocs_170_2026',309,pages([41])).
et_specification('et_ocs_170_2026',309,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00309','et_ocs_170_2026',paragraphs([309])).
et_provenance_page('c170_2026_et_00309','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00309','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00310','ET 13.4','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00310','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',310,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',310,'pagina_41').
et_source_location('et_ocs_170_2026',310,pages([41])).
et_specification('et_ocs_170_2026',310,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00310','et_ocs_170_2026',paragraphs([310])).
et_provenance_page('c170_2026_et_00310','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00310','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00311','ET 13.4','Chamados referentes a falhas na solugao que resultem em degradagao ou risco').
clause_of('c170_2026_et_00311','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',311,'Chamados referentes a falhas na solugao que resultem em degradagao ou risco').
et_source_item('et_ocs_170_2026',311,'pagina_41').
et_source_location('et_ocs_170_2026',311,pages([41])).
et_specification('et_ocs_170_2026',311,'automated_tape_library','documented_item','Chamados referentes a falhas na solugao que resultem em degradagao ou risco').
et_provenance('c170_2026_et_00311','et_ocs_170_2026',paragraphs([311])).
et_provenance_page('c170_2026_et_00311','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00311','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00312','ET 13.4','ALTA eminente dos servicos no ambiente de producao.').
clause_of('c170_2026_et_00312','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',312,'ALTA eminente dos servicos no ambiente de producao.').
et_source_item('et_ocs_170_2026',312,'pagina_41').
et_source_location('et_ocs_170_2026',312,pages([41])).
et_specification('et_ocs_170_2026',312,'automated_tape_library','documented_item','ALTA eminente dos servicos no ambiente de producao.').
et_provenance('c170_2026_et_00312','et_ocs_170_2026',paragraphs([312])).
et_provenance_page('c170_2026_et_00312','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00312','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00313','ET 13.4','. Chamados referentes a falhas na solugao que nao resultem em indisponibilidade MEDIA ou degradacao dos servicos no ambiente de producao, mas que resultem em degradagao ou perda do sistema de alta disponibilidade da solugao.').
clause_of('c170_2026_et_00313','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',313,'. Chamados referentes a falhas na solugao que nao resultem em indisponibilidade MEDIA ou degradacao dos servicos no ambiente de producao, mas que resultem em degradagao ou perda do sistema de alta disponibilidade da solugao.').
et_source_item('et_ocs_170_2026',313,'pagina_41').
et_source_location('et_ocs_170_2026',313,pages([41])).
et_specification('et_ocs_170_2026',313,'automated_tape_library','documented_item','. Chamados referentes a falhas na solugao que nao resultem em indisponibilidade MEDIA ou degradacao dos servicos no ambiente de producao, mas que resultem em degradagao ou perda do sistema de alta disponibilidade da solugao.').
et_provenance('c170_2026_et_00313','et_ocs_170_2026',paragraphs([313])).
et_provenance_page('c170_2026_et_00313','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00313','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00314','ET 13.4','Chamados referentes a pedidos de informagées, implantagao de ajustes ou novas configuragdes na solugao nao relacionados a indisponibilidade ou BAIXA degradagao do desempenho do ambiente de produgao, chamados referentes aos ambientes de testes, bem como a ages administrativas ou demais solicitagdes sem prazo ou penalidade especificada.').
clause_of('c170_2026_et_00314','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',314,'Chamados referentes a pedidos de informagées, implantagao de ajustes ou novas configuragdes na solugao nao relacionados a indisponibilidade ou BAIXA degradagao do desempenho do ambiente de produgao, chamados referentes aos ambientes de testes, bem como a ages administrativas ou demais solicitagdes sem prazo ou penalidade especificada.').
et_source_item('et_ocs_170_2026',314,'pagina_41').
et_source_location('et_ocs_170_2026',314,pages([41])).
et_specification('et_ocs_170_2026',314,'automated_tape_library','documented_item','Chamados referentes a pedidos de informagées, implantagao de ajustes ou novas configuragdes na solugao nao relacionados a indisponibilidade ou BAIXA degradagao do desempenho do ambiente de produgao, chamados referentes aos ambientes de testes, bem como a ages administrativas ou demais solicitagdes sem prazo ou penalidade especificada.').
et_provenance('c170_2026_et_00314','et_ocs_170_2026',paragraphs([314])).
et_provenance_page('c170_2026_et_00314','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00314','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00315','ET 13.5','13.5. A cada uma das faixas de prioridade elencadas no item 13.4 corresponde um tempo de resolugao do chamado realizado pelo BNDES, apresentado na tabela a seguir:').
clause_of('c170_2026_et_00315','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',315,'13.5. A cada uma das faixas de prioridade elencadas no item 13.4 corresponde um tempo de resolugao do chamado realizado pelo BNDES, apresentado na tabela a seguir:').
et_source_item('et_ocs_170_2026',315,'13.5').
et_source_location('et_ocs_170_2026',315,pages([41])).
et_specification('et_ocs_170_2026',315,'automated_tape_library','documented_item','13.5. A cada uma das faixas de prioridade elencadas no item 13.4 corresponde um tempo de resolugao do chamado realizado pelo BNDES, apresentado na tabela a seguir:').
et_provenance('c170_2026_et_00315','et_ocs_170_2026',paragraphs([315])).
et_provenance_page('c170_2026_et_00315','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00315','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00316','ET 13.5','Prioridade Resolugao do Chamado CRITICA Até 12 (doze) horas corridas da abertura do chamado Até 24 (vinte e quatro) horas corridas da abertura do ALTA chamado MEDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado').
clause_of('c170_2026_et_00316','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',316,'Prioridade Resolugao do Chamado CRITICA Até 12 (doze) horas corridas da abertura do chamado Até 24 (vinte e quatro) horas corridas da abertura do ALTA chamado MEDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado').
et_source_item('et_ocs_170_2026',316,'pagina_41').
et_source_location('et_ocs_170_2026',316,pages([41])).
et_specification('et_ocs_170_2026',316,'automated_tape_library','documented_item','Prioridade Resolugao do Chamado CRITICA Até 12 (doze) horas corridas da abertura do chamado Até 24 (vinte e quatro) horas corridas da abertura do ALTA chamado MEDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado').
et_provenance('c170_2026_et_00316','et_ocs_170_2026',paragraphs([316])).
et_provenance_page('c170_2026_et_00316','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00316','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00317','ET 13.6','13.6. A coluna “Resolugao do Chamado” contém o tempo maximo tolerado para resolugao definitiva do evento que originou o chamado sem que ocorra penalidade.').
clause_of('c170_2026_et_00317','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',317,'13.6. A coluna “Resolugao do Chamado” contém o tempo maximo tolerado para resolugao definitiva do evento que originou o chamado sem que ocorra penalidade.').
et_source_item('et_ocs_170_2026',317,'13.6').
et_source_location('et_ocs_170_2026',317,pages([41])).
et_specification('et_ocs_170_2026',317,'automated_tape_library','documented_item','13.6. A coluna “Resolugao do Chamado” contém o tempo maximo tolerado para resolugao definitiva do evento que originou o chamado sem que ocorra penalidade.').
et_provenance('c170_2026_et_00317','et_ocs_170_2026',paragraphs([317])).
et_provenance_page('c170_2026_et_00317','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00317','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00318','ET 13.7','13.7. Na abertura do chamado, o BNDES ira classifica-lo segundo os critérios previstos do item 13.4, sendo que a CONTRATADA nao podera questionar a classificagao inicial realizada, devendo observar o tempo de resolugao do chamado correspondente a faixa de prioridade determinada.').
clause_of('c170_2026_et_00318','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',318,'13.7. Na abertura do chamado, o BNDES ira classifica-lo segundo os critérios previstos do item 13.4, sendo que a CONTRATADA nao podera questionar a classificagao inicial realizada, devendo observar o tempo de resolugao do chamado correspondente a faixa de prioridade determinada.').
et_source_item('et_ocs_170_2026',318,'13.7').
et_source_location('et_ocs_170_2026',318,pages([41])).
et_specification('et_ocs_170_2026',318,'automated_tape_library','documented_item','13.7. Na abertura do chamado, o BNDES ira classifica-lo segundo os critérios previstos do item 13.4, sendo que a CONTRATADA nao podera questionar a classificagao inicial realizada, devendo observar o tempo de resolugao do chamado correspondente a faixa de prioridade determinada.').
et_provenance('c170_2026_et_00318','et_ocs_170_2026',paragraphs([318])).
et_provenance_page('c170_2026_et_00318','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00318','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00319','ET 13.8','13.8. Os chamados de prioridade MEDIA e BAIXA, baseados em dias corridos, consideram que o prazo tera sua contagem iniciada no dia seguinte ao da abertura do chamado.').
clause_of('c170_2026_et_00319','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',319,'13.8. Os chamados de prioridade MEDIA e BAIXA, baseados em dias corridos, consideram que o prazo tera sua contagem iniciada no dia seguinte ao da abertura do chamado.').
et_source_item('et_ocs_170_2026',319,'13.8').
et_source_location('et_ocs_170_2026',319,pages([41])).
et_specification('et_ocs_170_2026',319,'automated_tape_library','documented_item','13.8. Os chamados de prioridade MEDIA e BAIXA, baseados em dias corridos, consideram que o prazo tera sua contagem iniciada no dia seguinte ao da abertura do chamado.').
et_provenance('c170_2026_et_00319','et_ocs_170_2026',paragraphs([319])).
et_provenance_page('c170_2026_et_00319','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00319','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00320','ET 13.9','13.9. A contagem do tempo de Resolugao do Chamado podera ser interrompida com a anuéncia do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c170_2026_et_00320','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',320,'13.9. A contagem do tempo de Resolugao do Chamado podera ser interrompida com a anuéncia do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_170_2026',320,'13.9').
et_source_location('et_ocs_170_2026',320,pages([41])).
et_specification('et_ocs_170_2026',320,'automated_tape_library','documented_item','13.9. A contagem do tempo de Resolugao do Chamado podera ser interrompida com a anuéncia do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_provenance('c170_2026_et_00320','et_ocs_170_2026',paragraphs([320])).
et_provenance_page('c170_2026_et_00320','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00320','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00321','ET 13.10','13.10. A extensao do tempo de resolugao do chamado podera ser autorizada, a critério do BNDES, também apos justificativas formais da CONTRATADA.').
clause_of('c170_2026_et_00321','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',321,'13.10. A extensao do tempo de resolugao do chamado podera ser autorizada, a critério do BNDES, também apos justificativas formais da CONTRATADA.').
et_source_item('et_ocs_170_2026',321,'13.10').
et_source_location('et_ocs_170_2026',321,pages([41])).
et_specification('et_ocs_170_2026',321,'automated_tape_library','documented_item','13.10. A extensao do tempo de resolugao do chamado podera ser autorizada, a critério do BNDES, também apos justificativas formais da CONTRATADA.').
et_provenance('c170_2026_et_00321','et_ocs_170_2026',paragraphs([321])).
et_provenance_page('c170_2026_et_00321','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00321','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00322','ET 13.11','13.11. O Gestor do Contrato também podera alterar o nivel de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o servigo nao se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c170_2026_et_00322','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',322,'13.11. O Gestor do Contrato também podera alterar o nivel de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o servigo nao se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_170_2026',322,'13.11').
et_source_location('et_ocs_170_2026',322,pages([41])).
et_specification('et_ocs_170_2026',322,'automated_tape_library','documented_item','13.11. O Gestor do Contrato também podera alterar o nivel de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o servigo nao se encontra degradado ou prejudicando as atividades do BNDES.').
et_provenance('c170_2026_et_00322','et_ocs_170_2026',paragraphs([322])).
et_provenance_page('c170_2026_et_00322','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00322','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00323','ET 13.12','13.12. Na hipdtese do nao atendimento das metas estabelecidas no item 13.5 para o servigo de assisténcia técnica e demais demandas, ficam fixadas as seguintes regras de ajuste nos pagamentos:').
clause_of('c170_2026_et_00323','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',323,'13.12. Na hipdtese do nao atendimento das metas estabelecidas no item 13.5 para o servigo de assisténcia técnica e demais demandas, ficam fixadas as seguintes regras de ajuste nos pagamentos:').
et_source_item('et_ocs_170_2026',323,'13.12').
et_source_location('et_ocs_170_2026',323,pages([41])).
et_specification('et_ocs_170_2026',323,'automated_tape_library','documented_item','13.12. Na hipdtese do nao atendimento das metas estabelecidas no item 13.5 para o servigo de assisténcia técnica e demais demandas, ficam fixadas as seguintes regras de ajuste nos pagamentos:').
et_provenance('c170_2026_et_00323','et_ocs_170_2026',paragraphs([323])).
et_provenance_page('c170_2026_et_00323','et_ocs_170_2026',pages([41])).
et_clause_scope('c170_2026_et_00323','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00324','ET 13.12','@)BNDES').
clause_of('c170_2026_et_00324','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',324,'@)BNDES').
et_source_item('et_ocs_170_2026',324,'pagina_42').
et_source_location('et_ocs_170_2026',324,pages([42])).
et_specification('et_ocs_170_2026',324,'automated_tape_library','documented_item','@)BNDES').
et_provenance('c170_2026_et_00324','et_ocs_170_2026',paragraphs([324])).
et_provenance_page('c170_2026_et_00324','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00324','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00325','ET 13.12','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00325','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',325,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',325,'pagina_42').
et_source_location('et_ocs_170_2026',325,pages([42])).
et_specification('et_ocs_170_2026',325,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00325','et_ocs_170_2026',paragraphs([325])).
et_provenance_page('c170_2026_et_00325','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00325','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00326','ET 13.12','Serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor anual do servigo de assisténcia técnica:').
clause_of('c170_2026_et_00326','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',326,'Serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor anual do servigo de assisténcia técnica:').
et_source_item('et_ocs_170_2026',326,'pagina_42').
et_source_location('et_ocs_170_2026',326,pages([42])).
et_specification('et_ocs_170_2026',326,'automated_tape_library','documented_item','Serao aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor anual do servigo de assisténcia técnica:').
et_provenance('c170_2026_et_00326','et_ocs_170_2026',paragraphs([326])).
et_provenance_page('c170_2026_et_00326','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00326','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00327','ET 13.12','Prioridade').
clause_of('c170_2026_et_00327','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',327,'Prioridade').
et_source_item('et_ocs_170_2026',327,'pagina_42').
et_source_location('et_ocs_170_2026',327,pages([42])).
et_specification('et_ocs_170_2026',327,'automated_tape_library','documented_item','Prioridade').
et_provenance('c170_2026_et_00327','et_ocs_170_2026',paragraphs([327])).
et_provenance_page('c170_2026_et_00327','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00327','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00328','ET 13.12','Periodo de|Ajuste no pagamento do servico de assisténcia descumprimento por|técnica por chamado com nivel de servigo nao chamado atendido').
clause_of('c170_2026_et_00328','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',328,'Periodo de|Ajuste no pagamento do servico de assisténcia descumprimento por|técnica por chamado com nivel de servigo nao chamado atendido').
et_source_item('et_ocs_170_2026',328,'pagina_42').
et_source_location('et_ocs_170_2026',328,pages([42])).
et_specification('et_ocs_170_2026',328,'automated_tape_library','documented_item','Periodo de|Ajuste no pagamento do servico de assisténcia descumprimento por|técnica por chamado com nivel de servigo nao chamado atendido').
et_provenance('c170_2026_et_00328','et_ocs_170_2026',paragraphs([328])).
et_provenance_page('c170_2026_et_00328','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00328','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00329','ET 13.12','CRITICA e ALTA').
clause_of('c170_2026_et_00329','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',329,'CRITICA e ALTA').
et_source_item('et_ocs_170_2026',329,'pagina_42').
et_source_location('et_ocs_170_2026',329,pages([42])).
et_specification('et_ocs_170_2026',329,'automated_tape_library','documented_item','CRITICA e ALTA').
et_provenance('c170_2026_et_00329','et_ocs_170_2026',paragraphs([329])).
et_provenance_page('c170_2026_et_00329','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00329','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00330','ET 13.12','Reducao de 0,6% (seis décimos por cento) do pagamento referente ao valor anual do servico por hora corrida de atraso ou fragao proporcional.').
clause_of('c170_2026_et_00330','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',330,'Reducao de 0,6% (seis décimos por cento) do pagamento referente ao valor anual do servico por hora corrida de atraso ou fragao proporcional.').
et_source_item('et_ocs_170_2026',330,'pagina_42').
et_source_location('et_ocs_170_2026',330,pages([42])).
et_specification('et_ocs_170_2026',330,'automated_tape_library','documented_item','Reducao de 0,6% (seis décimos por cento) do pagamento referente ao valor anual do servico por hora corrida de atraso ou fragao proporcional.').
et_provenance('c170_2026_et_00330','et_ocs_170_2026',paragraphs([330])).
et_provenance_page('c170_2026_et_00330','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00330','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00331','ET 13.12','Até 4 (quatro) horas corridas de atraso').
clause_of('c170_2026_et_00331','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',331,'Até 4 (quatro) horas corridas de atraso').
et_source_item('et_ocs_170_2026',331,'pagina_42').
et_source_location('et_ocs_170_2026',331,pages([42])).
et_specification('et_ocs_170_2026',331,'automated_tape_library','documented_item','Até 4 (quatro) horas corridas de atraso').
et_provenance('c170_2026_et_00331','et_ocs_170_2026',paragraphs([331])).
et_provenance_page('c170_2026_et_00331','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00331','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00332','ET 13.12','MEDIA').
clause_of('c170_2026_et_00332','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',332,'MEDIA').
et_source_item('et_ocs_170_2026',332,'pagina_42').
et_source_location('et_ocs_170_2026',332,pages([42])).
et_specification('et_ocs_170_2026',332,'automated_tape_library','documented_item','MEDIA').
et_provenance('c170_2026_et_00332','et_ocs_170_2026',paragraphs([332])).
et_provenance_page('c170_2026_et_00332','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00332','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00333','ET 13.12','Reducgao de 0,1% (um décimo por cento) do pagamento referente ao valor anual do servico por hora corrida de atraso ou fragao proporcional.').
clause_of('c170_2026_et_00333','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',333,'Reducgao de 0,1% (um décimo por cento) do pagamento referente ao valor anual do servico por hora corrida de atraso ou fragao proporcional.').
et_source_item('et_ocs_170_2026',333,'pagina_42').
et_source_location('et_ocs_170_2026',333,pages([42])).
et_specification('et_ocs_170_2026',333,'automated_tape_library','documented_item','Reducgao de 0,1% (um décimo por cento) do pagamento referente ao valor anual do servico por hora corrida de atraso ou fragao proporcional.').
et_provenance('c170_2026_et_00333','et_ocs_170_2026',paragraphs([333])).
et_provenance_page('c170_2026_et_00333','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00333','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00334','ET 13.12','Até 60 (sessenta) horas corridas de atraso').
clause_of('c170_2026_et_00334','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',334,'Até 60 (sessenta) horas corridas de atraso').
et_source_item('et_ocs_170_2026',334,'pagina_42').
et_source_location('et_ocs_170_2026',334,pages([42])).
et_specification('et_ocs_170_2026',334,'automated_tape_library','documented_item','Até 60 (sessenta) horas corridas de atraso').
et_provenance('c170_2026_et_00334','et_ocs_170_2026',paragraphs([334])).
et_provenance_page('c170_2026_et_00334','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00334','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00335','ET 13.12','BAIXA').
clause_of('c170_2026_et_00335','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',335,'BAIXA').
et_source_item('et_ocs_170_2026',335,'pagina_42').
et_source_location('et_ocs_170_2026',335,pages([42])).
et_specification('et_ocs_170_2026',335,'automated_tape_library','documented_item','BAIXA').
et_provenance('c170_2026_et_00335','et_ocs_170_2026',paragraphs([335])).
et_provenance_page('c170_2026_et_00335','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00335','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00336','ET 13.12','Reducao de 0,05% (cinco centésimos por cento) do pagamento referente ao valor anual do servico por hora corrida de atraso ou fragao proporcional.').
clause_of('c170_2026_et_00336','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',336,'Reducao de 0,05% (cinco centésimos por cento) do pagamento referente ao valor anual do servico por hora corrida de atraso ou fragao proporcional.').
et_source_item('et_ocs_170_2026',336,'pagina_42').
et_source_location('et_ocs_170_2026',336,pages([42])).
et_specification('et_ocs_170_2026',336,'automated_tape_library','documented_item','Reducao de 0,05% (cinco centésimos por cento) do pagamento referente ao valor anual do servico por hora corrida de atraso ou fragao proporcional.').
et_provenance('c170_2026_et_00336','et_ocs_170_2026',paragraphs([336])).
et_provenance_page('c170_2026_et_00336','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00336','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00337','ET 13.12','Até 300 (trezentas) horas corridas de atraso').
clause_of('c170_2026_et_00337','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',337,'Até 300 (trezentas) horas corridas de atraso').
et_source_item('et_ocs_170_2026',337,'pagina_42').
et_source_location('et_ocs_170_2026',337,pages([42])).
et_specification('et_ocs_170_2026',337,'automated_tape_library','documented_item','Até 300 (trezentas) horas corridas de atraso').
et_provenance('c170_2026_et_00337','et_ocs_170_2026',paragraphs([337])).
et_provenance_page('c170_2026_et_00337','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00337','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00338','ET 13.12','O somatdério dos percentuais de desconto relacionados ao servigo de assisténcia técnica esta limitado a 30% do valor anual da fatura/nota fiscal referente ao ano que tenham ocorrido os descumprimentos dos niveis de servigo. Caso os descumprimentos apurados ultrapassem o percentual maximo de desconto, além dos ajustes de pagamento, o BNDES podera instaurar processo administrativo punitivo em face da CONTRATADA, processo este que podera culminar, dentre outras penalidades, na aplicagao da multa prevista no item 14, que sera aplicada de acordo com a gravidade da infragao, considerando os seguintes fatores, individualmente ou em grupo:').
clause_of('c170_2026_et_00338','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',338,'O somatdério dos percentuais de desconto relacionados ao servigo de assisténcia técnica esta limitado a 30% do valor anual da fatura/nota fiscal referente ao ano que tenham ocorrido os descumprimentos dos niveis de servigo. Caso os descumprimentos apurados ultrapassem o percentual maximo de desconto, além dos ajustes de pagamento, o BNDES podera instaurar processo administrativo punitivo em face da CONTRATADA, processo este que podera culminar, dentre outras penalidades, na aplicagao da multa prevista no item 14, que sera aplicada de acordo com a gravidade da infragao, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_item('et_ocs_170_2026',338,'pagina_42').
et_source_location('et_ocs_170_2026',338,pages([42])).
et_specification('et_ocs_170_2026',338,'automated_tape_library','documented_item','O somatdério dos percentuais de desconto relacionados ao servigo de assisténcia técnica esta limitado a 30% do valor anual da fatura/nota fiscal referente ao ano que tenham ocorrido os descumprimentos dos niveis de servigo. Caso os descumprimentos apurados ultrapassem o percentual maximo de desconto, além dos ajustes de pagamento, o BNDES podera instaurar processo administrativo punitivo em face da CONTRATADA, processo este que podera culminar, dentre outras penalidades, na aplicagao da multa prevista no item 14, que sera aplicada de acordo com a gravidade da infragao, considerando os seguintes fatores, individualmente ou em grupo:').
et_provenance('c170_2026_et_00338','et_ocs_170_2026',paragraphs([338])).
et_provenance_page('c170_2026_et_00338','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00338','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00339','ET 13.12','13.12.2.1.Os prejuizos concretos que os descumprimentos tenham causado ao BNDES.').
clause_of('c170_2026_et_00339','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',339,'13.12.2.1.Os prejuizos concretos que os descumprimentos tenham causado ao BNDES.').
et_source_item('et_ocs_170_2026',339,'pagina_42').
et_source_location('et_ocs_170_2026',339,pages([42])).
et_specification('et_ocs_170_2026',339,'automated_tape_library','documented_item','13.12.2.1.Os prejuizos concretos que os descumprimentos tenham causado ao BNDES.').
et_provenance('c170_2026_et_00339','et_ocs_170_2026',paragraphs([339])).
et_provenance_page('c170_2026_et_00339','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00339','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00340','ET 13.12','13.12.2.2.A CONTRATADA tenha, durante 3 (trés) anos consecutivos superado o desconto maximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de agao, aprovado pelo Gestor do Contrato, para ajustes do servico prestado.').
clause_of('c170_2026_et_00340','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',340,'13.12.2.2.A CONTRATADA tenha, durante 3 (trés) anos consecutivos superado o desconto maximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de agao, aprovado pelo Gestor do Contrato, para ajustes do servico prestado.').
et_source_item('et_ocs_170_2026',340,'pagina_42').
et_source_location('et_ocs_170_2026',340,pages([42])).
et_specification('et_ocs_170_2026',340,'automated_tape_library','documented_item','13.12.2.2.A CONTRATADA tenha, durante 3 (trés) anos consecutivos superado o desconto maximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de agao, aprovado pelo Gestor do Contrato, para ajustes do servico prestado.').
et_provenance('c170_2026_et_00340','et_ocs_170_2026',paragraphs([340])).
et_provenance_page('c170_2026_et_00340','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00340','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00341','ET 13.12','Os ajustes de pagamento estabelecidos poderao ser efetuados na fatura que corresponde a competéncia imediatamente posterior Aquela da ocorréncia de violagao ou em faturas posteriores, a critério do BNDES, a excecao da cobranga referente a violagao ocorrida no ultimo ano de vigéncia do Contrato de prestagao do servigo, quando o desconto devera ser pago pela CONTRATADA por meio de ressarcimento financeiro (pagamento de boleto bancario, transferéncia para conta ou outra forma que o BNDES informar).').
clause_of('c170_2026_et_00341','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',341,'Os ajustes de pagamento estabelecidos poderao ser efetuados na fatura que corresponde a competéncia imediatamente posterior Aquela da ocorréncia de violagao ou em faturas posteriores, a critério do BNDES, a excecao da cobranga referente a violagao ocorrida no ultimo ano de vigéncia do Contrato de prestagao do servigo, quando o desconto devera ser pago pela CONTRATADA por meio de ressarcimento financeiro (pagamento de boleto bancario, transferéncia para conta ou outra forma que o BNDES informar).').
et_source_item('et_ocs_170_2026',341,'pagina_42').
et_source_location('et_ocs_170_2026',341,pages([42])).
et_specification('et_ocs_170_2026',341,'automated_tape_library','documented_item','Os ajustes de pagamento estabelecidos poderao ser efetuados na fatura que corresponde a competéncia imediatamente posterior Aquela da ocorréncia de violagao ou em faturas posteriores, a critério do BNDES, a excecao da cobranga referente a violagao ocorrida no ultimo ano de vigéncia do Contrato de prestagao do servigo, quando o desconto devera ser pago pela CONTRATADA por meio de ressarcimento financeiro (pagamento de boleto bancario, transferéncia para conta ou outra forma que o BNDES informar).').
et_provenance('c170_2026_et_00341','et_ocs_170_2026',paragraphs([341])).
et_provenance_page('c170_2026_et_00341','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00341','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00342','ET 13.12','14, PENALIDADES').
clause_of('c170_2026_et_00342','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',342,'14, PENALIDADES').
et_source_item('et_ocs_170_2026',342,'pagina_42').
et_source_location('et_ocs_170_2026',342,pages([42])).
et_specification('et_ocs_170_2026',342,'automated_tape_library','documented_item','14, PENALIDADES').
et_provenance('c170_2026_et_00342','et_ocs_170_2026',paragraphs([342])).
et_provenance_page('c170_2026_et_00342','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00342','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00343','ET 13.12','Em caso de descumprimento das exigéncias expressamente formuladas pelo BNDES').
clause_of('c170_2026_et_00343','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',343,'Em caso de descumprimento das exigéncias expressamente formuladas pelo BNDES').
et_source_item('et_ocs_170_2026',343,'pagina_42').
et_source_location('et_ocs_170_2026',343,pages([42])).
et_specification('et_ocs_170_2026',343,'automated_tape_library','documented_item','Em caso de descumprimento das exigéncias expressamente formuladas pelo BNDES').
et_provenance('c170_2026_et_00343','et_ocs_170_2026',paragraphs([343])).
et_provenance_page('c170_2026_et_00343','et_ocs_170_2026',pages([42])).
et_clause_scope('c170_2026_et_00343','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00344','ET 13.12','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00344','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',344,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',344,'pagina_43').
et_source_location('et_ocs_170_2026',344,pages([43])).
et_specification('et_ocs_170_2026',344,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00344','et_ocs_170_2026',paragraphs([344])).
et_provenance_page('c170_2026_et_00344','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00344','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00345','ET 13.12','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00345','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',345,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',345,'pagina_43').
et_source_location('et_ocs_170_2026',345,pages([43])).
et_specification('et_ocs_170_2026',345,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00345','et_ocs_170_2026',paragraphs([345])).
et_provenance_page('c170_2026_et_00345','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00345','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00346','ET 13.12','prazos de nivel de servigo estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
clause_of('c170_2026_et_00346','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',346,'prazos de nivel de servigo estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
et_source_item('et_ocs_170_2026',346,'pagina_43').
et_source_location('et_ocs_170_2026',346,pages([43])).
et_specification('et_ocs_170_2026',346,'automated_tape_library','documented_item','prazos de nivel de servigo estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
et_provenance('c170_2026_et_00346','et_ocs_170_2026',paragraphs([346])).
et_provenance_page('c170_2026_et_00346','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00346','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00347','ET 14.1.3','14.1.3. | Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razao de qualquer descumprimento das demais obrigagdes contratuais, nao previstas nos itens acima; e').
clause_of('c170_2026_et_00347','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',347,'14.1.3. | Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razao de qualquer descumprimento das demais obrigagdes contratuais, nao previstas nos itens acima; e').
et_source_item('et_ocs_170_2026',347,'14.1.3').
et_source_location('et_ocs_170_2026',347,pages([43])).
et_specification('et_ocs_170_2026',347,'automated_tape_library','documented_item','14.1.3. | Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razao de qualquer descumprimento das demais obrigagdes contratuais, nao previstas nos itens acima; e').
et_provenance('c170_2026_et_00347','et_ocs_170_2026',paragraphs([347])).
et_provenance_page('c170_2026_et_00347','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00347','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00348','ET 14.1.4','14.1.4. Suspensao temporaria de participagao em licitagao e impedimento de contratar com o BNDES, pelo prazo previsto na legislagao, apurado em razao da natureza e gravidade da infragao cometida.').
clause_of('c170_2026_et_00348','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',348,'14.1.4. Suspensao temporaria de participagao em licitagao e impedimento de contratar com o BNDES, pelo prazo previsto na legislagao, apurado em razao da natureza e gravidade da infragao cometida.').
et_source_item('et_ocs_170_2026',348,'14.1.4').
et_source_location('et_ocs_170_2026',348,pages([43])).
et_specification('et_ocs_170_2026',348,'automated_tape_library','documented_item','14.1.4. Suspensao temporaria de participagao em licitagao e impedimento de contratar com o BNDES, pelo prazo previsto na legislagao, apurado em razao da natureza e gravidade da infragao cometida.').
et_provenance('c170_2026_et_00348','et_ocs_170_2026',paragraphs([348])).
et_provenance_page('c170_2026_et_00348','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00348','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00349','ET 14.1.4','O valor da multa respectiva podera ser descontado da nota fiscal ou de crédito existente no BNDES em relacao a respectiva CONTRATADA. Caso 0 valor da multa seja superior ao crédito existente, a diferenga sera cobrada na forma da lei.').
clause_of('c170_2026_et_00349','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',349,'O valor da multa respectiva podera ser descontado da nota fiscal ou de crédito existente no BNDES em relacao a respectiva CONTRATADA. Caso 0 valor da multa seja superior ao crédito existente, a diferenga sera cobrada na forma da lei.').
et_source_item('et_ocs_170_2026',349,'pagina_43').
et_source_location('et_ocs_170_2026',349,pages([43])).
et_specification('et_ocs_170_2026',349,'automated_tape_library','documented_item','O valor da multa respectiva podera ser descontado da nota fiscal ou de crédito existente no BNDES em relacao a respectiva CONTRATADA. Caso 0 valor da multa seja superior ao crédito existente, a diferenga sera cobrada na forma da lei.').
et_provenance('c170_2026_et_00349','et_ocs_170_2026',paragraphs([349])).
et_provenance_page('c170_2026_et_00349','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00349','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00350','ET 14.1.4','Em qualquer hipdtese de aplicagao de penalidades, serao assegurados a CONTRATADA em questao 0 contraditdrio e a ampla defesa.').
clause_of('c170_2026_et_00350','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',350,'Em qualquer hipdtese de aplicagao de penalidades, serao assegurados a CONTRATADA em questao 0 contraditdrio e a ampla defesa.').
et_source_item('et_ocs_170_2026',350,'pagina_43').
et_source_location('et_ocs_170_2026',350,pages([43])).
et_specification('et_ocs_170_2026',350,'automated_tape_library','documented_item','Em qualquer hipdtese de aplicagao de penalidades, serao assegurados a CONTRATADA em questao 0 contraditdrio e a ampla defesa.').
et_provenance('c170_2026_et_00350','et_ocs_170_2026',paragraphs([350])).
et_provenance_page('c170_2026_et_00350','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00350','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00351','ET 14.1.4','O somatério de todas as penalidades aplicadas em razao do item 14.1 acima estara limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigéncia contratual.').
clause_of('c170_2026_et_00351','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',351,'O somatério de todas as penalidades aplicadas em razao do item 14.1 acima estara limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigéncia contratual.').
et_source_item('et_ocs_170_2026',351,'pagina_43').
et_source_location('et_ocs_170_2026',351,pages([43])).
et_specification('et_ocs_170_2026',351,'automated_tape_library','documented_item','O somatério de todas as penalidades aplicadas em razao do item 14.1 acima estara limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigéncia contratual.').
et_provenance('c170_2026_et_00351','et_ocs_170_2026',paragraphs([351])).
et_provenance_page('c170_2026_et_00351','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00351','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00352','ET 14.1.4','A aplicagao das sangées previstas nao impede a rescisao do CONTRATO pelo BNDES, nas hipdteses legalmente previstas e conforme estabelecido no mesmo.').
clause_of('c170_2026_et_00352','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',352,'A aplicagao das sangées previstas nao impede a rescisao do CONTRATO pelo BNDES, nas hipdteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_item('et_ocs_170_2026',352,'pagina_43').
et_source_location('et_ocs_170_2026',352,pages([43])).
et_specification('et_ocs_170_2026',352,'automated_tape_library','documented_item','A aplicagao das sangées previstas nao impede a rescisao do CONTRATO pelo BNDES, nas hipdteses legalmente previstas e conforme estabelecido no mesmo.').
et_provenance('c170_2026_et_00352','et_ocs_170_2026',paragraphs([352])).
et_provenance_page('c170_2026_et_00352','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00352','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00353','ET 15','15. PRAZO DE VIGENCIA DO CONTRATO').
clause_of('c170_2026_et_00353','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',353,'15. PRAZO DE VIGENCIA DO CONTRATO').
et_source_item('et_ocs_170_2026',353,'15').
et_source_location('et_ocs_170_2026',353,pages([43])).
et_specification('et_ocs_170_2026',353,'automated_tape_library','documented_item','15. PRAZO DE VIGENCIA DO CONTRATO').
et_provenance('c170_2026_et_00353','et_ocs_170_2026',paragraphs([353])).
et_provenance_page('c170_2026_et_00353','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00353','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00354','ET 15','O Contrato a ser celebrado com a vencedora do certame devera ter a vigéncia a seguir:').
clause_of('c170_2026_et_00354','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',354,'O Contrato a ser celebrado com a vencedora do certame devera ter a vigéncia a seguir:').
et_source_item('et_ocs_170_2026',354,'pagina_43').
et_source_location('et_ocs_170_2026',354,pages([43])).
et_specification('et_ocs_170_2026',354,'automated_tape_library','documented_item','O Contrato a ser celebrado com a vencedora do certame devera ter a vigéncia a seguir:').
et_provenance('c170_2026_et_00354','et_ocs_170_2026',paragraphs([354])).
et_provenance_page('c170_2026_et_00354','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00354','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00355','ET 15.1.1','15.1.1. | Até 12 (doze) meses contados da assinatura do Contrato, considerando-se o somatorio dos prazos referentes a aquisicao dos equipamentos, instalacao, conforme prazos estabelecidos no item 9, e uma margem de seguranga, encerrando-se com a emissao do Termo de Recebimento Definitivo do equipamento;').
clause_of('c170_2026_et_00355','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',355,'15.1.1. | Até 12 (doze) meses contados da assinatura do Contrato, considerando-se o somatorio dos prazos referentes a aquisicao dos equipamentos, instalacao, conforme prazos estabelecidos no item 9, e uma margem de seguranga, encerrando-se com a emissao do Termo de Recebimento Definitivo do equipamento;').
et_source_item('et_ocs_170_2026',355,'15.1.1').
et_source_location('et_ocs_170_2026',355,pages([43])).
et_specification('et_ocs_170_2026',355,'automated_tape_library','documented_item','15.1.1. | Até 12 (doze) meses contados da assinatura do Contrato, considerando-se o somatorio dos prazos referentes a aquisicao dos equipamentos, instalacao, conforme prazos estabelecidos no item 9, e uma margem de seguranga, encerrando-se com a emissao do Termo de Recebimento Definitivo do equipamento;').
et_provenance('c170_2026_et_00355','et_ocs_170_2026',paragraphs([355])).
et_provenance_page('c170_2026_et_00355','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00355','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00356','ET 15.1.2','15.1.2. 60 (sessenta) meses contados da emissdo do “Termo de Recebimento da Instalagao”, no que se refere aos servicos de assisténcia técnica a solugao.').
clause_of('c170_2026_et_00356','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',356,'15.1.2. 60 (sessenta) meses contados da emissdo do “Termo de Recebimento da Instalagao”, no que se refere aos servicos de assisténcia técnica a solugao.').
et_source_item('et_ocs_170_2026',356,'15.1.2').
et_source_location('et_ocs_170_2026',356,pages([43])).
et_specification('et_ocs_170_2026',356,'automated_tape_library','documented_item','15.1.2. 60 (sessenta) meses contados da emissdo do “Termo de Recebimento da Instalagao”, no que se refere aos servicos de assisténcia técnica a solugao.').
et_provenance('c170_2026_et_00356','et_ocs_170_2026',paragraphs([356])).
et_provenance_page('c170_2026_et_00356','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00356','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00357','ET 15.1.3','15.1.3. Apds os 60 (sessenta) meses de vigéncia do contrato, caso seja configurada a hipotese prevista no inciso II do art. 71 da Lei n° 13.303/2016, sem prejuizo de eventuais alteragdes legislativas posteriores, ou conforme a legislagao vigente a época da prorrogagao que venha a disciplinar a matéria, o BNDES podera, de forma devidamente justificada, prorrogar o contrato por até mais 60 (sessenta) meses, mediante a concordancia da CONTRATADA.').
clause_of('c170_2026_et_00357','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',357,'15.1.3. Apds os 60 (sessenta) meses de vigéncia do contrato, caso seja configurada a hipotese prevista no inciso II do art. 71 da Lei n° 13.303/2016, sem prejuizo de eventuais alteragdes legislativas posteriores, ou conforme a legislagao vigente a época da prorrogagao que venha a disciplinar a matéria, o BNDES podera, de forma devidamente justificada, prorrogar o contrato por até mais 60 (sessenta) meses, mediante a concordancia da CONTRATADA.').
et_source_item('et_ocs_170_2026',357,'15.1.3').
et_source_location('et_ocs_170_2026',357,pages([43])).
et_specification('et_ocs_170_2026',357,'automated_tape_library','documented_item','15.1.3. Apds os 60 (sessenta) meses de vigéncia do contrato, caso seja configurada a hipotese prevista no inciso II do art. 71 da Lei n° 13.303/2016, sem prejuizo de eventuais alteragdes legislativas posteriores, ou conforme a legislagao vigente a época da prorrogagao que venha a disciplinar a matéria, o BNDES podera, de forma devidamente justificada, prorrogar o contrato por até mais 60 (sessenta) meses, mediante a concordancia da CONTRATADA.').
et_provenance('c170_2026_et_00357','et_ocs_170_2026',paragraphs([357])).
et_provenance_page('c170_2026_et_00357','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00357','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00358','ET 16','16. SUBCONTRATAGAO E CONSORCIO').
clause_of('c170_2026_et_00358','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',358,'16. SUBCONTRATAGAO E CONSORCIO').
et_source_item('et_ocs_170_2026',358,'16').
et_source_location('et_ocs_170_2026',358,pages([43])).
et_specification('et_ocs_170_2026',358,'automated_tape_library','documented_item','16. SUBCONTRATAGAO E CONSORCIO').
et_provenance('c170_2026_et_00358','et_ocs_170_2026',paragraphs([358])).
et_provenance_page('c170_2026_et_00358','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00358','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00359','ET 16','Serao vedadas a subcontratacgao e consércios de qualquer parcela do objeto contratual.').
clause_of('c170_2026_et_00359','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',359,'Serao vedadas a subcontratacgao e consércios de qualquer parcela do objeto contratual.').
et_source_item('et_ocs_170_2026',359,'pagina_43').
et_source_location('et_ocs_170_2026',359,pages([43])).
et_specification('et_ocs_170_2026',359,'automated_tape_library','documented_item','Serao vedadas a subcontratacgao e consércios de qualquer parcela do objeto contratual.').
et_provenance('c170_2026_et_00359','et_ocs_170_2026',paragraphs([359])).
et_provenance_page('c170_2026_et_00359','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00359','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00360','ET 17','17. REAJUSTE').
clause_of('c170_2026_et_00360','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',360,'17. REAJUSTE').
et_source_item('et_ocs_170_2026',360,'17').
et_source_location('et_ocs_170_2026',360,pages([43])).
et_specification('et_ocs_170_2026',360,'automated_tape_library','documented_item','17. REAJUSTE').
et_provenance('c170_2026_et_00360','et_ocs_170_2026',paragraphs([360])).
et_provenance_page('c170_2026_et_00360','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00360','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00361','ET 17.1','17.1. O equilibrio econédmico-financeiro do contrato sera mantido, conforme o caso, pela revisao ou pelo reajuste, observados os limites e condigdes constantes da minuta de').
clause_of('c170_2026_et_00361','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',361,'17.1. O equilibrio econédmico-financeiro do contrato sera mantido, conforme o caso, pela revisao ou pelo reajuste, observados os limites e condigdes constantes da minuta de').
et_source_item('et_ocs_170_2026',361,'17.1').
et_source_location('et_ocs_170_2026',361,pages([43])).
et_specification('et_ocs_170_2026',361,'automated_tape_library','documented_item','17.1. O equilibrio econédmico-financeiro do contrato sera mantido, conforme o caso, pela revisao ou pelo reajuste, observados os limites e condigdes constantes da minuta de').
et_provenance('c170_2026_et_00361','et_ocs_170_2026',paragraphs([361])).
et_provenance_page('c170_2026_et_00361','et_ocs_170_2026',pages([43])).
et_clause_scope('c170_2026_et_00361','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00362','ET 17.1','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00362','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',362,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',362,'pagina_44').
et_source_location('et_ocs_170_2026',362,pages([44])).
et_specification('et_ocs_170_2026',362,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00362','et_ocs_170_2026',paragraphs([362])).
et_provenance_page('c170_2026_et_00362','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00362','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00363','ET 17.1','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00363','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',363,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',363,'pagina_44').
et_source_location('et_ocs_170_2026',363,pages([44])).
et_specification('et_ocs_170_2026',363,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00363','et_ocs_170_2026',paragraphs([363])).
et_provenance_page('c170_2026_et_00363','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00363','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00364','ET 17.1','Contrato aprovada pelo BNDES. O reajuste estara limitado ao indice de Custo de Tecnologia da Informagao - ICTI, divulgado pelo Instituto de Pesquisa Econémica Aplicada — IPEA, ou outro indice que vier a substitui-lo.').
clause_of('c170_2026_et_00364','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',364,'Contrato aprovada pelo BNDES. O reajuste estara limitado ao indice de Custo de Tecnologia da Informagao - ICTI, divulgado pelo Instituto de Pesquisa Econémica Aplicada — IPEA, ou outro indice que vier a substitui-lo.').
et_source_item('et_ocs_170_2026',364,'pagina_44').
et_source_location('et_ocs_170_2026',364,pages([44])).
et_specification('et_ocs_170_2026',364,'automated_tape_library','documented_item','Contrato aprovada pelo BNDES. O reajuste estara limitado ao indice de Custo de Tecnologia da Informagao - ICTI, divulgado pelo Instituto de Pesquisa Econémica Aplicada — IPEA, ou outro indice que vier a substitui-lo.').
et_provenance('c170_2026_et_00364','et_ocs_170_2026',paragraphs([364])).
et_provenance_page('c170_2026_et_00364','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00364','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00365','ET 18','18. VALOR ESTIMADO DA LICITACAO').
clause_of('c170_2026_et_00365','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',365,'18. VALOR ESTIMADO DA LICITACAO').
et_source_item('et_ocs_170_2026',365,'18').
et_source_location('et_ocs_170_2026',365,pages([44])).
et_specification('et_ocs_170_2026',365,'automated_tape_library','documented_item','18. VALOR ESTIMADO DA LICITACAO').
et_provenance('c170_2026_et_00365','et_ocs_170_2026',paragraphs([365])).
et_provenance_page('c170_2026_et_00365','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00365','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00366','ET 18.1','18.1. O valor estimado maximo global, para aquisicao de 1 (um) equipamento fitoteca automatizada compativel com o modelo de fita IBM 3592 JC e os servigos de instalagao, configuragao, garantia e assisténcia técnica pelo prazo de 60 (sessenta) meses é R$ 3.818.140,40 (trés milhdes, oitocentos e dezoito mil, cento e quarenta reais e quarenta centavos). Sendo o valor maximo estimado por item:').
clause_of('c170_2026_et_00366','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',366,'18.1. O valor estimado maximo global, para aquisicao de 1 (um) equipamento fitoteca automatizada compativel com o modelo de fita IBM 3592 JC e os servigos de instalagao, configuragao, garantia e assisténcia técnica pelo prazo de 60 (sessenta) meses é R$ 3.818.140,40 (trés milhdes, oitocentos e dezoito mil, cento e quarenta reais e quarenta centavos). Sendo o valor maximo estimado por item:').
et_source_item('et_ocs_170_2026',366,'18.1').
et_source_location('et_ocs_170_2026',366,pages([44])).
et_specification('et_ocs_170_2026',366,'automated_tape_library','documented_item','18.1. O valor estimado maximo global, para aquisicao de 1 (um) equipamento fitoteca automatizada compativel com o modelo de fita IBM 3592 JC e os servigos de instalagao, configuragao, garantia e assisténcia técnica pelo prazo de 60 (sessenta) meses é R$ 3.818.140,40 (trés milhdes, oitocentos e dezoito mil, cento e quarenta reais e quarenta centavos). Sendo o valor maximo estimado por item:').
et_provenance('c170_2026_et_00366','et_ocs_170_2026',paragraphs([366])).
et_provenance_page('c170_2026_et_00366','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00366','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00367','ET 18.1','18.1.1.R$ 2.098.985,17 (dois milhdes, noventa e oito mil, novecentos e oitenta e cinco reais e dezessete centavos) para o item Fitoteca;').
clause_of('c170_2026_et_00367','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',367,'18.1.1.R$ 2.098.985,17 (dois milhdes, noventa e oito mil, novecentos e oitenta e cinco reais e dezessete centavos) para o item Fitoteca;').
et_source_item('et_ocs_170_2026',367,'pagina_44').
et_source_location('et_ocs_170_2026',367,pages([44])).
et_specification('et_ocs_170_2026',367,'automated_tape_library','documented_item','18.1.1.R$ 2.098.985,17 (dois milhdes, noventa e oito mil, novecentos e oitenta e cinco reais e dezessete centavos) para o item Fitoteca;').
et_provenance('c170_2026_et_00367','et_ocs_170_2026',paragraphs([367])).
et_provenance_page('c170_2026_et_00367','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00367','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00368','ET 18.1','18.1.2.R$ 107.493,33 (cento e sete mil, quatrocentos e noventa e trés reais e trinta e trés centavos) para o item Instalagao;').
clause_of('c170_2026_et_00368','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',368,'18.1.2.R$ 107.493,33 (cento e sete mil, quatrocentos e noventa e trés reais e trinta e trés centavos) para o item Instalagao;').
et_source_item('et_ocs_170_2026',368,'pagina_44').
et_source_location('et_ocs_170_2026',368,pages([44])).
et_specification('et_ocs_170_2026',368,'automated_tape_library','documented_item','18.1.2.R$ 107.493,33 (cento e sete mil, quatrocentos e noventa e trés reais e trinta e trés centavos) para o item Instalagao;').
et_provenance('c170_2026_et_00368','et_ocs_170_2026',paragraphs([368])).
et_provenance_page('c170_2026_et_00368','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00368','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00369','ET 18.1','18.1.3.R$ 48.562,40 (quarenta e oito mil, quinhentos e sessenta e dois reais e quarenta centavos) para o item Fitas para Limpeza; e').
clause_of('c170_2026_et_00369','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',369,'18.1.3.R$ 48.562,40 (quarenta e oito mil, quinhentos e sessenta e dois reais e quarenta centavos) para o item Fitas para Limpeza; e').
et_source_item('et_ocs_170_2026',369,'pagina_44').
et_source_location('et_ocs_170_2026',369,pages([44])).
et_specification('et_ocs_170_2026',369,'automated_tape_library','documented_item','18.1.3.R$ 48.562,40 (quarenta e oito mil, quinhentos e sessenta e dois reais e quarenta centavos) para o item Fitas para Limpeza; e').
et_provenance('c170_2026_et_00369','et_ocs_170_2026',paragraphs([369])).
et_provenance_page('c170_2026_et_00369','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00369','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00370','ET 18.1','18.1.4.R$ 1.563.099,50 (um milhdo, quinhentos e sessenta e trés mil, noventa e nove reais e cinquenta centavos) para o item Suporte e Assisténcia Técnica.').
clause_of('c170_2026_et_00370','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',370,'18.1.4.R$ 1.563.099,50 (um milhdo, quinhentos e sessenta e trés mil, noventa e nove reais e cinquenta centavos) para o item Suporte e Assisténcia Técnica.').
et_source_item('et_ocs_170_2026',370,'pagina_44').
et_source_location('et_ocs_170_2026',370,pages([44])).
et_specification('et_ocs_170_2026',370,'automated_tape_library','documented_item','18.1.4.R$ 1.563.099,50 (um milhdo, quinhentos e sessenta e trés mil, noventa e nove reais e cinquenta centavos) para o item Suporte e Assisténcia Técnica.').
et_provenance('c170_2026_et_00370','et_ocs_170_2026',paragraphs([370])).
et_provenance_page('c170_2026_et_00370','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00370','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00371','ET 18.2','18.2. Cabe ressaltar que o valor global estimado constitui o maximo aceitavel pelo BNDES no procedimento licitatorio.').
clause_of('c170_2026_et_00371','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',371,'18.2. Cabe ressaltar que o valor global estimado constitui o maximo aceitavel pelo BNDES no procedimento licitatorio.').
et_source_item('et_ocs_170_2026',371,'18.2').
et_source_location('et_ocs_170_2026',371,pages([44])).
et_specification('et_ocs_170_2026',371,'automated_tape_library','documented_item','18.2. Cabe ressaltar que o valor global estimado constitui o maximo aceitavel pelo BNDES no procedimento licitatorio.').
et_provenance('c170_2026_et_00371','et_ocs_170_2026',paragraphs([371])).
et_provenance_page('c170_2026_et_00371','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00371','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00372','ET 19','19. GARANTIA CONTRATUAL').
clause_of('c170_2026_et_00372','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',372,'19. GARANTIA CONTRATUAL').
et_source_item('et_ocs_170_2026',372,'19').
et_source_location('et_ocs_170_2026',372,pages([44])).
et_specification('et_ocs_170_2026',372,'automated_tape_library','documented_item','19. GARANTIA CONTRATUAL').
et_provenance('c170_2026_et_00372','et_ocs_170_2026',paragraphs([372])).
et_provenance_page('c170_2026_et_00372','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00372','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00373','ET 19.1','19.1. ACONTRATADA devera prestar garantia contratual, no prazo de até 10 dias Uteis apds a convocacao pelo Gestor do Contrato, prorrogaveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1° da Lei n° 13.303/2016.').
clause_of('c170_2026_et_00373','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',373,'19.1. ACONTRATADA devera prestar garantia contratual, no prazo de até 10 dias Uteis apds a convocacao pelo Gestor do Contrato, prorrogaveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1° da Lei n° 13.303/2016.').
et_source_item('et_ocs_170_2026',373,'19.1').
et_source_location('et_ocs_170_2026',373,pages([44])).
et_specification('et_ocs_170_2026',373,'automated_tape_library','documented_item','19.1. ACONTRATADA devera prestar garantia contratual, no prazo de até 10 dias Uteis apds a convocacao pelo Gestor do Contrato, prorrogaveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1° da Lei n° 13.303/2016.').
et_provenance('c170_2026_et_00373','et_ocs_170_2026',paragraphs([373])).
et_provenance_page('c170_2026_et_00373','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00373','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00374','ET 20','20. OBRIGACOES ESPECIAIS DA CONTRATADA').
clause_of('c170_2026_et_00374','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',374,'20. OBRIGACOES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_170_2026',374,'20').
et_source_location('et_ocs_170_2026',374,pages([44])).
et_specification('et_ocs_170_2026',374,'automated_tape_library','documented_item','20. OBRIGACOES ESPECIAIS DA CONTRATADA').
et_provenance('c170_2026_et_00374','et_ocs_170_2026',paragraphs([374])).
et_provenance_page('c170_2026_et_00374','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00374','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00375','ET 20','Constituem obrigagdes especiais da CONTRATADA:').
clause_of('c170_2026_et_00375','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',375,'Constituem obrigagdes especiais da CONTRATADA:').
et_source_item('et_ocs_170_2026',375,'pagina_44').
et_source_location('et_ocs_170_2026',375,pages([44])).
et_specification('et_ocs_170_2026',375,'automated_tape_library','documented_item','Constituem obrigagdes especiais da CONTRATADA:').
et_provenance('c170_2026_et_00375','et_ocs_170_2026',paragraphs([375])).
et_provenance_page('c170_2026_et_00375','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00375','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00376','ET 20.1','20.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, nao podendo, em qualquer hipotese, transferir a outras empresas a responsabilidade por problemas ocorridos na execugao do servigo.').
clause_of('c170_2026_et_00376','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',376,'20.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, nao podendo, em qualquer hipotese, transferir a outras empresas a responsabilidade por problemas ocorridos na execugao do servigo.').
et_source_item('et_ocs_170_2026',376,'20.1').
et_source_location('et_ocs_170_2026',376,pages([44])).
et_specification('et_ocs_170_2026',376,'automated_tape_library','documented_item','20.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, nao podendo, em qualquer hipotese, transferir a outras empresas a responsabilidade por problemas ocorridos na execugao do servigo.').
et_provenance('c170_2026_et_00376','et_ocs_170_2026',paragraphs([376])).
et_provenance_page('c170_2026_et_00376','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00376','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00377','ET 20.2','20.2. Indicar um profissional para a fungao de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigagdes contratuais, e para participar de reunides de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of('c170_2026_et_00377','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',377,'20.2. Indicar um profissional para a fungao de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigagdes contratuais, e para participar de reunides de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_170_2026',377,'20.2').
et_source_location('et_ocs_170_2026',377,pages([44])).
et_specification('et_ocs_170_2026',377,'automated_tape_library','documented_item','20.2. Indicar um profissional para a fungao de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigagdes contratuais, e para participar de reunides de acompanhamento, sempre que solicitado pelo BNDES.').
et_provenance('c170_2026_et_00377','et_ocs_170_2026',paragraphs([377])).
et_provenance_page('c170_2026_et_00377','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00377','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00378','ET 20.3','20.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais e demais informagdes, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, sendo vedada a divulgagao das informacées obtidas a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados.').
clause_of('c170_2026_et_00378','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',378,'20.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais e demais informagdes, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, sendo vedada a divulgagao das informacées obtidas a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados.').
et_source_item('et_ocs_170_2026',378,'20.3').
et_source_location('et_ocs_170_2026',378,pages([44])).
et_specification('et_ocs_170_2026',378,'automated_tape_library','documented_item','20.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais e demais informagdes, nao tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratagao, sendo vedada a divulgagao das informacées obtidas a terceiros em geral, e em especial a quaisquer meios de comunicagao publicos e/ou privados.').
et_provenance('c170_2026_et_00378','et_ocs_170_2026',paragraphs([378])).
et_provenance_page('c170_2026_et_00378','et_ocs_170_2026',pages([44])).
et_clause_scope('c170_2026_et_00378','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00379','ET 20.3','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
clause_of('c170_2026_et_00379','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',379,'Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_source_item('et_ocs_170_2026',379,'pagina_45').
et_source_location('et_ocs_170_2026',379,pages([45])).
et_specification('et_ocs_170_2026',379,'automated_tape_library','documented_item','Classificagao: Documento Controlado (Lei n® 13.303/2016) até a data de publicagio do edital').
et_provenance('c170_2026_et_00379','et_ocs_170_2026',paragraphs([379])).
et_provenance_page('c170_2026_et_00379','et_ocs_170_2026',pages([45])).
et_clause_scope('c170_2026_et_00379','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00380','ET 20.3','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
clause_of('c170_2026_et_00380','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',380,'4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_source_item('et_ocs_170_2026',380,'pagina_45').
et_source_location('et_ocs_170_2026',380,pages([45])).
et_specification('et_ocs_170_2026',380,'automated_tape_library','documented_item','4) BNDES Resbicdo de Aces: Empresas do Sema BNDES').
et_provenance('c170_2026_et_00380','et_ocs_170_2026',paragraphs([380])).
et_provenance_page('c170_2026_et_00380','et_ocs_170_2026',pages([45])).
et_clause_scope('c170_2026_et_00380','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00381','ET 20.4','20.4. Apresentar, antes do inicio da prestagao dos servigos, Termo de Confidencialidade — Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais.').
clause_of('c170_2026_et_00381','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',381,'20.4. Apresentar, antes do inicio da prestagao dos servigos, Termo de Confidencialidade — Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais.').
et_source_item('et_ocs_170_2026',381,'20.4').
et_source_location('et_ocs_170_2026',381,pages([45])).
et_specification('et_ocs_170_2026',381,'automated_tape_library','documented_item','20.4. Apresentar, antes do inicio da prestagao dos servigos, Termo de Confidencialidade — Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais.').
et_provenance('c170_2026_et_00381','et_ocs_170_2026',paragraphs([381])).
et_provenance_page('c170_2026_et_00381','et_ocs_170_2026',pages([45])).
et_clause_scope('c170_2026_et_00381','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00382','ET 20.5','20.5. Apresentar, antes do inicio da prestagao dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade — Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais.').
clause_of('c170_2026_et_00382','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',382,'20.5. Apresentar, antes do inicio da prestagao dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade — Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais.').
et_source_item('et_ocs_170_2026',382,'20.5').
et_source_location('et_ocs_170_2026',382,pages([45])).
et_specification('et_ocs_170_2026',382,'automated_tape_library','documented_item','20.5. Apresentar, antes do inicio da prestagao dos servigos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade — Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais.').
et_provenance('c170_2026_et_00382','et_ocs_170_2026',paragraphs([382])).
et_provenance_page('c170_2026_et_00382','et_ocs_170_2026',pages([45])).
et_clause_scope('c170_2026_et_00382','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00383','ET 20.6','20.6. Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no item 20.5.').
clause_of('c170_2026_et_00383','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',383,'20.6. Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no item 20.5.').
et_source_item('et_ocs_170_2026',383,'20.6').
et_source_location('et_ocs_170_2026',383,pages([45])).
et_specification('et_ocs_170_2026',383,'automated_tape_library','documented_item','20.6. Adotar medidas de seguranga adequadas, no ambito das atividades sob seu controle, para a manutengao do sigilo referido no item 20.5.').
et_provenance('c170_2026_et_00383','et_ocs_170_2026',paragraphs([383])).
et_provenance_page('c170_2026_et_00383','et_ocs_170_2026',pages([45])).
et_clause_scope('c170_2026_et_00383','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00384','ET 20.7','20.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
clause_of('c170_2026_et_00384','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',384,'20.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
et_source_item('et_ocs_170_2026',384,'20.7').
et_source_location('et_ocs_170_2026',384,pages([45])).
et_specification('et_ocs_170_2026',384,'automated_tape_library','documented_item','20.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
et_provenance('c170_2026_et_00384','et_ocs_170_2026',paragraphs([384])).
et_provenance_page('c170_2026_et_00384','et_ocs_170_2026',pages([45])).
et_clause_scope('c170_2026_et_00384','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00385','ET 20.8','20.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagao no cumprimento do objeto contratado.').
clause_of('c170_2026_et_00385','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',385,'20.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagao no cumprimento do objeto contratado.').
et_source_item('et_ocs_170_2026',385,'20.8').
et_source_location('et_ocs_170_2026',385,pages([45])).
et_specification('et_ocs_170_2026',385,'automated_tape_library','documented_item','20.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagao no cumprimento do objeto contratado.').
et_provenance('c170_2026_et_00385','et_ocs_170_2026',paragraphs([385])).
et_provenance_page('c170_2026_et_00385','et_ocs_170_2026',pages([45])).
et_clause_scope('c170_2026_et_00385','general').
contract_clause('contrato_ocs_170_2026','c170_2026_et_00386','ET 20.9','20.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execugao do objeto contratado. A fiscalizagd4o ou o acompanhamento do BNDES nao excluira ou reduzira essa responsabilidade da CONTRATADA.').
clause_of('c170_2026_et_00386','contrato_ocs_170_2026').
et_source_paragraph('et_ocs_170_2026',386,'20.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execugao do objeto contratado. A fiscalizagd4o ou o acompanhamento do BNDES nao excluira ou reduzira essa responsabilidade da CONTRATADA.').
et_source_item('et_ocs_170_2026',386,'20.9').
et_source_location('et_ocs_170_2026',386,pages([45])).
et_specification('et_ocs_170_2026',386,'automated_tape_library','documented_item','20.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execugao do objeto contratado. A fiscalizagd4o ou o acompanhamento do BNDES nao excluira ou reduzira essa responsabilidade da CONTRATADA.').
et_provenance('c170_2026_et_00386','et_ocs_170_2026',paragraphs([386])).
et_provenance_page('c170_2026_et_00386','et_ocs_170_2026',pages([45])).
et_clause_scope('c170_2026_et_00386','general').
et_document('et_ocs_170_2026','Contrato_OCS_170_2026.pdf','96f775ad73a712f117bbe152dc18966c7474209544ff4eed283633de902a76a2').
et_document_for_contract('et_ocs_170_2026','contrato_ocs_170_2026').
et_document_pdf_pages('et_ocs_170_2026',[23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45]).
et_document_link('et_ocs_170_2026','contrato_ocs_170_2026','c170_2026_main_00004').
annex_document_status('contrato_ocs_170_2026',2,'contract_annex_document').
annex_source_unit('doc_ocs_170_2026',2,'page_46',[46],'Telefone e WhatsApp: (41) 2118-7021 VS DATA © vsciata.com.br / governo@vsdata.com.br ig MATRIZ — Av. Silva Jardim, 2600 — CJ 204 — Curitiba/ PR 9g PROPOSTA COMERCIAL AO PREGAO ELETRONICO N° 008/2026 - BNDES Ao, BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES EDITAL DE PREGAO ELETRONICO N° 008/2026 - BNDES NOME: VS DATA COMERCIO & DISTRIBUICAO LTDA NPI: 07.268.152/0004-61 ENDEREGO: ROD. ANTONIO HEIL, 6250, KM 06 GALPAOC MODULO 38 BAIRRO: ITAIPAVA CIDADE / ESTADO: ITAJAI/SC CEP: 88.318-112 CONTATO: SETOR DE LICITACOES TELEFONE: 41 2118-7021 E-MAIL: governo@vsdata.com.br / —79©vsdata.com.br / TEA vscata.com.br Dados da autoridade competente que assinard o contrato: Nome: Leticya Hilario Raddi Mira Cargo: Diretora de Aliangas e Operagées Documento de Identidace: [a Cr Nacionalidade: DESCRIGAO DO OBJETO OFERTADO: Estamos ofertando 01 (um) equipamento de fitoteca automatizada IBM TS4500, tipo 3584, modelo L25 com 12 (doze) drives de fita IBM TS1160, tipo 3592, modelo 60F, compativel com o modelo de fita IBM 3592 JC, assim como as fitas de limpeza, na quantidade de até 40 (quarenta), os servigos de instalagdo, configuracao, garantia e assisténcia técnica, de acordo com o Edital do PREGAO ELETRONICO N° 013/2026. IBM TS4500 AVS DATA COMERCIO & DISTRIBUICAO LTDA informa que fica assegurado o direito da proponente quanto ao reestabelecimento do equilibrio econdmico-financeiro do contrato no caso de majoragio da carga tributdria efetiva suportada por ela em decorréncia do impacto da instituicgo do IBS (Imposto sobre Bens e Servigos) e da CBS (Contribuiggo Social sobre Bens e Servicos) pela Lei Complementar 214/2025 Nos precos mencionados esto inclusos todos os custos necessdrios para a fornecimento, bem como todos os tributos, custos financeiros, fretes e seguros Para sua referéncia, o Contrato de Licenca IBM para cédigos de maquina e mais instrugdes so explicadas no link abaixo: https://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Z125-5468-06_09-2015_pt_BR.pdf Partner Platinum Partner').
annex_source_unit('doc_ocs_170_2026',2,'page_47',[47],'Telefone e WhatsApp: (41) 2118-7021 VS DATA HERE © vsdata.com.br / governo@vsdata.com.br ig MATRIZ — Av. Silva Jardim, 2600 — CJ 204 — Curitiba/ PR 9g Todas as caracteristicas dos equipamentos utilizados estao comprovadas dentro da planilha Ponto a Ponto entregue junto com esta proposta, atendendo plenamente os requerimentos do Edital do PREGAO ELETRONICO N° 013/2026. Todos os equipamentos sao novos, originais, de primeiro uso, assim como as fitas de limpeza serao entregues acondicionadas em embalagem original de fabrica, lacrada e plenamente compativeis com drives de fita padrao IBM TS1160/ TS1150, que atendem integralmente as recomendagoes técnicas do fabricante dos drives quanto ao processo de limpeza automatica. Todos os equipamentos possuem garantia/manutengao de 60 (sessenta meses), com atendimento 24x7 (vinte quatro horas, sete dias por semana), com tempo de solugdo de até 12 (doze) horas, de acordo com os requerimentos do Edital do PREGAO ELETRONICO N° 013/2026. Para consultas dos catélogos e manuais dos equipamentos ofertados, os seguintes sites poderdo ser consultados: https://www.ibm.com/products/ts4500 https://www.ibm.com/downloads/documents/us-en/10¢31775c6d400a0 https://www.ibm.com/docs/en/announcements/ts4500-tape-library-l55d55s55125d25s25tr1 ?region=LA https://www.ibm.com/docs/en/announcements/archive/ENUSLG14-0101 https://www.ibm.com/docs/en/ts4500-tape-library/1.12.2?topic=overview https://www.redbooks.ibm.com/redbooks/pdfs/sg248235.pdf https://www.ibm.com/products/3592-tape-cartridge https://www.ibm.com/downloads/documents/us-en/10a99803d9afd75f Item Objeto Valor Unitario Valor Total Fitoteca IBM TS4500 3584-L25 com 1 12 drives de fita IBM TS1160 3592- 1 R$ 2.091.877,11 R$ 2.091.877,11 60F 2 Instalagao 1 R$ 107.493,33 R$ 107.493,33 3 Fitas para limpeza 18P7535 40 R$ 792,79 R$ 31.711,60 Total (A) ==> R$ 2.231.082,04 Quantidade (ANOS) Valor Anual Valor Total Suporte e Assisténcia Técnica R$ 302.619,90 R$ 1.513.099,50 Total (B) ==> R$ 1.513.099,50 Valor global (A+B)==> RS 3.744.181,54 AVS DATA COMERCIO & DISTRIBUICAO LTDA informa que fica assegurado o direito da proponente quanto ao reestabelecimento do equilibrio econdmico-financeiro do contrato no caso de majoragio da carga tributdria efetiva suportada por ela em decorréncia do impacto da instituicgo do IBS (Imposto sobre Bens e Servigos) e da CBS (Contribuiggo Social sobre Bens e Servicos) pela Lei Complementar 214/2025 Nos precos mencionados esto inclusos todos os custos necessdrios para a fornecimento, bem como todos os tributos, custos financeiros, fretes e seguros Para sua referéncia, o Contrato de Licenca IBM para cédigos de maquina e mais instrugdes so explicadas no link abaixo: https://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Z125-5468-06_09-2015_pt_BR.pdf Partner Platinum Partner').
annex_source_unit('doc_ocs_170_2026',2,'page_48',[48],'Telefone e WhatsApp: (41) 2118-7021 VS DATA HEE © vsdata.com.br / governo@vsdata.com.br ig MATRIZ — Av. Silva Jardim, 2600 — CJ 204 — Curitiba/ pr@ Olicitante VS DATA COMERCIO & DISTRIBUIGAO LTDA declara ter ciéncia e aceitar todas as exigéncias do Edital do Prego em referéncia, bem como todas as condigdes de execugao do objeto, propondo sua execucao pelo valor global de R$ 3.744.181,54 (trés milhdes, setecentos e quarenta e quatro mil, cento e oitenta e um reais e cinquenta e quatro centavos) observado(s) 0(s) valor(es) unitario(s)cotado(s) na(s) planitha(s) acima. Declara ainda, conforme disposto no Anexo | da Instrugao Normativa SGD/ME n° 01/2019, baseada no Acérdao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em atengao a garantia dos principios da isonomia e da selecdo da proposta mais vantajosa. Declara também que esta autorizada pelo fabricante para comercializar os equipamentos e assisténcia técnica descritos nestas Especificagdes Técnicas. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuigées, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Declara que a proposta comercial atende a todos os prazos, requisitos e especificagdes técnicas; Declara que esta autorizada pelo fabricante para comercializar os equipamentos e assisténcia técnica descritos nestas Especificagées Técnicas, e que nao obteve vantagens comerciais junto ao fabricante (registro de oportunidade). Declara que os produtos sdo novos e sem uso, sem reforma ou recondicionado e que nao hé previsdo de ser descontinuado, durante a vigéncia prevista para 0 Contrato. Por fim, o licitante VS DATA COMERCIO & DISTRIBUICAO LTDA informa que a validade da presente proposta 6 de 60 (sessenta) dias. Itajai/SC, 12 de maio de 2026. LETICYA HILARIO RADDI Assinado de forma digital por LETICVA HILARIO RADI MIRA Rs Dados: 2026.05.12 17:14:16 -034 VS DATA COMERCIO & DISTRIBUIGAO LTDA CNPJ 07.268.152/0004-61 Leticya Hilario Raddi Mira | CP Diretora de Aliangas e Operagées Procuradora AVS DATA COMERCIO & DISTRIBUICAO LTDA informa que fica assegurado o direito da proponente quanto ao reestabelecimento do equilibrio econdmico-financeiro do contrato no caso de majoragio da carga tributdria efetiva suportada por ela em decorréncia do impacto da instituicgo do IBS (Imposto sobre Bens e Servigos) e da CBS (Contribuiggo Social sobre Bens e Servicos) pela Lei Complementar 214/2025 Nos precos mencionados esto inclusos todos os custos necessdrios para a fornecimento, bem como todos os tributos, custos financeiros, fretes e seguros Para sua referéncia, o Contrato de Licenca IBM para cédigos de maquina e mais instrugdes so explicadas no link abaixo: https://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Z125-546 15 _pt_BR.pdf').
annex_document_status('contrato_ocs_170_2026',3,'contract_annex_document').
annex_source_unit('doc_ocs_170_2026',3,'page_49',[49],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Descrição Consequência Alocação do Risco Risco Mitigadoras Atraso na execução Possibilidade Diligência da Contratada. do objeto contratual de período empresa por culpa da sem cobertura contratada na Contratada. dos serviços execução contratuais contratual. previstos e aplicação de penalidades. Fatos retardadores Possibilidade Planejamento Contratada. ou impeditivos da de período empresarial. execução do sem cobertura Contrato próprios dos serviços do risco ordinário da contratuais atividade previstos e empresarial ou da orientação execução. técnica. Atraso na execução Possibilidade Cumprimento BNDES. do objeto contratual de Período pelo BNDES das por culpa do sem cobertura atividades BNDES. dos serviços necessárias a Risco Atinente ao contratuais regular execução Tempo da previstos. contratual. Execução Fatos retardadores Aumento do Revisão de BNDES. ou impeditivos da custo do preço. execução do produto e/ou Contrato que não do serviço. estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. ATI/DESET Página 49 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves David S. Boechat Coordenador ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matrícula 118168 Matrícula 95109').
annex_source_unit('doc_ocs_170_2026',3,'page_50',[50],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Categoria do Medidas Descrição Consequência Alocação do Risco Risco Mitigadoras Alteração de Aumento ou Planejamento Contratada. enquadramento diminuição do tributário. tributário, em razão lucro da do resultado ou de Contratada. mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da Aumento ou Previsão de BNDES, até o inflação. diminuição do reajuste anual. índice de custo do reajuste; produto e/ou Contratada, se do serviço. acima do índice de reajuste. Variação da taxa de Aumento ou Instrumentos Contratada. câmbio. diminuição do financeiros de custo do proteção cambial produto e/ou (hedge). do serviço. Risco da Atividade Elevação dos Aumento do Reajuste anual BNDES. Empresarial custos operacionais custo do de preço. para o produto e/ou desenvolvimento da do serviço. atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviços e mão de obra. Elevação de custos Aumento do Planejamento Contratada. operacionais custo do empresarial. definidos na linha produto e/ou anterior, quando do serviço. superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato. ATI/DESET Página 50 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves David S. Boechat Coordenador ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matrícula 118168 Matrícula 95109').
annex_source_unit('doc_ocs_170_2026',3,'page_51',[51],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Unidade Gestora: ATI/DESET Categoria do Medidas Descrição Consequência Alocação do Risco Risco Mitigadoras Impossibilidade Problemas na Mapeamento de BNDES. instalação de operação do customizações e atualização e/ou software. planejamento na correção fornecida implementação nos termos dos de melhorias do Risco Técnico software. serviços de suporte, e/ou em decorrência de Operacional customização realizada pelo BNDES e/ou terceiro a seu serviço. Responsabilização Débito ou Ressarcimento, Contratada. do crédito pelo BNDES por tributário Contratado, ou recolhimento ou fiscal (não retenção de indevido tributário). pagamento e em valor menor ou compensação Risco Tributário e maior que o com valores a Fiscal (não necessário, ou este devidos, da tributário). ainda quantia de ausência de despendida pelo recolhimento, BNDES. quando devido, sem que haja culpa do BNDES. Majoração de Aumento do Reequilíbrio BNDES. alíquotas dos valor total do contratual. tributos incidentes contrato. sobre a prestação dos serviços objeto do contrato. Risco Tributário e Fiscal ATI/DESET Página 51 Elaborado por: Revisado por: Gedir Fabiano de Moraes Gonçalves David S. Boechat Coordenador ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matrícula 118168 Matrícula 95109').
annex_document_status('contrato_ocs_170_2026',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_170_2026',4,'page_52',[52],'ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL VS DATA COMERCIO & DISTRIBUICAO LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 170/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 52').
annex_source_unit('doc_ocs_170_2026',4,'page_53',[53],'II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 170/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 170/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 170/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria 53').
annex_source_unit('doc_ocs_170_2026',4,'page_54',[54],'sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 170/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: 54').
annex_source_unit('doc_ocs_170_2026',4,'page_55',[55],'a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. 55').
annex_source_unit('doc_ocs_170_2026',4,'page_56',[56],'CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 170/2026. DE ACORDO, RESPONSÁVEL 56').
annex_document_status('contrato_ocs_170_2026',5,'template_only').
annex_source_unit('doc_ocs_170_2026',5,'page_57',[57],'ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 170/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: 57').
annex_source_unit('doc_ocs_170_2026',5,'page_58',[58],'I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 170/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 170/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. 58').
annex_source_unit('doc_ocs_170_2026',5,'page_59',[59],'CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 170/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 170/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados 59').
annex_source_unit('doc_ocs_170_2026',5,'page_60',[60],'pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 170/2026, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 60').
document_unit_parent('c170_2026_norm_0001','c170_2026_main_00004').
contract_provenance('c170_2026_norm_0001','doc_ocs_170_2026',paragraphs([4])).
contract_provenance_page('c170_2026_norm_0001','doc_ocs_170_2026',pages([1])).
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de 1 (um) equipamento fitoteca automatizada compatível com o modelo de fita IBM 3592 JC, fitas de limpeza e os serviços de instalação, configuração, garantia e assistência técnica, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c170_2026_norm_0001','contrato_ocs_170_2026').
contract_legal_relation('c170_2026_norm_0001','duty_to_act','c170_2026_provider','perform_contracted_service','none','general').
contract_action_target('c170_2026_norm_0001','perform_contracted_service','automated_tape_library').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c170_2026_lm_0001','duty_to_act').
instance_of('c170_2026_lm_0001','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0001','c170_2026_norm_0001').
legal_moment_bearer('c170_2026_lm_0001','c170_2026_provider').
legal_moment_action('c170_2026_lm_0001','perform_contracted_service').
legal_moment_condition('c170_2026_lm_0001','none').
legal_moment_part_of_agreement('c170_2026_lm_0001','contrato_ocs_170_2026').
legal_relation_instance('c170_2026_norm_0001','duty_to_act','c170_2026_provider','perform_contracted_service').
document_unit_parent('c170_2026_norm_0002','c170_2026_main_00148').
contract_provenance('c170_2026_norm_0002','doc_ocs_170_2026',paragraphs([148])).
contract_provenance_page('c170_2026_norm_0002','doc_ocs_170_2026',pages([17])).
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0002','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Gedir Fabiano de Moraes Gonçalves, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c170_2026_norm_0002','contrato_ocs_170_2026').
contract_legal_relation('c170_2026_norm_0002','right_to_action','c170_2026_customer','audit_contract_execution','none','general').
contract_action_target('c170_2026_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c170_2026_lm_0002','right_to_action').
instance_of('c170_2026_lm_0002','sc_entitlement').
legal_moment_source('c170_2026_lm_0002','c170_2026_norm_0002').
legal_moment_bearer('c170_2026_lm_0002','c170_2026_customer').
legal_moment_action('c170_2026_lm_0002','audit_contract_execution').
legal_moment_condition('c170_2026_lm_0002','none').
legal_moment_part_of_agreement('c170_2026_lm_0002','contrato_ocs_170_2026').
legal_relation_instance('c170_2026_norm_0002','right_to_action','c170_2026_customer','audit_contract_execution').
document_unit_parent('c170_2026_norm_0003','c170_2026_main_00123').
contract_provenance('c170_2026_norm_0003','doc_ocs_170_2026',paragraphs([123])).
contract_provenance_page('c170_2026_norm_0003','doc_ocs_170_2026',pages([14])).
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c170_2026_norm_0003','contrato_ocs_170_2026').
contract_legal_relation('c170_2026_norm_0003','duty_to_act','c170_2026_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c170_2026_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c170_2026_lm_0003','duty_to_act').
instance_of('c170_2026_lm_0003','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0003','c170_2026_norm_0003').
legal_moment_bearer('c170_2026_lm_0003','c170_2026_provider').
legal_moment_action('c170_2026_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c170_2026_lm_0003','none').
legal_moment_part_of_agreement('c170_2026_lm_0003','contrato_ocs_170_2026').
legal_relation_instance('c170_2026_norm_0003','duty_to_act','c170_2026_provider','comply_with_signed_confidentiality_term').
annex_source_unit('doc_ocs_170_2026',4,'clausula_primeira',[52],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 170/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_170_2026',4,'clausula_primeira','c170_2026_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c170_2026_norm_0004','doc_ocs_170_2026',4,'clausula_primeira',[52]).
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0004','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 170/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c170_2026_norm_0004','contrato_ocs_170_2026').
annex_legal_relation('c170_2026_norm_0004','duty_to_act','c170_2026_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c170_2026_norm_0004','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c170_2026_lm_0004','duty_to_act').
instance_of('c170_2026_lm_0004','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0004','c170_2026_norm_0004').
legal_moment_bearer('c170_2026_lm_0004','c170_2026_provider').
legal_moment_action('c170_2026_lm_0004','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c170_2026_lm_0004','none').
legal_moment_part_of_agreement('c170_2026_lm_0004','contrato_ocs_170_2026').
legal_relation_instance('c170_2026_norm_0004','duty_to_act','c170_2026_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c170_2026_norm_0005','c170_2026_main_00004').
contract_provenance('c170_2026_norm_0005','doc_ocs_170_2026',paragraphs([4])).
contract_provenance_page('c170_2026_norm_0005','doc_ocs_170_2026',pages([1])).
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0005','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de 1 (um) equipamento fitoteca automatizada compatível com o modelo de fita IBM 3592 JC, fitas de limpeza e os serviços de instalação, configuração, garantia e assistência técnica, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c170_2026_norm_0005','contrato_ocs_170_2026').
contract_legal_relation('c170_2026_norm_0005','duty_to_act','c170_2026_provider','supply_it_equipment','none','general').
contract_action_target('c170_2026_norm_0005','supply_it_equipment','customer_it_equipment').
action_type('supply_it_equipment').
action_label('supply_it_equipment','supply it equipment').
instance_of('c170_2026_lm_0005','duty_to_act').
instance_of('c170_2026_lm_0005','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0005','c170_2026_norm_0005').
legal_moment_bearer('c170_2026_lm_0005','c170_2026_provider').
legal_moment_action('c170_2026_lm_0005','supply_it_equipment').
legal_moment_condition('c170_2026_lm_0005','none').
legal_moment_part_of_agreement('c170_2026_lm_0005','contrato_ocs_170_2026').
legal_relation_instance('c170_2026_norm_0005','duty_to_act','c170_2026_provider','supply_it_equipment').
document_unit_parent('c170_2026_norm_0006','c170_2026_et_00200').
document_unit_parent('c170_2026_norm_0006','c170_2026_et_00208').
et_provenance('c170_2026_norm_0006','et_ocs_170_2026',paragraphs([200,208])).
et_provenance_page('c170_2026_norm_0006','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_norm_0006','general').
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0006','ET 11.2 / ET 11.8','A CONTRATADA deve providenciar o transporte da solugaéo e de quaisquer componentes necessarios a sua instalagao, tal como bastidores, até as localidades dos CPDs do BNDES, que poderdo ser avaliados através de vistoria. A instalagao devera contemplar todo o hardware da solugao. Todos os cabos de rede, fibras dticas, organizadores de cabos necessdarios para a interconexao dos equipamentos fornecidos com a rede do BNDES, além do que previsto nesta especificagao como responsabilidade do BNDES deverao ser fornecidos pela CONTRATADA.').
clause_of('c170_2026_norm_0006','contrato_ocs_170_2026').
et_legal_relation('c170_2026_norm_0006','duty_to_act','c170_2026_provider','install_it_equipment_in_customer_datacenters','none','general').
et_action_target('c170_2026_norm_0006','install_it_equipment_in_customer_datacenters','customer_datacenters').
action_type('install_it_equipment_in_customer_datacenters').
action_label('install_it_equipment_in_customer_datacenters','install it equipment in customer datacenters').
instance_of('c170_2026_lm_0006','duty_to_act').
instance_of('c170_2026_lm_0006','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0006','c170_2026_norm_0006').
legal_moment_bearer('c170_2026_lm_0006','c170_2026_provider').
legal_moment_action('c170_2026_lm_0006','install_it_equipment_in_customer_datacenters').
legal_moment_condition('c170_2026_lm_0006','none').
legal_moment_part_of_agreement('c170_2026_lm_0006','contrato_ocs_170_2026').
legal_relation_instance('c170_2026_norm_0006','duty_to_act','c170_2026_provider','install_it_equipment_in_customer_datacenters').
document_unit_parent('c170_2026_norm_0007','c170_2026_et_00200').
document_unit_parent('c170_2026_norm_0007','c170_2026_et_00206').
document_unit_parent('c170_2026_norm_0007','c170_2026_et_00208').
et_provenance('c170_2026_norm_0007','et_ocs_170_2026',paragraphs([200,206,208])).
et_provenance_page('c170_2026_norm_0007','et_ocs_170_2026',pages([35])).
et_clause_scope('c170_2026_norm_0007','general').
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0007','ET 11.2 / ET 11.6 / ET 11.8','A CONTRATADA deve providenciar o transporte da solugaéo e de quaisquer componentes necessarios a sua instalagao, tal como bastidores, até as localidades dos CPDs do BNDES, que poderdo ser avaliados através de vistoria. A instalagao devera ser realizada por pessoal técnico especializado da CONTRATADA. A instalagao devera contemplar todo o hardware da solugao. Todos os cabos de rede, fibras dticas, organizadores de cabos necessdarios para a interconexao dos equipamentos fornecidos com a rede do BNDES, além do que previsto nesta especificagao como responsabilidade do BNDES deverao ser fornecidos pela CONTRATADA.').
clause_of('c170_2026_norm_0007','contrato_ocs_170_2026').
et_legal_relation('c170_2026_norm_0007','duty_to_act','c170_2026_provider','allocate_staff_with_it_asset_access_at_bank','none','general').
et_action_target('c170_2026_norm_0007','allocate_staff_with_it_asset_access_at_bank','customer_it_assets').
action_type('allocate_staff_with_it_asset_access_at_bank').
action_label('allocate_staff_with_it_asset_access_at_bank','allocate staff with it asset access at bank').
instance_of('c170_2026_lm_0007','duty_to_act').
instance_of('c170_2026_lm_0007','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0007','c170_2026_norm_0007').
legal_moment_bearer('c170_2026_lm_0007','c170_2026_provider').
legal_moment_action('c170_2026_lm_0007','allocate_staff_with_it_asset_access_at_bank').
legal_moment_condition('c170_2026_lm_0007','none').
legal_moment_part_of_agreement('c170_2026_lm_0007','contrato_ocs_170_2026').
legal_relation_instance('c170_2026_norm_0007','duty_to_act','c170_2026_provider','allocate_staff_with_it_asset_access_at_bank').
document_unit_parent('c170_2026_norm_0008','c170_2026_et_00224').
et_provenance('c170_2026_norm_0008','et_ocs_170_2026',paragraphs([224])).
et_provenance_page('c170_2026_norm_0008','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_norm_0008','general').
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0008','ET 12.1','12.1. A prestagao do servico de assisténcia técnica abrangera todos os componentes, de software e de hardware, fornecidos como parte da solugao do equipamento.').
clause_of('c170_2026_norm_0008','contrato_ocs_170_2026').
et_legal_relation('c170_2026_norm_0008','duty_to_act','c170_2026_provider','provide_technical_support','none','general').
et_action_target('c170_2026_norm_0008','provide_technical_support','customer_it_equipment').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c170_2026_lm_0008','duty_to_act').
instance_of('c170_2026_lm_0008','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0008','c170_2026_norm_0008').
legal_moment_bearer('c170_2026_lm_0008','c170_2026_provider').
legal_moment_action('c170_2026_lm_0008','provide_technical_support').
legal_moment_condition('c170_2026_lm_0008','none').
legal_moment_part_of_agreement('c170_2026_lm_0008','contrato_ocs_170_2026').
legal_relation_instance('c170_2026_norm_0008','duty_to_act','c170_2026_provider','provide_technical_support').
document_unit_parent('c170_2026_norm_0009','c170_2026_et_00245').
et_provenance('c170_2026_norm_0009','et_ocs_170_2026',paragraphs([245])).
et_provenance_page('c170_2026_norm_0009','et_ocs_170_2026',pages([37])).
et_clause_scope('c170_2026_norm_0009','general').
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0009','ET 12.8','O servico de assisténcia técnica devera ser on site, ou seja, deve ser possivel que um técnico da CONTRATADA seja deslocado as dependéncias do BNDES descritas no item 2 a fim de resolver o problema dentro do maximo prazo estipulado no nivel minimo de servico do item 13, a qualquer hora do dia.').
clause_of('c170_2026_norm_0009','contrato_ocs_170_2026').
et_legal_relation('c170_2026_norm_0009','duty_to_act','c170_2026_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c170_2026_norm_0009','make_technician_available_for_on_site_support','customer_facilities').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
instance_of('c170_2026_lm_0009','duty_to_act').
instance_of('c170_2026_lm_0009','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0009','c170_2026_norm_0009').
legal_moment_bearer('c170_2026_lm_0009','c170_2026_provider').
legal_moment_action('c170_2026_lm_0009','make_technician_available_for_on_site_support').
legal_moment_condition('c170_2026_lm_0009','none').
legal_moment_part_of_agreement('c170_2026_lm_0009','contrato_ocs_170_2026').
legal_relation_instance('c170_2026_norm_0009','duty_to_act','c170_2026_provider','make_technician_available_for_on_site_support').
document_unit_parent('c170_2026_norm_0010','c170_2026_et_00227').
et_provenance('c170_2026_norm_0010','et_ocs_170_2026',paragraphs([227])).
et_provenance_page('c170_2026_norm_0010','et_ocs_170_2026',pages([36])).
et_clause_scope('c170_2026_norm_0010','general').
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0010','ET 12.2.2','12.2.2. Disponibilizar e instalar todas as atualizagdes, correcdes (patches) e novas versdes de todos os firmwares que integrem a solucao ou outros softwares que somente possam ser instalados pelo fabricante.').
clause_of('c170_2026_norm_0010','contrato_ocs_170_2026').
et_legal_relation('c170_2026_norm_0010','duty_to_act','c170_2026_provider','provide_and_install_firmware_updates','none','general').
et_action_target('c170_2026_norm_0010','provide_and_install_firmware_updates','storage_firmware').
action_type('provide_and_install_firmware_updates').
action_label('provide_and_install_firmware_updates','provide and install firmware updates').
instance_of('c170_2026_lm_0010','duty_to_act').
instance_of('c170_2026_lm_0010','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0010','c170_2026_norm_0010').
legal_moment_bearer('c170_2026_lm_0010','c170_2026_provider').
legal_moment_action('c170_2026_lm_0010','provide_and_install_firmware_updates').
legal_moment_condition('c170_2026_lm_0010','none').
legal_moment_part_of_agreement('c170_2026_lm_0010','contrato_ocs_170_2026').
legal_relation_instance('c170_2026_norm_0010','duty_to_act','c170_2026_provider','provide_and_install_firmware_updates').
document_unit_parent('c170_2026_norm_0011','c170_2026_et_00270').
et_provenance('c170_2026_norm_0011','et_ocs_170_2026',paragraphs([270])).
et_provenance_page('c170_2026_norm_0011','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_norm_0011','general').
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0011','ET 12.17','A CONTRATADA sera responsavel pela atualizagao do software de gerenciamento e call home, durante o prazo de vigéncia do contrato.').
clause_of('c170_2026_norm_0011','contrato_ocs_170_2026').
et_legal_relation('c170_2026_norm_0011','duty_to_act','c170_2026_provider','update_management_and_call_home_software','none','general').
et_action_target('c170_2026_norm_0011','update_management_and_call_home_software','management_and_call_home_software').
action_type('update_management_and_call_home_software').
action_label('update_management_and_call_home_software','update management and call home software').
instance_of('c170_2026_lm_0011','duty_to_act').
instance_of('c170_2026_lm_0011','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0011','c170_2026_norm_0011').
legal_moment_bearer('c170_2026_lm_0011','c170_2026_provider').
legal_moment_action('c170_2026_lm_0011','update_management_and_call_home_software').
legal_moment_condition('c170_2026_lm_0011','none').
legal_moment_part_of_agreement('c170_2026_lm_0011','contrato_ocs_170_2026').
legal_relation_instance('c170_2026_norm_0011','duty_to_act','c170_2026_provider','update_management_and_call_home_software').
document_unit_parent('c170_2026_norm_0012','c170_2026_et_00271').
document_unit_parent('c170_2026_norm_0012','c170_2026_et_00272').
et_provenance('c170_2026_norm_0012','et_ocs_170_2026',paragraphs([271,272])).
et_provenance_page('c170_2026_norm_0012','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_norm_0012','general').
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0012','ET 12.18 / ET 12.18.1','A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedéncia minima de 5 (cinco) dias Uteis, as seguintes agdes nos servidores em que sao executados os softwares de gerenciamento: 12.18.1. Operacionalizagao da atualizagao do Sistema Operacional (aplicagao de “patches”) e dos demais softwares instalados;').
clause_of('c170_2026_norm_0012','contrato_ocs_170_2026').
et_legal_relation('c170_2026_norm_0012','duty_to_act','c170_2026_provider','apply_operating_system_patches_on_management_servers','on_dates_defined_by_bndes_with_five_working_days_notice','general').
et_action_target('c170_2026_norm_0012','apply_operating_system_patches_on_management_servers','customer_management_servers').
action_type('apply_operating_system_patches_on_management_servers').
action_label('apply_operating_system_patches_on_management_servers','apply operating system patches on management servers').
instance_of('c170_2026_lm_0012','duty_to_act').
instance_of('c170_2026_lm_0012','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0012','c170_2026_norm_0012').
legal_moment_bearer('c170_2026_lm_0012','c170_2026_provider').
legal_moment_action('c170_2026_lm_0012','apply_operating_system_patches_on_management_servers').
legal_moment_condition('c170_2026_lm_0012','on_dates_defined_by_bndes_with_five_working_days_notice').
legal_moment_part_of_agreement('c170_2026_lm_0012','contrato_ocs_170_2026').
document_unit_parent('c170_2026_norm_0013','c170_2026_et_00271').
document_unit_parent('c170_2026_norm_0013','c170_2026_et_00273').
et_provenance('c170_2026_norm_0013','et_ocs_170_2026',paragraphs([271,273])).
et_provenance_page('c170_2026_norm_0013','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_norm_0013','general').
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0013','ET 12.18 / ET 12.18.2','A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedéncia minima de 5 (cinco) dias Uteis, as seguintes agdes nos servidores em que sao executados os softwares de gerenciamento: 12.18.2. Verificagao e remogao de servicgos do Sistema Operacional desnecessarios para o call home;').
clause_of('c170_2026_norm_0013','contrato_ocs_170_2026').
et_legal_relation('c170_2026_norm_0013','duty_to_act','c170_2026_provider','check_and_remove_unneeded_operating_system_services','on_dates_defined_by_bndes_with_five_working_days_notice','general').
et_action_target('c170_2026_norm_0013','check_and_remove_unneeded_operating_system_services','customer_management_servers').
action_type('check_and_remove_unneeded_operating_system_services').
action_label('check_and_remove_unneeded_operating_system_services','check and remove unneeded operating system services').
instance_of('c170_2026_lm_0013','duty_to_act').
instance_of('c170_2026_lm_0013','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0013','c170_2026_norm_0013').
legal_moment_bearer('c170_2026_lm_0013','c170_2026_provider').
legal_moment_action('c170_2026_lm_0013','check_and_remove_unneeded_operating_system_services').
legal_moment_condition('c170_2026_lm_0013','on_dates_defined_by_bndes_with_five_working_days_notice').
legal_moment_part_of_agreement('c170_2026_lm_0013','contrato_ocs_170_2026').
document_unit_parent('c170_2026_norm_0014','c170_2026_et_00271').
document_unit_parent('c170_2026_norm_0014','c170_2026_et_00274').
et_provenance('c170_2026_norm_0014','et_ocs_170_2026',paragraphs([271,274])).
et_provenance_page('c170_2026_norm_0014','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_norm_0014','general').
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0014','ET 12.18 / ET 12.18.3','A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedéncia minima de 5 (cinco) dias Uteis, as seguintes agdes nos servidores em que sao executados os softwares de gerenciamento: 12.18.3. Verificagao e remogao de usuarios do Sistema Operacional desnecessarios para o call home;').
clause_of('c170_2026_norm_0014','contrato_ocs_170_2026').
et_legal_relation('c170_2026_norm_0014','duty_to_act','c170_2026_provider','check_and_remove_unneeded_operating_system_users','on_dates_defined_by_bndes_with_five_working_days_notice','general').
et_action_target('c170_2026_norm_0014','check_and_remove_unneeded_operating_system_users','customer_management_servers').
action_type('check_and_remove_unneeded_operating_system_users').
action_label('check_and_remove_unneeded_operating_system_users','check and remove unneeded operating system users').
instance_of('c170_2026_lm_0014','duty_to_act').
instance_of('c170_2026_lm_0014','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0014','c170_2026_norm_0014').
legal_moment_bearer('c170_2026_lm_0014','c170_2026_provider').
legal_moment_action('c170_2026_lm_0014','check_and_remove_unneeded_operating_system_users').
legal_moment_condition('c170_2026_lm_0014','on_dates_defined_by_bndes_with_five_working_days_notice').
legal_moment_part_of_agreement('c170_2026_lm_0014','contrato_ocs_170_2026').
document_unit_parent('c170_2026_norm_0015','c170_2026_et_00271').
document_unit_parent('c170_2026_norm_0015','c170_2026_et_00275').
et_provenance('c170_2026_norm_0015','et_ocs_170_2026',paragraphs([271,275])).
et_provenance_page('c170_2026_norm_0015','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_norm_0015','general').
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0015','ET 12.18 / ET 12.18.4','A CONTRATADA se compromete a realizar, em datas a serem definidas pelo BNDES e agendadas com antecedéncia minima de 5 (cinco) dias Uteis, as seguintes agdes nos servidores em que sao executados os softwares de gerenciamento: 12.18.4. Configuragao, sob supervisao do BNDES, de todos os recursos de seguranga oferecidos pelo software de call home para auxilio na protegao da confidencialidade, integridade e disponibilidade do servigo;').
clause_of('c170_2026_norm_0015','contrato_ocs_170_2026').
et_legal_relation('c170_2026_norm_0015','duty_to_act','c170_2026_provider','configure_call_home_security_resources','on_dates_defined_by_bndes_with_five_working_days_notice','general').
et_action_target('c170_2026_norm_0015','configure_call_home_security_resources','management_and_call_home_software').
action_type('configure_call_home_security_resources').
action_label('configure_call_home_security_resources','configure call home security resources').
instance_of('c170_2026_lm_0015','duty_to_act').
instance_of('c170_2026_lm_0015','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0015','c170_2026_norm_0015').
legal_moment_bearer('c170_2026_lm_0015','c170_2026_provider').
legal_moment_action('c170_2026_lm_0015','configure_call_home_security_resources').
legal_moment_condition('c170_2026_lm_0015','on_dates_defined_by_bndes_with_five_working_days_notice').
legal_moment_part_of_agreement('c170_2026_lm_0015','contrato_ocs_170_2026').
document_unit_parent('c170_2026_norm_0016','c170_2026_et_00279').
document_unit_parent('c170_2026_norm_0016','c170_2026_et_00280').
et_provenance('c170_2026_norm_0016','et_ocs_170_2026',paragraphs([279,280])).
et_provenance_page('c170_2026_norm_0016','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_norm_0016','general').
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0016','ET 12.21','. O BNDES podera, a qualquer tempo, realizar auditorias no computador de gerenciamento e no sistema de call home com o intuito de detectar falhas de configuragao e uso indevido. ACONTRATADA devera corrigir as falhas indicadas.').
clause_of('c170_2026_norm_0016','contrato_ocs_170_2026').
et_legal_relation('c170_2026_norm_0016','right_to_action','c170_2026_customer','audit_service_provider','none','general').
et_action_target('c170_2026_norm_0016','audit_service_provider','management_computer_and_call_home_system').
action_type('audit_service_provider').
action_label('audit_service_provider','audit service provider').
instance_of('c170_2026_lm_0016','right_to_action').
instance_of('c170_2026_lm_0016','sc_entitlement').
legal_moment_source('c170_2026_lm_0016','c170_2026_norm_0016').
legal_moment_bearer('c170_2026_lm_0016','c170_2026_customer').
legal_moment_action('c170_2026_lm_0016','audit_service_provider').
legal_moment_condition('c170_2026_lm_0016','none').
legal_moment_part_of_agreement('c170_2026_lm_0016','contrato_ocs_170_2026').
legal_relation_instance('c170_2026_norm_0016','right_to_action','c170_2026_customer','audit_service_provider').
document_unit_parent('c170_2026_norm_0017','c170_2026_et_00278').
et_provenance('c170_2026_norm_0017','et_ocs_170_2026',paragraphs([278])).
et_provenance_page('c170_2026_norm_0017','et_ocs_170_2026',pages([39])).
et_clause_scope('c170_2026_norm_0017','general').
contract_clause('contrato_ocs_170_2026','c170_2026_norm_0017','ET 12.20','A CONTRATADA cevera informar imediatamente ao BNDES qualquer acesso indevido aos computadores de gerenciamento.').
clause_of('c170_2026_norm_0017','contrato_ocs_170_2026').
et_legal_relation('c170_2026_norm_0017','duty_to_act','c170_2026_provider','report_unauthorized_management_computer_access','if_unauthorized_access_detected','general').
et_action_target('c170_2026_norm_0017','report_unauthorized_management_computer_access','customer_management_servers').
action_type('report_unauthorized_management_computer_access').
action_label('report_unauthorized_management_computer_access','report unauthorized management computer access').
instance_of('c170_2026_lm_0017','duty_to_act').
instance_of('c170_2026_lm_0017','hsp_burden_or_lack').
legal_moment_source('c170_2026_lm_0017','c170_2026_norm_0017').
legal_moment_bearer('c170_2026_lm_0017','c170_2026_provider').
legal_moment_action('c170_2026_lm_0017','report_unauthorized_management_computer_access').
legal_moment_condition('c170_2026_lm_0017','if_unauthorized_access_detected').
legal_moment_part_of_agreement('c170_2026_lm_0017','contrato_ocs_170_2026').
contract_risk_allocation('contrato_ocs_170_2026','risk_170_2026_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Possibilidade de período sem cobertura dos serviços contratuais previstos e aplicação de penalidades.','Diligência da empresa contratada na execução contratual.','Contratada.').
contract_risk_allocation_source('risk_170_2026_001','doc_ocs_170_2026',49,107).
contract_risk_allocation('contrato_ocs_170_2026','risk_170_2026_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Possibilidade de período sem cobertura dos serviços contratuais previstos e orientação técnica.','Planejamento empresarial.','Contratada.').
contract_risk_allocation_source('risk_170_2026_002','doc_ocs_170_2026',49,108).
contract_risk_allocation('contrato_ocs_170_2026','risk_170_2026_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES.','Possibilidade de Período sem cobertura dos serviços contratuais previstos.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES.').
contract_risk_allocation_source('risk_170_2026_003','doc_ocs_170_2026',49,109).
contract_risk_allocation('contrato_ocs_170_2026','risk_170_2026_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES.').
contract_risk_allocation_source('risk_170_2026_004','doc_ocs_170_2026',49,114).
contract_risk_allocation('contrato_ocs_170_2026','risk_170_2026_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada.').
contract_risk_allocation_source('risk_170_2026_005','doc_ocs_170_2026',50,107).
contract_risk_allocation('contrato_ocs_170_2026','risk_170_2026_006','Risco da Atividade Empresarial','Variação da inflação.','Aumento ou diminuição do custo do produto e/ou do serviço.','Previsão de reajuste anual.','BNDES, até o índice de reajuste; Contratada, se acima do índice de reajuste.').
contract_risk_allocation_source('risk_170_2026_006','doc_ocs_170_2026',50,108).
contract_risk_allocation('contrato_ocs_170_2026','risk_170_2026_007','Risco da Atividade Empresarial','Variação da taxa de câmbio.','Aumento ou diminuição do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada.').
contract_risk_allocation_source('risk_170_2026_007','doc_ocs_170_2026',50,109).
contract_risk_allocation('contrato_ocs_170_2026','risk_170_2026_008','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviços e mão de obra.','Aumento do custo do produto e/ou do serviço.','Reajuste anual de preço.','BNDES.').
contract_risk_allocation_source('risk_170_2026_008','doc_ocs_170_2026',50,111).
contract_risk_allocation('contrato_ocs_170_2026','risk_170_2026_009','Risco da Atividade Empresarial','Elevação de custos operacionais definidos na linha anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratada.').
contract_risk_allocation_source('risk_170_2026_009','doc_ocs_170_2026',50,114).
contract_risk_allocation('contrato_ocs_170_2026','risk_170_2026_010','Risco Técnico e/ou Operacional','Impossibilidade instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço.','Problemas na operação do software.','Mapeamento de customizações e planejamento na implementação de melhorias do software.','BNDES.').
contract_risk_allocation_source('risk_170_2026_010','doc_ocs_170_2026',51,107).
contract_risk_allocation('contrato_ocs_170_2026','risk_170_2026_011','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pelo Contratado, ou retenção de pagamento e compensação com valores a este devidos, da quantia despendida pelo BNDES.','Contratada.').
contract_risk_allocation_source('risk_170_2026_011','doc_ocs_170_2026',51,112).
contract_risk_allocation('contrato_ocs_170_2026','risk_170_2026_012','Risco Tributário e Fiscal','Majoração de alíquotas dos tributos incidentes sobre a prestação dos serviços objeto do contrato.','Aumento do valor total do contrato.','Reequilíbrio contratual.','BNDES.').
contract_risk_allocation_source('risk_170_2026_012','doc_ocs_170_2026',51,117).
