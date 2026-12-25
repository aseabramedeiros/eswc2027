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
onboarding_source('doc_ocs_306_2024','Contrato_OCS_306_2024.pdf','8a72902087c4cde10dbd16815b9c0ae8e8397479d265a030a5058a9ca5fddafa',75).
fkm_document_for_contract('doc_ocs_306_2024','contrato_ocs_306_2024').
source_page('doc_ocs_306_2024',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 306/2024 CONTRATO SAP Nº 4400006080 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, com sede na Avenida Silva Jardim, 2600, conjunto 204, condomínio New Zealand Empresarial, bairro Água Verde, Curitiba, Paraná, CEP 80.240-020, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19 e filial com sede na Rodovia Antônio Heil, 6250 – km 06, galpão C, módulo 38, Itaipava, Itajaí/ SC, CEP 88.318-112, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004-61, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 019/2024 - BNDES, autorizado em 15/08/2024, por intermédio da IP ATI/DESET nº 012/2024, de 09/08/2024, conforme previsão orçamentária sob rubricas n° 1750100071, 1800100021, 3101700040 e 3101700010, centro de custo nº BN30005000 – ATI/DESET e BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a aquisição de solução de virtualização de fitas magnéticas, bem como a prestação de serviços de instalação, treinamento e assistência técnica, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 019/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. 1 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de: a) até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e b) 60 (sessenta) meses, contados da data de emissão do Termo de Recebimento Definitivo do Serviço de Instalação e Configuração, em relação aos serviços de Assistência Técnica. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor do contrato com apoio da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.998.999,00 (um milhão, novecentos e noventa e oito mil, novecentos e noventa e nove reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. 2 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente de forma antecipada, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. 3 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s). Parágrafo Sétimo O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; 4 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Oitavo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Nono Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Décimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Primeiro Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Segundo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. 5 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Décimo Terceiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Quarto Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quinto No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento). Parágrafo Décimo Sexto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 09/09/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o 6 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de 7 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 99.949,95 (noventa e nove mil, novecentos e quarenta e nove reais e noventa e cinco centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; 8 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. 9 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; 10 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato. XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is). XIII. Responder, em relação aos seus empregados, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público; XIV. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; XV. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz; XVI. Atender prontamente quaisquer exigências do representante da Administração, no que diz respeito às necessidades do BNDES; XVII. Identificar seus funcionários com crachás da empresa e informar ao BNDES os horários que estes efetuarão serviços nas dependências do BNDES, observando todas as leis e normas regulamentadoras (NR’s) relativas à segurança do trabalho, notadamente as que integrarem a Portaria do Ministério do Trabalho MTB 3.214/78, dentre outras aplicáveis à espécie; XVIII. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 11 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XIX. Apresentar, antes do início da prestação dos serviços, e para cada profissional a ser alocado para atendimento ao BNDES, o Termo de Confidencialidade assinado, observado o modelo de Termo de Confidencialidade aprovado pelo BNDES; XX. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo; XXI. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato; XXII. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso; XXIII. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES; XXIV. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo a que venha ter acesso por força do serviço; XXV. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato; XXVI. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES; e XXVII. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha fornecido. CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; 12 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). 13 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: 14 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das 15 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias 16 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Daniel da Cunha Schmidt, Analista de Sistemas da ATI/DESET/GPRO. 17 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI.. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de 18 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É admitida a subcontratação da parcela do objeto deste Contrato referente ao serviço de treinamento, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios. Parágrafo Quarto A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES. Parágrafo Quinto Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada. 19 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sexto Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. 20 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. 21 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. 22 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade e Tratamento de Dados Pessoais para Representante Legal Anexo V - Minuta de Termo de Confidencialidade e Tratamento de Dados Pessoais para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA Testemunhas: _________________________________ _________________________________ 23 Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_306_2024',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 24').
source_page('doc_ocs_306_2024',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO 1.1. Aquisição de solução de virtualização de mídias magnéticas (fita/cartucho) para o ambiente de plataforma alta (mainframe) do BNDES, composta por um subsistema modelo IBM TS7770 (3948-VED) de virtualização de fitas, contemplando os serviços descritos a seguir: 1.1.1. Fornecimento dos componentes de hardware (equipamento e cabeamento) e software necessários ao funcionamento da solução; 1.1.2. Serviço de instalação e configuração da solução, incluindo a preservação dos dados e a desativação do subsistema legado de virtualização de fitas; 1.1.3. Serviço de treinamento na operação e na administração da solução; 1.1.4. Serviço de assistência técnica. 2. DEFINIÇÕES TÉCNICAS 2.1. Capacidade Líquida de armazenamento de dados é definida como a capacidade disponível e livre para uso nas mídias consideradas, sem utilização de compressão e/ou compactação de dados. 2.1.1. Para efeito do cálculo de capacidade líquida em "bytes" deverá ser utilizada a seguinte correspondência: 1 Megabyte (MB) = 1.000.000 Bytes; 1 Gigabyte (GB) = 1.000 Megabytes; 1 Terabyte (TB) = 1.000 Gigabytes; 1 Petabyte (PB) = 1.000 Terabytes. 2.2. Host é o equipamento de processamento de dados que faz uso do subsistema de armazenamento secundário de dados, qual seja, o mainframe. 2.3. Hot Plug e hot swap são termos intercambiáveis e referem-se à característica de permitir a troca de componentes de um equipamento, com o mesmo ligado, sem a necessidade de interromper seu funcionamento normal e sem danos a sua operação ou qualquer de seus componentes. 2.4. TCP/IP é um conjunto de protocolos de comunicação em rede. 2.5. FICON (Fibre Connection) é um protocolo Fibre Channel camada 4 usado para mapear a infraestrutura e protocolo de cabeamento entre control unit e canais IBM para serviços e infraestrutura padrão de Fibre Channel. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 25').
source_page('doc_ocs_306_2024',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3. AMBIENTE DO BNDES 3.1.1. Um mainframe IBM zSeries z14-ZR1 (3907-N03), localizado no data center principal, rodando z/OS versão 2.5 e superiores. 3.1.1.1. o mainframe dispõe de 6 portas FICON disponíveis, para conexão a novos equipamentos, a saber: 3.1.1.1.1. 4 portas FICON Express 16S LX e 3.1.1.1.2. 2 portas FICON Express 16S SX; 3.1.1.2. o mainframe dispõe de 3 (três) portas ethernet OSA-Express 1000BASE-T SFP disponíveis, para conexão a novos equipamentos; 3.1.1.3. o software utilizado para backup do mainframe é o ADRDSSU; 3.1.1.4. o backup dos bancos de dados do mainframe é feito por utilitário próprio do ADABAS; 3.1.1.5. o software de armazenamento hierárquico no mainframe é o IBM DFHSM; 3.1.2. Um subsistema de virtualização de fitas modelo IBM TS7760 (3597-VEC), sem conexão com biblioteca de fitas; 3.1.3. Um subsistema de virtualização de fitas modelo IBM TS7770T (3597-VED) instalado do data center de Contingência para replicação de todas as fitas virtuais gravadas no TS7760 (operação no modo grid); 3.1.4. Uma unidade de armazenamento de dados (storage) Hitachi modelo VSP- 5200; 4. FORNECIMENTO DOS COMPONENTES DE HARDWARE E SOFTWARE 4.1. A Contratada deverá fornecer para o BNDES uma solução de virtualização de mídias magnéticas composta por um subsistema modelo IBM TS7770 3948-VED. 4.1.1. O modelo TS7770 3948-VED, ora especificado, é o único modelo subsequente ao que está instalado hoje no BNDES, constituindo a única opção de atualização deste equipamento. 4.2. A Contratada deverá fornecer todos os componentes de hardware originais necessários à implantação e ao funcionamento da solução, tais como bastidores, cabos e interfaces de conexão para ligação do subsistema de virtualização de fitas com o mainframe. 4.3. O subsistema de virtualização de fitas deverá ser novo e sem uso, sem reforma ou recondicionado. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 26').
source_page('doc_ocs_306_2024',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 4.4. O subsistema de virtualização de fitas não deverá estar descontinuado pelo fabricante, tampouco deve ter previsão de ser descontinuado, durante a vigência prevista para o Contrato. 4.5. Caso a operação ou a administração do subsistema de virtualização de fitas dependa de software a ser instalado no mainframe do BNDES, a Contratada deverá fornecer todas as licenças de software necessárias e ficará responsável por prover quaisquer licenças adicionais, caso necessário, se houver expansão da capacidade ou mudança de hardware do mainframe. 4.6. O subsistema de virtualização de fitas deverá observar os requisitos listados nos subitens a seguir: 4.6.1. Deverá ser compatível com mainframe zSeries atual do BNDES (CPU IBM zSeries z14-ZR1 (3907-N03), e assegurar a compatibilidade no caso de evoluções no hardware ou no software do mainframe; 4.6.2. Deverá ser compatível com o sistema operacional z/OS 2.5 e superiores, com DFSMS (Data Facility Storage Management Subsystem) e com futuras versões de software que forem adquiridas pelo BNDES e que executem sobre o z/OS; 4.6.3. Deverá ser capaz de operar em conjunto com o outro subsistema de virtualização de fitas IBM TS7770T, para replicação das fitas virtuais (grid); 4.6.4. Deverá ter capacidade líquida de armazenamento (em disco) de, no mínimo, 80 (oitenta) TB de dados em formato nativo (sem compressão); 4.6.5. Deverá possuir pelo menos 4 (quatro) interfaces FICON de, no mínimo, 16 Gbps tipo short wave (SX) para conexão ao mainframe; Deverá possuir no mínimo 4 (quatro) interfaces de rede padrão Gigabit Ethernet (802.3ab – 1000BASE-T) para replicação de dados; 4.6.6. Deverá possuir capacidade de vazão (throughput) de no mínimo 600 MB/s. 4.6.7. Deverá possuir capacidade de virtualização de, no mínimo, 256 (duzentos e cinquenta e seis) dispositivos de leitura/gravação (drives) de fita; 4.6.8. Deverá implementar a virtualização inteiramente por hardware, sem onerar a capacidade de processamento do mainframe; 4.6.9. Deverá executar a desfragmentação automática das mídias sem onerar a capacidade de processamento do mainframe; 4.6.10. Deverá permitir a realização de cópias automáticas de cartuchos virtuais (cópias de segurança) entre subsistemas de virtualização de fitas por meio de replicação de dados; 4.6.11. Deverá admitir alimentação elétrica a partir de, no mínimo, 2 (duas) fontes externas independentes, com voltagens de 200-220 (duzentos a duzentos Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 27').
source_page('doc_ocs_306_2024',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 e vinte) volts, 60 Hz, de tal forma que, em caso de falha de uma das fontes ou em caso de interrupção de alimentação elétrica para uma as fontes, o subsistema continue a funcionar; 4.6.12. Deverá possuir funcionalidade de hot swap ou hot plug para os componentes de hardware; 4.6.13. Deverá possuir software de gerenciamento do hardware com capacidade de detecção de falhas e geração de alertas; 4.6.14. Deverá possuir facilidade de monitoração e gerenciamento remoto por meio de terminal 3270, SSH ou interface web (HTTP/HTTPS); 4.6.15. Deverá possuir monitoramento proativo que permita a detecção, o isolamento de falhas, o registro em log e a realização de chamadas de suporte remoto ("call home") ao fabricante, automaticamente pelo equipamento, para manutenções preventivas ou corretivas; 4.6.16. Deverá permitir a atualização de softwares e microcódigo sem a interrupção do funcionamento do subsistema e do acesso aos dados pelo mainframe; 4.6.17. Deverá observar a restrição do peso do piso elevado dos data centers do BNDES que suportam, no máximo, 1000 kg/m2 (mil quilogramas por metro quadrado). 5. SERVIÇO DE INSTALAÇÃO E CONFIGURAÇÃO DO EQUIPAMENTO E DESATIVAÇÃO DO LEGADO 5.1. Após o fornecimento dos componentes de hardware e software, a Contratada deverá realizar a instalação e a configuração da solução de virtualização de mídias magnéticas no data center do BNDES, bem como a desativação do subsistema de virtualização de fitas legado que será descontinuado após a conclusão da instalação e da configuração da solução. 5.2. A Contratada deverá realizar a instalação do subsistema de virtualização de fitas, com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui: 5.2.1. desembalar e levar todos os componentes de hardware para o data center do BNDES; 5.2.2. montar o subsistema no local designado pelo BNDES; e 5.2.3. implantar todo o cabeamento necessário à alimentação elétrica do subsistema, bem como à ligação do subsistema com o mainframe e com os equipamentos utilizados para a replicação das fitas (grid). Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 28').
source_page('doc_ocs_306_2024',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 5.3. Durante a instalação, a Contratada deverá respeitar as normas e os padrões de leiaute adotados nos data centers do BNDES com vistas a evitar quaisquer impactos aos demais ativos e a preservar a homogeneidade do ambiente. 5.4. A Contratada deverá realizar a configuração da solução de virtualização de mídias magnéticas, com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui: 5.4.1. viabilizar e parametrizar o acesso do mainframe principal ao subsistema de virtualização de fitas; 5.4.2. substituição do subsistema de virtualização de fitas atualmente em uso no BNDES, sem perda de dados, considerando que: 5.4.2.1. O equipamento atual não tem conexão com biblioteca de fitas; 5.4.2.2. Existem cerca de 31.000 fitas virtuais em uso, que ocupam 42 Tb no total. 5.4.3. viabilizar a monitoração do subsistema de virtualização de fitas; e 5.4.4. disponibilizar todos os recursos e todas as funcionalidades necessários ao pleno atendimento dos requisitos estabelecidos neste Anexo. 5.5. A Contratada deverá realizar a instalação e a configuração da solução em dias úteis, no horário compreendido entre 10:00 e 18:00. 5.5.1. A realização de quaisquer atividades relacionadas à instalação ou à configuração em dias ou horários distintos daqueles previstos no item anterior estará sujeita à anuência prévia do BNDES. 5.6. Após a conclusão da instalação e da configuração, a Contratada deverá entregar documentação que descreva as características técnicas da instalação e da configuração da solução do BNDES. A documentação deve, minimamente, contemplar os pontos listados a seguir: 5.6.1. Descrição das configurações realizadas no subsistema de virtualização de fitas e no mainframe; 5.6.2. Descrição dos parâmetros de monitoração e acionamento remoto do suporte configurados no subsistema de virtualização de fitas; 5.6.3. Descrição dos principais componentes da solução e, quando aplicável, suas respectivas versões; 5.6.4. Diagrama de topologia que ilustre as ligações físicas do subsistema de virtualização de fitas. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 29').
source_page('doc_ocs_306_2024',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 5.7. Após a conclusão da instalação e da configuração, a Contratada deverá, após anuência do BNDES, realizar a desativação do subsistema legado de virtualização de fitas (modelo IBM TS7760) que será substituído pela solução, o que inclui: 5.7.1. remover todos os dados armazenados no subsistema legado de virtualização de fitas (usando feature codes de “cleanup” e “remove from cluster” no TS7760) e certificar com o fabricante que a remoção foi bem- sucedida; 5.7.2. desmontar o subsistema legado de virtualização de fitas; e 5.7.3. retirar do data center do BNDES os componentes do subsistema legado de virtualização de fitas para armazenamento no mesmo endereço, a ser informado oportunamente pelo BNDES. 6. TREINAMENTO 6.1. Após a conclusão da instalação do equipamento, a Contratada deverá ministrar treinamento, para colaboradores do BNDES, voltado à operação e à administração da solução de virtualização de mídias magnéticas. 6.2. O treinamento será ministrado de maneira remota, em dias úteis, em horário compreendido entre as 9:00 e as 18:00. 6.3. O treinamento deverá terá uma carga horária total de 20 (vinte) horas que, a critério do BNDES, poderá ser distribuída em 5 (cinco) dias com 4 (quatro) horas diárias. 6.4. O horário da turma do treinamento será determinado pelo BNDES. 6.5. A turma do treinamento será composta por até 10 (dez) colaboradores do BNDES. 6.6. O treinamento deverá abordar, no mínimo, os seguintes tópicos: 6.6.1. arquitetura e principais características do subsistema de virtualização de fitas; 6.6.2. características da replicação de dados entre subsistemas de virtualização de fitas (grid); 6.6.3. configurações de canais e softwares do mainframe; 6.6.4. realização de atividades típicas de operação; 6.6.5. monitoração do funcionamento da solução; 6.6.6. diagnóstico e resolução de problemas típicos; Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 30').
source_page('doc_ocs_306_2024',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 6.6.7. Utilização da interface de administração web (Management Interface); e 6.6.8. Uso dos utilitários IBM Hydra Bulk Volume Information Retrieval (BVIR) e Copy Export. 6.7. A Contratada será responsável por preparar e fornecer todo o material necessário à realização do treinamento (como apresentações, apostilas etc.). 6.8. É permitida a subcontratação do serviço de treinamento. 7. ASSISTÊNCIA TÉCNICA 7.1. A Contratada deverá prestar serviço de assistência técnica à solução de virtualização de mídias magnéticas. 7.2. A prestação do serviço de assistência técnica se iniciará a partir da emissão do TRD do serviço de instalação e configuração e vigerá pelo prazo de 60 (sessenta) meses. 7.3. Durante o prazo de prestação do serviço, todos os eventuais erros ou falhas identificados como decorrentes do funcionamento do subsistema devem ser corrigidos pela Contratada sem ônus adicionais para o BNDES. 7.4. A Contratada deverá garantir o fornecimento de novas versões e correções para os itens de software pelo período de prestação do serviço. 7.4.1. Os itens de software mencionados ao longo desta seção se referem aos componentes de software integrados aos componentes de hardware, como BIOS, firmwares, drivers, utilitários e afins do equipamento. 7.4.2. Os itens de software incluídos serão garantidos na totalidade de seu funcionamento durante o período de prestação do serviço, também em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados. 7.4.3. Mediante solicitação do BNDES, deverão ser fornecidas e instaladas atualizações, correções e novas versões tão logo estas se tornem disponíveis. 7.4.3.1. Caberá ao BNDES a decisão por migrar ou permanecer em determinada versão (release) de software. 7.4.3.2. Não existindo manuais em português do Brasil, serão aceitos, alternativamente, manuais em inglês. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 31').
source_page('doc_ocs_306_2024',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7.4.3.3. O BNDES deverá ser comunicado a cada lançamento de atualização de correção dos produtos. 7.4.4. Itens de software, como microcódigo, firmware, drivers e ferramentas de administração, deverão ser mantidos atualizados com correções e/ou novas versões, de modo a preservar a disponibilidade, compatibilidade e funcionalidades do equipamento. 7.4.5. Ao final do período de prestação do serviço, o BNDES deverá ter as licenças de uso dos softwares por tempo indeterminado, na última versão disponível na ocasião. 7.5. A Contratada deverá designar um profissional responsável pelo acompanhamento das solicitações de assistência técnica abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos enviados pela Contratada, que forem responsáveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados. 7.6. Os serviços deverão ser prestados nas instalações do BNDES (on-site), em regime de 24 horas por 7 dias (24 x 7) para chamados de manutenção, inclusive em feriados e finais de semana. 7.7. Deverá ser disponibilizado pela Contratada um serviço de acionamento automático do suporte (call-home) para todo o equipamento, de forma que sejam enviados alertas automáticos à Contratada em caso de problemas. 7.7.1. Esse serviço deverá ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana. 7.7.2. O custo referente ao envio de alertas será de responsabilidade da Contratada. 7.7.3. O acionamento automático do suporte deve ensejar a abertura de um chamado pela Contratada, que deverá observar os acordos de nível de serviço previstos no item 11. 7.8. Ao receber um alerta do serviço de acionamento automático de suporte ou um chamado aberto pelo BNDES, a Contratada deverá providenciar a solução do problema, enviando um técnico ao BNDES, caso necessário. 7.9. O fechamento de chamados, independentemente de serem originados do acionamento automático de suporte ou da abertura manual pelo BNDES, somente poderá ser realizado mediante aprovação do BNDES. 7.10. O Gestor do Contrato no BNDES poderá, por solicitação da Contratada ou a seu critério (caso ocorram fatos relevantes, intempestivos e supervenientes à abertura dos chamados), suspender temporariamente a apuração dos acordos de nível de serviço. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 32').
source_page('doc_ocs_306_2024',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7.11. O prazo de resolução para chamados técnicos, acionados pelo call-home ou pelo BNDES, a eventos de indisponibilidade ou manutenção deverá obedecer aos acordos de nível de serviço definidos no item 11. 7.11.1. A contagem do tempo de solução será iniciada no momento da comunicação do problema através de um chamado, registrado pelo BNDES ou pelo call-home, findando-se no instante de resolução do problema. O estabelecimento do instante de resolução do problema é realizado pelo BNDES após análise do relatório do técnico que realizar a intervenção no equipamento. 7.11.2. O intervalo de tempo entre a chegada do técnico ao BNDES e a liberação do equipamento para manutenção não será contabilizado no tempo total de solução do chamado. 7.11.3. Os prazos de solução são estabelecidos de acordo com a severidade do problema. As severidades e suas descrições são estabelecidas na tabela constante do item 11. Caso o evento não seja contemplado nas descrições da referida tabela, ficará a cargo do BNDES o estabelecimento da severidade associada ao evento. 7.12. As manutenções corretiva e preventiva deverão conservar o equipamento em condições normais de funcionamento, bem como restaurar estas condições em caso de falhas, compreendendo: reparo e prevenção de quebras ou defeitos, regulagens, ajustes mecânicos e eletrônicos, lubrificações, limpeza interna, teste geral de operação, substituição de peças defeituosas, gastas ou quebradas pelo uso normal e correção/atualização de componentes de software. 7.12.1. Considera-se manutenção preventiva o serviço de manutenção previamente agendado com o BNDES e prestado antes que o equipamento se torne indisponível ou tenha seu desempenho significativamente reduzido. 7.12.2. Considera-se manutenção corretiva o serviço de manutenção prestado após abertura de chamado pelo BNDES e quando o equipamento se torna indisponível ou tem seu desempenho significativamente reduzido. 7.13. A manutenção preventiva do equipamento deverá ser realizada de acordo com os manuais técnicos e recomendações do fabricante, em dias e horários previamente agendados pelo BNDES, podendo ocorrer em fins de semana e feriados. Serviços que demandarem interrupção no funcionamento do equipamento deverão ser agendados com antecedência mínima de 72 (setenta e duas) horas. 7.14. Componentes de hardware que apresentarem defeitos, vício de origem ou de projeto deverão ser substituídos. 7.14.1. As peças e componentes deverão ser providenciados pela Contratada. Despesas referentes às peças de substituição, incluindo transporte, Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 33').
source_page('doc_ocs_306_2024',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 impostos, seguros e quaisquer outras, serão de responsabilidade da Contratada. 7.14.2. Todas as peças ou componentes utilizados ou substituídos nos reparos deverão ser originais do fabricante, novos e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles originalmente fornecidos. 7.14.3. No caso de descontinuidade do modelo de peça a ser trocada, a Contratada deverá efetuar a reposição por outra de modelo compatível com os demais elementos do subsistema de virtualização de fitas, e que possua especificações técnicas iguais ou superiores às daquelas descontinuadas. 7.14.4. O tempo para o recebimento das peças de reposição não será expurgado do tempo de paralisação. 7.15. A Contratada deverá enviar para o Gestor do Contrato no BNDES, mensalmente (até o quinto dia útil do mês subsequente) um relatório dos chamados abertos no mês, O relatório deve conter, minimamente, as seguintes informações para cada chamado aberto no mês: 7.15.1. número (identificador); 7.15.2. severidade; 7.15.3. descrição do problema identificado ou da demanda que ocasionou a abertura; 7.15.4. datas e horas de abertura e fechamento; 7.15.5. tempo de duração do chamado; 7.15.6. indicação se o chamado violou os acordos de nível de serviço previstos em Contrato e, em caso afirmativo, em quanto tempo; 7.15.7. descrição das ações tomadas pela Contratada para a resolução. 7.16. A Contratada deverá providenciar a atualização periódica do firmware (microcódigo) do equipamento, de forma a garantir o seu perfeito funcionamento. Este processo poderá ser feito pelo BNDES desde que a Contratada disponibilize ferramenta apropriada com a devida documentação. Devem estar inclusos todos os custos para a atualização periódica de firmware. 8. VISTORIA 8.1. É facultado às empresas interessadas vistoriar as instalações do data center do BNDES com o objetivo de avaliar as condições da execução dos serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando uma adequada formulação da proposta. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 34').
source_page('doc_ocs_306_2024',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 8.2. Em nenhuma hipótese o LICITANTE poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas. 8.3. A vistoria poderá ser realizada até o dia útil anterior a data da sessão pública. 8.4. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme subitem 8.3, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES. 8.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um empregado do BNDES. 8.6. As empresas interessadas deverão apresentar a Declaração de Vistoria e o Termo de Confidencialidade de Vistoria, conforme modelo apresentado no Edital, devidamente preenchido e assinado pelo preposto da sociedade de sua representação. 8.7. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias. 8.8. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado. 8.9. Durante a vistoria, nas instalações do BNDES, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes. 8.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado. 9. CONDIÇÕES DE ENTREGA/EXECUÇÃO, RECEBIMENTO E PAGAMENTO DO EQUIPAMENTO E DOS SERVIÇOS 9.1. O equipamento e o software deverão ser entregues no BNDES. A entrega deverá ser realizada em dias úteis, no período entre 10:00 e 18:00, em horário a Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 35').
source_page('doc_ocs_306_2024',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 combinar com o BNDES. Será responsabilidade da Contratada a movimentação do equipamento para o interior do data center do BNDES e a sua instalação. A. Rio de Janeiro EDSERJ – Edifício de Serviços do BNDES Avenida República do Chile 100, Subsolo 2 Centro – CEP: 20031-917 – Rio de Janeiro – RJ 9.2. O equipamento e o software deverão vir acompanhados dos manuais originais de instalação e operação de todos os seus componentes. 9.3. O equipamento deverá vir acompanhado dos cabos, conexões e conectores originais necessários para instalação e operação de todos os seus componentes, considerando uma distância máxima de 30 (trinta) metros entre eles. 9.4. As mídias fornecidas deverão ser entregues identificadas (etiquetadas) e pré- formatadas para utilização. 9.5. Fornecimento: Todos os componentes da solução deverão ser entregues no BNDES, nas localidades mencionadas no item 9.1 em até 60 (sessenta) dias corridos a contar da assinatura do Contrato. 9.6. Recebimento Provisório do Fornecimento: O Termo do Recebimento Provisório do Fornecimento será emitido após a entrega do equipamento no seu devido endereço conforme definido em 9.1. 9.7. Instalação e Configuração: Todos os componentes de hardware e software da solução deverão ser instalados e configurados, conforme descrito no item 5, em até 15 (quinze) dias corridos após o fornecimento. 9.8. Recebimento Definitivo da Instalação e Configuração: O Termo de Recebimento Definitivo da Instalação e Configuração será emitido após a conclusão da instalação e configuração do equipamento. 9.9. O BNDES realizará o pagamento pelo serviço de instalação e configuração em até 15 (quinze) dias após o recebimento definitivo da instalação e configuração. 9.10. Treinamento: Os profissionais do BNDES deverão receber treinamento na solução, conforme descrito no item 6, em até 30 (trinta) dias após a emissão do Termo de Recebimento Definitivo da Instalação e Configuração. 9.11. O BNDES realizará o pagamento pelo treinamento em até 15 (quinze) dias após a sua conclusão. 9.12. Substituição do equipamento: Será marcada pelo BNDES a data para que o subsistema legado seja substituído pelo equipamento fornecido através de Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 36').
source_page('doc_ocs_306_2024',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 procedimento a ser executado pela Contratada. Neste momento, diz-se que a Solução foi colocada em produção. 9.13. Após a Solução ser colocada em produção, a Contratada tem 30 (trinta) dias corridos para desmontar e retirar do datacenter do BNDES o subsistema legado. 9.14. Recebimento Definitivo da Solução, O Termo de Recebimento Definitivo da Solução será dado após a solução estar em produção e o subsistema legado tiver sido desmontado e retirado do data center. 9.15. O BNDES realizará o pagamento pelo fornecimento em até 15 (quinze) dias após o Recebimento Definitivo da Solução. 9.16. Serviço de assistência técnica: a prestação deste serviço será iniciada imediatamente após a emissão do TRD de instalação e configuração (item 9.8), juntamente com o início do prazo de garantia. Quanto ao pagamento, será efetuado em 5 parcelas anuais, conforme descrito a seguir: 9.16.1. Primeiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES; 9.16.2. Segundo ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES; 9.16.3. Terceiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES; 9.16.4. Quarto ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 37º ao 48º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES; 9.16.5. Quinto ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 49º ao 60º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES. 9.17. Os pagamentos a serem efetuados em favor da Contratada estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo Contratada. 9.18. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 37').
source_page('doc_ocs_306_2024',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 9.19. O Contrato a ser celebrado com a vencedora do certame deverá ter os seguintes cronogramas de execução: 9.19.1. Cronograma 1 - Instalação e configuração: Vigência Sequência Atividade Duração 1 Fornecimento do equipamento Até 60 dias corridos Até 3 meses 2 Emissão do TRP do fornecimento n/a do equipamento 3 Serviço de instalação e Até 15 dias corridos configuração 4 Emissão do TRD da prestação do n/a serviço de instalação e configuração 60 meses 5 Serviço de assistência técnica 60 meses 9.19.2. Cronograma 2 - treinamento, substituição do equipamento e assistência técnica: Vigência Sequência Atividade Duração 6 Serviço de treinamento Até 7 dias corridos 7 Emissão do TRP da prestação do n/a serviço de treinamento Até 2 meses após 8 Substituição do equipamento atual Até 1 dia conclusão do pelo equipamento novo cronograma 1 9 Desmontagem do equipamento Até 30 dias corridos atual e retirada do data center 10 Emissão do TRD do fornecimento n/a da solução. 10. GARANTIAS 10.1. GARANTIA DO EQUIPAMENTO 10.1.1. A Contratada deverá prestar garantia de funcionamento do equipamento que assegure ao BNDES a solução de qualquer erro ou defeito apresentado Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 38').
source_page('doc_ocs_306_2024',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 pelo equipamento fornecidos, definidos no objeto deste Edital, visando o reestabelecimento das funcionalidades constantes nos respectivos manuais e documentações pertinentes. 10.1.2. Durante o prazo de garantia de funcionamento do equipamento devem ser prestados serviços de assistência técnica, compreendendo manutenção corretiva com fornecimento de peças de reposição às expensas da Contratada. 10.1.3. A garantia de funcionamento do equipamento deverá ser de 5 (cinco) anos, contados a partir do TRD de instalação e configuração (item 9.8), por parte do BNDES. 10.1.4. Esta garantia deverá ser prestada nas instalações do BNDES (on-site), em regime de 24 (vinte e quatro) horas por 7 (sete) dias (24x7) para chamadas de manutenção, inclusive em feriados e finais de semana. Deverá ser disponibilizado serviço de atendimento por telefone para abertura e acompanhamento dos chamados técnicos. 10.1.5. A Contratada deverá fornecer lista com todos os dados necessários para abertura de chamados técnicos (p.ex.: códigos de identificação do equipamento, descrição, versão de firmware etc.). 10.1.6. Todas as peças ou componentes utilizados, substituídos nos reparos deverão ser originais e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles inicialmente fornecidos. Despesas tais como transporte, tributos e seguros do equipamento ou dos componentes substituídos são de responsabilidade da Contratada. 10.1.7. Todos os serviços prestados no âmbito da garantia de funcionamento do equipamento, bem como a eventual substituição de peças, serão realizados sem qualquer ônus para o BNDES. 10.2. GARANTIA DE FUNCIONAMENTO DO SOFTWARE 10.2.1. Os itens de software que compõem a solução, serão garantidos na totalidade de seu funcionamento, com direito a atualização de versões, sempre que necessário, por um período e tempo igual à garantia dos itens de hardware. 10.2.2. Ao final do prazo de garantia, o BNDES passará a deter as licenças de uso do software por tempo indeterminado, na última versão disponível quando do término da garantia. 10.2.3. Durante o prazo de garantia deverão ser fornecidas e instaladas as correções patches 10.3. GARANTIA CONTRATUAL 10.3.1. A Contratada deverá prestar garantia contratual, no valor de 5% (cinco por cento) do valor global do Contrato, no prazo de 10 dias úteis a contar do Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 39').
source_page('doc_ocs_306_2024',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 pedido formal do gestor do Contrato o que se sucederá à assinatura, prorrogável por igual período, a critério do BNDES. A garantia somente será liberada após o cumprimento integral das obrigações da Contratada e desde que não haja pendências para com o BNDES. 11. NÍVEIS DE SERVIÇO 11.1. Com relação ao serviço de assistência técnica, a Contratada deverá garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES mensalmente durante o prazo de vigência do Contrato. Número Prazo de Máximo de Severidade Descrição Solução Ocorrências por Mês Indisponibilidade do subsistema de 4 horas Crítica 1 virtualização de cartuchos. corridas Parada ou degradação de algum elemento de hardware que ocasione perda ou degradação de funcionalidade, de desempenho ou de redundância, sem que ocorra indisponibilidade do subsistema de Alta virtualização de cartuchos. 2 dias 3 Exemplos: • perda de uma porta de rede, • parada de uma ventoinha • queima de uma das fontes de alimentação Problemas com solução de contorno disponível e que pouco impactam o uso ou o desempenho do equipamento, por exemplo: • Falha em canal de Média comunicação redundante 6 dias 5 • Problemas que criam algumas restrições à operação do sistema • Falha no sistema de call- home Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 40').
source_page('doc_ocs_306_2024',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Outros eventos de menor severidade, que não causem impacto no funcionamento do equipamento, bem como quaisquer Baixa 10 dias 5 consultas para esclarecimento de questões técnicas, inclusive sobre a utilização dos seus softwares e utilitários (BVIR, Copy Export, etc) 11.2. Os tempos de solução correspondem ao tempo decorrido entre a abertura e o fechamento do chamado para a solução do problema. 11.3. Uma vez que os serviços serão prestados em regime ininterrupto, os tempos de solução serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados. 11.4. Não serão considerados os tempos das paradas programadas, isto é, paradas previamente acordadas com o BNDES com antecedência mínima de 24 horas, bem como os períodos abonados pelo BNDES, em razão da ocorrência de interrupções ou degradações no funcionamento do equipamento oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional. 11.5. Na hipótese de descumprimento dos prazos de solução, definidos na tabela acima, a Contratada estará sujeita aos ajustes de pagamento descritos no item 1212. 12. AJUSTES DE PAGAMENTO 12.1. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 11, por problemas alheios ao BNDES, a critério da autoridade competente, ficará sujeita à aplicação dos seguintes descontos no valor anual, calculados sobre o valor da mesma: Nível de serviço Número de ocorrências violado Prazo de solução mensais (por Severidade ocorrência excedente) 0,4% por hora Crítica 0,6% excedente 0,08% por hora Alta 0,4% excedente 0,16% por dia Média 0,3% excedente 0,08% por dia Baixa 0,25% excedente Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 41').
source_page('doc_ocs_306_2024',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 12.2. Em caso de frações de hora ou dia, os descontos estabelecidos na tabela acima serão calculados proporcionalmente. 12.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. 12.4. Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço. 12.5. No quinto e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal. 12.6. Os descontos efetuados no pagamento anual do serviço serão limitados a 15% (quinze por cento) de seu valor. Na hipótese em que a soma dos ajustes de pagamento exceda este limite, a Contratada estará sujeita também às penalidades previstas no item 14. 13. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Caberá à Contratada cumprir as disposições regulamentares pertinentes aos serviços a serem prestados, ficando ainda responsável, além de outras obrigações estipuladas no Contrato e neste ANEXO, por: 13.1. Responder, em relação aos seus empregados, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público; 13.2. Responder pelos danos causados diretamente ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução dos serviços. A fiscalização ou o acompanhamento pelo BNDES não excluirá ou reduzirá essa responsabilidade; 13.3. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 13.4. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz; 13.5. Indicar profissional para atuar como interlocutor do Contrato junto ao BNDES, participando, sempre que solicitado, de reuniões de acompanhamento dos serviços prestados; Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 42').
source_page('doc_ocs_306_2024',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 13.6. Atender prontamente quaisquer exigências do representante da Administração, no que diz respeito às necessidades do BNDES; 13.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 13.8. Identificar seus funcionários com crachás da empresa e informar ao BNDES os horários que estes efetuarão serviços nas dependências do BNDES, observando todas as leis e normas regulamentadoras (NR’s) relativas à segurança do trabalho, notadamente as que integrarem a Portaria do Ministério do Trabalho MTB 3.214/78, dentre outras aplicáveis à espécie; 13.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização nos serviços executados; 13.10. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 13.11. Apresentar, antes do início da prestação dos serviços, e para cada profissional a ser alocado para atendimento ao BNDES, o Termo de Confidencialidade assinado, observado o modelo de Termo de Confidencialidade aprovado pelo BNDES; 13.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem 13.10 desta Cláusula; 13.13. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato; 13.14. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso; 13.15. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES; 13.16. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo a que venha ter acesso por força do serviço; Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 43').
source_page('doc_ocs_306_2024',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 13.17. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato; 13.18. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES; e 13.19. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha fornecido. 14. PENALIDADES 14.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades, observados os limites e condições previstos no Contrato: 14.1.1. Advertência; 14.1.2. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 11 e sendo ultrapassado o limite de ajuste de pagamento estabelecido no item 12.612, de 15% (quinze por cento) do valor do pagamento anual, serão aplicadas multas de acordo com a tabela abaixo, aplicadas sobre o valor global referente ao serviço de assistência técnica previsto no Contrato: Severidade Penalidade Critica Até 0,4% Alta Até 0,25% Média Até 0,16% Baixa Até 0,08% 14.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, para o descumprimento de quaisquer outras obrigações contratuais e; 14.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e da gravidade da infração cometida. 14.2. O total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato. 14.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa. 15. REAJUSTE Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 44').
source_page('doc_ocs_306_2024',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 15.1. O reajuste será efetivado pela aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da respectiva proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001. 16. CONDIÇÕES DE PAGAMENTO 16.1. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo ao Contratado, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES. 16.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado ao Contratado emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 16.3. Os pagamentos relativos ao fornecimento do equipamento e aos serviços de Instalação e Configuração e de Treinamento, serão efetuados após a emissão dos respectivos Termos de Recebimento Definitivo, conforme os cronogramas descritos no item 9.19. 17. VIGÊNCIA DO CONTRATO 17.1. A vigência do Contrato deverá ser conforme abaixo, refletindo resumidamente os cronogramas descritos no item 9.19: 17.1.1. de até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e 17.1.2. de 60 (sessenta) meses, contados da data de emissão do Termo de Recebimento Definitivo do Serviço de Instalação e Configuração, em relação aos serviços de Assistência Técnica. 18. PLANILHA DE PREÇOS E DOCUMENTAÇÃO RELACIONADA À PROPOSTA 18.1. A Contratada deve apresentar Planilha de Preços, conforme modelo apresentado a seguir: Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 45').
source_page('doc_ocs_306_2024',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Valor Total máximo Item Quantidade Valor Unitário (Qtd. X Vl. Unitário) Componentes de hardware do subsistema 1 R$ R$ de virtualização de fitas Componentes de software do subsistema 1 R$ R$ de virtualização de fitas R$ Assistência Técnica (por ano) 5 R$ Instalação e Configuração da Solução 1 R$ R$ Treinamento na Solução 1 R$ R$ Valor Global Máximo R$ 18.2. Caso o LICITANTE melhor classificado na etapa de lances não seja o próprio fabricante, deverá apresentar declaração de que pertence ao quadro de parceiros ou distribuidores do fabricante para fornecimento das licenças e prestação do serviço de atualização e suporte técnico correlato. Caso o BNDES julgue necessário, poderá proceder diligência ao fabricante ou consultar seu site visando à comprovação de que o LICITANTE está autorizado a revender as licenças e prestar o serviço. 18.3. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. Deverão estar contidos ainda todos os custos marginais referentes à prestação dos serviços. 18.4. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo clara e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 18.5. Também deverá ser anexada à proposta uma declaração do próprio Licitante de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). 19. VALORES ESTIMADOS E MÁXIMOS 19.1. O valor global máximo estimado para a contratação é de 2.047.977,81 (dois milhões, quarenta e sete mil, novecentos e setenta e sete reais e oitenta e um centavos), devendo o valor unitário de cada serviço ser considerado o máximo aceito na licitação, sendo: Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 46').
source_page('doc_ocs_306_2024',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 19.1.1. até R$ 1.115.174,54 (um milhão, cento e quinze mil, cento e setenta e quatro reais e cinquenta e quadro centavos) referentes aos componentes de hardware e de software de um subsistema de virtualização de fitas (VTS); 19.1.2. até R$ 175.169,80(cento e setenta e cinco mil, cento e sessenta e nove reais e oitenta centavos) referentes ao Serviço de Instalação e Configuração; 19.1.3. até R$ 58.147,47 (cinquenta e oito mil, cento e quarenta e sete reais e quarenta e sete centavos) referentes ao Serviço de Treinamento; 19.1.4. até R$ 699.486,00 (seiscentos e noventa e nove mil, quatrocentos e oitenta e seis reais) referentes a 5 anos do Serviço de Assistência Técnica, ou seja, até R$ 139.897,20 (cento e trinta e nove mil, oitocentos e noventa e sete reais e vinte centavos) por ano. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 47').
source_page('doc_ocs_306_2024',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II – PROPOSTA 48').
source_page('doc_ocs_306_2024',49,'(41) 2118-7015 0 governo@vsdata.com.br @ MATRIZ -Av. Silva Ja rdim, 2600 - CJ 204 - Curitiba/ PR 0 PROPOSTA COMERCIAL Ao, Banco Nacional de Desenvolvimento Econômico e Social- BNDES Pregão Eletrônico 019/2024 Objeto: Contratação de solução de virtualização de fitas magnéticas para o data center principal e de serviços associados de instalação, t reinamento e assistência técnica 1. DADOS DO FORNECEDOR: NOME DA EMPRESA: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNPJ Nº : 07.268.152/0004-61 ENDEREÇO: ROO. ANTONIO HEIL, 6250 -KM 06 GALPAOC MODULO 38 BAIRRO: ITAIPAVACIDADE: ITAJAI ESTADO: se CEP: 88.318-112 FONE/ FAX DO REPRESENTANTE: 41 21 18-7015 E-MAIL: goveroo@vsdata .com.br @ySdata.com.br RESPONSÁVEL PELA ASSINATURA DO CONTRATO/ PREPOSTO: Dados da autoridade competente que assinará o contrato: Nome: Carlos Eduardo Vianna Santos Cargo: Diretor Documento de Identidade: UF/PR: 2. CONTAS BANCÁRIAS: \\IS~TA FLIAL 9C -- BANCO CNPJ AGl:NCIA C /C ITAÚ 07 .268.152/0004-61 BANCO DO BRASIL 07 .268.152/0004-61 CAIXA 07 .268.152/0004-61 A proposta foi elaborada de acordo com a carga tributéria vigente, referente ao exercício de 2024. No caso de alterações de impostos, alíquotas ou classificação fiscal os preços poderão ser reajustados Para sua referência, o Contrato de licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe.. ibm.com/systems/support/warranty/pdfs/machcode/2125-S468-06_O9-2O1S_pt_BR.pdf CLOUD:''.RA O dynatrace :··"''."· - - - - IBM MicroSfrafegy NUTANIX ORACLE I Partoer • RedHat suse').
source_page('doc_ocs_306_2024',50,'(41) 2118-7015 0 governo@vsdata.com .br @ MATRIZ -Av. Silva Ja rdim, 2600 - CJ 204 - Curitiba/ PR 0 3. DO PREÇO OFERTADO AO OBJETO SOLICITADO: . . , . Valor Total máximo (Qtd. Item Quantidade Valor Urntano (R$) * Vl. Unitario- . , . R$) Componentes de hardware do 1 1.110.000,00 1.110.000,00 subsistema de virtualização de fitas Componentes de software do 1 0,00 0,00 subsistema de virtua lização de fitas Assistência Técnica (por ano) 5 131.565,84 657.829,20 Instalação e Configuração da Solução 1 175.169,80 175.169,80 Treinamento na Solução 1 56.000,00 56.000,00 Valor Global Máximo 1.998.999,00 A VS DATA declara ter ciência e aceitar todas as exigências do Edital d,o Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$1 .998.999,00, observado os valores unitários cotados nas planilhas acima Valor por Extenso: Um Milhão Novecentos e noventa e oito mil novecentos e noventa e nove reais com zero centavos. 4. DESCRIÇÃO DOS EQUIPAMENTOS Estamos ofertando a solução IBM TS7770Virtual Tape Library (Hydra), em resposta ao edital pregão eletrônico nº 019/2024, com os seguintes componentes: • 01 (um) Tape Frame tipo 3948 modelo F07 com os seguintes componentes internos já instalados: • 01 (um) TS7700 Server tipo 3948 modelo VED; • 01 (um) TS7700 Cache Cont roller tipo 3948 modelo CSB; • 01 (um) TS7700 Cache Module tipo 3948 modelo XSB. A proposta foi elaborada de acordo com a carga tributéria vigente, referente ao exercício de 2024. No caso de alterações de impostos, alíquotas ou classificação fiscal os preços poderão ser reajustados Para sua referência, o Contrato de licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe.. ibm.com/systems/support/warranty/pdfs/machcode/Z125-S468-06_O9-2O1S_pt_BR.pdf CLOUD:''.RA O dynatrace :··"''."· - - - - IBM MicroSfrafegy NUTANIX ORACLE I Partoer • RedHat suse').
source_page('doc_ocs_306_2024',51,'(41) 2118-7015 0 governo@vsdata.com .br @ MATRIZ -Av. Silva Ja rdim, 2600 - CJ 204 - Curitiba/ PR 0 IBM TS7770 Virtual Tape Library A solução IBM TS7770 ofertada é nova, sem uso, sem reforma ou recond icionado, com todos os componentes originais do fabricante e está devidamente licenciada para atender ao requerimento de capacidade de 80TB de cache, com as seguintes características: • Habilitado com 04 (quatro) portas Gigabit Ethernet 1O0OBASE-T (conector do tipo RJ45) para conexão em Grid com outro equipamento da família TS7700; • Emulação de até 256 devices virtuais; • 04 (quatro) portas Ficons de 16Gbps Shortwave com seus respectivos SFP+; • 04 (quatro) cabos LC/LC de 31 metros cada; • Throughput de G00MB/s; • 128GB de memória interna; A solução IBM TS7770 ofertada é totalmente compatível com o Main fram e zSeries atual do BNDES (CPU IBM zSeries z14-ZR1 (3907-N03) e com o sistema operacional z/OS 2.5 e superiores e com DFSMS (Data Facility Storage Management Subsystem). A solução IBM TS7770 ofertada possui a garantia de 05 (cinco) anos, com atendimento 24x7 (vinte e quatro horas x sete dias por semana) e tempo de solução de atendimento de 4 horas (ExpertCare). Juntamente com a solução IBM TS7770 estamos ofertando o serviço de instalação, configuração e migração dos dados do atual TS7760 do BNDES para a nova solução. Para este serviço foram considerados aproximadamente 43TIB (quarenta e três te bibytes) de dasos para migração, distribuídos em aproximadamente 32.500 (trinta e dois mil e quinhentos} volumes lógicos. Assim como estamos ofertando a re moção do atual TS7760 do Grid e retirada do data center do BNDES para o mesmo endereço, a ser informado oportunamente pelo BNDES. Juntamente com o equipamento IBM TS7770 eestamos ofertando um treinamento da solução, de acordo com os requerimentos publicados. A proposta foi elaborada de acordo com a carga t ributéria vigente, referente ao exercício de 2024. No caso de alterações de impostos, alíquotas ou classificação fiscal os preços poderão ser reajustados Para sua referência, o Contrato de licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe.. ibm.com/systems/support/warranty/pdfs/machcode/2125-S468-06_O9-2O1S_pt_BR.pdf CLOUD:''.RA O dynatrace :··"''."· - - - - IBM MicroSfrafegy NUTANIX ORACLE I Partoer • RedHat suse').
source_page('doc_ocs_306_2024',52,'(41) 2118-7015 0 governo@vsd at a.com .br @ M ATRIZ-Av. Silva Ja rdi m, 2600 - CJ 204 - Curitiba/ PR 0 A solução IBM TS7770 ofertada atende plenamente a todos os requerimentos do edital pregão eletrônico nº 019/2024. Para maiores informações dos equipamentos ofertados os seguintes sites poderão ser consultados: httos:11www.iPm.com1pr-pt1products1tszzoo https·//www lbm comtdowntoads/cas/XBJX30KW https://www.i bm ,com/docs/en/ts7700-yjrtual-tape/5.4, l ?topjc• oyeryjew-tszzoo-product-i ntrod uctioo https://www.ibm.com/docs/en/announcements/ts7700-release-53?region=LA https://www.jbm com/docs/en/announcements/ts7700-54-deljvers-next-level-cybersecurity-reliabjljty- support-busjness-across-hybrid-multicloud-deplovments?region=LA 5. CONDIÇÕES COMERCIAIS: A) Validade da Proposta: 60 (sessenta) dias, a contar da data da sessão pública. B) Prazo de Entrega da solução: 60dias, contados a partir do primeiro dia útil subsequente à assinatura do Contrato. C) Declaramos ter ciência e aceitar todas as exigências do Edital do Pregão em refe rência, bem corno todas as condições de execução do objeto D) Estão incluídos nessa proposta todas as despesas e custos, diretos e indiretos (tais corno tributos, encargos sociais e trabalhistas, contribuições. transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto a ser contratado. E) Declaramos que nos preços propostos encontram-se incluídos todos os tributos. encargos sociais, trabalhistas e financeiros, taxas, seguros e quaisquer outros ônus que porventura possam recair sobre o objeto a ser contratado na presente licitação e que estou de acordo com todas as normas da solicitação de propostas e seus anexos; F) Declaramos que esta proposta foi elaborada de forma independente. G) Declaramos que não obtivemos vantagens comerciais junto ao fabricante/ registro de oportunidade. H) Declaramos ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME n° 01 /2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU. a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa 1) Declaramos que o valor proposto inclui t odas as despesas e custos, diretos e indiretos (t ais como tributos. encargos sociais e trabalhistas. contribuições. transporte. viagens. seguro e insumos). necessários ao cumprimento integral do obj eto. J) Declaramos que a proposta comercial atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO 1) do edital, "ESPECIFICAÇÕES TÉCNICAS". A proposta foi elaborada de acordo com a carga tributéria vigente, referente ao exercício de 2024. No caso de alterações de impostos, alíquotas ou classificação fiscal os preços poderão ser reajustados Para sua referência, o Contrato de licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe. ibm.com/systems/support/warranty/pdfs/machcode/2125-S468-06_O9-2O1S_pt_BR.pdf CLOUD:''.RA O dynatrace :··--:-· - - - - IBM MicroSfrafegy NUTANIX ORACLE I Partoer • RedHat suse').
source_page('doc_ocs_306_2024',53,'(41) 2118-7015 0 governo@vsdata.com.br @ MATRIZ -Av. Silva Jardim, 2600 - CJ 204 - Curitiba/ PR 0 Dados para Correspondência (envio de contrato, atas, oficio, empenho): VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA Av. Silva Jardim, 2600 - Conj 204 Andar 02-Agua Verde, Curitiba -PR CEP: 80240- 020 Setor de Licitação. Tel.: (41) 2118-7035- E-mail: goyerno@ysdata com.br ITAJAI , 09 de Setembro de 2024. Assinado de forma digital por LETICYA HILARIO RADDI LETICYA HILARIO RADDI MIRA ~ Jlht.U 1$:$3:14 -0JW VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNPJ 07.268.152/0004-61 Leticya Hilário Raddi Mira (R <l·• ■ l) (CPF )) Diretora de ALianças e Operações (Procuradora) A proposta foi elaborada de acordo com a carga tributária vigente, referente ao exerclcio de 2024. No caso de alterações de impostos, allquotas ou classificação fiscal os preços poderão ser reajustados Para sua referência, o Contrato de Licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Zl25·5468·06_09-201S_pt_BR.pdf CLOUD:''.RA O dyn,-::itr,-::ice .... ~.~- I"''..,.. ,l;H''i Mie~ NUTANIX DRACLE 1 Pa,toe, ~ - RedMat ~ SUSE').
source_page('doc_ocs_306_2024',54,'(41) 2118-7015 0 governo@vsdata.com .br @ MATRIZ -Av. Silva Ja rdim, 2600 - CJ 204 - Curitiba/ PR 0 DECLARAÇÃO DE INEXIST~NCIA DE IMPEDIMENTOS DE PARTICIPAÇÃO E DE CONTRATAÇÃO Ao BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL- BNDES PREGÃO ELETRÔNICO N. 19/2024 A empresa VS DATA COMÉRCIO E DISTRIBUIÇÃO LTDA, inscrita no CNPJ 07.268.152/0004-61 (filial) com sede na RODOVIA ANTONIO HEIL, 6250- KM 01, ltaipava, ltajaí/SC, por intermédio de sua representante legal infra-assinado, DECLARA, sob as penalidades da lei, que: A inexistência de impedimentos normativos à participação de licitações e à contratação com o BNDES ou suas subsidiárias1. declarando que: 1. em relação ao art. 38 da Lei n.0 13.303/2016: a) não possui administrador ou sócio detentor de mais de 5% (cinco por cento) do capital social que seja diretor ou empregado do BN DES ou de suas subsidiárias; b) não está cumprindo penalidade de suspensão temporária de participação em licitação e impedimento de contratar com o BNDES ou com suas subsidiárias; e) não foi declarada inidônea pela União, por Estado ou pelo Distrito Federal, enquanto perdurarem os efeitos da sanção; d) não possui sócio ou administrador que seja sócio de outra empresa que está suspensa, impedida ou declarada inidônea; e) não possui sócio ou administrador que tenha sido sócio ou administrador de outra empresa suspensa. impedida ou declarada inidônea, no período dos fatos que deram ensejo à sanção; f) que não tem, nos seus quadros de diretoria, pessoa que participou, em razão de vínculo de mesma natureza, de empresa declarada inidônea;e g) que não possui sócio que tenha terminado seu prazo de gestão ou rompido seu vínculo com o BNDES ou suas subsidiárias há menos de 6 (seis) meses; e h) não é empregado ou dirigente de empresas do Sistema BNDES; li. não está proibido de licitar e contratar com a Administração Pública, bem como de receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público2; Ili. em relação à Política de Equidade de Gênero e Valorização da Diversidade do Sistema BNDES (Res. CA nº 08/2020 - BNDES)3, inexiste decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, ou importem em crime contra o meio ambiente; A proposta foi elaborada de acordo com a carga tributéria vigente, referente ao exercício de 2024. No caso de alterações de impostos, alíquotas ou classificação fiscal os preços poderão ser reajustados Para sua referência, o Contrato de licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe.. ibm.com/systems/support/warranty/pdfs/machcode/2125-S468-06_O9-2O1S_pt_BR.pdf CLOUD:''.RA O dynatrace :··"''."· - - - - IBM MicroSfrafegy NUTANIX ORACLE I Partoer • RedHat suse').
source_page('doc_ocs_306_2024',55,'(41) 2118-7015 0 governo@vsdata.com.br @ M ATRIZ -Av. Silva Jardim, 2600 - CJ 204 - Curitiba/ PR 0 IV. em relação à Política para Transações com Partes Relacionadas (Res. CA n° 15/2021 - BNDES): a) não é controlada por Superintendente, Diretor ou membro de Órgão previsto no estatuto social das empresas do Sistema BNDES; b) não é controlada por cônjuge, companheiro ou parentes, consanguíneos ou afins, até o 2º grau, de qualquer pessoa refe rida no inciso (i) acima; V. não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos; VI. disporá, no momento da contratação, de todos os recursos humanos e operacionais necessários à execução do objeto contratado, nos termos exigidos pelas especificações técnicas; VII. se compromete a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas acima; VIII. está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la; e IX. não designará, para a execução dos serviços ora contratados, profissionais que sejam cônjuge, companheiro(a) ou parente, em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema BNDES. ltajaí/SC, 05 de Setembro de 2024. VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNPJ 07.268.152/0004-61 Leticya Hilário Raddi Mira (R <l·• ■ l) (CP Diretora de ALianças e Operações (Procuradora) A proposta foi elaborada de acordo com a carga tributária vigente, referente ao exerclcio de 2024. No caso de alterações de impostos, allquotas ou classificação fiscal os preços poderão ser reajustados Para sua referência, o Contrato de Licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Zl 25·5468-06_09-201S_pt_BR.pdf CLOUD:''.RA O dyn,-::itr,-::ice .... ~.~- I"''..,.. ,l;H''i Mie~ NUTANIX DRACLE 1 Pa,toe, ~ - RedMat ~ SUSE').
source_page('doc_ocs_306_2024',56,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCO 56').
source_page('doc_ocs_306_2024',57,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Diligência da Contratada na contratual por culpa da serviços de suporte e orientação execução contratual. Contratada. técnica e aplicação de 02. O pagamento referente ao penalidades. período de 1 ano só é efetuado após a comprovação de que o serviço de assistência técnica está ativo no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de assistência técnica. Contrato próprios do risco ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de assistência técnica. das atividades necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na ATI/DESET 57 Elaborado por: Revisado por: Leonardo Ferreira Moura Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_306_2024',58,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação. Aumento do custo do produto 01. Reajuste pelo ICTI. e/ou do serviço. ATI/DESET 58 Elaborado por: Revisado por: Leonardo Ferreira Moura Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_306_2024',59,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de parceira Período sem cobertura dos 01. Negociação com fabricante comercial do fabricante por serviços de suporte e orientação para manter a prestação do parte da Contratada técnica. serviço. 02. Convocação do segundo colocado no certame. Alterações no modelo de Possível redução no número de 01. Negociação com fabricante comercialização e prestação do incidentes que podem ser para se adequar ao novo serviço pela fabricante abertos e eventual aumento do modelo. custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação da 01. Mapeamento de atualização e/ou correção solução. customizações e planejamento fornecida nos termos dos das ações de implementação. serviços de assistência técnica, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. ATI/DESET 59 Elaborado por: Revisado por: Leonardo Ferreira Moura Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_306_2024',60,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação com necessário, ou ainda de valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. ATI/DESET 60 Elaborado por: Revisado por: Leonardo Ferreira Moura Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_306_2024',61,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA REPRESENTANTE LEGAL 61').
source_page('doc_ocs_306_2024',62,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA CONTRATOS ADMINISTRATIVOS VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 306/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 62').
source_page('doc_ocs_306_2024',63,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 306/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 306/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 306/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único 63').
source_page('doc_ocs_306_2024',64,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 306/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 64').
source_page('doc_ocs_306_2024',65,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 306/2024. DE ACORDO, RESPONSÁVEL 65').
source_page('doc_ocs_306_2024',66,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS 66').
source_page('doc_ocs_306_2024',67,'3Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V – TERMO DE CONFIDENCIALIDADE MINUTA DE TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 306/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 67').
source_page('doc_ocs_306_2024',68,'3Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 306/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 306/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 306/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso 68').
source_page('doc_ocs_306_2024',69,'3Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 306/2024, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 69').
source_page('doc_ocs_306_2024',70,'3Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 306/2024, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 70').
source_page('doc_ocs_306_2024',71,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO VI – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA SUBCONTRATAÇÃO 71').
source_page('doc_ocs_306_2024',72,'3Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO VI – TERMO DE CONFIDENCIALIDADE MINUTA DE TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL DO SUBCONTRATADO _____, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade _____ para a prestação de parcela(s) dos serviços do Contrato OCS nº 306/2024 (SRM 4400006080) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e 72').
source_page('doc_ocs_306_2024',73,'3Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 306/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 306/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 306/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 306/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido 73').
source_page('doc_ocs_306_2024',74,'3Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade _____ e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Representante Legal do Subcontratado: ______________________________ 74').
source_page('doc_ocs_306_2024',75,'Lista de Assinaturas Sistema SMD / Trâmite: 149056').
instance_of('contrato_ocs_306_2024','legal_service_agreement').
instance_of('c306_2024_provider','agent').
instance_of('c306_2024_customer','agent').
contract('contrato_ocs_306_2024').
plays_role('c306_2024_provider','hired_service_provider_role','contrato_ocs_306_2024').
plays_role('c306_2024_customer','service_customer_role','contrato_ocs_306_2024').
contract_metadata('contrato_ocs_306_2024','numero_ocs','306/2024').
contract_metadata_source('contrato_ocs_306_2024','numero_ocs','doc_ocs_306_2024',1).
contract_metadata('contrato_ocs_306_2024','numero_sap','4400006080').
contract_metadata_source('contrato_ocs_306_2024','numero_sap','doc_ocs_306_2024',1).
contract_metadata('contrato_ocs_306_2024','contratado','VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA.').
contract_metadata_source('contrato_ocs_306_2024','contratado','doc_ocs_306_2024',1).
contract_metadata('contrato_ocs_306_2024','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_306_2024','contratante','doc_ocs_306_2024',1).
et_document('et_ocs_306_2024','Contrato_OCS_306_2024.pdf','8a72902087c4cde10dbd16815b9c0ae8e8397479d265a030a5058a9ca5fddafa').
et_document_for_contract('et_ocs_306_2024','contrato_ocs_306_2024').
et_document_pdf_pages('et_ocs_306_2024',[24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47]).
contract_source_unit('doc_ocs_306_2024',1,'preamble','CONTRATO OCS Nº 306/2024 CONTRATO SAP Nº 4400006080').
contract_source_location('doc_ocs_306_2024',1,[1]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0001','preamble','CONTRATO OCS Nº 306/2024 CONTRATO SAP Nº 4400006080').
clause_of('c306_2024_main_0001','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0001','doc_ocs_306_2024',paragraphs([1])).
contract_provenance_page('c306_2024_main_0001','doc_ocs_306_2024',pages([1])).
contract_source_unit('doc_ocs_306_2024',2,'preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_306_2024',2,[1]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0002','preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, NA FORMA ABAIXO:').
clause_of('c306_2024_main_0002','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0002','doc_ocs_306_2024',paragraphs([2])).
contract_provenance_page('c306_2024_main_0002','doc_ocs_306_2024',pages([1])).
contract_source_unit('doc_ocs_306_2024',3,'preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, com sede na Avenida Silva Jardim, 2600, conjunto 204, condomínio New Zealand Empresarial, bairro Água Verde, Curitiba, Paraná, CEP 80.240-020, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19 e filial com sede na Rodovia Antônio Heil, 6250 – km 06, galpão C, módulo 38, Itaipava, Itajaí/ SC, CEP 88.318-112, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004-61, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 019/2024 - BNDES, autorizado em 15/08/2024, por intermédio da IP ATI/DESET nº 012/2024, de 09/08/2024, conforme previsão orçamentária sob rubricas n° 1750100071, 1800100021, 3101700040 e 3101700010, centro de custo nº BN30005000 – ATI/DESET e BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_306_2024',3,[1]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0003','preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, com sede na Avenida Silva Jardim, 2600, conjunto 204, condomínio New Zealand Empresarial, bairro Água Verde, Curitiba, Paraná, CEP 80.240-020, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19 e filial com sede na Rodovia Antônio Heil, 6250 – km 06, galpão C, módulo 38, Itaipava, Itajaí/ SC, CEP 88.318-112, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0004-61, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 019/2024 - BNDES, autorizado em 15/08/2024, por intermédio da IP ATI/DESET nº 012/2024, de 09/08/2024, conforme previsão orçamentária sob rubricas n° 1750100071, 1800100021, 3101700040 e 3101700010, centro de custo nº BN30005000 – ATI/DESET e BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c306_2024_main_0003','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0003','doc_ocs_306_2024',paragraphs([3])).
contract_provenance_page('c306_2024_main_0003','doc_ocs_306_2024',pages([1])).
contract_source_unit('doc_ocs_306_2024',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de solução de virtualização de fitas magnéticas, bem como a prestação de serviços de instalação, treinamento e assistência técnica, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 019/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_306_2024',4,[1]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de solução de virtualização de fitas magnéticas, bem como a prestação de serviços de instalação, treinamento e assistência técnica, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 019/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c306_2024_main_0004','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0004','doc_ocs_306_2024',paragraphs([4])).
contract_provenance_page('c306_2024_main_0004','doc_ocs_306_2024',pages([1])).
contract_source_unit('doc_ocs_306_2024',5,'CLÁUSULA PRIMEIRA – OBJETO','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',5,[1]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0005','CLÁUSULA PRIMEIRA – OBJETO','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0005','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0005','doc_ocs_306_2024',paragraphs([5])).
contract_provenance_page('c306_2024_main_0005','doc_ocs_306_2024',pages([1])).
contract_source_unit('doc_ocs_306_2024',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de:').
contract_source_location('doc_ocs_306_2024',6,[2]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0006','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de:').
clause_of('c306_2024_main_0006','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0006','doc_ocs_306_2024',paragraphs([6])).
contract_provenance_page('c306_2024_main_0006','doc_ocs_306_2024',pages([2])).
contract_source_unit('doc_ocs_306_2024',7,'CLÁUSULA SEGUNDA – VIGÊNCIA / a)','a) até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e').
contract_source_location('doc_ocs_306_2024',7,[2]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0007','CLÁUSULA SEGUNDA – VIGÊNCIA / a)','a) até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e').
clause_of('c306_2024_main_0007','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0007','doc_ocs_306_2024',paragraphs([7])).
contract_provenance_page('c306_2024_main_0007','doc_ocs_306_2024',pages([2])).
contract_source_unit('doc_ocs_306_2024',8,'CLÁUSULA SEGUNDA – VIGÊNCIA / b)','b) 60 (sessenta) meses, contados da data de emissão do Termo de Recebimento Definitivo do Serviço de Instalação e Configuração, em relação aos serviços de Assistência Técnica.').
contract_source_location('doc_ocs_306_2024',8,[2]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0008','CLÁUSULA SEGUNDA – VIGÊNCIA / b)','b) 60 (sessenta) meses, contados da data de emissão do Termo de Recebimento Definitivo do Serviço de Instalação e Configuração, em relação aos serviços de Assistência Técnica.').
clause_of('c306_2024_main_0008','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0008','doc_ocs_306_2024',paragraphs([8])).
contract_provenance_page('c306_2024_main_0008','doc_ocs_306_2024',pages([2])).
contract_source_unit('doc_ocs_306_2024',9,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_306_2024',9,[2]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0009','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c306_2024_main_0009','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0009','doc_ocs_306_2024',paragraphs([9])).
contract_provenance_page('c306_2024_main_0009','doc_ocs_306_2024',pages([2])).
contract_source_unit('doc_ocs_306_2024',10,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_306_2024',10,[2]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0010','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c306_2024_main_0010','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0010','doc_ocs_306_2024',paragraphs([10])).
contract_provenance_page('c306_2024_main_0010','doc_ocs_306_2024',pages([2])).
contract_source_unit('doc_ocs_306_2024',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_306_2024',11,[2]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c306_2024_main_0011','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0011','doc_ocs_306_2024',paragraphs([11])).
contract_provenance_page('c306_2024_main_0011','doc_ocs_306_2024',pages([2])).
contract_source_unit('doc_ocs_306_2024',12,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor do contrato com apoio da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_306_2024',12,[2]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0012','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor do contrato com apoio da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c306_2024_main_0012','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0012','doc_ocs_306_2024',paragraphs([12])).
contract_provenance_page('c306_2024_main_0012','doc_ocs_306_2024',pages([2])).
contract_source_unit('doc_ocs_306_2024',13,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.998.999,00 (um milhão, novecentos e noventa e oito mil, novecentos e noventa e nove reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_306_2024',13,[2]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0013','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.998.999,00 (um milhão, novecentos e noventa e oito mil, novecentos e noventa e nove reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c306_2024_main_0013','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0013','doc_ocs_306_2024',paragraphs([13])).
contract_provenance_page('c306_2024_main_0013','doc_ocs_306_2024',pages([2])).
contract_source_unit('doc_ocs_306_2024',14,'CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_306_2024',14,[2]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0014','CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c306_2024_main_0014','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0014','doc_ocs_306_2024',paragraphs([14])).
contract_provenance_page('c306_2024_main_0014','doc_ocs_306_2024',pages([2])).
contract_source_unit('doc_ocs_306_2024',15,'CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',15,[2]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0015','CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0015','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0015','doc_ocs_306_2024',paragraphs([15])).
contract_provenance_page('c306_2024_main_0015','doc_ocs_306_2024',pages([2])).
contract_source_unit('doc_ocs_306_2024',16,'CLÁUSULA SEXTA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_306_2024',16,[3]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0016','CLÁUSULA SEXTA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c306_2024_main_0016','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0016','doc_ocs_306_2024',paragraphs([16])).
contract_provenance_page('c306_2024_main_0016','doc_ocs_306_2024',pages([3])).
contract_source_unit('doc_ocs_306_2024',17,'CLÁUSULA SEXTA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_306_2024',17,[3]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0017','CLÁUSULA SEXTA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c306_2024_main_0017','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0017','doc_ocs_306_2024',paragraphs([17])).
contract_provenance_page('c306_2024_main_0017','doc_ocs_306_2024',pages([3])).
contract_source_unit('doc_ocs_306_2024',18,'CLÁUSULA SEXTA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_306_2024',18,[3]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0018','CLÁUSULA SEXTA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c306_2024_main_0018','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0018','doc_ocs_306_2024',paragraphs([18])).
contract_provenance_page('c306_2024_main_0018','doc_ocs_306_2024',pages([3])).
contract_source_unit('doc_ocs_306_2024',19,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente de forma antecipada, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_306_2024',19,[3]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0019','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente de forma antecipada, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c306_2024_main_0019','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0019','doc_ocs_306_2024',paragraphs([19])).
contract_provenance_page('c306_2024_main_0019','doc_ocs_306_2024',pages([3])).
contract_source_unit('doc_ocs_306_2024',20,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_306_2024',20,[3]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0020','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c306_2024_main_0020','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0020','doc_ocs_306_2024',paragraphs([20])).
contract_provenance_page('c306_2024_main_0020','doc_ocs_306_2024',pages([3])).
contract_source_unit('doc_ocs_306_2024',21,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Segundo','A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_306_2024',21,[3]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0021','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Segundo','A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c306_2024_main_0021','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0021','doc_ocs_306_2024',paragraphs([21])).
contract_provenance_page('c306_2024_main_0021','doc_ocs_306_2024',pages([3])).
contract_source_unit('doc_ocs_306_2024',22,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_306_2024',22,[3]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0022','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c306_2024_main_0022','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0022','doc_ocs_306_2024',paragraphs([22])).
contract_provenance_page('c306_2024_main_0022','doc_ocs_306_2024',pages([3])).
contract_source_unit('doc_ocs_306_2024',23,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',23,[3]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0023','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0023','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0023','doc_ocs_306_2024',paragraphs([23])).
contract_provenance_page('c306_2024_main_0023','doc_ocs_306_2024',pages([3])).
contract_source_unit('doc_ocs_306_2024',24,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_306_2024',24,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0024','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c306_2024_main_0024','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0024','doc_ocs_306_2024',paragraphs([24])).
contract_provenance_page('c306_2024_main_0024','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',25,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_306_2024',25,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0025','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c306_2024_main_0025','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0025','doc_ocs_306_2024',paragraphs([25])).
contract_provenance_page('c306_2024_main_0025','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',26,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto','O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s).').
contract_source_location('doc_ocs_306_2024',26,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0026','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto','O BNDES não efetuará pagamento diretamente em favor do(s) Subcontratado(s).').
clause_of('c306_2024_main_0026','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0026','doc_ocs_306_2024',paragraphs([26])).
contract_provenance_page('c306_2024_main_0026','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',27,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_306_2024',27,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0027','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c306_2024_main_0027','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0027','doc_ocs_306_2024',paragraphs([27])).
contract_provenance_page('c306_2024_main_0027','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',28,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / I.','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_306_2024',28,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0028','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / I.','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c306_2024_main_0028','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0028','doc_ocs_306_2024',paragraphs([28])).
contract_provenance_page('c306_2024_main_0028','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',29,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / II.','II. número SAP do Contrato;').
contract_source_location('doc_ocs_306_2024',29,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0029','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / II.','II. número SAP do Contrato;').
clause_of('c306_2024_main_0029','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0029','doc_ocs_306_2024',paragraphs([29])).
contract_provenance_page('c306_2024_main_0029','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',30,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_306_2024',30,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0030','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c306_2024_main_0030','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0030','doc_ocs_306_2024',paragraphs([30])).
contract_provenance_page('c306_2024_main_0030','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',31,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_306_2024',31,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0031','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c306_2024_main_0031','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0031','doc_ocs_306_2024',paragraphs([31])).
contract_provenance_page('c306_2024_main_0031','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',32,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_306_2024',32,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0032','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c306_2024_main_0032','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0032','doc_ocs_306_2024',paragraphs([32])).
contract_provenance_page('c306_2024_main_0032','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',33,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / VI.','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_306_2024',33,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0033','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / VI.','VI. período de referência da execução do objeto;').
clause_of('c306_2024_main_0033','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0033','doc_ocs_306_2024',paragraphs([33])).
contract_provenance_page('c306_2024_main_0033','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',34,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_306_2024',34,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0034','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c306_2024_main_0034','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0034','doc_ocs_306_2024',paragraphs([34])).
contract_provenance_page('c306_2024_main_0034','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',35,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_306_2024',35,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0035','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c306_2024_main_0035','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0035','doc_ocs_306_2024',paragraphs([35])).
contract_provenance_page('c306_2024_main_0035','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',36,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_306_2024',36,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0036','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c306_2024_main_0036','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0036','doc_ocs_306_2024',paragraphs([36])).
contract_provenance_page('c306_2024_main_0036','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',37,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_306_2024',37,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0037','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c306_2024_main_0037','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0037','doc_ocs_306_2024',paragraphs([37])).
contract_provenance_page('c306_2024_main_0037','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',38,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_306_2024',38,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0038','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c306_2024_main_0038','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0038','doc_ocs_306_2024',paragraphs([38])).
contract_provenance_page('c306_2024_main_0038','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',39,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_306_2024',39,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0039','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c306_2024_main_0039','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0039','doc_ocs_306_2024',paragraphs([39])).
contract_provenance_page('c306_2024_main_0039','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',40,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',40,[4]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0040','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0040','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0040','doc_ocs_306_2024',paragraphs([40])).
contract_provenance_page('c306_2024_main_0040','doc_ocs_306_2024',pages([4])).
contract_source_unit('doc_ocs_306_2024',41,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_306_2024',41,[5]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0041','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c306_2024_main_0041','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0041','doc_ocs_306_2024',paragraphs([41])).
contract_provenance_page('c306_2024_main_0041','doc_ocs_306_2024',pages([5])).
contract_source_unit('doc_ocs_306_2024',42,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_306_2024',42,[5]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0042','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo / XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c306_2024_main_0042','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0042','doc_ocs_306_2024',paragraphs([42])).
contract_provenance_page('c306_2024_main_0042','doc_ocs_306_2024',pages([5])).
contract_source_unit('doc_ocs_306_2024',43,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Oitavo','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_306_2024',43,[5]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0043','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Oitavo','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c306_2024_main_0043','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0043','doc_ocs_306_2024',paragraphs([43])).
contract_provenance_page('c306_2024_main_0043','doc_ocs_306_2024',pages([5])).
contract_source_unit('doc_ocs_306_2024',44,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_306_2024',44,[5]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0044','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c306_2024_main_0044','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0044','doc_ocs_306_2024',paragraphs([44])).
contract_provenance_page('c306_2024_main_0044','doc_ocs_306_2024',pages([5])).
contract_source_unit('doc_ocs_306_2024',45,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_306_2024',45,[5]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0045','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c306_2024_main_0045','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0045','doc_ocs_306_2024',paragraphs([45])).
contract_provenance_page('c306_2024_main_0045','doc_ocs_306_2024',pages([5])).
contract_source_unit('doc_ocs_306_2024',46,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_306_2024',46,[5]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0046','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c306_2024_main_0046','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0046','doc_ocs_306_2024',paragraphs([46])).
contract_provenance_page('c306_2024_main_0046','doc_ocs_306_2024',pages([5])).
contract_source_unit('doc_ocs_306_2024',47,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro / I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_306_2024',47,[5]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0047','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro / I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c306_2024_main_0047','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0047','doc_ocs_306_2024',paragraphs([47])).
contract_provenance_page('c306_2024_main_0047','doc_ocs_306_2024',pages([5])).
contract_source_unit('doc_ocs_306_2024',48,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro / II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_306_2024',48,[5]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0048','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro / II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c306_2024_main_0048','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0048','doc_ocs_306_2024',paragraphs([48])).
contract_provenance_page('c306_2024_main_0048','doc_ocs_306_2024',pages([5])).
contract_source_unit('doc_ocs_306_2024',49,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro / III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_306_2024',49,[5]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0049','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro / III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c306_2024_main_0049','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0049','doc_ocs_306_2024',paragraphs([49])).
contract_provenance_page('c306_2024_main_0049','doc_ocs_306_2024',pages([5])).
contract_source_unit('doc_ocs_306_2024',50,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro / IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_306_2024',50,[5]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0050','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro / IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c306_2024_main_0050','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0050','doc_ocs_306_2024',paragraphs([50])).
contract_provenance_page('c306_2024_main_0050','doc_ocs_306_2024',pages([5])).
contract_source_unit('doc_ocs_306_2024',51,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_306_2024',51,[5]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0051','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c306_2024_main_0051','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0051','doc_ocs_306_2024',paragraphs([51])).
contract_provenance_page('c306_2024_main_0051','doc_ocs_306_2024',pages([5])).
contract_source_unit('doc_ocs_306_2024',52,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',52,[5]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0052','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0052','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0052','doc_ocs_306_2024',paragraphs([52])).
contract_provenance_page('c306_2024_main_0052','doc_ocs_306_2024',pages([5])).
contract_source_unit('doc_ocs_306_2024',53,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Terceiro','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_306_2024',53,[6]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0053','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Terceiro','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c306_2024_main_0053','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0053','doc_ocs_306_2024',paragraphs([53])).
contract_provenance_page('c306_2024_main_0053','doc_ocs_306_2024',pages([6])).
contract_source_unit('doc_ocs_306_2024',54,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Quarto','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_306_2024',54,[6]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0054','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Quarto','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c306_2024_main_0054','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0054','doc_ocs_306_2024',paragraphs([54])).
contract_provenance_page('c306_2024_main_0054','doc_ocs_306_2024',pages([6])).
contract_source_unit('doc_ocs_306_2024',55,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Quinto','No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
contract_source_location('doc_ocs_306_2024',55,[6]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0055','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Quinto','No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
clause_of('c306_2024_main_0055','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0055','doc_ocs_306_2024',paragraphs([55])).
contract_provenance_page('c306_2024_main_0055','doc_ocs_306_2024',pages([6])).
contract_source_unit('doc_ocs_306_2024',56,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Sexto','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_306_2024',56,[6]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0056','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Sexto','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c306_2024_main_0056','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0056','doc_ocs_306_2024',paragraphs([56])).
contract_provenance_page('c306_2024_main_0056','doc_ocs_306_2024',pages([6])).
contract_source_unit('doc_ocs_306_2024',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_306_2024',57,[6]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c306_2024_main_0057','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0057','doc_ocs_306_2024',paragraphs([57])).
contract_provenance_page('c306_2024_main_0057','doc_ocs_306_2024',pages([6])).
contract_source_unit('doc_ocs_306_2024',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 09/09/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_306_2024',58,[6]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 09/09/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c306_2024_main_0058','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0058','doc_ocs_306_2024',paragraphs([58])).
contract_provenance_page('c306_2024_main_0058','doc_ocs_306_2024',pages([6])).
contract_source_unit('doc_ocs_306_2024',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o').
contract_source_location('doc_ocs_306_2024',59,[6]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o').
clause_of('c306_2024_main_0059','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0059','doc_ocs_306_2024',paragraphs([59])).
contract_provenance_page('c306_2024_main_0059','doc_ocs_306_2024',pages([6])).
contract_source_unit('doc_ocs_306_2024',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_306_2024',60,[6,7]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c306_2024_main_0060','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0060','doc_ocs_306_2024',paragraphs([60])).
contract_provenance_page('c306_2024_main_0060','doc_ocs_306_2024',pages([6,7])).
contract_source_unit('doc_ocs_306_2024',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_306_2024',61,[7]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c306_2024_main_0061','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0061','doc_ocs_306_2024',paragraphs([61])).
contract_provenance_page('c306_2024_main_0061','doc_ocs_306_2024',pages([7])).
contract_source_unit('doc_ocs_306_2024',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_306_2024',62,[7]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c306_2024_main_0062','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0062','doc_ocs_306_2024',paragraphs([62])).
contract_provenance_page('c306_2024_main_0062','doc_ocs_306_2024',pages([7])).
contract_source_unit('doc_ocs_306_2024',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_306_2024',63,[7]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c306_2024_main_0063','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0063','doc_ocs_306_2024',paragraphs([63])).
contract_provenance_page('c306_2024_main_0063','doc_ocs_306_2024',pages([7])).
contract_source_unit('doc_ocs_306_2024',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_306_2024',64,[7]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c306_2024_main_0064','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0064','doc_ocs_306_2024',paragraphs([64])).
contract_provenance_page('c306_2024_main_0064','doc_ocs_306_2024',pages([7])).
contract_source_unit('doc_ocs_306_2024',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_306_2024',65,[7]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c306_2024_main_0065','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0065','doc_ocs_306_2024',paragraphs([65])).
contract_provenance_page('c306_2024_main_0065','doc_ocs_306_2024',pages([7])).
contract_source_unit('doc_ocs_306_2024',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_306_2024',66,[7]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c306_2024_main_0066','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0066','doc_ocs_306_2024',paragraphs([66])).
contract_provenance_page('c306_2024_main_0066','doc_ocs_306_2024',pages([7])).
contract_source_unit('doc_ocs_306_2024',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / II.','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_306_2024',67,[7]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / II.','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c306_2024_main_0067','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0067','doc_ocs_306_2024',paragraphs([67])).
contract_provenance_page('c306_2024_main_0067','doc_ocs_306_2024',pages([7])).
contract_source_unit('doc_ocs_306_2024',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_306_2024',68,[7]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c306_2024_main_0068','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0068','doc_ocs_306_2024',paragraphs([68])).
contract_provenance_page('c306_2024_main_0068','doc_ocs_306_2024',pages([7])).
contract_source_unit('doc_ocs_306_2024',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_306_2024',69,[7]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c306_2024_main_0069','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0069','doc_ocs_306_2024',paragraphs([69])).
contract_provenance_page('c306_2024_main_0069','doc_ocs_306_2024',pages([7])).
contract_source_unit('doc_ocs_306_2024',70,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_306_2024',70,[7,8]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0070','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c306_2024_main_0070','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0070','doc_ocs_306_2024',paragraphs([70])).
contract_provenance_page('c306_2024_main_0070','doc_ocs_306_2024',pages([7,8])).
contract_source_unit('doc_ocs_306_2024',71,'CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_306_2024',71,[8]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0071','CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c306_2024_main_0071','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0071','doc_ocs_306_2024',paragraphs([71])).
contract_provenance_page('c306_2024_main_0071','doc_ocs_306_2024',pages([8])).
contract_source_unit('doc_ocs_306_2024',72,'CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_306_2024',72,[8]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0072','CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c306_2024_main_0072','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0072','doc_ocs_306_2024',paragraphs([72])).
contract_provenance_page('c306_2024_main_0072','doc_ocs_306_2024',pages([8])).
contract_source_unit('doc_ocs_306_2024',73,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 99.949,95 (noventa e nove mil, novecentos e quarenta e nove reais e noventa e cinco centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_306_2024',73,[8]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0073','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 99.949,95 (noventa e nove mil, novecentos e quarenta e nove reais e noventa e cinco centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c306_2024_main_0073','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0073','doc_ocs_306_2024',paragraphs([73])).
contract_provenance_page('c306_2024_main_0073','doc_ocs_306_2024',pages([8])).
contract_source_unit('doc_ocs_306_2024',74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_306_2024',74,[8]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c306_2024_main_0074','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0074','doc_ocs_306_2024',paragraphs([74])).
contract_provenance_page('c306_2024_main_0074','doc_ocs_306_2024',pages([8])).
contract_source_unit('doc_ocs_306_2024',75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
contract_source_location('doc_ocs_306_2024',75,[8]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
clause_of('c306_2024_main_0075','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0075','doc_ocs_306_2024',paragraphs([75])).
contract_provenance_page('c306_2024_main_0075','doc_ocs_306_2024',pages([8])).
contract_source_unit('doc_ocs_306_2024',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_306_2024',76,[8]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c306_2024_main_0076','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0076','doc_ocs_306_2024',paragraphs([76])).
contract_provenance_page('c306_2024_main_0076','doc_ocs_306_2024',pages([8])).
contract_source_unit('doc_ocs_306_2024',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
contract_source_location('doc_ocs_306_2024',77,[8]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
clause_of('c306_2024_main_0077','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0077','doc_ocs_306_2024',paragraphs([77])).
contract_provenance_page('c306_2024_main_0077','doc_ocs_306_2024',pages([8])).
contract_source_unit('doc_ocs_306_2024',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual;').
contract_source_location('doc_ocs_306_2024',78,[8]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual;').
clause_of('c306_2024_main_0078','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0078','doc_ocs_306_2024',paragraphs([78])).
contract_provenance_page('c306_2024_main_0078','doc_ocs_306_2024',pages([8])).
contract_source_unit('doc_ocs_306_2024',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_306_2024',79,[8,9]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c306_2024_main_0079','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0079','doc_ocs_306_2024',paragraphs([79])).
contract_provenance_page('c306_2024_main_0079','doc_ocs_306_2024',pages([8,9])).
contract_source_unit('doc_ocs_306_2024',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Primeiro','O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_306_2024',80,[9]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Primeiro','O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c306_2024_main_0080','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0080','doc_ocs_306_2024',paragraphs([80])).
contract_provenance_page('c306_2024_main_0080','doc_ocs_306_2024',pages([9])).
contract_source_unit('doc_ocs_306_2024',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Segundo','Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_306_2024',81,[9]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Segundo','Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c306_2024_main_0081','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0081','doc_ocs_306_2024',paragraphs([81])).
contract_provenance_page('c306_2024_main_0081','doc_ocs_306_2024',pages([9])).
contract_source_unit('doc_ocs_306_2024',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Terceiro','Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_306_2024',82,[9]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Terceiro','Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c306_2024_main_0082','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0082','doc_ocs_306_2024',paragraphs([82])).
contract_provenance_page('c306_2024_main_0082','doc_ocs_306_2024',pages([9])).
contract_source_unit('doc_ocs_306_2024',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quarto','Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_306_2024',83,[9]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quarto','Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c306_2024_main_0083','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0083','doc_ocs_306_2024',paragraphs([83])).
contract_provenance_page('c306_2024_main_0083','doc_ocs_306_2024',pages([9])).
contract_source_unit('doc_ocs_306_2024',84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto','A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_306_2024',84,[9]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto','A garantia contratual deverá cobrir:').
clause_of('c306_2024_main_0084','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0084','doc_ocs_306_2024',paragraphs([84])).
contract_provenance_page('c306_2024_main_0084','doc_ocs_306_2024',pages([9])).
contract_source_unit('doc_ocs_306_2024',85,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_306_2024',85,[9]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0085','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c306_2024_main_0085','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0085','doc_ocs_306_2024',paragraphs([85])).
contract_provenance_page('c306_2024_main_0085','doc_ocs_306_2024',pages([9])).
contract_source_unit('doc_ocs_306_2024',86,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_306_2024',86,[9]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0086','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c306_2024_main_0086','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0086','doc_ocs_306_2024',paragraphs([86])).
contract_provenance_page('c306_2024_main_0086','doc_ocs_306_2024',pages([9])).
contract_source_unit('doc_ocs_306_2024',87,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_306_2024',87,[9]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0087','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c306_2024_main_0087','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0087','doc_ocs_306_2024',paragraphs([87])).
contract_provenance_page('c306_2024_main_0087','doc_ocs_306_2024',pages([9])).
contract_source_unit('doc_ocs_306_2024',88,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_306_2024',88,[9]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0088','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c306_2024_main_0088','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0088','doc_ocs_306_2024',paragraphs([88])).
contract_provenance_page('c306_2024_main_0088','doc_ocs_306_2024',pages([9])).
contract_source_unit('doc_ocs_306_2024',89,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_306_2024',89,[9]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0089','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c306_2024_main_0089','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0089','doc_ocs_306_2024',paragraphs([89])).
contract_provenance_page('c306_2024_main_0089','doc_ocs_306_2024',pages([9])).
contract_source_unit('doc_ocs_306_2024',90,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',90,[9]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0090','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0090','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0090','doc_ocs_306_2024',paragraphs([90])).
contract_provenance_page('c306_2024_main_0090','doc_ocs_306_2024',pages([9])).
contract_source_unit('doc_ocs_306_2024',91,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sexto','Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_306_2024',91,[10]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0091','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sexto','Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c306_2024_main_0091','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0091','doc_ocs_306_2024',paragraphs([91])).
contract_provenance_page('c306_2024_main_0091','doc_ocs_306_2024',pages([10])).
contract_source_unit('doc_ocs_306_2024',92,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_306_2024',92,[10]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0092','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c306_2024_main_0092','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0092','doc_ocs_306_2024',paragraphs([92])).
contract_provenance_page('c306_2024_main_0092','doc_ocs_306_2024',pages([10])).
contract_source_unit('doc_ocs_306_2024',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_306_2024',93,[10]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c306_2024_main_0093','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0093','doc_ocs_306_2024',paragraphs([93])).
contract_provenance_page('c306_2024_main_0093','doc_ocs_306_2024',pages([10])).
contract_source_unit('doc_ocs_306_2024',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_306_2024',94,[10]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c306_2024_main_0094','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0094','doc_ocs_306_2024',paragraphs([94])).
contract_provenance_page('c306_2024_main_0094','doc_ocs_306_2024',pages([10])).
contract_source_unit('doc_ocs_306_2024',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_306_2024',95,[10]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c306_2024_main_0095','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0095','doc_ocs_306_2024',paragraphs([95])).
contract_provenance_page('c306_2024_main_0095','doc_ocs_306_2024',pages([10])).
contract_source_unit('doc_ocs_306_2024',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_306_2024',96,[10]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c306_2024_main_0096','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0096','doc_ocs_306_2024',paragraphs([96])).
contract_provenance_page('c306_2024_main_0096','doc_ocs_306_2024',pages([10])).
contract_source_unit('doc_ocs_306_2024',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_306_2024',97,[10]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c306_2024_main_0097','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0097','doc_ocs_306_2024',paragraphs([97])).
contract_provenance_page('c306_2024_main_0097','doc_ocs_306_2024',pages([10])).
contract_source_unit('doc_ocs_306_2024',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_306_2024',98,[10]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c306_2024_main_0098','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0098','doc_ocs_306_2024',paragraphs([98])).
contract_provenance_page('c306_2024_main_0098','doc_ocs_306_2024',pages([10])).
contract_source_unit('doc_ocs_306_2024',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_306_2024',99,[10]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c306_2024_main_0099','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0099','doc_ocs_306_2024',paragraphs([99])).
contract_provenance_page('c306_2024_main_0099','doc_ocs_306_2024',pages([10])).
contract_source_unit('doc_ocs_306_2024',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_306_2024',100,[10]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c306_2024_main_0100','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0100','doc_ocs_306_2024',paragraphs([100])).
contract_provenance_page('c306_2024_main_0100','doc_ocs_306_2024',pages([10])).
contract_source_unit('doc_ocs_306_2024',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location('doc_ocs_306_2024',101,[10]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of('c306_2024_main_0101','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0101','doc_ocs_306_2024',paragraphs([101])).
contract_provenance_page('c306_2024_main_0101','doc_ocs_306_2024',pages([10])).
contract_source_unit('doc_ocs_306_2024',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_306_2024',102,[10]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c306_2024_main_0102','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0102','doc_ocs_306_2024',paragraphs([102])).
contract_provenance_page('c306_2024_main_0102','doc_ocs_306_2024',pages([10])).
contract_source_unit('doc_ocs_306_2024',103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',103,[10]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0103','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0103','doc_ocs_306_2024',paragraphs([103])).
contract_provenance_page('c306_2024_main_0103','doc_ocs_306_2024',pages([10])).
contract_source_unit('doc_ocs_306_2024',104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_306_2024',104,[11]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c306_2024_main_0104','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0104','doc_ocs_306_2024',paragraphs([104])).
contract_provenance_page('c306_2024_main_0104','doc_ocs_306_2024',pages([11])).
contract_source_unit('doc_ocs_306_2024',105,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_306_2024',105,[11]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0105','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c306_2024_main_0105','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0105','doc_ocs_306_2024',paragraphs([105])).
contract_provenance_page('c306_2024_main_0105','doc_ocs_306_2024',pages([11])).
contract_source_unit('doc_ocs_306_2024',106,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
contract_source_location('doc_ocs_306_2024',106,[11]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0106','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
clause_of('c306_2024_main_0106','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0106','doc_ocs_306_2024',paragraphs([106])).
contract_provenance_page('c306_2024_main_0106','doc_ocs_306_2024',pages([11])).
contract_source_unit('doc_ocs_306_2024',107,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_306_2024',107,[11]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0107','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c306_2024_main_0107','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0107','doc_ocs_306_2024',paragraphs([107])).
contract_provenance_page('c306_2024_main_0107','doc_ocs_306_2024',pages([11])).
contract_source_unit('doc_ocs_306_2024',108,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_306_2024',108,[11]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0108','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c306_2024_main_0108','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0108','doc_ocs_306_2024',paragraphs([108])).
contract_provenance_page('c306_2024_main_0108','doc_ocs_306_2024',pages([11])).
contract_source_unit('doc_ocs_306_2024',109,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / b)','b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is).').
contract_source_location('doc_ocs_306_2024',109,[11]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0109','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / b)','b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is).').
clause_of('c306_2024_main_0109','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0109','doc_ocs_306_2024',paragraphs([109])).
contract_provenance_page('c306_2024_main_0109','doc_ocs_306_2024',pages([11])).
contract_source_unit('doc_ocs_306_2024',110,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. Responder, em relação aos seus empregados, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público;').
contract_source_location('doc_ocs_306_2024',110,[11]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0110','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. Responder, em relação aos seus empregados, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público;').
clause_of('c306_2024_main_0110','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0110','doc_ocs_306_2024',paragraphs([110])).
contract_provenance_page('c306_2024_main_0110','doc_ocs_306_2024',pages([11])).
contract_source_unit('doc_ocs_306_2024',111,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
contract_source_location('doc_ocs_306_2024',111,[11]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0111','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c306_2024_main_0111','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0111','doc_ocs_306_2024',paragraphs([111])).
contract_provenance_page('c306_2024_main_0111','doc_ocs_306_2024',pages([11])).
contract_source_unit('doc_ocs_306_2024',112,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
contract_source_location('doc_ocs_306_2024',112,[11]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0112','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
clause_of('c306_2024_main_0112','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0112','doc_ocs_306_2024',paragraphs([112])).
contract_provenance_page('c306_2024_main_0112','doc_ocs_306_2024',pages([11])).
contract_source_unit('doc_ocs_306_2024',113,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVI.','XVI. Atender prontamente quaisquer exigências do representante da Administração, no que diz respeito às necessidades do BNDES;').
contract_source_location('doc_ocs_306_2024',113,[11]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0113','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVI.','XVI. Atender prontamente quaisquer exigências do representante da Administração, no que diz respeito às necessidades do BNDES;').
clause_of('c306_2024_main_0113','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0113','doc_ocs_306_2024',paragraphs([113])).
contract_provenance_page('c306_2024_main_0113','doc_ocs_306_2024',pages([11])).
contract_source_unit('doc_ocs_306_2024',114,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVII.','XVII. Identificar seus funcionários com crachás da empresa e informar ao BNDES os horários que estes efetuarão serviços nas dependências do BNDES, observando todas as leis e normas regulamentadoras (NR’s) relativas à segurança do trabalho, notadamente as que integrarem a Portaria do Ministério do Trabalho MTB 3.214/78, dentre outras aplicáveis à espécie;').
contract_source_location('doc_ocs_306_2024',114,[11]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0114','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVII.','XVII. Identificar seus funcionários com crachás da empresa e informar ao BNDES os horários que estes efetuarão serviços nas dependências do BNDES, observando todas as leis e normas regulamentadoras (NR’s) relativas à segurança do trabalho, notadamente as que integrarem a Portaria do Ministério do Trabalho MTB 3.214/78, dentre outras aplicáveis à espécie;').
clause_of('c306_2024_main_0114','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0114','doc_ocs_306_2024',paragraphs([114])).
contract_provenance_page('c306_2024_main_0114','doc_ocs_306_2024',pages([11])).
contract_source_unit('doc_ocs_306_2024',115,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVIII.','XVIII. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
contract_source_location('doc_ocs_306_2024',115,[11]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0115','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVIII.','XVIII. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c306_2024_main_0115','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0115','doc_ocs_306_2024',paragraphs([115])).
contract_provenance_page('c306_2024_main_0115','doc_ocs_306_2024',pages([11])).
contract_source_unit('doc_ocs_306_2024',116,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',116,[11]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0116','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0116','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0116','doc_ocs_306_2024',paragraphs([116])).
contract_provenance_page('c306_2024_main_0116','doc_ocs_306_2024',pages([11])).
contract_source_unit('doc_ocs_306_2024',117,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIX.','XIX. Apresentar, antes do início da prestação dos serviços, e para cada profissional a ser alocado para atendimento ao BNDES, o Termo de Confidencialidade assinado, observado o modelo de Termo de Confidencialidade aprovado pelo BNDES;').
contract_source_location('doc_ocs_306_2024',117,[12]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0117','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIX.','XIX. Apresentar, antes do início da prestação dos serviços, e para cada profissional a ser alocado para atendimento ao BNDES, o Termo de Confidencialidade assinado, observado o modelo de Termo de Confidencialidade aprovado pelo BNDES;').
clause_of('c306_2024_main_0117','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0117','doc_ocs_306_2024',paragraphs([117])).
contract_provenance_page('c306_2024_main_0117','doc_ocs_306_2024',pages([12])).
contract_source_unit('doc_ocs_306_2024',118,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XX.','XX. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo;').
contract_source_location('doc_ocs_306_2024',118,[12]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0118','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XX.','XX. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo;').
clause_of('c306_2024_main_0118','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0118','doc_ocs_306_2024',paragraphs([118])).
contract_provenance_page('c306_2024_main_0118','doc_ocs_306_2024',pages([12])).
contract_source_unit('doc_ocs_306_2024',119,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXI.','XXI. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato;').
contract_source_location('doc_ocs_306_2024',119,[12]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0119','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXI.','XXI. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato;').
clause_of('c306_2024_main_0119','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0119','doc_ocs_306_2024',paragraphs([119])).
contract_provenance_page('c306_2024_main_0119','doc_ocs_306_2024',pages([12])).
contract_source_unit('doc_ocs_306_2024',120,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXII.','XXII. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso;').
contract_source_location('doc_ocs_306_2024',120,[12]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0120','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXII.','XXII. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso;').
clause_of('c306_2024_main_0120','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0120','doc_ocs_306_2024',paragraphs([120])).
contract_provenance_page('c306_2024_main_0120','doc_ocs_306_2024',pages([12])).
contract_source_unit('doc_ocs_306_2024',121,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXIII.','XXIII. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
contract_source_location('doc_ocs_306_2024',121,[12]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0121','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXIII.','XXIII. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
clause_of('c306_2024_main_0121','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0121','doc_ocs_306_2024',paragraphs([121])).
contract_provenance_page('c306_2024_main_0121','doc_ocs_306_2024',pages([12])).
contract_source_unit('doc_ocs_306_2024',122,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXIV.','XXIV. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo a que venha ter acesso por força do serviço;').
contract_source_location('doc_ocs_306_2024',122,[12]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0122','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXIV.','XXIV. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo a que venha ter acesso por força do serviço;').
clause_of('c306_2024_main_0122','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0122','doc_ocs_306_2024',paragraphs([122])).
contract_provenance_page('c306_2024_main_0122','doc_ocs_306_2024',pages([12])).
contract_source_unit('doc_ocs_306_2024',123,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXV.','XXV. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato;').
contract_source_location('doc_ocs_306_2024',123,[12]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0123','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXV.','XXV. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato;').
clause_of('c306_2024_main_0123','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0123','doc_ocs_306_2024',paragraphs([123])).
contract_provenance_page('c306_2024_main_0123','doc_ocs_306_2024',pages([12])).
contract_source_unit('doc_ocs_306_2024',124,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXVI.','XXVI. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES; e').
contract_source_location('doc_ocs_306_2024',124,[12]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0124','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXVI.','XXVI. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES; e').
clause_of('c306_2024_main_0124','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0124','doc_ocs_306_2024',paragraphs([124])).
contract_provenance_page('c306_2024_main_0124','doc_ocs_306_2024',pages([12])).
contract_source_unit('doc_ocs_306_2024',125,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXVII.','XXVII. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha fornecido.').
contract_source_location('doc_ocs_306_2024',125,[12]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0125','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXVII.','XXVII. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha fornecido.').
clause_of('c306_2024_main_0125','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0125','doc_ocs_306_2024',paragraphs([125])).
contract_provenance_page('c306_2024_main_0125','doc_ocs_306_2024',pages([12])).
contract_source_unit('doc_ocs_306_2024',126,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_306_2024',126,[12]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0126','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c306_2024_main_0126','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0126','doc_ocs_306_2024',paragraphs([126])).
contract_provenance_page('c306_2024_main_0126','doc_ocs_306_2024',pages([12])).
contract_source_unit('doc_ocs_306_2024',127,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_306_2024',127,[12]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0127','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c306_2024_main_0127','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0127','doc_ocs_306_2024',paragraphs([127])).
contract_provenance_page('c306_2024_main_0127','doc_ocs_306_2024',pages([12])).
contract_source_unit('doc_ocs_306_2024',128,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_306_2024',128,[12]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0128','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c306_2024_main_0128','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0128','doc_ocs_306_2024',paragraphs([128])).
contract_provenance_page('c306_2024_main_0128','doc_ocs_306_2024',pages([12])).
contract_source_unit('doc_ocs_306_2024',129,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',129,[12]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0129','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0129','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0129','doc_ocs_306_2024',paragraphs([129])).
contract_provenance_page('c306_2024_main_0129','doc_ocs_306_2024',pages([12])).
contract_source_unit('doc_ocs_306_2024',130,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_306_2024',130,[13]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0130','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c306_2024_main_0130','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0130','doc_ocs_306_2024',paragraphs([130])).
contract_provenance_page('c306_2024_main_0130','doc_ocs_306_2024',pages([13])).
contract_source_unit('doc_ocs_306_2024',131,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_306_2024',131,[13]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0131','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c306_2024_main_0131','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0131','doc_ocs_306_2024',paragraphs([131])).
contract_provenance_page('c306_2024_main_0131','doc_ocs_306_2024',pages([13])).
contract_source_unit('doc_ocs_306_2024',132,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_306_2024',132,[13]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0132','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c306_2024_main_0132','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0132','doc_ocs_306_2024',paragraphs([132])).
contract_provenance_page('c306_2024_main_0132','doc_ocs_306_2024',pages([13])).
contract_source_unit('doc_ocs_306_2024',133,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_306_2024',133,[13]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0133','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c306_2024_main_0133','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0133','doc_ocs_306_2024',paragraphs([133])).
contract_provenance_page('c306_2024_main_0133','doc_ocs_306_2024',pages([13])).
contract_source_unit('doc_ocs_306_2024',134,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_306_2024',134,[13]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0134','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c306_2024_main_0134','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0134','doc_ocs_306_2024',paragraphs([134])).
contract_provenance_page('c306_2024_main_0134','doc_ocs_306_2024',pages([13])).
contract_source_unit('doc_ocs_306_2024',135,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_306_2024',135,[13]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0135','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c306_2024_main_0135','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0135','doc_ocs_306_2024',paragraphs([135])).
contract_provenance_page('c306_2024_main_0135','doc_ocs_306_2024',pages([13])).
contract_source_unit('doc_ocs_306_2024',136,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_306_2024',136,[13]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0136','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c306_2024_main_0136','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0136','doc_ocs_306_2024',paragraphs([136])).
contract_provenance_page('c306_2024_main_0136','doc_ocs_306_2024',pages([13])).
contract_source_unit('doc_ocs_306_2024',137,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_306_2024',137,[13]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0137','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c306_2024_main_0137','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0137','doc_ocs_306_2024',paragraphs([137])).
contract_provenance_page('c306_2024_main_0137','doc_ocs_306_2024',pages([13])).
contract_source_unit('doc_ocs_306_2024',138,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_306_2024',138,[13]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0138','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c306_2024_main_0138','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0138','doc_ocs_306_2024',paragraphs([138])).
contract_provenance_page('c306_2024_main_0138','doc_ocs_306_2024',pages([13])).
contract_source_unit('doc_ocs_306_2024',139,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',139,[13]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0139','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0139','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0139','doc_ocs_306_2024',paragraphs([139])).
contract_provenance_page('c306_2024_main_0139','doc_ocs_306_2024',pages([13])).
contract_source_unit('doc_ocs_306_2024',140,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_306_2024',140,[14]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0140','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c306_2024_main_0140','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0140','doc_ocs_306_2024',paragraphs([140])).
contract_provenance_page('c306_2024_main_0140','doc_ocs_306_2024',pages([14])).
contract_source_unit('doc_ocs_306_2024',141,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_306_2024',141,[14]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0141','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c306_2024_main_0141','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0141','doc_ocs_306_2024',paragraphs([141])).
contract_provenance_page('c306_2024_main_0141','doc_ocs_306_2024',pages([14])).
contract_source_unit('doc_ocs_306_2024',142,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_306_2024',142,[14]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0142','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c306_2024_main_0142','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0142','doc_ocs_306_2024',paragraphs([142])).
contract_provenance_page('c306_2024_main_0142','doc_ocs_306_2024',pages([14])).
contract_source_unit('doc_ocs_306_2024',143,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_306_2024',143,[14]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0143','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c306_2024_main_0143','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0143','doc_ocs_306_2024',paragraphs([143])).
contract_provenance_page('c306_2024_main_0143','doc_ocs_306_2024',pages([14])).
contract_source_unit('doc_ocs_306_2024',144,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location('doc_ocs_306_2024',144,[14]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0144','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c306_2024_main_0144','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0144','doc_ocs_306_2024',paragraphs([144])).
contract_provenance_page('c306_2024_main_0144','doc_ocs_306_2024',pages([14])).
contract_source_unit('doc_ocs_306_2024',145,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location('doc_ocs_306_2024',145,[14]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0145','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c306_2024_main_0145','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0145','doc_ocs_306_2024',paragraphs([145])).
contract_provenance_page('c306_2024_main_0145','doc_ocs_306_2024',pages([14])).
contract_source_unit('doc_ocs_306_2024',146,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_306_2024',146,[14]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0146','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c306_2024_main_0146','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0146','doc_ocs_306_2024',paragraphs([146])).
contract_provenance_page('c306_2024_main_0146','doc_ocs_306_2024',pages([14])).
contract_source_unit('doc_ocs_306_2024',147,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_306_2024',147,[14]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0147','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c306_2024_main_0147','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0147','doc_ocs_306_2024',paragraphs([147])).
contract_provenance_page('c306_2024_main_0147','doc_ocs_306_2024',pages([14])).
contract_source_unit('doc_ocs_306_2024',148,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_306_2024',148,[14]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0148','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c306_2024_main_0148','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0148','doc_ocs_306_2024',paragraphs([148])).
contract_provenance_page('c306_2024_main_0148','doc_ocs_306_2024',pages([14])).
contract_source_unit('doc_ocs_306_2024',149,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_306_2024',149,[14]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0149','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c306_2024_main_0149','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0149','doc_ocs_306_2024',paragraphs([149])).
contract_provenance_page('c306_2024_main_0149','doc_ocs_306_2024',pages([14])).
contract_source_unit('doc_ocs_306_2024',150,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
contract_source_location('doc_ocs_306_2024',150,[14]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0150','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
clause_of('c306_2024_main_0150','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0150','doc_ocs_306_2024',paragraphs([150])).
contract_provenance_page('c306_2024_main_0150','doc_ocs_306_2024',pages([14])).
contract_source_unit('doc_ocs_306_2024',151,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',151,[14]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0151','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0151','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0151','doc_ocs_306_2024',paragraphs([151])).
contract_provenance_page('c306_2024_main_0151','doc_ocs_306_2024',pages([14])).
contract_source_unit('doc_ocs_306_2024',152,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_306_2024',152,[15]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0152','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c306_2024_main_0152','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0152','doc_ocs_306_2024',paragraphs([152])).
contract_provenance_page('c306_2024_main_0152','doc_ocs_306_2024',pages([15])).
contract_source_unit('doc_ocs_306_2024',153,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_306_2024',153,[15]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0153','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c306_2024_main_0153','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0153','doc_ocs_306_2024',paragraphs([153])).
contract_provenance_page('c306_2024_main_0153','doc_ocs_306_2024',pages([15])).
contract_source_unit('doc_ocs_306_2024',154,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_306_2024',154,[15]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0154','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c306_2024_main_0154','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0154','doc_ocs_306_2024',paragraphs([154])).
contract_provenance_page('c306_2024_main_0154','doc_ocs_306_2024',pages([15])).
contract_source_unit('doc_ocs_306_2024',155,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
contract_source_location('doc_ocs_306_2024',155,[15]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0155','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
clause_of('c306_2024_main_0155','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0155','doc_ocs_306_2024',paragraphs([155])).
contract_provenance_page('c306_2024_main_0155','doc_ocs_306_2024',pages([15])).
contract_source_unit('doc_ocs_306_2024',156,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_306_2024',156,[15]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0156','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c306_2024_main_0156','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0156','doc_ocs_306_2024',paragraphs([156])).
contract_provenance_page('c306_2024_main_0156','doc_ocs_306_2024',pages([15])).
contract_source_unit('doc_ocs_306_2024',157,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_306_2024',157,[15]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0157','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c306_2024_main_0157','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0157','doc_ocs_306_2024',paragraphs([157])).
contract_provenance_page('c306_2024_main_0157','doc_ocs_306_2024',pages([15])).
contract_source_unit('doc_ocs_306_2024',158,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_306_2024',158,[15]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0158','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c306_2024_main_0158','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0158','doc_ocs_306_2024',paragraphs([158])).
contract_provenance_page('c306_2024_main_0158','doc_ocs_306_2024',pages([15])).
contract_source_unit('doc_ocs_306_2024',159,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_306_2024',159,[15]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0159','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c306_2024_main_0159','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0159','doc_ocs_306_2024',paragraphs([159])).
contract_provenance_page('c306_2024_main_0159','doc_ocs_306_2024',pages([15])).
contract_source_unit('doc_ocs_306_2024',160,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das').
contract_source_location('doc_ocs_306_2024',160,[15]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0160','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das').
clause_of('c306_2024_main_0160','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0160','doc_ocs_306_2024',paragraphs([160])).
contract_provenance_page('c306_2024_main_0160','doc_ocs_306_2024',pages([15])).
contract_source_unit('doc_ocs_306_2024',161,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_306_2024',161,[15,16]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0161','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c306_2024_main_0161','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0161','doc_ocs_306_2024',paragraphs([161])).
contract_provenance_page('c306_2024_main_0161','doc_ocs_306_2024',pages([15,16])).
contract_source_unit('doc_ocs_306_2024',162,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_306_2024',162,[16]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0162','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c306_2024_main_0162','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0162','doc_ocs_306_2024',paragraphs([162])).
contract_provenance_page('c306_2024_main_0162','doc_ocs_306_2024',pages([16])).
contract_source_unit('doc_ocs_306_2024',163,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_306_2024',163,[16]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0163','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c306_2024_main_0163','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0163','doc_ocs_306_2024',paragraphs([163])).
contract_provenance_page('c306_2024_main_0163','doc_ocs_306_2024',pages([16])).
contract_source_unit('doc_ocs_306_2024',164,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_306_2024',164,[16]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0164','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c306_2024_main_0164','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0164','doc_ocs_306_2024',paragraphs([164])).
contract_provenance_page('c306_2024_main_0164','doc_ocs_306_2024',pages([16])).
contract_source_unit('doc_ocs_306_2024',165,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_306_2024',165,[16]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0165','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c306_2024_main_0165','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0165','doc_ocs_306_2024',paragraphs([165])).
contract_provenance_page('c306_2024_main_0165','doc_ocs_306_2024',pages([16])).
contract_source_unit('doc_ocs_306_2024',166,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_306_2024',166,[16]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0166','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c306_2024_main_0166','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0166','doc_ocs_306_2024',paragraphs([166])).
contract_provenance_page('c306_2024_main_0166','doc_ocs_306_2024',pages([16])).
contract_source_unit('doc_ocs_306_2024',167,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_306_2024',167,[16]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0167','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c306_2024_main_0167','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0167','doc_ocs_306_2024',paragraphs([167])).
contract_provenance_page('c306_2024_main_0167','doc_ocs_306_2024',pages([16])).
contract_source_unit('doc_ocs_306_2024',168,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias').
contract_source_location('doc_ocs_306_2024',168,[16]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0168','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias').
clause_of('c306_2024_main_0168','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0168','doc_ocs_306_2024',paragraphs([168])).
contract_provenance_page('c306_2024_main_0168','doc_ocs_306_2024',pages([16])).
contract_source_unit('doc_ocs_306_2024',169,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_306_2024',169,[16,17]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0169','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c306_2024_main_0169','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0169','doc_ocs_306_2024',paragraphs([169])).
contract_provenance_page('c306_2024_main_0169','doc_ocs_306_2024',pages([16,17])).
contract_source_unit('doc_ocs_306_2024',170,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_306_2024',170,[17]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0170','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c306_2024_main_0170','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0170','doc_ocs_306_2024',paragraphs([170])).
contract_provenance_page('c306_2024_main_0170','doc_ocs_306_2024',pages([17])).
contract_source_unit('doc_ocs_306_2024',171,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_306_2024',171,[17]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0171','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c306_2024_main_0171','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0171','doc_ocs_306_2024',paragraphs([171])).
contract_provenance_page('c306_2024_main_0171','doc_ocs_306_2024',pages([17])).
contract_source_unit('doc_ocs_306_2024',172,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_306_2024',172,[17]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0172','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c306_2024_main_0172','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0172','doc_ocs_306_2024',paragraphs([172])).
contract_provenance_page('c306_2024_main_0172','doc_ocs_306_2024',pages([17])).
contract_source_unit('doc_ocs_306_2024',173,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_306_2024',173,[17]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0173','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c306_2024_main_0173','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0173','doc_ocs_306_2024',paragraphs([173])).
contract_provenance_page('c306_2024_main_0173','doc_ocs_306_2024',pages([17])).
contract_source_unit('doc_ocs_306_2024',174,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_306_2024',174,[17]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0174','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c306_2024_main_0174','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0174','doc_ocs_306_2024',paragraphs([174])).
contract_provenance_page('c306_2024_main_0174','doc_ocs_306_2024',pages([17])).
contract_source_unit('doc_ocs_306_2024',175,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_306_2024',175,[17]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0175','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c306_2024_main_0175','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0175','doc_ocs_306_2024',paragraphs([175])).
contract_provenance_page('c306_2024_main_0175','doc_ocs_306_2024',pages([17])).
contract_source_unit('doc_ocs_306_2024',176,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_306_2024',176,[17]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0176','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c306_2024_main_0176','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0176','doc_ocs_306_2024',paragraphs([176])).
contract_provenance_page('c306_2024_main_0176','doc_ocs_306_2024',pages([17])).
contract_source_unit('doc_ocs_306_2024',177,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Daniel da Cunha Schmidt, Analista de Sistemas da ATI/DESET/GPRO. Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',177,[17]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0177','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Daniel da Cunha Schmidt, Analista de Sistemas da ATI/DESET/GPRO. Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0177','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0177','doc_ocs_306_2024',paragraphs([177])).
contract_provenance_page('c306_2024_main_0177','doc_ocs_306_2024',pages([17])).
contract_source_unit('doc_ocs_306_2024',178,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_306_2024',178,[18]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0178','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c306_2024_main_0178','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0178','doc_ocs_306_2024',paragraphs([178])).
contract_provenance_page('c306_2024_main_0178','doc_ocs_306_2024',pages([18])).
contract_source_unit('doc_ocs_306_2024',179,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI.. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_306_2024',179,[18]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0179','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI.. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c306_2024_main_0179','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0179','doc_ocs_306_2024',paragraphs([179])).
contract_provenance_page('c306_2024_main_0179','doc_ocs_306_2024',pages([18])).
contract_source_unit('doc_ocs_306_2024',180,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VII.','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_306_2024',180,[18]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0180','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VII.','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c306_2024_main_0180','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0180','doc_ocs_306_2024',paragraphs([180])).
contract_provenance_page('c306_2024_main_0180','doc_ocs_306_2024',pages([18])).
contract_source_unit('doc_ocs_306_2024',181,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VIII.','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_306_2024',181,[18]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0181','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VIII.','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c306_2024_main_0181','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0181','doc_ocs_306_2024',paragraphs([181])).
contract_provenance_page('c306_2024_main_0181','doc_ocs_306_2024',pages([18])).
contract_source_unit('doc_ocs_306_2024',182,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IX.','IX. comunicar ao CONTRATADO, por escrito:').
contract_source_location('doc_ocs_306_2024',182,[18]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0182','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IX.','IX. comunicar ao CONTRATADO, por escrito:').
clause_of('c306_2024_main_0182','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0182','doc_ocs_306_2024',paragraphs([182])).
contract_provenance_page('c306_2024_main_0182','doc_ocs_306_2024',pages([18])).
contract_source_unit('doc_ocs_306_2024',183,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_306_2024',183,[18]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0183','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c306_2024_main_0183','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0183','doc_ocs_306_2024',paragraphs([183])).
contract_provenance_page('c306_2024_main_0183','doc_ocs_306_2024',pages([18])).
contract_source_unit('doc_ocs_306_2024',184,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_306_2024',184,[18]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0184','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of('c306_2024_main_0184','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0184','doc_ocs_306_2024',paragraphs([184])).
contract_provenance_page('c306_2024_main_0184','doc_ocs_306_2024',pages([18])).
contract_source_unit('doc_ocs_306_2024',185,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_306_2024',185,[18]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0185','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c306_2024_main_0185','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0185','doc_ocs_306_2024',paragraphs([185])).
contract_provenance_page('c306_2024_main_0185','doc_ocs_306_2024',pages([18])).
contract_source_unit('doc_ocs_306_2024',186,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_306_2024',186,[18]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0186','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c306_2024_main_0186','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0186','doc_ocs_306_2024',paragraphs([186])).
contract_provenance_page('c306_2024_main_0186','doc_ocs_306_2024',pages([18])).
contract_source_unit('doc_ocs_306_2024',187,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_306_2024',187,[18]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0187','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c306_2024_main_0187','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0187','doc_ocs_306_2024',paragraphs([187])).
contract_provenance_page('c306_2024_main_0187','doc_ocs_306_2024',pages([18])).
contract_source_unit('doc_ocs_306_2024',188,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de').
contract_source_location('doc_ocs_306_2024',188,[18]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0188','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de').
clause_of('c306_2024_main_0188','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0188','doc_ocs_306_2024',paragraphs([188])).
contract_provenance_page('c306_2024_main_0188','doc_ocs_306_2024',pages([18])).
contract_source_unit('doc_ocs_306_2024',189,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_306_2024',189,[18,19]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0189','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c306_2024_main_0189','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0189','doc_ocs_306_2024',paragraphs([189])).
contract_provenance_page('c306_2024_main_0189','doc_ocs_306_2024',pages([18,19])).
contract_source_unit('doc_ocs_306_2024',190,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_306_2024',190,[19]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0190','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c306_2024_main_0190','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0190','doc_ocs_306_2024',paragraphs([190])).
contract_provenance_page('c306_2024_main_0190','doc_ocs_306_2024',pages([19])).
contract_source_unit('doc_ocs_306_2024',191,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_306_2024',191,[19]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0191','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c306_2024_main_0191','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0191','doc_ocs_306_2024',paragraphs([191])).
contract_provenance_page('c306_2024_main_0191','doc_ocs_306_2024',pages([19])).
contract_source_unit('doc_ocs_306_2024',192,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_306_2024',192,[19]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0192','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c306_2024_main_0192','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0192','doc_ocs_306_2024',paragraphs([192])).
contract_provenance_page('c306_2024_main_0192','doc_ocs_306_2024',pages([19])).
contract_source_unit('doc_ocs_306_2024',193,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_306_2024',193,[19]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0193','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c306_2024_main_0193','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0193','doc_ocs_306_2024',paragraphs([193])).
contract_provenance_page('c306_2024_main_0193','doc_ocs_306_2024',pages([19])).
contract_source_unit('doc_ocs_306_2024',194,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_306_2024',194,[19]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0194','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
clause_of('c306_2024_main_0194','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0194','doc_ocs_306_2024',paragraphs([194])).
contract_provenance_page('c306_2024_main_0194','doc_ocs_306_2024',pages([19])).
contract_source_unit('doc_ocs_306_2024',195,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É admitida a subcontratação da parcela do objeto deste Contrato referente ao serviço de treinamento, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_306_2024',195,[19]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0195','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É admitida a subcontratação da parcela do objeto deste Contrato referente ao serviço de treinamento, condicionada aos seguintes requisitos:').
clause_of('c306_2024_main_0195','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0195','doc_ocs_306_2024',paragraphs([195])).
contract_provenance_page('c306_2024_main_0195','doc_ocs_306_2024',pages([19])).
contract_source_unit('doc_ocs_306_2024',196,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
contract_source_location('doc_ocs_306_2024',196,[19]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0196','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal operação; e').
clause_of('c306_2024_main_0196','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0196','doc_ocs_306_2024',paragraphs([196])).
contract_provenance_page('c306_2024_main_0196','doc_ocs_306_2024',pages([19])).
contract_source_unit('doc_ocs_306_2024',197,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro / II.','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
contract_source_location('doc_ocs_306_2024',197,[19]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0197','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro / II.','II. atendimento de todas as condições contratuais e requisitos para a subcontratação previstos no Edital e no Termo de Referência (Anexo I deste Contrato), cabendo ao CONTRATADO apresentar, sempre que solicitado pelo BNDES, os respectivos documentos comprobatórios.').
clause_of('c306_2024_main_0197','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0197','doc_ocs_306_2024',paragraphs([197])).
contract_provenance_page('c306_2024_main_0197','doc_ocs_306_2024',pages([19])).
contract_source_unit('doc_ocs_306_2024',198,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Quarto','A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES.').
contract_source_location('doc_ocs_306_2024',198,[19]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0198','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Quarto','A subcontratação pode ser realizada com sociedades distintas e de forma simultânea, devendo, em todos os casos, ser relacionada à parcela do objeto autorizada pelo BNDES.').
clause_of('c306_2024_main_0198','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0198','doc_ocs_306_2024',paragraphs([198])).
contract_provenance_page('c306_2024_main_0198','doc_ocs_306_2024',pages([19])).
contract_source_unit('doc_ocs_306_2024',199,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Quinto','Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada.').
contract_source_location('doc_ocs_306_2024',199,[19]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0199','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Quinto','Caso o CONTRATADO opte por subcontratar o objeto deste Contrato, permanecerá como responsável perante o BNDES pela adequada execução do ajuste, sujeitando-se, inclusive, às penalidades previstas neste Contrato, na hipótese de não cumprir as obrigações ora pactuadas, ainda que por culpa da sociedade subcontratada.').
clause_of('c306_2024_main_0199','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0199','doc_ocs_306_2024',paragraphs([199])).
contract_provenance_page('c306_2024_main_0199','doc_ocs_306_2024',pages([19])).
contract_source_unit('doc_ocs_306_2024',200,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Quinto','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',200,[19]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0200','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Quinto','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0200','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0200','doc_ocs_306_2024',paragraphs([200])).
contract_provenance_page('c306_2024_main_0200','doc_ocs_306_2024',pages([19])).
contract_source_unit('doc_ocs_306_2024',201,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Sexto','Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
contract_source_location('doc_ocs_306_2024',201,[20]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0201','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Sexto','Aceita, pelo BNDES, a subcontratação, o CONTRATADO deverá apresentar os Termos de Confidencialidade, conforme minuta constante do Anexo VI (Minuta de Termo de Confidencialidade para Subcontratação) deste Contrato, assinados pelo representante legal e pelos profissionais da sociedade subcontratada envolvidos na execução dos serviços subcontratados.').
clause_of('c306_2024_main_0201','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0201','doc_ocs_306_2024',paragraphs([201])).
contract_provenance_page('c306_2024_main_0201','doc_ocs_306_2024',pages([20])).
contract_source_unit('doc_ocs_306_2024',202,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_306_2024',202,[20]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0202','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c306_2024_main_0202','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0202','doc_ocs_306_2024',paragraphs([202])).
contract_provenance_page('c306_2024_main_0202','doc_ocs_306_2024',pages([20])).
contract_source_unit('doc_ocs_306_2024',203,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / I.','I. advertência;').
contract_source_location('doc_ocs_306_2024',203,[20]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0203','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / I.','I. advertência;').
clause_of('c306_2024_main_0203','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0203','doc_ocs_306_2024',paragraphs([203])).
contract_provenance_page('c306_2024_main_0203','doc_ocs_306_2024',pages([20])).
contract_source_unit('doc_ocs_306_2024',204,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_306_2024',204,[20]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0204','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c306_2024_main_0204','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0204','doc_ocs_306_2024',paragraphs([204])).
contract_provenance_page('c306_2024_main_0204','doc_ocs_306_2024',pages([20])).
contract_source_unit('doc_ocs_306_2024',205,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_306_2024',205,[20]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0205','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c306_2024_main_0205','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0205','doc_ocs_306_2024',paragraphs([205])).
contract_provenance_page('c306_2024_main_0205','doc_ocs_306_2024',pages([20])).
contract_source_unit('doc_ocs_306_2024',206,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_306_2024',206,[20]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0206','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c306_2024_main_0206','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0206','doc_ocs_306_2024',paragraphs([206])).
contract_provenance_page('c306_2024_main_0206','doc_ocs_306_2024',pages([20])).
contract_source_unit('doc_ocs_306_2024',207,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_306_2024',207,[20]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0207','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c306_2024_main_0207','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0207','doc_ocs_306_2024',paragraphs([207])).
contract_provenance_page('c306_2024_main_0207','doc_ocs_306_2024',pages([20])).
contract_source_unit('doc_ocs_306_2024',208,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_306_2024',208,[20]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0208','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c306_2024_main_0208','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0208','doc_ocs_306_2024',paragraphs([208])).
contract_provenance_page('c306_2024_main_0208','doc_ocs_306_2024',pages([20])).
contract_source_unit('doc_ocs_306_2024',209,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_306_2024',209,[20]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0209','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c306_2024_main_0209','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0209','doc_ocs_306_2024',paragraphs([209])).
contract_provenance_page('c306_2024_main_0209','doc_ocs_306_2024',pages([20])).
contract_source_unit('doc_ocs_306_2024',210,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_306_2024',210,[20]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0210','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c306_2024_main_0210','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0210','doc_ocs_306_2024',paragraphs([210])).
contract_provenance_page('c306_2024_main_0210','doc_ocs_306_2024',pages([20])).
contract_source_unit('doc_ocs_306_2024',211,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_306_2024',211,[20]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0211','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c306_2024_main_0211','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0211','doc_ocs_306_2024',paragraphs([211])).
contract_provenance_page('c306_2024_main_0211','doc_ocs_306_2024',pages([20])).
contract_source_unit('doc_ocs_306_2024',212,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sexto','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',212,[20]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0212','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sexto','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0212','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0212','doc_ocs_306_2024',paragraphs([212])).
contract_provenance_page('c306_2024_main_0212','doc_ocs_306_2024',pages([20])).
contract_source_unit('doc_ocs_306_2024',213,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_306_2024',213,[21]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0213','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c306_2024_main_0213','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0213','doc_ocs_306_2024',paragraphs([213])).
contract_provenance_page('c306_2024_main_0213','doc_ocs_306_2024',pages([21])).
contract_source_unit('doc_ocs_306_2024',214,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_306_2024',214,[21]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0214','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c306_2024_main_0214','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0214','doc_ocs_306_2024',paragraphs([214])).
contract_provenance_page('c306_2024_main_0214','doc_ocs_306_2024',pages([21])).
contract_source_unit('doc_ocs_306_2024',215,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_306_2024',215,[21]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0215','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c306_2024_main_0215','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0215','doc_ocs_306_2024',paragraphs([215])).
contract_provenance_page('c306_2024_main_0215','doc_ocs_306_2024',pages([21])).
contract_source_unit('doc_ocs_306_2024',216,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_306_2024',216,[21]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0216','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c306_2024_main_0216','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0216','doc_ocs_306_2024',paragraphs([216])).
contract_provenance_page('c306_2024_main_0216','doc_ocs_306_2024',pages([21])).
contract_source_unit('doc_ocs_306_2024',217,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_306_2024',217,[21]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0217','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c306_2024_main_0217','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0217','doc_ocs_306_2024',paragraphs([217])).
contract_provenance_page('c306_2024_main_0217','doc_ocs_306_2024',pages([21])).
contract_source_unit('doc_ocs_306_2024',218,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_306_2024',218,[21]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0218','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c306_2024_main_0218','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0218','doc_ocs_306_2024',paragraphs([218])).
contract_provenance_page('c306_2024_main_0218','doc_ocs_306_2024',pages([21])).
contract_source_unit('doc_ocs_306_2024',219,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_306_2024',219,[21]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0219','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c306_2024_main_0219','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0219','doc_ocs_306_2024',paragraphs([219])).
contract_provenance_page('c306_2024_main_0219','doc_ocs_306_2024',pages([21])).
contract_source_unit('doc_ocs_306_2024',220,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_306_2024',220,[21]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0220','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c306_2024_main_0220','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0220','doc_ocs_306_2024',paragraphs([220])).
contract_provenance_page('c306_2024_main_0220','doc_ocs_306_2024',pages([21])).
contract_source_unit('doc_ocs_306_2024',221,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_306_2024',221,[21]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0221','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c306_2024_main_0221','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0221','doc_ocs_306_2024',paragraphs([221])).
contract_provenance_page('c306_2024_main_0221','doc_ocs_306_2024',pages([21])).
contract_source_unit('doc_ocs_306_2024',222,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_306_2024',222,[21]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0222','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c306_2024_main_0222','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0222','doc_ocs_306_2024',paragraphs([222])).
contract_provenance_page('c306_2024_main_0222','doc_ocs_306_2024',pages([21])).
contract_source_unit('doc_ocs_306_2024',223,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_306_2024',223,[21]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0223','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c306_2024_main_0223','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0223','doc_ocs_306_2024',paragraphs([223])).
contract_provenance_page('c306_2024_main_0223','doc_ocs_306_2024',pages([21])).
contract_source_unit('doc_ocs_306_2024',224,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',224,[21]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0224','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0224','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0224','doc_ocs_306_2024',paragraphs([224])).
contract_provenance_page('c306_2024_main_0224','doc_ocs_306_2024',pages([21])).
contract_source_unit('doc_ocs_306_2024',225,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_306_2024',225,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0225','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c306_2024_main_0225','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0225','doc_ocs_306_2024',paragraphs([225])).
contract_provenance_page('c306_2024_main_0225','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',226,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_306_2024',226,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0226','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c306_2024_main_0226','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0226','doc_ocs_306_2024',paragraphs([226])).
contract_provenance_page('c306_2024_main_0226','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',227,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_306_2024',227,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0227','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c306_2024_main_0227','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0227','doc_ocs_306_2024',paragraphs([227])).
contract_provenance_page('c306_2024_main_0227','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',228,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_306_2024',228,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0228','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c306_2024_main_0228','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0228','doc_ocs_306_2024',paragraphs([228])).
contract_provenance_page('c306_2024_main_0228','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',229,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_306_2024',229,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0229','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c306_2024_main_0229','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0229','doc_ocs_306_2024',paragraphs([229])).
contract_provenance_page('c306_2024_main_0229','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',230,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / V.','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_306_2024',230,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0230','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / V.','V. quando for decretada a falência do CONTRATADO;').
clause_of('c306_2024_main_0230','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0230','doc_ocs_306_2024',paragraphs([230])).
contract_provenance_page('c306_2024_main_0230','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',231,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_306_2024',231,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0231','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c306_2024_main_0231','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0231','doc_ocs_306_2024',paragraphs([231])).
contract_provenance_page('c306_2024_main_0231','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',232,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_306_2024',232,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0232','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c306_2024_main_0232','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0232','doc_ocs_306_2024',paragraphs([232])).
contract_provenance_page('c306_2024_main_0232','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',233,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VIII.','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_306_2024',233,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0233','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VIII.','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c306_2024_main_0233','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0233','doc_ocs_306_2024',paragraphs([233])).
contract_provenance_page('c306_2024_main_0233','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',234,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_306_2024',234,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0234','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c306_2024_main_0234','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0234','doc_ocs_306_2024',paragraphs([234])).
contract_provenance_page('c306_2024_main_0234','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',235,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_306_2024',235,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0235','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c306_2024_main_0235','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0235','doc_ocs_306_2024',paragraphs([235])).
contract_provenance_page('c306_2024_main_0235','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',236,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XI.','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_306_2024',236,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0236','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XI.','XI. em razão da dissolução do CONTRATADO;').
clause_of('c306_2024_main_0236','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0236','doc_ocs_306_2024',paragraphs([236])).
contract_provenance_page('c306_2024_main_0236','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',237,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_306_2024',237,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0237','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c306_2024_main_0237','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0237','doc_ocs_306_2024',paragraphs([237])).
contract_provenance_page('c306_2024_main_0237','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',238,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_306_2024',238,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0238','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c306_2024_main_0238','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0238','doc_ocs_306_2024',paragraphs([238])).
contract_provenance_page('c306_2024_main_0238','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',239,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_306_2024',239,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0239','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c306_2024_main_0239','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0239','doc_ocs_306_2024',paragraphs([239])).
contract_provenance_page('c306_2024_main_0239','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',240,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',240,[22]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0240','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0240','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0240','doc_ocs_306_2024',paragraphs([240])).
contract_provenance_page('c306_2024_main_0240','doc_ocs_306_2024',pages([22])).
contract_source_unit('doc_ocs_306_2024',241,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_306_2024',241,[23]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0241','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c306_2024_main_0241','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0241','doc_ocs_306_2024',paragraphs([241])).
contract_provenance_page('c306_2024_main_0241','doc_ocs_306_2024',pages([23])).
contract_source_unit('doc_ocs_306_2024',242,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade e Tratamento de Dados Pessoais para Representante Legal Anexo V - Minuta de Termo de Confidencialidade e Tratamento de Dados Pessoais para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
contract_source_location('doc_ocs_306_2024',242,[23]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0242','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade e Tratamento de Dados Pessoais para Representante Legal Anexo V - Minuta de Termo de Confidencialidade e Tratamento de Dados Pessoais para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
clause_of('c306_2024_main_0242','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0242','doc_ocs_306_2024',paragraphs([242])).
contract_provenance_page('c306_2024_main_0242','doc_ocs_306_2024',pages([23])).
contract_source_unit('doc_ocs_306_2024',243,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_306_2024',243,[23]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0243','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c306_2024_main_0243','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0243','doc_ocs_306_2024',paragraphs([243])).
contract_provenance_page('c306_2024_main_0243','doc_ocs_306_2024',pages([23])).
contract_source_unit('doc_ocs_306_2024',244,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_306_2024',244,[23]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0244','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c306_2024_main_0244','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0244','doc_ocs_306_2024',paragraphs([244])).
contract_provenance_page('c306_2024_main_0244','doc_ocs_306_2024',pages([23])).
contract_source_unit('doc_ocs_306_2024',245,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_306_2024',245,[23]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0245','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c306_2024_main_0245','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0245','doc_ocs_306_2024',paragraphs([245])).
contract_provenance_page('c306_2024_main_0245','doc_ocs_306_2024',pages([23])).
contract_source_unit('doc_ocs_306_2024',246,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',246,[23]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0246','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0246','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0246','doc_ocs_306_2024',paragraphs([246])).
contract_provenance_page('c306_2024_main_0246','doc_ocs_306_2024',pages([23])).
contract_source_unit('doc_ocs_306_2024',247,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas: _________________________________ _________________________________').
contract_source_location('doc_ocs_306_2024',247,[23]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0247','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas: _________________________________ _________________________________').
clause_of('c306_2024_main_0247','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0247','doc_ocs_306_2024',paragraphs([247])).
contract_provenance_page('c306_2024_main_0247','doc_ocs_306_2024',pages([23])).
contract_source_unit('doc_ocs_306_2024',248,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_306_2024',248,[23]).
contract_clause('contrato_ocs_306_2024','c306_2024_main_0248','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Contrato OCS nº 306/2024 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c306_2024_main_0248','contrato_ocs_306_2024').
contract_provenance('c306_2024_main_0248','doc_ocs_306_2024',paragraphs([248])).
contract_provenance_page('c306_2024_main_0248','doc_ocs_306_2024',pages([23])).
et_source_paragraph('et_ocs_306_2024',1,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_306_2024',1,'preamble').
et_source_location('et_ocs_306_2024',1,pages([24])).
et_specification('et_ocs_306_2024',1,'virtual_tape_storage_solution','documented_item','ANEXO I – TERMO DE REFERÊNCIA').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0001','preamble','ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c306_2024_et_0001','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0001','et_ocs_306_2024',paragraphs([1])).
et_provenance_page('c306_2024_et_0001','et_ocs_306_2024',pages([24])).
et_source_paragraph('et_ocs_306_2024',2,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_306_2024',2,'preamble').
et_source_location('et_ocs_306_2024',2,pages([25])).
et_specification('et_ocs_306_2024',2,'virtual_tape_storage_solution','documented_item','ANEXO I – TERMO DE REFERÊNCIA').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0002','preamble','ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c306_2024_et_0002','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0002','et_ocs_306_2024',paragraphs([2])).
et_provenance_page('c306_2024_et_0002','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',3,'1. OBJETO').
et_source_item('et_ocs_306_2024',3,'1').
et_source_location('et_ocs_306_2024',3,pages([25])).
et_specification('et_ocs_306_2024',3,'virtual_tape_storage_solution','documented_item','1. OBJETO').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0003','1','1. OBJETO').
clause_of('c306_2024_et_0003','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0003','et_ocs_306_2024',paragraphs([3])).
et_provenance_page('c306_2024_et_0003','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',4,'1.1. Aquisição de solução de virtualização de mídias magnéticas (fita/cartucho) para o ambiente de plataforma alta (mainframe) do BNDES, composta por um subsistema modelo IBM TS7770 (3948-VED) de virtualização de fitas, contemplando os serviços descritos a seguir:').
et_source_item('et_ocs_306_2024',4,'1.1').
et_source_location('et_ocs_306_2024',4,pages([25])).
et_specification('et_ocs_306_2024',4,'virtual_tape_storage_solution','documented_item','1.1. Aquisição de solução de virtualização de mídias magnéticas (fita/cartucho) para o ambiente de plataforma alta (mainframe) do BNDES, composta por um subsistema modelo IBM TS7770 (3948-VED) de virtualização de fitas, contemplando os serviços descritos a seguir:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0004','1.1','1.1. Aquisição de solução de virtualização de mídias magnéticas (fita/cartucho) para o ambiente de plataforma alta (mainframe) do BNDES, composta por um subsistema modelo IBM TS7770 (3948-VED) de virtualização de fitas, contemplando os serviços descritos a seguir:').
clause_of('c306_2024_et_0004','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0004','et_ocs_306_2024',paragraphs([4])).
et_provenance_page('c306_2024_et_0004','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',5,'1.1.1. Fornecimento dos componentes de hardware (equipamento e cabeamento) e software necessários ao funcionamento da solução;').
et_source_item('et_ocs_306_2024',5,'1.1.1').
et_source_location('et_ocs_306_2024',5,pages([25])).
et_specification('et_ocs_306_2024',5,'virtual_tape_storage_solution','documented_item','1.1.1. Fornecimento dos componentes de hardware (equipamento e cabeamento) e software necessários ao funcionamento da solução;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0005','1.1.1','1.1.1. Fornecimento dos componentes de hardware (equipamento e cabeamento) e software necessários ao funcionamento da solução;').
clause_of('c306_2024_et_0005','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0005','et_ocs_306_2024',paragraphs([5])).
et_provenance_page('c306_2024_et_0005','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',6,'1.1.2. Serviço de instalação e configuração da solução, incluindo a preservação dos dados e a desativação do subsistema legado de virtualização de fitas;').
et_source_item('et_ocs_306_2024',6,'1.1.2').
et_source_location('et_ocs_306_2024',6,pages([25])).
et_specification('et_ocs_306_2024',6,'virtual_tape_storage_solution','documented_item','1.1.2. Serviço de instalação e configuração da solução, incluindo a preservação dos dados e a desativação do subsistema legado de virtualização de fitas;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0006','1.1.2','1.1.2. Serviço de instalação e configuração da solução, incluindo a preservação dos dados e a desativação do subsistema legado de virtualização de fitas;').
clause_of('c306_2024_et_0006','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0006','et_ocs_306_2024',paragraphs([6])).
et_provenance_page('c306_2024_et_0006','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',7,'1.1.3. Serviço de treinamento na operação e na administração da solução;').
et_source_item('et_ocs_306_2024',7,'1.1.3').
et_source_location('et_ocs_306_2024',7,pages([25])).
et_specification('et_ocs_306_2024',7,'virtual_tape_storage_solution','documented_item','1.1.3. Serviço de treinamento na operação e na administração da solução;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0007','1.1.3','1.1.3. Serviço de treinamento na operação e na administração da solução;').
clause_of('c306_2024_et_0007','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0007','et_ocs_306_2024',paragraphs([7])).
et_provenance_page('c306_2024_et_0007','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',8,'1.1.4. Serviço de assistência técnica.').
et_source_item('et_ocs_306_2024',8,'1.1.4').
et_source_location('et_ocs_306_2024',8,pages([25])).
et_specification('et_ocs_306_2024',8,'virtual_tape_storage_solution','documented_item','1.1.4. Serviço de assistência técnica.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0008','1.1.4','1.1.4. Serviço de assistência técnica.').
clause_of('c306_2024_et_0008','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0008','et_ocs_306_2024',paragraphs([8])).
et_provenance_page('c306_2024_et_0008','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',9,'2. DEFINIÇÕES TÉCNICAS').
et_source_item('et_ocs_306_2024',9,'2').
et_source_location('et_ocs_306_2024',9,pages([25])).
et_specification('et_ocs_306_2024',9,'virtual_tape_storage_solution','documented_item','2. DEFINIÇÕES TÉCNICAS').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0009','2','2. DEFINIÇÕES TÉCNICAS').
clause_of('c306_2024_et_0009','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0009','et_ocs_306_2024',paragraphs([9])).
et_provenance_page('c306_2024_et_0009','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',10,'2.1. Capacidade Líquida de armazenamento de dados é definida como a capacidade disponível e livre para uso nas mídias consideradas, sem utilização de compressão e/ou compactação de dados.').
et_source_item('et_ocs_306_2024',10,'2.1').
et_source_location('et_ocs_306_2024',10,pages([25])).
et_specification('et_ocs_306_2024',10,'virtual_tape_storage_solution','documented_item','2.1. Capacidade Líquida de armazenamento de dados é definida como a capacidade disponível e livre para uso nas mídias consideradas, sem utilização de compressão e/ou compactação de dados.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0010','2.1','2.1. Capacidade Líquida de armazenamento de dados é definida como a capacidade disponível e livre para uso nas mídias consideradas, sem utilização de compressão e/ou compactação de dados.').
clause_of('c306_2024_et_0010','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0010','et_ocs_306_2024',paragraphs([10])).
et_provenance_page('c306_2024_et_0010','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',11,'2.1.1. Para efeito do cálculo de capacidade líquida em "bytes" deverá ser utilizada a seguinte correspondência:').
et_source_item('et_ocs_306_2024',11,'2.1.1').
et_source_location('et_ocs_306_2024',11,pages([25])).
et_specification('et_ocs_306_2024',11,'virtual_tape_storage_solution','documented_item','2.1.1. Para efeito do cálculo de capacidade líquida em "bytes" deverá ser utilizada a seguinte correspondência:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0011','2.1.1','2.1.1. Para efeito do cálculo de capacidade líquida em "bytes" deverá ser utilizada a seguinte correspondência:').
clause_of('c306_2024_et_0011','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0011','et_ocs_306_2024',paragraphs([11])).
et_provenance_page('c306_2024_et_0011','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',12,'1 Megabyte (MB) = 1.000.000 Bytes;').
et_source_item('et_ocs_306_2024',12,'1').
et_source_location('et_ocs_306_2024',12,pages([25])).
et_specification('et_ocs_306_2024',12,'virtual_tape_storage_solution','documented_item','1 Megabyte (MB) = 1.000.000 Bytes;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0012','1','1 Megabyte (MB) = 1.000.000 Bytes;').
clause_of('c306_2024_et_0012','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0012','et_ocs_306_2024',paragraphs([12])).
et_provenance_page('c306_2024_et_0012','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',13,'1 Gigabyte (GB) = 1.000 Megabytes;').
et_source_item('et_ocs_306_2024',13,'1').
et_source_location('et_ocs_306_2024',13,pages([25])).
et_specification('et_ocs_306_2024',13,'virtual_tape_storage_solution','documented_item','1 Gigabyte (GB) = 1.000 Megabytes;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0013','1','1 Gigabyte (GB) = 1.000 Megabytes;').
clause_of('c306_2024_et_0013','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0013','et_ocs_306_2024',paragraphs([13])).
et_provenance_page('c306_2024_et_0013','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',14,'1 Terabyte (TB) = 1.000 Gigabytes;').
et_source_item('et_ocs_306_2024',14,'1').
et_source_location('et_ocs_306_2024',14,pages([25])).
et_specification('et_ocs_306_2024',14,'virtual_tape_storage_solution','documented_item','1 Terabyte (TB) = 1.000 Gigabytes;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0014','1','1 Terabyte (TB) = 1.000 Gigabytes;').
clause_of('c306_2024_et_0014','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0014','et_ocs_306_2024',paragraphs([14])).
et_provenance_page('c306_2024_et_0014','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',15,'1 Petabyte (PB) = 1.000 Terabytes.').
et_source_item('et_ocs_306_2024',15,'1').
et_source_location('et_ocs_306_2024',15,pages([25])).
et_specification('et_ocs_306_2024',15,'virtual_tape_storage_solution','documented_item','1 Petabyte (PB) = 1.000 Terabytes.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0015','1','1 Petabyte (PB) = 1.000 Terabytes.').
clause_of('c306_2024_et_0015','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0015','et_ocs_306_2024',paragraphs([15])).
et_provenance_page('c306_2024_et_0015','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',16,'2.2. Host é o equipamento de processamento de dados que faz uso do subsistema de armazenamento secundário de dados, qual seja, o mainframe.').
et_source_item('et_ocs_306_2024',16,'2.2').
et_source_location('et_ocs_306_2024',16,pages([25])).
et_specification('et_ocs_306_2024',16,'virtual_tape_storage_solution','documented_item','2.2. Host é o equipamento de processamento de dados que faz uso do subsistema de armazenamento secundário de dados, qual seja, o mainframe.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0016','2.2','2.2. Host é o equipamento de processamento de dados que faz uso do subsistema de armazenamento secundário de dados, qual seja, o mainframe.').
clause_of('c306_2024_et_0016','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0016','et_ocs_306_2024',paragraphs([16])).
et_provenance_page('c306_2024_et_0016','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',17,'2.3. Hot Plug e hot swap são termos intercambiáveis e referem-se à característica de permitir a troca de componentes de um equipamento, com o mesmo ligado, sem a necessidade de interromper seu funcionamento normal e sem danos a sua operação ou qualquer de seus componentes.').
et_source_item('et_ocs_306_2024',17,'2.3').
et_source_location('et_ocs_306_2024',17,pages([25])).
et_specification('et_ocs_306_2024',17,'virtual_tape_storage_solution','documented_item','2.3. Hot Plug e hot swap são termos intercambiáveis e referem-se à característica de permitir a troca de componentes de um equipamento, com o mesmo ligado, sem a necessidade de interromper seu funcionamento normal e sem danos a sua operação ou qualquer de seus componentes.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0017','2.3','2.3. Hot Plug e hot swap são termos intercambiáveis e referem-se à característica de permitir a troca de componentes de um equipamento, com o mesmo ligado, sem a necessidade de interromper seu funcionamento normal e sem danos a sua operação ou qualquer de seus componentes.').
clause_of('c306_2024_et_0017','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0017','et_ocs_306_2024',paragraphs([17])).
et_provenance_page('c306_2024_et_0017','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',18,'2.4. TCP/IP é um conjunto de protocolos de comunicação em rede.').
et_source_item('et_ocs_306_2024',18,'2.4').
et_source_location('et_ocs_306_2024',18,pages([25])).
et_specification('et_ocs_306_2024',18,'virtual_tape_storage_solution','documented_item','2.4. TCP/IP é um conjunto de protocolos de comunicação em rede.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0018','2.4','2.4. TCP/IP é um conjunto de protocolos de comunicação em rede.').
clause_of('c306_2024_et_0018','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0018','et_ocs_306_2024',paragraphs([18])).
et_provenance_page('c306_2024_et_0018','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',19,'2.5. FICON (Fibre Connection) é um protocolo Fibre Channel camada 4 usado para mapear a infraestrutura e protocolo de cabeamento entre control unit e canais IBM para serviços e infraestrutura padrão de Fibre Channel.').
et_source_item('et_ocs_306_2024',19,'2.5').
et_source_location('et_ocs_306_2024',19,pages([25])).
et_specification('et_ocs_306_2024',19,'virtual_tape_storage_solution','documented_item','2.5. FICON (Fibre Connection) é um protocolo Fibre Channel camada 4 usado para mapear a infraestrutura e protocolo de cabeamento entre control unit e canais IBM para serviços e infraestrutura padrão de Fibre Channel.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0019','2.5','2.5. FICON (Fibre Connection) é um protocolo Fibre Channel camada 4 usado para mapear a infraestrutura e protocolo de cabeamento entre control unit e canais IBM para serviços e infraestrutura padrão de Fibre Channel.').
clause_of('c306_2024_et_0019','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0019','et_ocs_306_2024',paragraphs([19])).
et_provenance_page('c306_2024_et_0019','et_ocs_306_2024',pages([25])).
et_source_paragraph('et_ocs_306_2024',20,'3. AMBIENTE DO BNDES').
et_source_item('et_ocs_306_2024',20,'3').
et_source_location('et_ocs_306_2024',20,pages([26])).
et_specification('et_ocs_306_2024',20,'virtual_tape_storage_solution','documented_item','3. AMBIENTE DO BNDES').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0020','3','3. AMBIENTE DO BNDES').
clause_of('c306_2024_et_0020','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0020','et_ocs_306_2024',paragraphs([20])).
et_provenance_page('c306_2024_et_0020','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',21,'3.1.1. Um mainframe IBM zSeries z14-ZR1 (3907-N03), localizado no data center principal, rodando z/OS versão 2.5 e superiores.').
et_source_item('et_ocs_306_2024',21,'3.1.1').
et_source_location('et_ocs_306_2024',21,pages([26])).
et_specification('et_ocs_306_2024',21,'virtual_tape_storage_solution','documented_item','3.1.1. Um mainframe IBM zSeries z14-ZR1 (3907-N03), localizado no data center principal, rodando z/OS versão 2.5 e superiores.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0021','3.1.1','3.1.1. Um mainframe IBM zSeries z14-ZR1 (3907-N03), localizado no data center principal, rodando z/OS versão 2.5 e superiores.').
clause_of('c306_2024_et_0021','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0021','et_ocs_306_2024',paragraphs([21])).
et_provenance_page('c306_2024_et_0021','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',22,'3.1.1.1. o mainframe dispõe de 6 portas FICON disponíveis, para conexão a novos equipamentos, a saber:').
et_source_item('et_ocs_306_2024',22,'3.1.1.1').
et_source_location('et_ocs_306_2024',22,pages([26])).
et_specification('et_ocs_306_2024',22,'virtual_tape_storage_solution','documented_item','3.1.1.1. o mainframe dispõe de 6 portas FICON disponíveis, para conexão a novos equipamentos, a saber:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0022','3.1.1.1','3.1.1.1. o mainframe dispõe de 6 portas FICON disponíveis, para conexão a novos equipamentos, a saber:').
clause_of('c306_2024_et_0022','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0022','et_ocs_306_2024',paragraphs([22])).
et_provenance_page('c306_2024_et_0022','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',23,'3.1.1.1.1. 4 portas FICON Express 16S LX e').
et_source_item('et_ocs_306_2024',23,'3.1.1.1.1').
et_source_location('et_ocs_306_2024',23,pages([26])).
et_specification('et_ocs_306_2024',23,'virtual_tape_storage_solution','documented_item','3.1.1.1.1. 4 portas FICON Express 16S LX e').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0023','3.1.1.1.1','3.1.1.1.1. 4 portas FICON Express 16S LX e').
clause_of('c306_2024_et_0023','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0023','et_ocs_306_2024',paragraphs([23])).
et_provenance_page('c306_2024_et_0023','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',24,'3.1.1.1.2. 2 portas FICON Express 16S SX;').
et_source_item('et_ocs_306_2024',24,'3.1.1.1.2').
et_source_location('et_ocs_306_2024',24,pages([26])).
et_specification('et_ocs_306_2024',24,'virtual_tape_storage_solution','documented_item','3.1.1.1.2. 2 portas FICON Express 16S SX;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0024','3.1.1.1.2','3.1.1.1.2. 2 portas FICON Express 16S SX;').
clause_of('c306_2024_et_0024','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0024','et_ocs_306_2024',paragraphs([24])).
et_provenance_page('c306_2024_et_0024','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',25,'3.1.1.2. o mainframe dispõe de 3 (três) portas ethernet OSA-Express 1000BASE-T SFP disponíveis, para conexão a novos equipamentos;').
et_source_item('et_ocs_306_2024',25,'3.1.1.2').
et_source_location('et_ocs_306_2024',25,pages([26])).
et_specification('et_ocs_306_2024',25,'virtual_tape_storage_solution','documented_item','3.1.1.2. o mainframe dispõe de 3 (três) portas ethernet OSA-Express 1000BASE-T SFP disponíveis, para conexão a novos equipamentos;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0025','3.1.1.2','3.1.1.2. o mainframe dispõe de 3 (três) portas ethernet OSA-Express 1000BASE-T SFP disponíveis, para conexão a novos equipamentos;').
clause_of('c306_2024_et_0025','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0025','et_ocs_306_2024',paragraphs([25])).
et_provenance_page('c306_2024_et_0025','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',26,'3.1.1.3. o software utilizado para backup do mainframe é o ADRDSSU;').
et_source_item('et_ocs_306_2024',26,'3.1.1.3').
et_source_location('et_ocs_306_2024',26,pages([26])).
et_specification('et_ocs_306_2024',26,'virtual_tape_storage_solution','documented_item','3.1.1.3. o software utilizado para backup do mainframe é o ADRDSSU;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0026','3.1.1.3','3.1.1.3. o software utilizado para backup do mainframe é o ADRDSSU;').
clause_of('c306_2024_et_0026','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0026','et_ocs_306_2024',paragraphs([26])).
et_provenance_page('c306_2024_et_0026','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',27,'3.1.1.4. o backup dos bancos de dados do mainframe é feito por utilitário próprio do ADABAS;').
et_source_item('et_ocs_306_2024',27,'3.1.1.4').
et_source_location('et_ocs_306_2024',27,pages([26])).
et_specification('et_ocs_306_2024',27,'virtual_tape_storage_solution','documented_item','3.1.1.4. o backup dos bancos de dados do mainframe é feito por utilitário próprio do ADABAS;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0027','3.1.1.4','3.1.1.4. o backup dos bancos de dados do mainframe é feito por utilitário próprio do ADABAS;').
clause_of('c306_2024_et_0027','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0027','et_ocs_306_2024',paragraphs([27])).
et_provenance_page('c306_2024_et_0027','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',28,'3.1.1.5. o software de armazenamento hierárquico no mainframe é o IBM DFHSM;').
et_source_item('et_ocs_306_2024',28,'3.1.1.5').
et_source_location('et_ocs_306_2024',28,pages([26])).
et_specification('et_ocs_306_2024',28,'virtual_tape_storage_solution','documented_item','3.1.1.5. o software de armazenamento hierárquico no mainframe é o IBM DFHSM;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0028','3.1.1.5','3.1.1.5. o software de armazenamento hierárquico no mainframe é o IBM DFHSM;').
clause_of('c306_2024_et_0028','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0028','et_ocs_306_2024',paragraphs([28])).
et_provenance_page('c306_2024_et_0028','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',29,'3.1.2. Um subsistema de virtualização de fitas modelo IBM TS7760 (3597-VEC), sem conexão com biblioteca de fitas;').
et_source_item('et_ocs_306_2024',29,'3.1.2').
et_source_location('et_ocs_306_2024',29,pages([26])).
et_specification('et_ocs_306_2024',29,'virtual_tape_storage_solution','documented_item','3.1.2. Um subsistema de virtualização de fitas modelo IBM TS7760 (3597-VEC), sem conexão com biblioteca de fitas;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0029','3.1.2','3.1.2. Um subsistema de virtualização de fitas modelo IBM TS7760 (3597-VEC), sem conexão com biblioteca de fitas;').
clause_of('c306_2024_et_0029','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0029','et_ocs_306_2024',paragraphs([29])).
et_provenance_page('c306_2024_et_0029','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',30,'3.1.3. Um subsistema de virtualização de fitas modelo IBM TS7770T (3597-VED) instalado do data center de Contingência para replicação de todas as fitas virtuais gravadas no TS7760 (operação no modo grid);').
et_source_item('et_ocs_306_2024',30,'3.1.3').
et_source_location('et_ocs_306_2024',30,pages([26])).
et_specification('et_ocs_306_2024',30,'virtual_tape_storage_solution','documented_item','3.1.3. Um subsistema de virtualização de fitas modelo IBM TS7770T (3597-VED) instalado do data center de Contingência para replicação de todas as fitas virtuais gravadas no TS7760 (operação no modo grid);').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0030','3.1.3','3.1.3. Um subsistema de virtualização de fitas modelo IBM TS7770T (3597-VED) instalado do data center de Contingência para replicação de todas as fitas virtuais gravadas no TS7760 (operação no modo grid);').
clause_of('c306_2024_et_0030','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0030','et_ocs_306_2024',paragraphs([30])).
et_provenance_page('c306_2024_et_0030','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',31,'3.1.4. Uma unidade de armazenamento de dados (storage) Hitachi modelo VSP- 5200;').
et_source_item('et_ocs_306_2024',31,'3.1.4').
et_source_location('et_ocs_306_2024',31,pages([26])).
et_specification('et_ocs_306_2024',31,'virtual_tape_storage_solution','documented_item','3.1.4. Uma unidade de armazenamento de dados (storage) Hitachi modelo VSP- 5200;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0031','3.1.4','3.1.4. Uma unidade de armazenamento de dados (storage) Hitachi modelo VSP- 5200;').
clause_of('c306_2024_et_0031','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0031','et_ocs_306_2024',paragraphs([31])).
et_provenance_page('c306_2024_et_0031','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',32,'4. FORNECIMENTO DOS COMPONENTES DE HARDWARE E SOFTWARE').
et_source_item('et_ocs_306_2024',32,'4').
et_source_location('et_ocs_306_2024',32,pages([26])).
et_specification('et_ocs_306_2024',32,'virtual_tape_storage_solution','documented_item','4. FORNECIMENTO DOS COMPONENTES DE HARDWARE E SOFTWARE').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0032','4','4. FORNECIMENTO DOS COMPONENTES DE HARDWARE E SOFTWARE').
clause_of('c306_2024_et_0032','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0032','et_ocs_306_2024',paragraphs([32])).
et_provenance_page('c306_2024_et_0032','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',33,'4.1. A Contratada deverá fornecer para o BNDES uma solução de virtualização de mídias magnéticas composta por um subsistema modelo IBM TS7770 3948-VED.').
et_source_item('et_ocs_306_2024',33,'4.1').
et_source_location('et_ocs_306_2024',33,pages([26])).
et_specification('et_ocs_306_2024',33,'virtual_tape_storage_solution','documented_item','4.1. A Contratada deverá fornecer para o BNDES uma solução de virtualização de mídias magnéticas composta por um subsistema modelo IBM TS7770 3948-VED.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0033','4.1','4.1. A Contratada deverá fornecer para o BNDES uma solução de virtualização de mídias magnéticas composta por um subsistema modelo IBM TS7770 3948-VED.').
clause_of('c306_2024_et_0033','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0033','et_ocs_306_2024',paragraphs([33])).
et_provenance_page('c306_2024_et_0033','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',34,'4.1.1. O modelo TS7770 3948-VED, ora especificado, é o único modelo subsequente ao que está instalado hoje no BNDES, constituindo a única opção de atualização deste equipamento.').
et_source_item('et_ocs_306_2024',34,'4.1.1').
et_source_location('et_ocs_306_2024',34,pages([26])).
et_specification('et_ocs_306_2024',34,'virtual_tape_storage_solution','documented_item','4.1.1. O modelo TS7770 3948-VED, ora especificado, é o único modelo subsequente ao que está instalado hoje no BNDES, constituindo a única opção de atualização deste equipamento.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0034','4.1.1','4.1.1. O modelo TS7770 3948-VED, ora especificado, é o único modelo subsequente ao que está instalado hoje no BNDES, constituindo a única opção de atualização deste equipamento.').
clause_of('c306_2024_et_0034','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0034','et_ocs_306_2024',paragraphs([34])).
et_provenance_page('c306_2024_et_0034','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',35,'4.2. A Contratada deverá fornecer todos os componentes de hardware originais necessários à implantação e ao funcionamento da solução, tais como bastidores, cabos e interfaces de conexão para ligação do subsistema de virtualização de fitas com o mainframe.').
et_source_item('et_ocs_306_2024',35,'4.2').
et_source_location('et_ocs_306_2024',35,pages([26])).
et_specification('et_ocs_306_2024',35,'virtual_tape_storage_solution','documented_item','4.2. A Contratada deverá fornecer todos os componentes de hardware originais necessários à implantação e ao funcionamento da solução, tais como bastidores, cabos e interfaces de conexão para ligação do subsistema de virtualização de fitas com o mainframe.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0035','4.2','4.2. A Contratada deverá fornecer todos os componentes de hardware originais necessários à implantação e ao funcionamento da solução, tais como bastidores, cabos e interfaces de conexão para ligação do subsistema de virtualização de fitas com o mainframe.').
clause_of('c306_2024_et_0035','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0035','et_ocs_306_2024',paragraphs([35])).
et_provenance_page('c306_2024_et_0035','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',36,'4.3. O subsistema de virtualização de fitas deverá ser novo e sem uso, sem reforma ou recondicionado.').
et_source_item('et_ocs_306_2024',36,'4.3').
et_source_location('et_ocs_306_2024',36,pages([26])).
et_specification('et_ocs_306_2024',36,'virtual_tape_storage_solution','documented_item','4.3. O subsistema de virtualização de fitas deverá ser novo e sem uso, sem reforma ou recondicionado.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0036','4.3','4.3. O subsistema de virtualização de fitas deverá ser novo e sem uso, sem reforma ou recondicionado.').
clause_of('c306_2024_et_0036','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0036','et_ocs_306_2024',paragraphs([36])).
et_provenance_page('c306_2024_et_0036','et_ocs_306_2024',pages([26])).
et_source_paragraph('et_ocs_306_2024',37,'4.4. O subsistema de virtualização de fitas não deverá estar descontinuado pelo fabricante, tampouco deve ter previsão de ser descontinuado, durante a vigência prevista para o Contrato.').
et_source_item('et_ocs_306_2024',37,'4.4').
et_source_location('et_ocs_306_2024',37,pages([27])).
et_specification('et_ocs_306_2024',37,'virtual_tape_storage_solution','documented_item','4.4. O subsistema de virtualização de fitas não deverá estar descontinuado pelo fabricante, tampouco deve ter previsão de ser descontinuado, durante a vigência prevista para o Contrato.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0037','4.4','4.4. O subsistema de virtualização de fitas não deverá estar descontinuado pelo fabricante, tampouco deve ter previsão de ser descontinuado, durante a vigência prevista para o Contrato.').
clause_of('c306_2024_et_0037','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0037','et_ocs_306_2024',paragraphs([37])).
et_provenance_page('c306_2024_et_0037','et_ocs_306_2024',pages([27])).
et_source_paragraph('et_ocs_306_2024',38,'4.5. Caso a operação ou a administração do subsistema de virtualização de fitas dependa de software a ser instalado no mainframe do BNDES, a Contratada deverá fornecer todas as licenças de software necessárias e ficará responsável por prover quaisquer licenças adicionais, caso necessário, se houver expansão da capacidade ou mudança de hardware do mainframe.').
et_source_item('et_ocs_306_2024',38,'4.5').
et_source_location('et_ocs_306_2024',38,pages([27])).
et_specification('et_ocs_306_2024',38,'virtual_tape_storage_solution','documented_item','4.5. Caso a operação ou a administração do subsistema de virtualização de fitas dependa de software a ser instalado no mainframe do BNDES, a Contratada deverá fornecer todas as licenças de software necessárias e ficará responsável por prover quaisquer licenças adicionais, caso necessário, se houver expansão da capacidade ou mudança de hardware do mainframe.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0038','4.5','4.5. Caso a operação ou a administração do subsistema de virtualização de fitas dependa de software a ser instalado no mainframe do BNDES, a Contratada deverá fornecer todas as licenças de software necessárias e ficará responsável por prover quaisquer licenças adicionais, caso necessário, se houver expansão da capacidade ou mudança de hardware do mainframe.').
clause_of('c306_2024_et_0038','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0038','et_ocs_306_2024',paragraphs([38])).
et_provenance_page('c306_2024_et_0038','et_ocs_306_2024',pages([27])).
et_source_paragraph('et_ocs_306_2024',39,'4.6. O subsistema de virtualização de fitas deverá observar os requisitos listados nos subitens a seguir:').
et_source_item('et_ocs_306_2024',39,'4.6').
et_source_location('et_ocs_306_2024',39,pages([27])).
et_specification('et_ocs_306_2024',39,'virtual_tape_storage_solution','documented_item','4.6. O subsistema de virtualização de fitas deverá observar os requisitos listados nos subitens a seguir:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0039','4.6','4.6. O subsistema de virtualização de fitas deverá observar os requisitos listados nos subitens a seguir:').
clause_of('c306_2024_et_0039','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0039','et_ocs_306_2024',paragraphs([39])).
et_provenance_page('c306_2024_et_0039','et_ocs_306_2024',pages([27])).
et_source_paragraph('et_ocs_306_2024',40,'4.6.1. Deverá ser compatível com mainframe zSeries atual do BNDES (CPU IBM zSeries z14-ZR1 (3907-N03), e assegurar a compatibilidade no caso de evoluções no hardware ou no software do mainframe;').
et_source_item('et_ocs_306_2024',40,'4.6.1').
et_source_location('et_ocs_306_2024',40,pages([27])).
et_specification('et_ocs_306_2024',40,'virtual_tape_storage_solution','documented_item','4.6.1. Deverá ser compatível com mainframe zSeries atual do BNDES (CPU IBM zSeries z14-ZR1 (3907-N03), e assegurar a compatibilidade no caso de evoluções no hardware ou no software do mainframe;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0040','4.6.1','4.6.1. Deverá ser compatível com mainframe zSeries atual do BNDES (CPU IBM zSeries z14-ZR1 (3907-N03), e assegurar a compatibilidade no caso de evoluções no hardware ou no software do mainframe;').
clause_of('c306_2024_et_0040','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0040','et_ocs_306_2024',paragraphs([40])).
et_provenance_page('c306_2024_et_0040','et_ocs_306_2024',pages([27])).
et_source_paragraph('et_ocs_306_2024',41,'4.6.2. Deverá ser compatível com o sistema operacional z/OS 2.5 e superiores, com DFSMS (Data Facility Storage Management Subsystem) e com futuras versões de software que forem adquiridas pelo BNDES e que executem sobre o z/OS;').
et_source_item('et_ocs_306_2024',41,'4.6.2').
et_source_location('et_ocs_306_2024',41,pages([27])).
et_specification('et_ocs_306_2024',41,'virtual_tape_storage_solution','documented_item','4.6.2. Deverá ser compatível com o sistema operacional z/OS 2.5 e superiores, com DFSMS (Data Facility Storage Management Subsystem) e com futuras versões de software que forem adquiridas pelo BNDES e que executem sobre o z/OS;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0041','4.6.2','4.6.2. Deverá ser compatível com o sistema operacional z/OS 2.5 e superiores, com DFSMS (Data Facility Storage Management Subsystem) e com futuras versões de software que forem adquiridas pelo BNDES e que executem sobre o z/OS;').
clause_of('c306_2024_et_0041','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0041','et_ocs_306_2024',paragraphs([41])).
et_provenance_page('c306_2024_et_0041','et_ocs_306_2024',pages([27])).
et_source_paragraph('et_ocs_306_2024',42,'4.6.3. Deverá ser capaz de operar em conjunto com o outro subsistema de virtualização de fitas IBM TS7770T, para replicação das fitas virtuais (grid);').
et_source_item('et_ocs_306_2024',42,'4.6.3').
et_source_location('et_ocs_306_2024',42,pages([27])).
et_specification('et_ocs_306_2024',42,'virtual_tape_storage_solution','documented_item','4.6.3. Deverá ser capaz de operar em conjunto com o outro subsistema de virtualização de fitas IBM TS7770T, para replicação das fitas virtuais (grid);').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0042','4.6.3','4.6.3. Deverá ser capaz de operar em conjunto com o outro subsistema de virtualização de fitas IBM TS7770T, para replicação das fitas virtuais (grid);').
clause_of('c306_2024_et_0042','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0042','et_ocs_306_2024',paragraphs([42])).
et_provenance_page('c306_2024_et_0042','et_ocs_306_2024',pages([27])).
et_source_paragraph('et_ocs_306_2024',43,'4.6.4. Deverá ter capacidade líquida de armazenamento (em disco) de, no mínimo, 80 (oitenta) TB de dados em formato nativo (sem compressão);').
et_source_item('et_ocs_306_2024',43,'4.6.4').
et_source_location('et_ocs_306_2024',43,pages([27])).
et_specification('et_ocs_306_2024',43,'virtual_tape_storage_solution','documented_item','4.6.4. Deverá ter capacidade líquida de armazenamento (em disco) de, no mínimo, 80 (oitenta) TB de dados em formato nativo (sem compressão);').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0043','4.6.4','4.6.4. Deverá ter capacidade líquida de armazenamento (em disco) de, no mínimo, 80 (oitenta) TB de dados em formato nativo (sem compressão);').
clause_of('c306_2024_et_0043','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0043','et_ocs_306_2024',paragraphs([43])).
et_provenance_page('c306_2024_et_0043','et_ocs_306_2024',pages([27])).
et_source_paragraph('et_ocs_306_2024',44,'4.6.5. Deverá possuir pelo menos 4 (quatro) interfaces FICON de, no mínimo, 16 Gbps tipo short wave (SX) para conexão ao mainframe; Deverá possuir no mínimo 4 (quatro) interfaces de rede padrão Gigabit Ethernet (802.3ab – 1000BASE-T) para replicação de dados;').
et_source_item('et_ocs_306_2024',44,'4.6.5').
et_source_location('et_ocs_306_2024',44,pages([27])).
et_specification('et_ocs_306_2024',44,'virtual_tape_storage_solution','documented_item','4.6.5. Deverá possuir pelo menos 4 (quatro) interfaces FICON de, no mínimo, 16 Gbps tipo short wave (SX) para conexão ao mainframe; Deverá possuir no mínimo 4 (quatro) interfaces de rede padrão Gigabit Ethernet (802.3ab – 1000BASE-T) para replicação de dados;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0044','4.6.5','4.6.5. Deverá possuir pelo menos 4 (quatro) interfaces FICON de, no mínimo, 16 Gbps tipo short wave (SX) para conexão ao mainframe; Deverá possuir no mínimo 4 (quatro) interfaces de rede padrão Gigabit Ethernet (802.3ab – 1000BASE-T) para replicação de dados;').
clause_of('c306_2024_et_0044','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0044','et_ocs_306_2024',paragraphs([44])).
et_provenance_page('c306_2024_et_0044','et_ocs_306_2024',pages([27])).
et_source_paragraph('et_ocs_306_2024',45,'4.6.6. Deverá possuir capacidade de vazão (throughput) de no mínimo 600 MB/s.').
et_source_item('et_ocs_306_2024',45,'4.6.6').
et_source_location('et_ocs_306_2024',45,pages([27])).
et_specification('et_ocs_306_2024',45,'virtual_tape_storage_solution','documented_item','4.6.6. Deverá possuir capacidade de vazão (throughput) de no mínimo 600 MB/s.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0045','4.6.6','4.6.6. Deverá possuir capacidade de vazão (throughput) de no mínimo 600 MB/s.').
clause_of('c306_2024_et_0045','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0045','et_ocs_306_2024',paragraphs([45])).
et_provenance_page('c306_2024_et_0045','et_ocs_306_2024',pages([27])).
et_source_paragraph('et_ocs_306_2024',46,'4.6.7. Deverá possuir capacidade de virtualização de, no mínimo, 256 (duzentos e cinquenta e seis) dispositivos de leitura/gravação (drives) de fita;').
et_source_item('et_ocs_306_2024',46,'4.6.7').
et_source_location('et_ocs_306_2024',46,pages([27])).
et_specification('et_ocs_306_2024',46,'virtual_tape_storage_solution','documented_item','4.6.7. Deverá possuir capacidade de virtualização de, no mínimo, 256 (duzentos e cinquenta e seis) dispositivos de leitura/gravação (drives) de fita;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0046','4.6.7','4.6.7. Deverá possuir capacidade de virtualização de, no mínimo, 256 (duzentos e cinquenta e seis) dispositivos de leitura/gravação (drives) de fita;').
clause_of('c306_2024_et_0046','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0046','et_ocs_306_2024',paragraphs([46])).
et_provenance_page('c306_2024_et_0046','et_ocs_306_2024',pages([27])).
et_source_paragraph('et_ocs_306_2024',47,'4.6.8. Deverá implementar a virtualização inteiramente por hardware, sem onerar a capacidade de processamento do mainframe;').
et_source_item('et_ocs_306_2024',47,'4.6.8').
et_source_location('et_ocs_306_2024',47,pages([27])).
et_specification('et_ocs_306_2024',47,'virtual_tape_storage_solution','documented_item','4.6.8. Deverá implementar a virtualização inteiramente por hardware, sem onerar a capacidade de processamento do mainframe;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0047','4.6.8','4.6.8. Deverá implementar a virtualização inteiramente por hardware, sem onerar a capacidade de processamento do mainframe;').
clause_of('c306_2024_et_0047','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0047','et_ocs_306_2024',paragraphs([47])).
et_provenance_page('c306_2024_et_0047','et_ocs_306_2024',pages([27])).
et_source_paragraph('et_ocs_306_2024',48,'4.6.9. Deverá executar a desfragmentação automática das mídias sem onerar a capacidade de processamento do mainframe;').
et_source_item('et_ocs_306_2024',48,'4.6.9').
et_source_location('et_ocs_306_2024',48,pages([27])).
et_specification('et_ocs_306_2024',48,'virtual_tape_storage_solution','documented_item','4.6.9. Deverá executar a desfragmentação automática das mídias sem onerar a capacidade de processamento do mainframe;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0048','4.6.9','4.6.9. Deverá executar a desfragmentação automática das mídias sem onerar a capacidade de processamento do mainframe;').
clause_of('c306_2024_et_0048','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0048','et_ocs_306_2024',paragraphs([48])).
et_provenance_page('c306_2024_et_0048','et_ocs_306_2024',pages([27])).
et_source_paragraph('et_ocs_306_2024',49,'4.6.10. Deverá permitir a realização de cópias automáticas de cartuchos virtuais (cópias de segurança) entre subsistemas de virtualização de fitas por meio de replicação de dados;').
et_source_item('et_ocs_306_2024',49,'4.6.10').
et_source_location('et_ocs_306_2024',49,pages([27])).
et_specification('et_ocs_306_2024',49,'virtual_tape_storage_solution','documented_item','4.6.10. Deverá permitir a realização de cópias automáticas de cartuchos virtuais (cópias de segurança) entre subsistemas de virtualização de fitas por meio de replicação de dados;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0049','4.6.10','4.6.10. Deverá permitir a realização de cópias automáticas de cartuchos virtuais (cópias de segurança) entre subsistemas de virtualização de fitas por meio de replicação de dados;').
clause_of('c306_2024_et_0049','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0049','et_ocs_306_2024',paragraphs([49])).
et_provenance_page('c306_2024_et_0049','et_ocs_306_2024',pages([27])).
et_source_paragraph('et_ocs_306_2024',50,'4.6.11. Deverá admitir alimentação elétrica a partir de, no mínimo, 2 (duas) fontes externas independentes, com voltagens de 200-220 (duzentos a duzentos e vinte) volts, 60 Hz, de tal forma que, em caso de falha de uma das fontes ou em caso de interrupção de alimentação elétrica para uma as fontes, o subsistema continue a funcionar;').
et_source_item('et_ocs_306_2024',50,'4.6.11').
et_source_location('et_ocs_306_2024',50,pages([27,28])).
et_specification('et_ocs_306_2024',50,'virtual_tape_storage_solution','documented_item','4.6.11. Deverá admitir alimentação elétrica a partir de, no mínimo, 2 (duas) fontes externas independentes, com voltagens de 200-220 (duzentos a duzentos e vinte) volts, 60 Hz, de tal forma que, em caso de falha de uma das fontes ou em caso de interrupção de alimentação elétrica para uma as fontes, o subsistema continue a funcionar;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0050','4.6.11','4.6.11. Deverá admitir alimentação elétrica a partir de, no mínimo, 2 (duas) fontes externas independentes, com voltagens de 200-220 (duzentos a duzentos e vinte) volts, 60 Hz, de tal forma que, em caso de falha de uma das fontes ou em caso de interrupção de alimentação elétrica para uma as fontes, o subsistema continue a funcionar;').
clause_of('c306_2024_et_0050','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0050','et_ocs_306_2024',paragraphs([50])).
et_provenance_page('c306_2024_et_0050','et_ocs_306_2024',pages([27,28])).
et_source_paragraph('et_ocs_306_2024',51,'4.6.12. Deverá possuir funcionalidade de hot swap ou hot plug para os componentes de hardware;').
et_source_item('et_ocs_306_2024',51,'4.6.12').
et_source_location('et_ocs_306_2024',51,pages([28])).
et_specification('et_ocs_306_2024',51,'virtual_tape_storage_solution','documented_item','4.6.12. Deverá possuir funcionalidade de hot swap ou hot plug para os componentes de hardware;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0051','4.6.12','4.6.12. Deverá possuir funcionalidade de hot swap ou hot plug para os componentes de hardware;').
clause_of('c306_2024_et_0051','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0051','et_ocs_306_2024',paragraphs([51])).
et_provenance_page('c306_2024_et_0051','et_ocs_306_2024',pages([28])).
et_source_paragraph('et_ocs_306_2024',52,'4.6.13. Deverá possuir software de gerenciamento do hardware com capacidade de detecção de falhas e geração de alertas;').
et_source_item('et_ocs_306_2024',52,'4.6.13').
et_source_location('et_ocs_306_2024',52,pages([28])).
et_specification('et_ocs_306_2024',52,'virtual_tape_storage_solution','documented_item','4.6.13. Deverá possuir software de gerenciamento do hardware com capacidade de detecção de falhas e geração de alertas;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0052','4.6.13','4.6.13. Deverá possuir software de gerenciamento do hardware com capacidade de detecção de falhas e geração de alertas;').
clause_of('c306_2024_et_0052','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0052','et_ocs_306_2024',paragraphs([52])).
et_provenance_page('c306_2024_et_0052','et_ocs_306_2024',pages([28])).
et_source_paragraph('et_ocs_306_2024',53,'4.6.14. Deverá possuir facilidade de monitoração e gerenciamento remoto por meio de terminal 3270, SSH ou interface web (HTTP/HTTPS);').
et_source_item('et_ocs_306_2024',53,'4.6.14').
et_source_location('et_ocs_306_2024',53,pages([28])).
et_specification('et_ocs_306_2024',53,'virtual_tape_storage_solution','documented_item','4.6.14. Deverá possuir facilidade de monitoração e gerenciamento remoto por meio de terminal 3270, SSH ou interface web (HTTP/HTTPS);').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0053','4.6.14','4.6.14. Deverá possuir facilidade de monitoração e gerenciamento remoto por meio de terminal 3270, SSH ou interface web (HTTP/HTTPS);').
clause_of('c306_2024_et_0053','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0053','et_ocs_306_2024',paragraphs([53])).
et_provenance_page('c306_2024_et_0053','et_ocs_306_2024',pages([28])).
et_source_paragraph('et_ocs_306_2024',54,'4.6.15. Deverá possuir monitoramento proativo que permita a detecção, o isolamento de falhas, o registro em log e a realização de chamadas de suporte remoto ("call home") ao fabricante, automaticamente pelo equipamento, para manutenções preventivas ou corretivas;').
et_source_item('et_ocs_306_2024',54,'4.6.15').
et_source_location('et_ocs_306_2024',54,pages([28])).
et_specification('et_ocs_306_2024',54,'virtual_tape_storage_solution','documented_item','4.6.15. Deverá possuir monitoramento proativo que permita a detecção, o isolamento de falhas, o registro em log e a realização de chamadas de suporte remoto ("call home") ao fabricante, automaticamente pelo equipamento, para manutenções preventivas ou corretivas;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0054','4.6.15','4.6.15. Deverá possuir monitoramento proativo que permita a detecção, o isolamento de falhas, o registro em log e a realização de chamadas de suporte remoto ("call home") ao fabricante, automaticamente pelo equipamento, para manutenções preventivas ou corretivas;').
clause_of('c306_2024_et_0054','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0054','et_ocs_306_2024',paragraphs([54])).
et_provenance_page('c306_2024_et_0054','et_ocs_306_2024',pages([28])).
et_source_paragraph('et_ocs_306_2024',55,'4.6.16. Deverá permitir a atualização de softwares e microcódigo sem a interrupção do funcionamento do subsistema e do acesso aos dados pelo mainframe;').
et_source_item('et_ocs_306_2024',55,'4.6.16').
et_source_location('et_ocs_306_2024',55,pages([28])).
et_specification('et_ocs_306_2024',55,'virtual_tape_storage_solution','documented_item','4.6.16. Deverá permitir a atualização de softwares e microcódigo sem a interrupção do funcionamento do subsistema e do acesso aos dados pelo mainframe;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0055','4.6.16','4.6.16. Deverá permitir a atualização de softwares e microcódigo sem a interrupção do funcionamento do subsistema e do acesso aos dados pelo mainframe;').
clause_of('c306_2024_et_0055','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0055','et_ocs_306_2024',paragraphs([55])).
et_provenance_page('c306_2024_et_0055','et_ocs_306_2024',pages([28])).
et_source_paragraph('et_ocs_306_2024',56,'4.6.17. Deverá observar a restrição do peso do piso elevado dos data centers do BNDES que suportam, no máximo, 1000 kg/m2 (mil quilogramas por metro quadrado).').
et_source_item('et_ocs_306_2024',56,'4.6.17').
et_source_location('et_ocs_306_2024',56,pages([28])).
et_specification('et_ocs_306_2024',56,'virtual_tape_storage_solution','documented_item','4.6.17. Deverá observar a restrição do peso do piso elevado dos data centers do BNDES que suportam, no máximo, 1000 kg/m2 (mil quilogramas por metro quadrado).').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0056','4.6.17','4.6.17. Deverá observar a restrição do peso do piso elevado dos data centers do BNDES que suportam, no máximo, 1000 kg/m2 (mil quilogramas por metro quadrado).').
clause_of('c306_2024_et_0056','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0056','et_ocs_306_2024',paragraphs([56])).
et_provenance_page('c306_2024_et_0056','et_ocs_306_2024',pages([28])).
et_source_paragraph('et_ocs_306_2024',57,'5. SERVIÇO DE INSTALAÇÃO E CONFIGURAÇÃO DO EQUIPAMENTO E DESATIVAÇÃO DO LEGADO').
et_source_item('et_ocs_306_2024',57,'5').
et_source_location('et_ocs_306_2024',57,pages([28])).
et_specification('et_ocs_306_2024',57,'virtual_tape_storage_solution','documented_item','5. SERVIÇO DE INSTALAÇÃO E CONFIGURAÇÃO DO EQUIPAMENTO E DESATIVAÇÃO DO LEGADO').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0057','5','5. SERVIÇO DE INSTALAÇÃO E CONFIGURAÇÃO DO EQUIPAMENTO E DESATIVAÇÃO DO LEGADO').
clause_of('c306_2024_et_0057','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0057','et_ocs_306_2024',paragraphs([57])).
et_provenance_page('c306_2024_et_0057','et_ocs_306_2024',pages([28])).
et_source_paragraph('et_ocs_306_2024',58,'5.1. Após o fornecimento dos componentes de hardware e software, a Contratada deverá realizar a instalação e a configuração da solução de virtualização de mídias magnéticas no data center do BNDES, bem como a desativação do subsistema de virtualização de fitas legado que será descontinuado após a conclusão da instalação e da configuração da solução.').
et_source_item('et_ocs_306_2024',58,'5.1').
et_source_location('et_ocs_306_2024',58,pages([28])).
et_specification('et_ocs_306_2024',58,'virtual_tape_storage_solution','documented_item','5.1. Após o fornecimento dos componentes de hardware e software, a Contratada deverá realizar a instalação e a configuração da solução de virtualização de mídias magnéticas no data center do BNDES, bem como a desativação do subsistema de virtualização de fitas legado que será descontinuado após a conclusão da instalação e da configuração da solução.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0058','5.1','5.1. Após o fornecimento dos componentes de hardware e software, a Contratada deverá realizar a instalação e a configuração da solução de virtualização de mídias magnéticas no data center do BNDES, bem como a desativação do subsistema de virtualização de fitas legado que será descontinuado após a conclusão da instalação e da configuração da solução.').
clause_of('c306_2024_et_0058','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0058','et_ocs_306_2024',paragraphs([58])).
et_provenance_page('c306_2024_et_0058','et_ocs_306_2024',pages([28])).
et_source_paragraph('et_ocs_306_2024',59,'5.2. A Contratada deverá realizar a instalação do subsistema de virtualização de fitas, com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui:').
et_source_item('et_ocs_306_2024',59,'5.2').
et_source_location('et_ocs_306_2024',59,pages([28])).
et_specification('et_ocs_306_2024',59,'virtual_tape_storage_solution','documented_item','5.2. A Contratada deverá realizar a instalação do subsistema de virtualização de fitas, com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0059','5.2','5.2. A Contratada deverá realizar a instalação do subsistema de virtualização de fitas, com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui:').
clause_of('c306_2024_et_0059','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0059','et_ocs_306_2024',paragraphs([59])).
et_provenance_page('c306_2024_et_0059','et_ocs_306_2024',pages([28])).
et_source_paragraph('et_ocs_306_2024',60,'5.2.1. desembalar e levar todos os componentes de hardware para o data center do BNDES;').
et_source_item('et_ocs_306_2024',60,'5.2.1').
et_source_location('et_ocs_306_2024',60,pages([28])).
et_specification('et_ocs_306_2024',60,'virtual_tape_storage_solution','documented_item','5.2.1. desembalar e levar todos os componentes de hardware para o data center do BNDES;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0060','5.2.1','5.2.1. desembalar e levar todos os componentes de hardware para o data center do BNDES;').
clause_of('c306_2024_et_0060','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0060','et_ocs_306_2024',paragraphs([60])).
et_provenance_page('c306_2024_et_0060','et_ocs_306_2024',pages([28])).
et_source_paragraph('et_ocs_306_2024',61,'5.2.2. montar o subsistema no local designado pelo BNDES; e').
et_source_item('et_ocs_306_2024',61,'5.2.2').
et_source_location('et_ocs_306_2024',61,pages([28])).
et_specification('et_ocs_306_2024',61,'virtual_tape_storage_solution','documented_item','5.2.2. montar o subsistema no local designado pelo BNDES; e').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0061','5.2.2','5.2.2. montar o subsistema no local designado pelo BNDES; e').
clause_of('c306_2024_et_0061','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0061','et_ocs_306_2024',paragraphs([61])).
et_provenance_page('c306_2024_et_0061','et_ocs_306_2024',pages([28])).
et_source_paragraph('et_ocs_306_2024',62,'5.2.3. implantar todo o cabeamento necessário à alimentação elétrica do subsistema, bem como à ligação do subsistema com o mainframe e com os equipamentos utilizados para a replicação das fitas (grid).').
et_source_item('et_ocs_306_2024',62,'5.2.3').
et_source_location('et_ocs_306_2024',62,pages([28])).
et_specification('et_ocs_306_2024',62,'virtual_tape_storage_solution','documented_item','5.2.3. implantar todo o cabeamento necessário à alimentação elétrica do subsistema, bem como à ligação do subsistema com o mainframe e com os equipamentos utilizados para a replicação das fitas (grid).').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0062','5.2.3','5.2.3. implantar todo o cabeamento necessário à alimentação elétrica do subsistema, bem como à ligação do subsistema com o mainframe e com os equipamentos utilizados para a replicação das fitas (grid).').
clause_of('c306_2024_et_0062','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0062','et_ocs_306_2024',paragraphs([62])).
et_provenance_page('c306_2024_et_0062','et_ocs_306_2024',pages([28])).
et_source_paragraph('et_ocs_306_2024',63,'5.3. Durante a instalação, a Contratada deverá respeitar as normas e os padrões de leiaute adotados nos data centers do BNDES com vistas a evitar quaisquer impactos aos demais ativos e a preservar a homogeneidade do ambiente.').
et_source_item('et_ocs_306_2024',63,'5.3').
et_source_location('et_ocs_306_2024',63,pages([29])).
et_specification('et_ocs_306_2024',63,'virtual_tape_storage_solution','documented_item','5.3. Durante a instalação, a Contratada deverá respeitar as normas e os padrões de leiaute adotados nos data centers do BNDES com vistas a evitar quaisquer impactos aos demais ativos e a preservar a homogeneidade do ambiente.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0063','5.3','5.3. Durante a instalação, a Contratada deverá respeitar as normas e os padrões de leiaute adotados nos data centers do BNDES com vistas a evitar quaisquer impactos aos demais ativos e a preservar a homogeneidade do ambiente.').
clause_of('c306_2024_et_0063','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0063','et_ocs_306_2024',paragraphs([63])).
et_provenance_page('c306_2024_et_0063','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',64,'5.4. A Contratada deverá realizar a configuração da solução de virtualização de mídias magnéticas, com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui:').
et_source_item('et_ocs_306_2024',64,'5.4').
et_source_location('et_ocs_306_2024',64,pages([29])).
et_specification('et_ocs_306_2024',64,'virtual_tape_storage_solution','documented_item','5.4. A Contratada deverá realizar a configuração da solução de virtualização de mídias magnéticas, com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0064','5.4','5.4. A Contratada deverá realizar a configuração da solução de virtualização de mídias magnéticas, com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui:').
clause_of('c306_2024_et_0064','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0064','et_ocs_306_2024',paragraphs([64])).
et_provenance_page('c306_2024_et_0064','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',65,'5.4.1. viabilizar e parametrizar o acesso do mainframe principal ao subsistema de virtualização de fitas;').
et_source_item('et_ocs_306_2024',65,'5.4.1').
et_source_location('et_ocs_306_2024',65,pages([29])).
et_specification('et_ocs_306_2024',65,'virtual_tape_storage_solution','documented_item','5.4.1. viabilizar e parametrizar o acesso do mainframe principal ao subsistema de virtualização de fitas;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0065','5.4.1','5.4.1. viabilizar e parametrizar o acesso do mainframe principal ao subsistema de virtualização de fitas;').
clause_of('c306_2024_et_0065','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0065','et_ocs_306_2024',paragraphs([65])).
et_provenance_page('c306_2024_et_0065','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',66,'5.4.2. substituição do subsistema de virtualização de fitas atualmente em uso no BNDES, sem perda de dados, considerando que:').
et_source_item('et_ocs_306_2024',66,'5.4.2').
et_source_location('et_ocs_306_2024',66,pages([29])).
et_specification('et_ocs_306_2024',66,'virtual_tape_storage_solution','documented_item','5.4.2. substituição do subsistema de virtualização de fitas atualmente em uso no BNDES, sem perda de dados, considerando que:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0066','5.4.2','5.4.2. substituição do subsistema de virtualização de fitas atualmente em uso no BNDES, sem perda de dados, considerando que:').
clause_of('c306_2024_et_0066','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0066','et_ocs_306_2024',paragraphs([66])).
et_provenance_page('c306_2024_et_0066','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',67,'5.4.2.1. O equipamento atual não tem conexão com biblioteca de fitas;').
et_source_item('et_ocs_306_2024',67,'5.4.2.1').
et_source_location('et_ocs_306_2024',67,pages([29])).
et_specification('et_ocs_306_2024',67,'virtual_tape_storage_solution','documented_item','5.4.2.1. O equipamento atual não tem conexão com biblioteca de fitas;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0067','5.4.2.1','5.4.2.1. O equipamento atual não tem conexão com biblioteca de fitas;').
clause_of('c306_2024_et_0067','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0067','et_ocs_306_2024',paragraphs([67])).
et_provenance_page('c306_2024_et_0067','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',68,'5.4.2.2. Existem cerca de 31.000 fitas virtuais em uso, que ocupam 42 Tb no total.').
et_source_item('et_ocs_306_2024',68,'5.4.2.2').
et_source_location('et_ocs_306_2024',68,pages([29])).
et_specification('et_ocs_306_2024',68,'virtual_tape_storage_solution','documented_item','5.4.2.2. Existem cerca de 31.000 fitas virtuais em uso, que ocupam 42 Tb no total.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0068','5.4.2.2','5.4.2.2. Existem cerca de 31.000 fitas virtuais em uso, que ocupam 42 Tb no total.').
clause_of('c306_2024_et_0068','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0068','et_ocs_306_2024',paragraphs([68])).
et_provenance_page('c306_2024_et_0068','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',69,'5.4.3. viabilizar a monitoração do subsistema de virtualização de fitas; e').
et_source_item('et_ocs_306_2024',69,'5.4.3').
et_source_location('et_ocs_306_2024',69,pages([29])).
et_specification('et_ocs_306_2024',69,'virtual_tape_storage_solution','documented_item','5.4.3. viabilizar a monitoração do subsistema de virtualização de fitas; e').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0069','5.4.3','5.4.3. viabilizar a monitoração do subsistema de virtualização de fitas; e').
clause_of('c306_2024_et_0069','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0069','et_ocs_306_2024',paragraphs([69])).
et_provenance_page('c306_2024_et_0069','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',70,'5.4.4. disponibilizar todos os recursos e todas as funcionalidades necessários ao pleno atendimento dos requisitos estabelecidos neste Anexo.').
et_source_item('et_ocs_306_2024',70,'5.4.4').
et_source_location('et_ocs_306_2024',70,pages([29])).
et_specification('et_ocs_306_2024',70,'virtual_tape_storage_solution','documented_item','5.4.4. disponibilizar todos os recursos e todas as funcionalidades necessários ao pleno atendimento dos requisitos estabelecidos neste Anexo.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0070','5.4.4','5.4.4. disponibilizar todos os recursos e todas as funcionalidades necessários ao pleno atendimento dos requisitos estabelecidos neste Anexo.').
clause_of('c306_2024_et_0070','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0070','et_ocs_306_2024',paragraphs([70])).
et_provenance_page('c306_2024_et_0070','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',71,'5.5. A Contratada deverá realizar a instalação e a configuração da solução em dias úteis, no horário compreendido entre 10:00 e 18:00.').
et_source_item('et_ocs_306_2024',71,'5.5').
et_source_location('et_ocs_306_2024',71,pages([29])).
et_specification('et_ocs_306_2024',71,'virtual_tape_storage_solution','documented_item','5.5. A Contratada deverá realizar a instalação e a configuração da solução em dias úteis, no horário compreendido entre 10:00 e 18:00.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0071','5.5','5.5. A Contratada deverá realizar a instalação e a configuração da solução em dias úteis, no horário compreendido entre 10:00 e 18:00.').
clause_of('c306_2024_et_0071','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0071','et_ocs_306_2024',paragraphs([71])).
et_provenance_page('c306_2024_et_0071','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',72,'5.5.1. A realização de quaisquer atividades relacionadas à instalação ou à configuração em dias ou horários distintos daqueles previstos no item anterior estará sujeita à anuência prévia do BNDES.').
et_source_item('et_ocs_306_2024',72,'5.5.1').
et_source_location('et_ocs_306_2024',72,pages([29])).
et_specification('et_ocs_306_2024',72,'virtual_tape_storage_solution','documented_item','5.5.1. A realização de quaisquer atividades relacionadas à instalação ou à configuração em dias ou horários distintos daqueles previstos no item anterior estará sujeita à anuência prévia do BNDES.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0072','5.5.1','5.5.1. A realização de quaisquer atividades relacionadas à instalação ou à configuração em dias ou horários distintos daqueles previstos no item anterior estará sujeita à anuência prévia do BNDES.').
clause_of('c306_2024_et_0072','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0072','et_ocs_306_2024',paragraphs([72])).
et_provenance_page('c306_2024_et_0072','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',73,'5.6. Após a conclusão da instalação e da configuração, a Contratada deverá entregar documentação que descreva as características técnicas da instalação e da configuração da solução do BNDES. A documentação deve, minimamente, contemplar os pontos listados a seguir:').
et_source_item('et_ocs_306_2024',73,'5.6').
et_source_location('et_ocs_306_2024',73,pages([29])).
et_specification('et_ocs_306_2024',73,'virtual_tape_storage_solution','documented_item','5.6. Após a conclusão da instalação e da configuração, a Contratada deverá entregar documentação que descreva as características técnicas da instalação e da configuração da solução do BNDES. A documentação deve, minimamente, contemplar os pontos listados a seguir:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0073','5.6','5.6. Após a conclusão da instalação e da configuração, a Contratada deverá entregar documentação que descreva as características técnicas da instalação e da configuração da solução do BNDES. A documentação deve, minimamente, contemplar os pontos listados a seguir:').
clause_of('c306_2024_et_0073','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0073','et_ocs_306_2024',paragraphs([73])).
et_provenance_page('c306_2024_et_0073','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',74,'5.6.1. Descrição das configurações realizadas no subsistema de virtualização de fitas e no mainframe;').
et_source_item('et_ocs_306_2024',74,'5.6.1').
et_source_location('et_ocs_306_2024',74,pages([29])).
et_specification('et_ocs_306_2024',74,'virtual_tape_storage_solution','documented_item','5.6.1. Descrição das configurações realizadas no subsistema de virtualização de fitas e no mainframe;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0074','5.6.1','5.6.1. Descrição das configurações realizadas no subsistema de virtualização de fitas e no mainframe;').
clause_of('c306_2024_et_0074','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0074','et_ocs_306_2024',paragraphs([74])).
et_provenance_page('c306_2024_et_0074','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',75,'5.6.2. Descrição dos parâmetros de monitoração e acionamento remoto do suporte configurados no subsistema de virtualização de fitas;').
et_source_item('et_ocs_306_2024',75,'5.6.2').
et_source_location('et_ocs_306_2024',75,pages([29])).
et_specification('et_ocs_306_2024',75,'virtual_tape_storage_solution','documented_item','5.6.2. Descrição dos parâmetros de monitoração e acionamento remoto do suporte configurados no subsistema de virtualização de fitas;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0075','5.6.2','5.6.2. Descrição dos parâmetros de monitoração e acionamento remoto do suporte configurados no subsistema de virtualização de fitas;').
clause_of('c306_2024_et_0075','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0075','et_ocs_306_2024',paragraphs([75])).
et_provenance_page('c306_2024_et_0075','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',76,'5.6.3. Descrição dos principais componentes da solução e, quando aplicável, suas respectivas versões;').
et_source_item('et_ocs_306_2024',76,'5.6.3').
et_source_location('et_ocs_306_2024',76,pages([29])).
et_specification('et_ocs_306_2024',76,'virtual_tape_storage_solution','documented_item','5.6.3. Descrição dos principais componentes da solução e, quando aplicável, suas respectivas versões;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0076','5.6.3','5.6.3. Descrição dos principais componentes da solução e, quando aplicável, suas respectivas versões;').
clause_of('c306_2024_et_0076','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0076','et_ocs_306_2024',paragraphs([76])).
et_provenance_page('c306_2024_et_0076','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',77,'5.6.4. Diagrama de topologia que ilustre as ligações físicas do subsistema de virtualização de fitas.').
et_source_item('et_ocs_306_2024',77,'5.6.4').
et_source_location('et_ocs_306_2024',77,pages([29])).
et_specification('et_ocs_306_2024',77,'virtual_tape_storage_solution','documented_item','5.6.4. Diagrama de topologia que ilustre as ligações físicas do subsistema de virtualização de fitas.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0077','5.6.4','5.6.4. Diagrama de topologia que ilustre as ligações físicas do subsistema de virtualização de fitas.').
clause_of('c306_2024_et_0077','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0077','et_ocs_306_2024',paragraphs([77])).
et_provenance_page('c306_2024_et_0077','et_ocs_306_2024',pages([29])).
et_source_paragraph('et_ocs_306_2024',78,'5.7. Após a conclusão da instalação e da configuração, a Contratada deverá, após anuência do BNDES, realizar a desativação do subsistema legado de virtualização de fitas (modelo IBM TS7760) que será substituído pela solução, o que inclui:').
et_source_item('et_ocs_306_2024',78,'5.7').
et_source_location('et_ocs_306_2024',78,pages([30])).
et_specification('et_ocs_306_2024',78,'virtual_tape_storage_solution','documented_item','5.7. Após a conclusão da instalação e da configuração, a Contratada deverá, após anuência do BNDES, realizar a desativação do subsistema legado de virtualização de fitas (modelo IBM TS7760) que será substituído pela solução, o que inclui:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0078','5.7','5.7. Após a conclusão da instalação e da configuração, a Contratada deverá, após anuência do BNDES, realizar a desativação do subsistema legado de virtualização de fitas (modelo IBM TS7760) que será substituído pela solução, o que inclui:').
clause_of('c306_2024_et_0078','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0078','et_ocs_306_2024',paragraphs([78])).
et_provenance_page('c306_2024_et_0078','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',79,'5.7.1. remover todos os dados armazenados no subsistema legado de virtualização de fitas (usando feature codes de “cleanup” e “remove from cluster” no TS7760) e certificar com o fabricante que a remoção foi bem- sucedida;').
et_source_item('et_ocs_306_2024',79,'5.7.1').
et_source_location('et_ocs_306_2024',79,pages([30])).
et_specification('et_ocs_306_2024',79,'virtual_tape_storage_solution','documented_item','5.7.1. remover todos os dados armazenados no subsistema legado de virtualização de fitas (usando feature codes de “cleanup” e “remove from cluster” no TS7760) e certificar com o fabricante que a remoção foi bem- sucedida;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0079','5.7.1','5.7.1. remover todos os dados armazenados no subsistema legado de virtualização de fitas (usando feature codes de “cleanup” e “remove from cluster” no TS7760) e certificar com o fabricante que a remoção foi bem- sucedida;').
clause_of('c306_2024_et_0079','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0079','et_ocs_306_2024',paragraphs([79])).
et_provenance_page('c306_2024_et_0079','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',80,'5.7.2. desmontar o subsistema legado de virtualização de fitas; e').
et_source_item('et_ocs_306_2024',80,'5.7.2').
et_source_location('et_ocs_306_2024',80,pages([30])).
et_specification('et_ocs_306_2024',80,'virtual_tape_storage_solution','documented_item','5.7.2. desmontar o subsistema legado de virtualização de fitas; e').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0080','5.7.2','5.7.2. desmontar o subsistema legado de virtualização de fitas; e').
clause_of('c306_2024_et_0080','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0080','et_ocs_306_2024',paragraphs([80])).
et_provenance_page('c306_2024_et_0080','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',81,'5.7.3. retirar do data center do BNDES os componentes do subsistema legado de virtualização de fitas para armazenamento no mesmo endereço, a ser informado oportunamente pelo BNDES.').
et_source_item('et_ocs_306_2024',81,'5.7.3').
et_source_location('et_ocs_306_2024',81,pages([30])).
et_specification('et_ocs_306_2024',81,'virtual_tape_storage_solution','documented_item','5.7.3. retirar do data center do BNDES os componentes do subsistema legado de virtualização de fitas para armazenamento no mesmo endereço, a ser informado oportunamente pelo BNDES.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0081','5.7.3','5.7.3. retirar do data center do BNDES os componentes do subsistema legado de virtualização de fitas para armazenamento no mesmo endereço, a ser informado oportunamente pelo BNDES.').
clause_of('c306_2024_et_0081','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0081','et_ocs_306_2024',paragraphs([81])).
et_provenance_page('c306_2024_et_0081','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',82,'6. TREINAMENTO').
et_source_item('et_ocs_306_2024',82,'6').
et_source_location('et_ocs_306_2024',82,pages([30])).
et_specification('et_ocs_306_2024',82,'virtual_tape_storage_solution','documented_item','6. TREINAMENTO').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0082','6','6. TREINAMENTO').
clause_of('c306_2024_et_0082','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0082','et_ocs_306_2024',paragraphs([82])).
et_provenance_page('c306_2024_et_0082','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',83,'6.1. Após a conclusão da instalação do equipamento, a Contratada deverá ministrar treinamento, para colaboradores do BNDES, voltado à operação e à administração da solução de virtualização de mídias magnéticas.').
et_source_item('et_ocs_306_2024',83,'6.1').
et_source_location('et_ocs_306_2024',83,pages([30])).
et_specification('et_ocs_306_2024',83,'virtual_tape_storage_solution','documented_item','6.1. Após a conclusão da instalação do equipamento, a Contratada deverá ministrar treinamento, para colaboradores do BNDES, voltado à operação e à administração da solução de virtualização de mídias magnéticas.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0083','6.1','6.1. Após a conclusão da instalação do equipamento, a Contratada deverá ministrar treinamento, para colaboradores do BNDES, voltado à operação e à administração da solução de virtualização de mídias magnéticas.').
clause_of('c306_2024_et_0083','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0083','et_ocs_306_2024',paragraphs([83])).
et_provenance_page('c306_2024_et_0083','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',84,'6.2. O treinamento será ministrado de maneira remota, em dias úteis, em horário compreendido entre as 9:00 e as 18:00.').
et_source_item('et_ocs_306_2024',84,'6.2').
et_source_location('et_ocs_306_2024',84,pages([30])).
et_specification('et_ocs_306_2024',84,'virtual_tape_storage_solution','documented_item','6.2. O treinamento será ministrado de maneira remota, em dias úteis, em horário compreendido entre as 9:00 e as 18:00.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0084','6.2','6.2. O treinamento será ministrado de maneira remota, em dias úteis, em horário compreendido entre as 9:00 e as 18:00.').
clause_of('c306_2024_et_0084','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0084','et_ocs_306_2024',paragraphs([84])).
et_provenance_page('c306_2024_et_0084','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',85,'6.3. O treinamento deverá terá uma carga horária total de 20 (vinte) horas que, a critério do BNDES, poderá ser distribuída em 5 (cinco) dias com 4 (quatro) horas diárias.').
et_source_item('et_ocs_306_2024',85,'6.3').
et_source_location('et_ocs_306_2024',85,pages([30])).
et_specification('et_ocs_306_2024',85,'virtual_tape_storage_solution','documented_item','6.3. O treinamento deverá terá uma carga horária total de 20 (vinte) horas que, a critério do BNDES, poderá ser distribuída em 5 (cinco) dias com 4 (quatro) horas diárias.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0085','6.3','6.3. O treinamento deverá terá uma carga horária total de 20 (vinte) horas que, a critério do BNDES, poderá ser distribuída em 5 (cinco) dias com 4 (quatro) horas diárias.').
clause_of('c306_2024_et_0085','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0085','et_ocs_306_2024',paragraphs([85])).
et_provenance_page('c306_2024_et_0085','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',86,'6.4. O horário da turma do treinamento será determinado pelo BNDES.').
et_source_item('et_ocs_306_2024',86,'6.4').
et_source_location('et_ocs_306_2024',86,pages([30])).
et_specification('et_ocs_306_2024',86,'virtual_tape_storage_solution','documented_item','6.4. O horário da turma do treinamento será determinado pelo BNDES.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0086','6.4','6.4. O horário da turma do treinamento será determinado pelo BNDES.').
clause_of('c306_2024_et_0086','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0086','et_ocs_306_2024',paragraphs([86])).
et_provenance_page('c306_2024_et_0086','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',87,'6.5. A turma do treinamento será composta por até 10 (dez) colaboradores do BNDES.').
et_source_item('et_ocs_306_2024',87,'6.5').
et_source_location('et_ocs_306_2024',87,pages([30])).
et_specification('et_ocs_306_2024',87,'virtual_tape_storage_solution','documented_item','6.5. A turma do treinamento será composta por até 10 (dez) colaboradores do BNDES.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0087','6.5','6.5. A turma do treinamento será composta por até 10 (dez) colaboradores do BNDES.').
clause_of('c306_2024_et_0087','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0087','et_ocs_306_2024',paragraphs([87])).
et_provenance_page('c306_2024_et_0087','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',88,'6.6. O treinamento deverá abordar, no mínimo, os seguintes tópicos:').
et_source_item('et_ocs_306_2024',88,'6.6').
et_source_location('et_ocs_306_2024',88,pages([30])).
et_specification('et_ocs_306_2024',88,'virtual_tape_storage_solution','documented_item','6.6. O treinamento deverá abordar, no mínimo, os seguintes tópicos:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0088','6.6','6.6. O treinamento deverá abordar, no mínimo, os seguintes tópicos:').
clause_of('c306_2024_et_0088','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0088','et_ocs_306_2024',paragraphs([88])).
et_provenance_page('c306_2024_et_0088','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',89,'6.6.1. arquitetura e principais características do subsistema de virtualização de fitas;').
et_source_item('et_ocs_306_2024',89,'6.6.1').
et_source_location('et_ocs_306_2024',89,pages([30])).
et_specification('et_ocs_306_2024',89,'virtual_tape_storage_solution','documented_item','6.6.1. arquitetura e principais características do subsistema de virtualização de fitas;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0089','6.6.1','6.6.1. arquitetura e principais características do subsistema de virtualização de fitas;').
clause_of('c306_2024_et_0089','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0089','et_ocs_306_2024',paragraphs([89])).
et_provenance_page('c306_2024_et_0089','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',90,'6.6.2. características da replicação de dados entre subsistemas de virtualização de fitas (grid);').
et_source_item('et_ocs_306_2024',90,'6.6.2').
et_source_location('et_ocs_306_2024',90,pages([30])).
et_specification('et_ocs_306_2024',90,'virtual_tape_storage_solution','documented_item','6.6.2. características da replicação de dados entre subsistemas de virtualização de fitas (grid);').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0090','6.6.2','6.6.2. características da replicação de dados entre subsistemas de virtualização de fitas (grid);').
clause_of('c306_2024_et_0090','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0090','et_ocs_306_2024',paragraphs([90])).
et_provenance_page('c306_2024_et_0090','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',91,'6.6.3. configurações de canais e softwares do mainframe;').
et_source_item('et_ocs_306_2024',91,'6.6.3').
et_source_location('et_ocs_306_2024',91,pages([30])).
et_specification('et_ocs_306_2024',91,'virtual_tape_storage_solution','documented_item','6.6.3. configurações de canais e softwares do mainframe;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0091','6.6.3','6.6.3. configurações de canais e softwares do mainframe;').
clause_of('c306_2024_et_0091','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0091','et_ocs_306_2024',paragraphs([91])).
et_provenance_page('c306_2024_et_0091','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',92,'6.6.4. realização de atividades típicas de operação;').
et_source_item('et_ocs_306_2024',92,'6.6.4').
et_source_location('et_ocs_306_2024',92,pages([30])).
et_specification('et_ocs_306_2024',92,'virtual_tape_storage_solution','documented_item','6.6.4. realização de atividades típicas de operação;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0092','6.6.4','6.6.4. realização de atividades típicas de operação;').
clause_of('c306_2024_et_0092','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0092','et_ocs_306_2024',paragraphs([92])).
et_provenance_page('c306_2024_et_0092','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',93,'6.6.5. monitoração do funcionamento da solução;').
et_source_item('et_ocs_306_2024',93,'6.6.5').
et_source_location('et_ocs_306_2024',93,pages([30])).
et_specification('et_ocs_306_2024',93,'virtual_tape_storage_solution','documented_item','6.6.5. monitoração do funcionamento da solução;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0093','6.6.5','6.6.5. monitoração do funcionamento da solução;').
clause_of('c306_2024_et_0093','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0093','et_ocs_306_2024',paragraphs([93])).
et_provenance_page('c306_2024_et_0093','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',94,'6.6.6. diagnóstico e resolução de problemas típicos;').
et_source_item('et_ocs_306_2024',94,'6.6.6').
et_source_location('et_ocs_306_2024',94,pages([30])).
et_specification('et_ocs_306_2024',94,'virtual_tape_storage_solution','documented_item','6.6.6. diagnóstico e resolução de problemas típicos;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0094','6.6.6','6.6.6. diagnóstico e resolução de problemas típicos;').
clause_of('c306_2024_et_0094','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0094','et_ocs_306_2024',paragraphs([94])).
et_provenance_page('c306_2024_et_0094','et_ocs_306_2024',pages([30])).
et_source_paragraph('et_ocs_306_2024',95,'6.6.7. Utilização da interface de administração web (Management Interface); e').
et_source_item('et_ocs_306_2024',95,'6.6.7').
et_source_location('et_ocs_306_2024',95,pages([31])).
et_specification('et_ocs_306_2024',95,'virtual_tape_storage_solution','documented_item','6.6.7. Utilização da interface de administração web (Management Interface); e').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0095','6.6.7','6.6.7. Utilização da interface de administração web (Management Interface); e').
clause_of('c306_2024_et_0095','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0095','et_ocs_306_2024',paragraphs([95])).
et_provenance_page('c306_2024_et_0095','et_ocs_306_2024',pages([31])).
et_source_paragraph('et_ocs_306_2024',96,'6.6.8. Uso dos utilitários IBM Hydra Bulk Volume Information Retrieval (BVIR) e Copy Export.').
et_source_item('et_ocs_306_2024',96,'6.6.8').
et_source_location('et_ocs_306_2024',96,pages([31])).
et_specification('et_ocs_306_2024',96,'virtual_tape_storage_solution','documented_item','6.6.8. Uso dos utilitários IBM Hydra Bulk Volume Information Retrieval (BVIR) e Copy Export.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0096','6.6.8','6.6.8. Uso dos utilitários IBM Hydra Bulk Volume Information Retrieval (BVIR) e Copy Export.').
clause_of('c306_2024_et_0096','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0096','et_ocs_306_2024',paragraphs([96])).
et_provenance_page('c306_2024_et_0096','et_ocs_306_2024',pages([31])).
et_source_paragraph('et_ocs_306_2024',97,'6.7. A Contratada será responsável por preparar e fornecer todo o material necessário à realização do treinamento (como apresentações, apostilas etc.).').
et_source_item('et_ocs_306_2024',97,'6.7').
et_source_location('et_ocs_306_2024',97,pages([31])).
et_specification('et_ocs_306_2024',97,'virtual_tape_storage_solution','documented_item','6.7. A Contratada será responsável por preparar e fornecer todo o material necessário à realização do treinamento (como apresentações, apostilas etc.).').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0097','6.7','6.7. A Contratada será responsável por preparar e fornecer todo o material necessário à realização do treinamento (como apresentações, apostilas etc.).').
clause_of('c306_2024_et_0097','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0097','et_ocs_306_2024',paragraphs([97])).
et_provenance_page('c306_2024_et_0097','et_ocs_306_2024',pages([31])).
et_source_paragraph('et_ocs_306_2024',98,'6.8. É permitida a subcontratação do serviço de treinamento.').
et_source_item('et_ocs_306_2024',98,'6.8').
et_source_location('et_ocs_306_2024',98,pages([31])).
et_specification('et_ocs_306_2024',98,'virtual_tape_storage_solution','documented_item','6.8. É permitida a subcontratação do serviço de treinamento.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0098','6.8','6.8. É permitida a subcontratação do serviço de treinamento.').
clause_of('c306_2024_et_0098','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0098','et_ocs_306_2024',paragraphs([98])).
et_provenance_page('c306_2024_et_0098','et_ocs_306_2024',pages([31])).
et_source_paragraph('et_ocs_306_2024',99,'7. ASSISTÊNCIA TÉCNICA').
et_source_item('et_ocs_306_2024',99,'7').
et_source_location('et_ocs_306_2024',99,pages([31])).
et_specification('et_ocs_306_2024',99,'virtual_tape_storage_solution','documented_item','7. ASSISTÊNCIA TÉCNICA').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0099','7','7. ASSISTÊNCIA TÉCNICA').
clause_of('c306_2024_et_0099','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0099','et_ocs_306_2024',paragraphs([99])).
et_provenance_page('c306_2024_et_0099','et_ocs_306_2024',pages([31])).
et_source_paragraph('et_ocs_306_2024',100,'7.1. A Contratada deverá prestar serviço de assistência técnica à solução de virtualização de mídias magnéticas.').
et_source_item('et_ocs_306_2024',100,'7.1').
et_source_location('et_ocs_306_2024',100,pages([31])).
et_specification('et_ocs_306_2024',100,'virtual_tape_storage_solution','documented_item','7.1. A Contratada deverá prestar serviço de assistência técnica à solução de virtualização de mídias magnéticas.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0100','7.1','7.1. A Contratada deverá prestar serviço de assistência técnica à solução de virtualização de mídias magnéticas.').
clause_of('c306_2024_et_0100','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0100','et_ocs_306_2024',paragraphs([100])).
et_provenance_page('c306_2024_et_0100','et_ocs_306_2024',pages([31])).
et_source_paragraph('et_ocs_306_2024',101,'7.2. A prestação do serviço de assistência técnica se iniciará a partir da emissão do TRD do serviço de instalação e configuração e vigerá pelo prazo de 60 (sessenta) meses.').
et_source_item('et_ocs_306_2024',101,'7.2').
et_source_location('et_ocs_306_2024',101,pages([31])).
et_specification('et_ocs_306_2024',101,'virtual_tape_storage_solution','documented_item','7.2. A prestação do serviço de assistência técnica se iniciará a partir da emissão do TRD do serviço de instalação e configuração e vigerá pelo prazo de 60 (sessenta) meses.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0101','7.2','7.2. A prestação do serviço de assistência técnica se iniciará a partir da emissão do TRD do serviço de instalação e configuração e vigerá pelo prazo de 60 (sessenta) meses.').
clause_of('c306_2024_et_0101','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0101','et_ocs_306_2024',paragraphs([101])).
et_provenance_page('c306_2024_et_0101','et_ocs_306_2024',pages([31])).
et_source_paragraph('et_ocs_306_2024',102,'7.3. Durante o prazo de prestação do serviço, todos os eventuais erros ou falhas identificados como decorrentes do funcionamento do subsistema devem ser corrigidos pela Contratada sem ônus adicionais para o BNDES.').
et_source_item('et_ocs_306_2024',102,'7.3').
et_source_location('et_ocs_306_2024',102,pages([31])).
et_specification('et_ocs_306_2024',102,'virtual_tape_storage_solution','documented_item','7.3. Durante o prazo de prestação do serviço, todos os eventuais erros ou falhas identificados como decorrentes do funcionamento do subsistema devem ser corrigidos pela Contratada sem ônus adicionais para o BNDES.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0102','7.3','7.3. Durante o prazo de prestação do serviço, todos os eventuais erros ou falhas identificados como decorrentes do funcionamento do subsistema devem ser corrigidos pela Contratada sem ônus adicionais para o BNDES.').
clause_of('c306_2024_et_0102','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0102','et_ocs_306_2024',paragraphs([102])).
et_provenance_page('c306_2024_et_0102','et_ocs_306_2024',pages([31])).
et_source_paragraph('et_ocs_306_2024',103,'7.4. A Contratada deverá garantir o fornecimento de novas versões e correções para os itens de software pelo período de prestação do serviço.').
et_source_item('et_ocs_306_2024',103,'7.4').
et_source_location('et_ocs_306_2024',103,pages([31])).
et_specification('et_ocs_306_2024',103,'virtual_tape_storage_solution','documented_item','7.4. A Contratada deverá garantir o fornecimento de novas versões e correções para os itens de software pelo período de prestação do serviço.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0103','7.4','7.4. A Contratada deverá garantir o fornecimento de novas versões e correções para os itens de software pelo período de prestação do serviço.').
clause_of('c306_2024_et_0103','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0103','et_ocs_306_2024',paragraphs([103])).
et_provenance_page('c306_2024_et_0103','et_ocs_306_2024',pages([31])).
et_source_paragraph('et_ocs_306_2024',104,'7.4.1. Os itens de software mencionados ao longo desta seção se referem aos componentes de software integrados aos componentes de hardware, como BIOS, firmwares, drivers, utilitários e afins do equipamento.').
et_source_item('et_ocs_306_2024',104,'7.4.1').
et_source_location('et_ocs_306_2024',104,pages([31])).
et_specification('et_ocs_306_2024',104,'virtual_tape_storage_solution','documented_item','7.4.1. Os itens de software mencionados ao longo desta seção se referem aos componentes de software integrados aos componentes de hardware, como BIOS, firmwares, drivers, utilitários e afins do equipamento.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0104','7.4.1','7.4.1. Os itens de software mencionados ao longo desta seção se referem aos componentes de software integrados aos componentes de hardware, como BIOS, firmwares, drivers, utilitários e afins do equipamento.').
clause_of('c306_2024_et_0104','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0104','et_ocs_306_2024',paragraphs([104])).
et_provenance_page('c306_2024_et_0104','et_ocs_306_2024',pages([31])).
et_source_paragraph('et_ocs_306_2024',105,'7.4.2. Os itens de software incluídos serão garantidos na totalidade de seu funcionamento durante o período de prestação do serviço, também em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados.').
et_source_item('et_ocs_306_2024',105,'7.4.2').
et_source_location('et_ocs_306_2024',105,pages([31])).
et_specification('et_ocs_306_2024',105,'virtual_tape_storage_solution','documented_item','7.4.2. Os itens de software incluídos serão garantidos na totalidade de seu funcionamento durante o período de prestação do serviço, também em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0105','7.4.2','7.4.2. Os itens de software incluídos serão garantidos na totalidade de seu funcionamento durante o período de prestação do serviço, também em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados.').
clause_of('c306_2024_et_0105','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0105','et_ocs_306_2024',paragraphs([105])).
et_provenance_page('c306_2024_et_0105','et_ocs_306_2024',pages([31])).
et_source_paragraph('et_ocs_306_2024',106,'7.4.3. Mediante solicitação do BNDES, deverão ser fornecidas e instaladas atualizações, correções e novas versões tão logo estas se tornem disponíveis.').
et_source_item('et_ocs_306_2024',106,'7.4.3').
et_source_location('et_ocs_306_2024',106,pages([31])).
et_specification('et_ocs_306_2024',106,'virtual_tape_storage_solution','documented_item','7.4.3. Mediante solicitação do BNDES, deverão ser fornecidas e instaladas atualizações, correções e novas versões tão logo estas se tornem disponíveis.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0106','7.4.3','7.4.3. Mediante solicitação do BNDES, deverão ser fornecidas e instaladas atualizações, correções e novas versões tão logo estas se tornem disponíveis.').
clause_of('c306_2024_et_0106','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0106','et_ocs_306_2024',paragraphs([106])).
et_provenance_page('c306_2024_et_0106','et_ocs_306_2024',pages([31])).
et_source_paragraph('et_ocs_306_2024',107,'7.4.3.1. Caberá ao BNDES a decisão por migrar ou permanecer em determinada versão (release) de software.').
et_source_item('et_ocs_306_2024',107,'7.4.3.1').
et_source_location('et_ocs_306_2024',107,pages([31])).
et_specification('et_ocs_306_2024',107,'virtual_tape_storage_solution','documented_item','7.4.3.1. Caberá ao BNDES a decisão por migrar ou permanecer em determinada versão (release) de software.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0107','7.4.3.1','7.4.3.1. Caberá ao BNDES a decisão por migrar ou permanecer em determinada versão (release) de software.').
clause_of('c306_2024_et_0107','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0107','et_ocs_306_2024',paragraphs([107])).
et_provenance_page('c306_2024_et_0107','et_ocs_306_2024',pages([31])).
et_source_paragraph('et_ocs_306_2024',108,'7.4.3.2. Não existindo manuais em português do Brasil, serão aceitos, alternativamente, manuais em inglês.').
et_source_item('et_ocs_306_2024',108,'7.4.3.2').
et_source_location('et_ocs_306_2024',108,pages([31])).
et_specification('et_ocs_306_2024',108,'virtual_tape_storage_solution','documented_item','7.4.3.2. Não existindo manuais em português do Brasil, serão aceitos, alternativamente, manuais em inglês.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0108','7.4.3.2','7.4.3.2. Não existindo manuais em português do Brasil, serão aceitos, alternativamente, manuais em inglês.').
clause_of('c306_2024_et_0108','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0108','et_ocs_306_2024',paragraphs([108])).
et_provenance_page('c306_2024_et_0108','et_ocs_306_2024',pages([31])).
et_source_paragraph('et_ocs_306_2024',109,'7.4.3.3. O BNDES deverá ser comunicado a cada lançamento de atualização de correção dos produtos.').
et_source_item('et_ocs_306_2024',109,'7.4.3.3').
et_source_location('et_ocs_306_2024',109,pages([32])).
et_specification('et_ocs_306_2024',109,'virtual_tape_storage_solution','documented_item','7.4.3.3. O BNDES deverá ser comunicado a cada lançamento de atualização de correção dos produtos.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0109','7.4.3.3','7.4.3.3. O BNDES deverá ser comunicado a cada lançamento de atualização de correção dos produtos.').
clause_of('c306_2024_et_0109','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0109','et_ocs_306_2024',paragraphs([109])).
et_provenance_page('c306_2024_et_0109','et_ocs_306_2024',pages([32])).
et_source_paragraph('et_ocs_306_2024',110,'7.4.4. Itens de software, como microcódigo, firmware, drivers e ferramentas de administração, deverão ser mantidos atualizados com correções e/ou novas versões, de modo a preservar a disponibilidade, compatibilidade e funcionalidades do equipamento.').
et_source_item('et_ocs_306_2024',110,'7.4.4').
et_source_location('et_ocs_306_2024',110,pages([32])).
et_specification('et_ocs_306_2024',110,'virtual_tape_storage_solution','documented_item','7.4.4. Itens de software, como microcódigo, firmware, drivers e ferramentas de administração, deverão ser mantidos atualizados com correções e/ou novas versões, de modo a preservar a disponibilidade, compatibilidade e funcionalidades do equipamento.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0110','7.4.4','7.4.4. Itens de software, como microcódigo, firmware, drivers e ferramentas de administração, deverão ser mantidos atualizados com correções e/ou novas versões, de modo a preservar a disponibilidade, compatibilidade e funcionalidades do equipamento.').
clause_of('c306_2024_et_0110','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0110','et_ocs_306_2024',paragraphs([110])).
et_provenance_page('c306_2024_et_0110','et_ocs_306_2024',pages([32])).
et_source_paragraph('et_ocs_306_2024',111,'7.4.5. Ao final do período de prestação do serviço, o BNDES deverá ter as licenças de uso dos softwares por tempo indeterminado, na última versão disponível na ocasião.').
et_source_item('et_ocs_306_2024',111,'7.4.5').
et_source_location('et_ocs_306_2024',111,pages([32])).
et_specification('et_ocs_306_2024',111,'virtual_tape_storage_solution','documented_item','7.4.5. Ao final do período de prestação do serviço, o BNDES deverá ter as licenças de uso dos softwares por tempo indeterminado, na última versão disponível na ocasião.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0111','7.4.5','7.4.5. Ao final do período de prestação do serviço, o BNDES deverá ter as licenças de uso dos softwares por tempo indeterminado, na última versão disponível na ocasião.').
clause_of('c306_2024_et_0111','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0111','et_ocs_306_2024',paragraphs([111])).
et_provenance_page('c306_2024_et_0111','et_ocs_306_2024',pages([32])).
et_source_paragraph('et_ocs_306_2024',112,'7.5. A Contratada deverá designar um profissional responsável pelo acompanhamento das solicitações de assistência técnica abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos enviados pela Contratada, que forem responsáveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados.').
et_source_item('et_ocs_306_2024',112,'7.5').
et_source_location('et_ocs_306_2024',112,pages([32])).
et_specification('et_ocs_306_2024',112,'virtual_tape_storage_solution','documented_item','7.5. A Contratada deverá designar um profissional responsável pelo acompanhamento das solicitações de assistência técnica abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos enviados pela Contratada, que forem responsáveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0112','7.5','7.5. A Contratada deverá designar um profissional responsável pelo acompanhamento das solicitações de assistência técnica abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos enviados pela Contratada, que forem responsáveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados.').
clause_of('c306_2024_et_0112','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0112','et_ocs_306_2024',paragraphs([112])).
et_provenance_page('c306_2024_et_0112','et_ocs_306_2024',pages([32])).
et_source_paragraph('et_ocs_306_2024',113,'7.6. Os serviços deverão ser prestados nas instalações do BNDES (on-site), em regime de 24 horas por 7 dias (24 x 7) para chamados de manutenção, inclusive em feriados e finais de semana.').
et_source_item('et_ocs_306_2024',113,'7.6').
et_source_location('et_ocs_306_2024',113,pages([32])).
et_specification('et_ocs_306_2024',113,'virtual_tape_storage_solution','documented_item','7.6. Os serviços deverão ser prestados nas instalações do BNDES (on-site), em regime de 24 horas por 7 dias (24 x 7) para chamados de manutenção, inclusive em feriados e finais de semana.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0113','7.6','7.6. Os serviços deverão ser prestados nas instalações do BNDES (on-site), em regime de 24 horas por 7 dias (24 x 7) para chamados de manutenção, inclusive em feriados e finais de semana.').
clause_of('c306_2024_et_0113','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0113','et_ocs_306_2024',paragraphs([113])).
et_provenance_page('c306_2024_et_0113','et_ocs_306_2024',pages([32])).
et_source_paragraph('et_ocs_306_2024',114,'7.7. Deverá ser disponibilizado pela Contratada um serviço de acionamento automático do suporte (call-home) para todo o equipamento, de forma que sejam enviados alertas automáticos à Contratada em caso de problemas.').
et_source_item('et_ocs_306_2024',114,'7.7').
et_source_location('et_ocs_306_2024',114,pages([32])).
et_specification('et_ocs_306_2024',114,'virtual_tape_storage_solution','documented_item','7.7. Deverá ser disponibilizado pela Contratada um serviço de acionamento automático do suporte (call-home) para todo o equipamento, de forma que sejam enviados alertas automáticos à Contratada em caso de problemas.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0114','7.7','7.7. Deverá ser disponibilizado pela Contratada um serviço de acionamento automático do suporte (call-home) para todo o equipamento, de forma que sejam enviados alertas automáticos à Contratada em caso de problemas.').
clause_of('c306_2024_et_0114','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0114','et_ocs_306_2024',paragraphs([114])).
et_provenance_page('c306_2024_et_0114','et_ocs_306_2024',pages([32])).
et_source_paragraph('et_ocs_306_2024',115,'7.7.1. Esse serviço deverá ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
et_source_item('et_ocs_306_2024',115,'7.7.1').
et_source_location('et_ocs_306_2024',115,pages([32])).
et_specification('et_ocs_306_2024',115,'virtual_tape_storage_solution','documented_item','7.7.1. Esse serviço deverá ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0115','7.7.1','7.7.1. Esse serviço deverá ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana.').
clause_of('c306_2024_et_0115','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0115','et_ocs_306_2024',paragraphs([115])).
et_provenance_page('c306_2024_et_0115','et_ocs_306_2024',pages([32])).
et_source_paragraph('et_ocs_306_2024',116,'7.7.2. O custo referente ao envio de alertas será de responsabilidade da Contratada.').
et_source_item('et_ocs_306_2024',116,'7.7.2').
et_source_location('et_ocs_306_2024',116,pages([32])).
et_specification('et_ocs_306_2024',116,'virtual_tape_storage_solution','documented_item','7.7.2. O custo referente ao envio de alertas será de responsabilidade da Contratada.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0116','7.7.2','7.7.2. O custo referente ao envio de alertas será de responsabilidade da Contratada.').
clause_of('c306_2024_et_0116','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0116','et_ocs_306_2024',paragraphs([116])).
et_provenance_page('c306_2024_et_0116','et_ocs_306_2024',pages([32])).
et_source_paragraph('et_ocs_306_2024',117,'7.7.3. O acionamento automático do suporte deve ensejar a abertura de um chamado pela Contratada, que deverá observar os acordos de nível de serviço previstos no item 11.').
et_source_item('et_ocs_306_2024',117,'7.7.3').
et_source_location('et_ocs_306_2024',117,pages([32])).
et_specification('et_ocs_306_2024',117,'virtual_tape_storage_solution','documented_item','7.7.3. O acionamento automático do suporte deve ensejar a abertura de um chamado pela Contratada, que deverá observar os acordos de nível de serviço previstos no item 11.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0117','7.7.3','7.7.3. O acionamento automático do suporte deve ensejar a abertura de um chamado pela Contratada, que deverá observar os acordos de nível de serviço previstos no item 11.').
clause_of('c306_2024_et_0117','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0117','et_ocs_306_2024',paragraphs([117])).
et_provenance_page('c306_2024_et_0117','et_ocs_306_2024',pages([32])).
et_source_paragraph('et_ocs_306_2024',118,'7.8. Ao receber um alerta do serviço de acionamento automático de suporte ou um chamado aberto pelo BNDES, a Contratada deverá providenciar a solução do problema, enviando um técnico ao BNDES, caso necessário.').
et_source_item('et_ocs_306_2024',118,'7.8').
et_source_location('et_ocs_306_2024',118,pages([32])).
et_specification('et_ocs_306_2024',118,'virtual_tape_storage_solution','documented_item','7.8. Ao receber um alerta do serviço de acionamento automático de suporte ou um chamado aberto pelo BNDES, a Contratada deverá providenciar a solução do problema, enviando um técnico ao BNDES, caso necessário.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0118','7.8','7.8. Ao receber um alerta do serviço de acionamento automático de suporte ou um chamado aberto pelo BNDES, a Contratada deverá providenciar a solução do problema, enviando um técnico ao BNDES, caso necessário.').
clause_of('c306_2024_et_0118','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0118','et_ocs_306_2024',paragraphs([118])).
et_provenance_page('c306_2024_et_0118','et_ocs_306_2024',pages([32])).
et_source_paragraph('et_ocs_306_2024',119,'7.9. O fechamento de chamados, independentemente de serem originados do acionamento automático de suporte ou da abertura manual pelo BNDES, somente poderá ser realizado mediante aprovação do BNDES.').
et_source_item('et_ocs_306_2024',119,'7.9').
et_source_location('et_ocs_306_2024',119,pages([32])).
et_specification('et_ocs_306_2024',119,'virtual_tape_storage_solution','documented_item','7.9. O fechamento de chamados, independentemente de serem originados do acionamento automático de suporte ou da abertura manual pelo BNDES, somente poderá ser realizado mediante aprovação do BNDES.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0119','7.9','7.9. O fechamento de chamados, independentemente de serem originados do acionamento automático de suporte ou da abertura manual pelo BNDES, somente poderá ser realizado mediante aprovação do BNDES.').
clause_of('c306_2024_et_0119','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0119','et_ocs_306_2024',paragraphs([119])).
et_provenance_page('c306_2024_et_0119','et_ocs_306_2024',pages([32])).
et_source_paragraph('et_ocs_306_2024',120,'7.10. O Gestor do Contrato no BNDES poderá, por solicitação da Contratada ou a seu critério (caso ocorram fatos relevantes, intempestivos e supervenientes à abertura dos chamados), suspender temporariamente a apuração dos acordos de nível de serviço.').
et_source_item('et_ocs_306_2024',120,'7.10').
et_source_location('et_ocs_306_2024',120,pages([32])).
et_specification('et_ocs_306_2024',120,'virtual_tape_storage_solution','documented_item','7.10. O Gestor do Contrato no BNDES poderá, por solicitação da Contratada ou a seu critério (caso ocorram fatos relevantes, intempestivos e supervenientes à abertura dos chamados), suspender temporariamente a apuração dos acordos de nível de serviço.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0120','7.10','7.10. O Gestor do Contrato no BNDES poderá, por solicitação da Contratada ou a seu critério (caso ocorram fatos relevantes, intempestivos e supervenientes à abertura dos chamados), suspender temporariamente a apuração dos acordos de nível de serviço.').
clause_of('c306_2024_et_0120','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0120','et_ocs_306_2024',paragraphs([120])).
et_provenance_page('c306_2024_et_0120','et_ocs_306_2024',pages([32])).
et_source_paragraph('et_ocs_306_2024',121,'7.11. O prazo de resolução para chamados técnicos, acionados pelo call-home ou pelo BNDES, a eventos de indisponibilidade ou manutenção deverá obedecer aos acordos de nível de serviço definidos no item 11.').
et_source_item('et_ocs_306_2024',121,'7.11').
et_source_location('et_ocs_306_2024',121,pages([33])).
et_specification('et_ocs_306_2024',121,'virtual_tape_storage_solution','documented_item','7.11. O prazo de resolução para chamados técnicos, acionados pelo call-home ou pelo BNDES, a eventos de indisponibilidade ou manutenção deverá obedecer aos acordos de nível de serviço definidos no item 11.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0121','7.11','7.11. O prazo de resolução para chamados técnicos, acionados pelo call-home ou pelo BNDES, a eventos de indisponibilidade ou manutenção deverá obedecer aos acordos de nível de serviço definidos no item 11.').
clause_of('c306_2024_et_0121','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0121','et_ocs_306_2024',paragraphs([121])).
et_provenance_page('c306_2024_et_0121','et_ocs_306_2024',pages([33])).
et_source_paragraph('et_ocs_306_2024',122,'7.11.1. A contagem do tempo de solução será iniciada no momento da comunicação do problema através de um chamado, registrado pelo BNDES ou pelo call-home, findando-se no instante de resolução do problema. O estabelecimento do instante de resolução do problema é realizado pelo BNDES após análise do relatório do técnico que realizar a intervenção no equipamento.').
et_source_item('et_ocs_306_2024',122,'7.11.1').
et_source_location('et_ocs_306_2024',122,pages([33])).
et_specification('et_ocs_306_2024',122,'virtual_tape_storage_solution','documented_item','7.11.1. A contagem do tempo de solução será iniciada no momento da comunicação do problema através de um chamado, registrado pelo BNDES ou pelo call-home, findando-se no instante de resolução do problema. O estabelecimento do instante de resolução do problema é realizado pelo BNDES após análise do relatório do técnico que realizar a intervenção no equipamento.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0122','7.11.1','7.11.1. A contagem do tempo de solução será iniciada no momento da comunicação do problema através de um chamado, registrado pelo BNDES ou pelo call-home, findando-se no instante de resolução do problema. O estabelecimento do instante de resolução do problema é realizado pelo BNDES após análise do relatório do técnico que realizar a intervenção no equipamento.').
clause_of('c306_2024_et_0122','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0122','et_ocs_306_2024',paragraphs([122])).
et_provenance_page('c306_2024_et_0122','et_ocs_306_2024',pages([33])).
et_source_paragraph('et_ocs_306_2024',123,'7.11.2. O intervalo de tempo entre a chegada do técnico ao BNDES e a liberação do equipamento para manutenção não será contabilizado no tempo total de solução do chamado.').
et_source_item('et_ocs_306_2024',123,'7.11.2').
et_source_location('et_ocs_306_2024',123,pages([33])).
et_specification('et_ocs_306_2024',123,'virtual_tape_storage_solution','documented_item','7.11.2. O intervalo de tempo entre a chegada do técnico ao BNDES e a liberação do equipamento para manutenção não será contabilizado no tempo total de solução do chamado.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0123','7.11.2','7.11.2. O intervalo de tempo entre a chegada do técnico ao BNDES e a liberação do equipamento para manutenção não será contabilizado no tempo total de solução do chamado.').
clause_of('c306_2024_et_0123','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0123','et_ocs_306_2024',paragraphs([123])).
et_provenance_page('c306_2024_et_0123','et_ocs_306_2024',pages([33])).
et_source_paragraph('et_ocs_306_2024',124,'7.11.3. Os prazos de solução são estabelecidos de acordo com a severidade do problema. As severidades e suas descrições são estabelecidas na tabela constante do item 11. Caso o evento não seja contemplado nas descrições da referida tabela, ficará a cargo do BNDES o estabelecimento da severidade associada ao evento.').
et_source_item('et_ocs_306_2024',124,'7.11.3').
et_source_location('et_ocs_306_2024',124,pages([33])).
et_specification('et_ocs_306_2024',124,'virtual_tape_storage_solution','documented_item','7.11.3. Os prazos de solução são estabelecidos de acordo com a severidade do problema. As severidades e suas descrições são estabelecidas na tabela constante do item 11. Caso o evento não seja contemplado nas descrições da referida tabela, ficará a cargo do BNDES o estabelecimento da severidade associada ao evento.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0124','7.11.3','7.11.3. Os prazos de solução são estabelecidos de acordo com a severidade do problema. As severidades e suas descrições são estabelecidas na tabela constante do item 11. Caso o evento não seja contemplado nas descrições da referida tabela, ficará a cargo do BNDES o estabelecimento da severidade associada ao evento.').
clause_of('c306_2024_et_0124','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0124','et_ocs_306_2024',paragraphs([124])).
et_provenance_page('c306_2024_et_0124','et_ocs_306_2024',pages([33])).
et_source_paragraph('et_ocs_306_2024',125,'7.12. As manutenções corretiva e preventiva deverão conservar o equipamento em condições normais de funcionamento, bem como restaurar estas condições em caso de falhas, compreendendo: reparo e prevenção de quebras ou defeitos, regulagens, ajustes mecânicos e eletrônicos, lubrificações, limpeza interna, teste geral de operação, substituição de peças defeituosas, gastas ou quebradas pelo uso normal e correção/atualização de componentes de software.').
et_source_item('et_ocs_306_2024',125,'7.12').
et_source_location('et_ocs_306_2024',125,pages([33])).
et_specification('et_ocs_306_2024',125,'virtual_tape_storage_solution','documented_item','7.12. As manutenções corretiva e preventiva deverão conservar o equipamento em condições normais de funcionamento, bem como restaurar estas condições em caso de falhas, compreendendo: reparo e prevenção de quebras ou defeitos, regulagens, ajustes mecânicos e eletrônicos, lubrificações, limpeza interna, teste geral de operação, substituição de peças defeituosas, gastas ou quebradas pelo uso normal e correção/atualização de componentes de software.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0125','7.12','7.12. As manutenções corretiva e preventiva deverão conservar o equipamento em condições normais de funcionamento, bem como restaurar estas condições em caso de falhas, compreendendo: reparo e prevenção de quebras ou defeitos, regulagens, ajustes mecânicos e eletrônicos, lubrificações, limpeza interna, teste geral de operação, substituição de peças defeituosas, gastas ou quebradas pelo uso normal e correção/atualização de componentes de software.').
clause_of('c306_2024_et_0125','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0125','et_ocs_306_2024',paragraphs([125])).
et_provenance_page('c306_2024_et_0125','et_ocs_306_2024',pages([33])).
et_source_paragraph('et_ocs_306_2024',126,'7.12.1. Considera-se manutenção preventiva o serviço de manutenção previamente agendado com o BNDES e prestado antes que o equipamento se torne indisponível ou tenha seu desempenho significativamente reduzido.').
et_source_item('et_ocs_306_2024',126,'7.12.1').
et_source_location('et_ocs_306_2024',126,pages([33])).
et_specification('et_ocs_306_2024',126,'virtual_tape_storage_solution','documented_item','7.12.1. Considera-se manutenção preventiva o serviço de manutenção previamente agendado com o BNDES e prestado antes que o equipamento se torne indisponível ou tenha seu desempenho significativamente reduzido.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0126','7.12.1','7.12.1. Considera-se manutenção preventiva o serviço de manutenção previamente agendado com o BNDES e prestado antes que o equipamento se torne indisponível ou tenha seu desempenho significativamente reduzido.').
clause_of('c306_2024_et_0126','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0126','et_ocs_306_2024',paragraphs([126])).
et_provenance_page('c306_2024_et_0126','et_ocs_306_2024',pages([33])).
et_source_paragraph('et_ocs_306_2024',127,'7.12.2. Considera-se manutenção corretiva o serviço de manutenção prestado após abertura de chamado pelo BNDES e quando o equipamento se torna indisponível ou tem seu desempenho significativamente reduzido.').
et_source_item('et_ocs_306_2024',127,'7.12.2').
et_source_location('et_ocs_306_2024',127,pages([33])).
et_specification('et_ocs_306_2024',127,'virtual_tape_storage_solution','documented_item','7.12.2. Considera-se manutenção corretiva o serviço de manutenção prestado após abertura de chamado pelo BNDES e quando o equipamento se torna indisponível ou tem seu desempenho significativamente reduzido.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0127','7.12.2','7.12.2. Considera-se manutenção corretiva o serviço de manutenção prestado após abertura de chamado pelo BNDES e quando o equipamento se torna indisponível ou tem seu desempenho significativamente reduzido.').
clause_of('c306_2024_et_0127','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0127','et_ocs_306_2024',paragraphs([127])).
et_provenance_page('c306_2024_et_0127','et_ocs_306_2024',pages([33])).
et_source_paragraph('et_ocs_306_2024',128,'7.13. A manutenção preventiva do equipamento deverá ser realizada de acordo com os manuais técnicos e recomendações do fabricante, em dias e horários previamente agendados pelo BNDES, podendo ocorrer em fins de semana e feriados. Serviços que demandarem interrupção no funcionamento do equipamento deverão ser agendados com antecedência mínima de 72 (setenta e duas) horas.').
et_source_item('et_ocs_306_2024',128,'7.13').
et_source_location('et_ocs_306_2024',128,pages([33])).
et_specification('et_ocs_306_2024',128,'virtual_tape_storage_solution','documented_item','7.13. A manutenção preventiva do equipamento deverá ser realizada de acordo com os manuais técnicos e recomendações do fabricante, em dias e horários previamente agendados pelo BNDES, podendo ocorrer em fins de semana e feriados. Serviços que demandarem interrupção no funcionamento do equipamento deverão ser agendados com antecedência mínima de 72 (setenta e duas) horas.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0128','7.13','7.13. A manutenção preventiva do equipamento deverá ser realizada de acordo com os manuais técnicos e recomendações do fabricante, em dias e horários previamente agendados pelo BNDES, podendo ocorrer em fins de semana e feriados. Serviços que demandarem interrupção no funcionamento do equipamento deverão ser agendados com antecedência mínima de 72 (setenta e duas) horas.').
clause_of('c306_2024_et_0128','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0128','et_ocs_306_2024',paragraphs([128])).
et_provenance_page('c306_2024_et_0128','et_ocs_306_2024',pages([33])).
et_source_paragraph('et_ocs_306_2024',129,'7.14. Componentes de hardware que apresentarem defeitos, vício de origem ou de projeto deverão ser substituídos.').
et_source_item('et_ocs_306_2024',129,'7.14').
et_source_location('et_ocs_306_2024',129,pages([33])).
et_specification('et_ocs_306_2024',129,'virtual_tape_storage_solution','documented_item','7.14. Componentes de hardware que apresentarem defeitos, vício de origem ou de projeto deverão ser substituídos.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0129','7.14','7.14. Componentes de hardware que apresentarem defeitos, vício de origem ou de projeto deverão ser substituídos.').
clause_of('c306_2024_et_0129','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0129','et_ocs_306_2024',paragraphs([129])).
et_provenance_page('c306_2024_et_0129','et_ocs_306_2024',pages([33])).
et_source_paragraph('et_ocs_306_2024',130,'7.14.1. As peças e componentes deverão ser providenciados pela Contratada. Despesas referentes às peças de substituição, incluindo transporte, impostos, seguros e quaisquer outras, serão de responsabilidade da Contratada.').
et_source_item('et_ocs_306_2024',130,'7.14.1').
et_source_location('et_ocs_306_2024',130,pages([33,34])).
et_specification('et_ocs_306_2024',130,'virtual_tape_storage_solution','documented_item','7.14.1. As peças e componentes deverão ser providenciados pela Contratada. Despesas referentes às peças de substituição, incluindo transporte, impostos, seguros e quaisquer outras, serão de responsabilidade da Contratada.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0130','7.14.1','7.14.1. As peças e componentes deverão ser providenciados pela Contratada. Despesas referentes às peças de substituição, incluindo transporte, impostos, seguros e quaisquer outras, serão de responsabilidade da Contratada.').
clause_of('c306_2024_et_0130','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0130','et_ocs_306_2024',paragraphs([130])).
et_provenance_page('c306_2024_et_0130','et_ocs_306_2024',pages([33,34])).
et_source_paragraph('et_ocs_306_2024',131,'7.14.2. Todas as peças ou componentes utilizados ou substituídos nos reparos deverão ser originais do fabricante, novos e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles originalmente fornecidos.').
et_source_item('et_ocs_306_2024',131,'7.14.2').
et_source_location('et_ocs_306_2024',131,pages([34])).
et_specification('et_ocs_306_2024',131,'virtual_tape_storage_solution','documented_item','7.14.2. Todas as peças ou componentes utilizados ou substituídos nos reparos deverão ser originais do fabricante, novos e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles originalmente fornecidos.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0131','7.14.2','7.14.2. Todas as peças ou componentes utilizados ou substituídos nos reparos deverão ser originais do fabricante, novos e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles originalmente fornecidos.').
clause_of('c306_2024_et_0131','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0131','et_ocs_306_2024',paragraphs([131])).
et_provenance_page('c306_2024_et_0131','et_ocs_306_2024',pages([34])).
et_source_paragraph('et_ocs_306_2024',132,'7.14.3. No caso de descontinuidade do modelo de peça a ser trocada, a Contratada deverá efetuar a reposição por outra de modelo compatível com os demais elementos do subsistema de virtualização de fitas, e que possua especificações técnicas iguais ou superiores às daquelas descontinuadas.').
et_source_item('et_ocs_306_2024',132,'7.14.3').
et_source_location('et_ocs_306_2024',132,pages([34])).
et_specification('et_ocs_306_2024',132,'virtual_tape_storage_solution','documented_item','7.14.3. No caso de descontinuidade do modelo de peça a ser trocada, a Contratada deverá efetuar a reposição por outra de modelo compatível com os demais elementos do subsistema de virtualização de fitas, e que possua especificações técnicas iguais ou superiores às daquelas descontinuadas.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0132','7.14.3','7.14.3. No caso de descontinuidade do modelo de peça a ser trocada, a Contratada deverá efetuar a reposição por outra de modelo compatível com os demais elementos do subsistema de virtualização de fitas, e que possua especificações técnicas iguais ou superiores às daquelas descontinuadas.').
clause_of('c306_2024_et_0132','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0132','et_ocs_306_2024',paragraphs([132])).
et_provenance_page('c306_2024_et_0132','et_ocs_306_2024',pages([34])).
et_source_paragraph('et_ocs_306_2024',133,'7.14.4. O tempo para o recebimento das peças de reposição não será expurgado do tempo de paralisação.').
et_source_item('et_ocs_306_2024',133,'7.14.4').
et_source_location('et_ocs_306_2024',133,pages([34])).
et_specification('et_ocs_306_2024',133,'virtual_tape_storage_solution','documented_item','7.14.4. O tempo para o recebimento das peças de reposição não será expurgado do tempo de paralisação.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0133','7.14.4','7.14.4. O tempo para o recebimento das peças de reposição não será expurgado do tempo de paralisação.').
clause_of('c306_2024_et_0133','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0133','et_ocs_306_2024',paragraphs([133])).
et_provenance_page('c306_2024_et_0133','et_ocs_306_2024',pages([34])).
et_source_paragraph('et_ocs_306_2024',134,'7.15. A Contratada deverá enviar para o Gestor do Contrato no BNDES, mensalmente (até o quinto dia útil do mês subsequente) um relatório dos chamados abertos no mês, O relatório deve conter, minimamente, as seguintes informações para cada chamado aberto no mês:').
et_source_item('et_ocs_306_2024',134,'7.15').
et_source_location('et_ocs_306_2024',134,pages([34])).
et_specification('et_ocs_306_2024',134,'virtual_tape_storage_solution','documented_item','7.15. A Contratada deverá enviar para o Gestor do Contrato no BNDES, mensalmente (até o quinto dia útil do mês subsequente) um relatório dos chamados abertos no mês, O relatório deve conter, minimamente, as seguintes informações para cada chamado aberto no mês:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0134','7.15','7.15. A Contratada deverá enviar para o Gestor do Contrato no BNDES, mensalmente (até o quinto dia útil do mês subsequente) um relatório dos chamados abertos no mês, O relatório deve conter, minimamente, as seguintes informações para cada chamado aberto no mês:').
clause_of('c306_2024_et_0134','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0134','et_ocs_306_2024',paragraphs([134])).
et_provenance_page('c306_2024_et_0134','et_ocs_306_2024',pages([34])).
et_source_paragraph('et_ocs_306_2024',135,'7.15.1. número (identificador);').
et_source_item('et_ocs_306_2024',135,'7.15.1').
et_source_location('et_ocs_306_2024',135,pages([34])).
et_specification('et_ocs_306_2024',135,'virtual_tape_storage_solution','documented_item','7.15.1. número (identificador);').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0135','7.15.1','7.15.1. número (identificador);').
clause_of('c306_2024_et_0135','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0135','et_ocs_306_2024',paragraphs([135])).
et_provenance_page('c306_2024_et_0135','et_ocs_306_2024',pages([34])).
et_source_paragraph('et_ocs_306_2024',136,'7.15.2. severidade;').
et_source_item('et_ocs_306_2024',136,'7.15.2').
et_source_location('et_ocs_306_2024',136,pages([34])).
et_specification('et_ocs_306_2024',136,'virtual_tape_storage_solution','documented_item','7.15.2. severidade;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0136','7.15.2','7.15.2. severidade;').
clause_of('c306_2024_et_0136','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0136','et_ocs_306_2024',paragraphs([136])).
et_provenance_page('c306_2024_et_0136','et_ocs_306_2024',pages([34])).
et_source_paragraph('et_ocs_306_2024',137,'7.15.3. descrição do problema identificado ou da demanda que ocasionou a abertura;').
et_source_item('et_ocs_306_2024',137,'7.15.3').
et_source_location('et_ocs_306_2024',137,pages([34])).
et_specification('et_ocs_306_2024',137,'virtual_tape_storage_solution','documented_item','7.15.3. descrição do problema identificado ou da demanda que ocasionou a abertura;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0137','7.15.3','7.15.3. descrição do problema identificado ou da demanda que ocasionou a abertura;').
clause_of('c306_2024_et_0137','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0137','et_ocs_306_2024',paragraphs([137])).
et_provenance_page('c306_2024_et_0137','et_ocs_306_2024',pages([34])).
et_source_paragraph('et_ocs_306_2024',138,'7.15.4. datas e horas de abertura e fechamento;').
et_source_item('et_ocs_306_2024',138,'7.15.4').
et_source_location('et_ocs_306_2024',138,pages([34])).
et_specification('et_ocs_306_2024',138,'virtual_tape_storage_solution','documented_item','7.15.4. datas e horas de abertura e fechamento;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0138','7.15.4','7.15.4. datas e horas de abertura e fechamento;').
clause_of('c306_2024_et_0138','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0138','et_ocs_306_2024',paragraphs([138])).
et_provenance_page('c306_2024_et_0138','et_ocs_306_2024',pages([34])).
et_source_paragraph('et_ocs_306_2024',139,'7.15.5. tempo de duração do chamado;').
et_source_item('et_ocs_306_2024',139,'7.15.5').
et_source_location('et_ocs_306_2024',139,pages([34])).
et_specification('et_ocs_306_2024',139,'virtual_tape_storage_solution','documented_item','7.15.5. tempo de duração do chamado;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0139','7.15.5','7.15.5. tempo de duração do chamado;').
clause_of('c306_2024_et_0139','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0139','et_ocs_306_2024',paragraphs([139])).
et_provenance_page('c306_2024_et_0139','et_ocs_306_2024',pages([34])).
et_source_paragraph('et_ocs_306_2024',140,'7.15.6. indicação se o chamado violou os acordos de nível de serviço previstos em Contrato e, em caso afirmativo, em quanto tempo;').
et_source_item('et_ocs_306_2024',140,'7.15.6').
et_source_location('et_ocs_306_2024',140,pages([34])).
et_specification('et_ocs_306_2024',140,'virtual_tape_storage_solution','documented_item','7.15.6. indicação se o chamado violou os acordos de nível de serviço previstos em Contrato e, em caso afirmativo, em quanto tempo;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0140','7.15.6','7.15.6. indicação se o chamado violou os acordos de nível de serviço previstos em Contrato e, em caso afirmativo, em quanto tempo;').
clause_of('c306_2024_et_0140','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0140','et_ocs_306_2024',paragraphs([140])).
et_provenance_page('c306_2024_et_0140','et_ocs_306_2024',pages([34])).
et_source_paragraph('et_ocs_306_2024',141,'7.15.7. descrição das ações tomadas pela Contratada para a resolução.').
et_source_item('et_ocs_306_2024',141,'7.15.7').
et_source_location('et_ocs_306_2024',141,pages([34])).
et_specification('et_ocs_306_2024',141,'virtual_tape_storage_solution','documented_item','7.15.7. descrição das ações tomadas pela Contratada para a resolução.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0141','7.15.7','7.15.7. descrição das ações tomadas pela Contratada para a resolução.').
clause_of('c306_2024_et_0141','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0141','et_ocs_306_2024',paragraphs([141])).
et_provenance_page('c306_2024_et_0141','et_ocs_306_2024',pages([34])).
et_source_paragraph('et_ocs_306_2024',142,'7.16. A Contratada deverá providenciar a atualização periódica do firmware (microcódigo) do equipamento, de forma a garantir o seu perfeito funcionamento. Este processo poderá ser feito pelo BNDES desde que a Contratada disponibilize ferramenta apropriada com a devida documentação. Devem estar inclusos todos os custos para a atualização periódica de firmware.').
et_source_item('et_ocs_306_2024',142,'7.16').
et_source_location('et_ocs_306_2024',142,pages([34])).
et_specification('et_ocs_306_2024',142,'virtual_tape_storage_solution','documented_item','7.16. A Contratada deverá providenciar a atualização periódica do firmware (microcódigo) do equipamento, de forma a garantir o seu perfeito funcionamento. Este processo poderá ser feito pelo BNDES desde que a Contratada disponibilize ferramenta apropriada com a devida documentação. Devem estar inclusos todos os custos para a atualização periódica de firmware.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0142','7.16','7.16. A Contratada deverá providenciar a atualização periódica do firmware (microcódigo) do equipamento, de forma a garantir o seu perfeito funcionamento. Este processo poderá ser feito pelo BNDES desde que a Contratada disponibilize ferramenta apropriada com a devida documentação. Devem estar inclusos todos os custos para a atualização periódica de firmware.').
clause_of('c306_2024_et_0142','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0142','et_ocs_306_2024',paragraphs([142])).
et_provenance_page('c306_2024_et_0142','et_ocs_306_2024',pages([34])).
et_source_paragraph('et_ocs_306_2024',143,'8. VISTORIA').
et_source_item('et_ocs_306_2024',143,'8').
et_source_location('et_ocs_306_2024',143,pages([34])).
et_specification('et_ocs_306_2024',143,'virtual_tape_storage_solution','documented_item','8. VISTORIA').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0143','8','8. VISTORIA').
clause_of('c306_2024_et_0143','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0143','et_ocs_306_2024',paragraphs([143])).
et_provenance_page('c306_2024_et_0143','et_ocs_306_2024',pages([34])).
et_source_paragraph('et_ocs_306_2024',144,'8.1. É facultado às empresas interessadas vistoriar as instalações do data center do BNDES com o objetivo de avaliar as condições da execução dos serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando uma adequada formulação da proposta.').
et_source_item('et_ocs_306_2024',144,'8.1').
et_source_location('et_ocs_306_2024',144,pages([34])).
et_specification('et_ocs_306_2024',144,'virtual_tape_storage_solution','documented_item','8.1. É facultado às empresas interessadas vistoriar as instalações do data center do BNDES com o objetivo de avaliar as condições da execução dos serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando uma adequada formulação da proposta.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0144','8.1','8.1. É facultado às empresas interessadas vistoriar as instalações do data center do BNDES com o objetivo de avaliar as condições da execução dos serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando uma adequada formulação da proposta.').
clause_of('c306_2024_et_0144','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0144','et_ocs_306_2024',paragraphs([144])).
et_provenance_page('c306_2024_et_0144','et_ocs_306_2024',pages([34])).
et_source_paragraph('et_ocs_306_2024',145,'8.2. Em nenhuma hipótese o LICITANTE poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas.').
et_source_item('et_ocs_306_2024',145,'8.2').
et_source_location('et_ocs_306_2024',145,pages([35])).
et_specification('et_ocs_306_2024',145,'virtual_tape_storage_solution','documented_item','8.2. Em nenhuma hipótese o LICITANTE poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0145','8.2','8.2. Em nenhuma hipótese o LICITANTE poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas.').
clause_of('c306_2024_et_0145','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0145','et_ocs_306_2024',paragraphs([145])).
et_provenance_page('c306_2024_et_0145','et_ocs_306_2024',pages([35])).
et_source_paragraph('et_ocs_306_2024',146,'8.3. A vistoria poderá ser realizada até o dia útil anterior a data da sessão pública.').
et_source_item('et_ocs_306_2024',146,'8.3').
et_source_location('et_ocs_306_2024',146,pages([35])).
et_specification('et_ocs_306_2024',146,'virtual_tape_storage_solution','documented_item','8.3. A vistoria poderá ser realizada até o dia útil anterior a data da sessão pública.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0146','8.3','8.3. A vistoria poderá ser realizada até o dia útil anterior a data da sessão pública.').
clause_of('c306_2024_et_0146','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0146','et_ocs_306_2024',paragraphs([146])).
et_provenance_page('c306_2024_et_0146','et_ocs_306_2024',pages([35])).
et_source_paragraph('et_ocs_306_2024',147,'8.4. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme subitem 8.3, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
et_source_item('et_ocs_306_2024',147,'8.4').
et_source_location('et_ocs_306_2024',147,pages([35])).
et_specification('et_ocs_306_2024',147,'virtual_tape_storage_solution','documented_item','8.4. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme subitem 8.3, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0147','8.4','8.4. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme subitem 8.3, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES.').
clause_of('c306_2024_et_0147','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0147','et_ocs_306_2024',paragraphs([147])).
et_provenance_page('c306_2024_et_0147','et_ocs_306_2024',pages([35])).
et_source_paragraph('et_ocs_306_2024',148,'8.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um empregado do BNDES.').
et_source_item('et_ocs_306_2024',148,'8.5').
et_source_location('et_ocs_306_2024',148,pages([35])).
et_specification('et_ocs_306_2024',148,'virtual_tape_storage_solution','documented_item','8.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um empregado do BNDES.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0148','8.5','8.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um empregado do BNDES.').
clause_of('c306_2024_et_0148','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0148','et_ocs_306_2024',paragraphs([148])).
et_provenance_page('c306_2024_et_0148','et_ocs_306_2024',pages([35])).
et_source_paragraph('et_ocs_306_2024',149,'8.6. As empresas interessadas deverão apresentar a Declaração de Vistoria e o Termo de Confidencialidade de Vistoria, conforme modelo apresentado no Edital, devidamente preenchido e assinado pelo preposto da sociedade de sua representação.').
et_source_item('et_ocs_306_2024',149,'8.6').
et_source_location('et_ocs_306_2024',149,pages([35])).
et_specification('et_ocs_306_2024',149,'virtual_tape_storage_solution','documented_item','8.6. As empresas interessadas deverão apresentar a Declaração de Vistoria e o Termo de Confidencialidade de Vistoria, conforme modelo apresentado no Edital, devidamente preenchido e assinado pelo preposto da sociedade de sua representação.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0149','8.6','8.6. As empresas interessadas deverão apresentar a Declaração de Vistoria e o Termo de Confidencialidade de Vistoria, conforme modelo apresentado no Edital, devidamente preenchido e assinado pelo preposto da sociedade de sua representação.').
clause_of('c306_2024_et_0149','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0149','et_ocs_306_2024',paragraphs([149])).
et_provenance_page('c306_2024_et_0149','et_ocs_306_2024',pages([35])).
et_source_paragraph('et_ocs_306_2024',150,'8.7. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias.').
et_source_item('et_ocs_306_2024',150,'8.7').
et_source_location('et_ocs_306_2024',150,pages([35])).
et_specification('et_ocs_306_2024',150,'virtual_tape_storage_solution','documented_item','8.7. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0150','8.7','8.7. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias.').
clause_of('c306_2024_et_0150','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0150','et_ocs_306_2024',paragraphs([150])).
et_provenance_page('c306_2024_et_0150','et_ocs_306_2024',pages([35])).
et_source_paragraph('et_ocs_306_2024',151,'8.8. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado.').
et_source_item('et_ocs_306_2024',151,'8.8').
et_source_location('et_ocs_306_2024',151,pages([35])).
et_specification('et_ocs_306_2024',151,'virtual_tape_storage_solution','documented_item','8.8. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0151','8.8','8.8. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado.').
clause_of('c306_2024_et_0151','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0151','et_ocs_306_2024',paragraphs([151])).
et_provenance_page('c306_2024_et_0151','et_ocs_306_2024',pages([35])).
et_source_paragraph('et_ocs_306_2024',152,'8.9. Durante a vistoria, nas instalações do BNDES, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
et_source_item('et_ocs_306_2024',152,'8.9').
et_source_location('et_ocs_306_2024',152,pages([35])).
et_specification('et_ocs_306_2024',152,'virtual_tape_storage_solution','documented_item','8.9. Durante a vistoria, nas instalações do BNDES, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0152','8.9','8.9. Durante a vistoria, nas instalações do BNDES, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes.').
clause_of('c306_2024_et_0152','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0152','et_ocs_306_2024',paragraphs([152])).
et_provenance_page('c306_2024_et_0152','et_ocs_306_2024',pages([35])).
et_source_paragraph('et_ocs_306_2024',153,'8.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
et_source_item('et_ocs_306_2024',153,'8.10').
et_source_location('et_ocs_306_2024',153,pages([35])).
et_specification('et_ocs_306_2024',153,'virtual_tape_storage_solution','documented_item','8.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0153','8.10','8.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado.').
clause_of('c306_2024_et_0153','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0153','et_ocs_306_2024',paragraphs([153])).
et_provenance_page('c306_2024_et_0153','et_ocs_306_2024',pages([35])).
et_source_paragraph('et_ocs_306_2024',154,'9. CONDIÇÕES DE ENTREGA/EXECUÇÃO, RECEBIMENTO E PAGAMENTO DO EQUIPAMENTO E DOS SERVIÇOS').
et_source_item('et_ocs_306_2024',154,'9').
et_source_location('et_ocs_306_2024',154,pages([35])).
et_specification('et_ocs_306_2024',154,'virtual_tape_storage_solution','documented_item','9. CONDIÇÕES DE ENTREGA/EXECUÇÃO, RECEBIMENTO E PAGAMENTO DO EQUIPAMENTO E DOS SERVIÇOS').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0154','9','9. CONDIÇÕES DE ENTREGA/EXECUÇÃO, RECEBIMENTO E PAGAMENTO DO EQUIPAMENTO E DOS SERVIÇOS').
clause_of('c306_2024_et_0154','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0154','et_ocs_306_2024',paragraphs([154])).
et_provenance_page('c306_2024_et_0154','et_ocs_306_2024',pages([35])).
et_source_paragraph('et_ocs_306_2024',155,'9.1. O equipamento e o software deverão ser entregues no BNDES. A entrega deverá ser realizada em dias úteis, no período entre 10:00 e 18:00, em horário a combinar com o BNDES. Será responsabilidade da Contratada a movimentação do equipamento para o interior do data center do BNDES e a sua instalação. A. Rio de Janeiro EDSERJ – Edifício de Serviços do BNDES Avenida República do Chile 100, Subsolo 2 Centro – CEP: 20031-917 – Rio de Janeiro – RJ').
et_source_item('et_ocs_306_2024',155,'9.1').
et_source_location('et_ocs_306_2024',155,pages([35,36])).
et_specification('et_ocs_306_2024',155,'virtual_tape_storage_solution','documented_item','9.1. O equipamento e o software deverão ser entregues no BNDES. A entrega deverá ser realizada em dias úteis, no período entre 10:00 e 18:00, em horário a combinar com o BNDES. Será responsabilidade da Contratada a movimentação do equipamento para o interior do data center do BNDES e a sua instalação. A. Rio de Janeiro EDSERJ – Edifício de Serviços do BNDES Avenida República do Chile 100, Subsolo 2 Centro – CEP: 20031-917 – Rio de Janeiro – RJ').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0155','9.1','9.1. O equipamento e o software deverão ser entregues no BNDES. A entrega deverá ser realizada em dias úteis, no período entre 10:00 e 18:00, em horário a combinar com o BNDES. Será responsabilidade da Contratada a movimentação do equipamento para o interior do data center do BNDES e a sua instalação. A. Rio de Janeiro EDSERJ – Edifício de Serviços do BNDES Avenida República do Chile 100, Subsolo 2 Centro – CEP: 20031-917 – Rio de Janeiro – RJ').
clause_of('c306_2024_et_0155','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0155','et_ocs_306_2024',paragraphs([155])).
et_provenance_page('c306_2024_et_0155','et_ocs_306_2024',pages([35,36])).
et_source_paragraph('et_ocs_306_2024',156,'9.2. O equipamento e o software deverão vir acompanhados dos manuais originais de instalação e operação de todos os seus componentes.').
et_source_item('et_ocs_306_2024',156,'9.2').
et_source_location('et_ocs_306_2024',156,pages([36])).
et_specification('et_ocs_306_2024',156,'virtual_tape_storage_solution','documented_item','9.2. O equipamento e o software deverão vir acompanhados dos manuais originais de instalação e operação de todos os seus componentes.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0156','9.2','9.2. O equipamento e o software deverão vir acompanhados dos manuais originais de instalação e operação de todos os seus componentes.').
clause_of('c306_2024_et_0156','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0156','et_ocs_306_2024',paragraphs([156])).
et_provenance_page('c306_2024_et_0156','et_ocs_306_2024',pages([36])).
et_source_paragraph('et_ocs_306_2024',157,'9.3. O equipamento deverá vir acompanhado dos cabos, conexões e conectores originais necessários para instalação e operação de todos os seus componentes, considerando uma distância máxima de 30 (trinta) metros entre eles.').
et_source_item('et_ocs_306_2024',157,'9.3').
et_source_location('et_ocs_306_2024',157,pages([36])).
et_specification('et_ocs_306_2024',157,'virtual_tape_storage_solution','documented_item','9.3. O equipamento deverá vir acompanhado dos cabos, conexões e conectores originais necessários para instalação e operação de todos os seus componentes, considerando uma distância máxima de 30 (trinta) metros entre eles.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0157','9.3','9.3. O equipamento deverá vir acompanhado dos cabos, conexões e conectores originais necessários para instalação e operação de todos os seus componentes, considerando uma distância máxima de 30 (trinta) metros entre eles.').
clause_of('c306_2024_et_0157','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0157','et_ocs_306_2024',paragraphs([157])).
et_provenance_page('c306_2024_et_0157','et_ocs_306_2024',pages([36])).
et_source_paragraph('et_ocs_306_2024',158,'9.4. As mídias fornecidas deverão ser entregues identificadas (etiquetadas) e pré- formatadas para utilização.').
et_source_item('et_ocs_306_2024',158,'9.4').
et_source_location('et_ocs_306_2024',158,pages([36])).
et_specification('et_ocs_306_2024',158,'virtual_tape_storage_solution','documented_item','9.4. As mídias fornecidas deverão ser entregues identificadas (etiquetadas) e pré- formatadas para utilização.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0158','9.4','9.4. As mídias fornecidas deverão ser entregues identificadas (etiquetadas) e pré- formatadas para utilização.').
clause_of('c306_2024_et_0158','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0158','et_ocs_306_2024',paragraphs([158])).
et_provenance_page('c306_2024_et_0158','et_ocs_306_2024',pages([36])).
et_source_paragraph('et_ocs_306_2024',159,'9.5. Fornecimento: Todos os componentes da solução deverão ser entregues no BNDES, nas localidades mencionadas no item 9.1 em até 60 (sessenta) dias corridos a contar da assinatura do Contrato.').
et_source_item('et_ocs_306_2024',159,'9.5').
et_source_location('et_ocs_306_2024',159,pages([36])).
et_specification('et_ocs_306_2024',159,'virtual_tape_storage_solution','documented_item','9.5. Fornecimento: Todos os componentes da solução deverão ser entregues no BNDES, nas localidades mencionadas no item 9.1 em até 60 (sessenta) dias corridos a contar da assinatura do Contrato.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0159','9.5','9.5. Fornecimento: Todos os componentes da solução deverão ser entregues no BNDES, nas localidades mencionadas no item 9.1 em até 60 (sessenta) dias corridos a contar da assinatura do Contrato.').
clause_of('c306_2024_et_0159','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0159','et_ocs_306_2024',paragraphs([159])).
et_provenance_page('c306_2024_et_0159','et_ocs_306_2024',pages([36])).
et_source_paragraph('et_ocs_306_2024',160,'9.6. Recebimento Provisório do Fornecimento: O Termo do Recebimento Provisório do Fornecimento será emitido após a entrega do equipamento no seu devido endereço conforme definido em 9.1.').
et_source_item('et_ocs_306_2024',160,'9.6').
et_source_location('et_ocs_306_2024',160,pages([36])).
et_specification('et_ocs_306_2024',160,'virtual_tape_storage_solution','documented_item','9.6. Recebimento Provisório do Fornecimento: O Termo do Recebimento Provisório do Fornecimento será emitido após a entrega do equipamento no seu devido endereço conforme definido em 9.1.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0160','9.6','9.6. Recebimento Provisório do Fornecimento: O Termo do Recebimento Provisório do Fornecimento será emitido após a entrega do equipamento no seu devido endereço conforme definido em 9.1.').
clause_of('c306_2024_et_0160','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0160','et_ocs_306_2024',paragraphs([160])).
et_provenance_page('c306_2024_et_0160','et_ocs_306_2024',pages([36])).
et_source_paragraph('et_ocs_306_2024',161,'9.7. Instalação e Configuração: Todos os componentes de hardware e software da solução deverão ser instalados e configurados, conforme descrito no item 5, em até 15 (quinze) dias corridos após o fornecimento.').
et_source_item('et_ocs_306_2024',161,'9.7').
et_source_location('et_ocs_306_2024',161,pages([36])).
et_specification('et_ocs_306_2024',161,'virtual_tape_storage_solution','documented_item','9.7. Instalação e Configuração: Todos os componentes de hardware e software da solução deverão ser instalados e configurados, conforme descrito no item 5, em até 15 (quinze) dias corridos após o fornecimento.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0161','9.7','9.7. Instalação e Configuração: Todos os componentes de hardware e software da solução deverão ser instalados e configurados, conforme descrito no item 5, em até 15 (quinze) dias corridos após o fornecimento.').
clause_of('c306_2024_et_0161','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0161','et_ocs_306_2024',paragraphs([161])).
et_provenance_page('c306_2024_et_0161','et_ocs_306_2024',pages([36])).
et_source_paragraph('et_ocs_306_2024',162,'9.8. Recebimento Definitivo da Instalação e Configuração: O Termo de Recebimento Definitivo da Instalação e Configuração será emitido após a conclusão da instalação e configuração do equipamento.').
et_source_item('et_ocs_306_2024',162,'9.8').
et_source_location('et_ocs_306_2024',162,pages([36])).
et_specification('et_ocs_306_2024',162,'virtual_tape_storage_solution','documented_item','9.8. Recebimento Definitivo da Instalação e Configuração: O Termo de Recebimento Definitivo da Instalação e Configuração será emitido após a conclusão da instalação e configuração do equipamento.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0162','9.8','9.8. Recebimento Definitivo da Instalação e Configuração: O Termo de Recebimento Definitivo da Instalação e Configuração será emitido após a conclusão da instalação e configuração do equipamento.').
clause_of('c306_2024_et_0162','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0162','et_ocs_306_2024',paragraphs([162])).
et_provenance_page('c306_2024_et_0162','et_ocs_306_2024',pages([36])).
et_source_paragraph('et_ocs_306_2024',163,'9.9. O BNDES realizará o pagamento pelo serviço de instalação e configuração em até 15 (quinze) dias após o recebimento definitivo da instalação e configuração.').
et_source_item('et_ocs_306_2024',163,'9.9').
et_source_location('et_ocs_306_2024',163,pages([36])).
et_specification('et_ocs_306_2024',163,'virtual_tape_storage_solution','documented_item','9.9. O BNDES realizará o pagamento pelo serviço de instalação e configuração em até 15 (quinze) dias após o recebimento definitivo da instalação e configuração.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0163','9.9','9.9. O BNDES realizará o pagamento pelo serviço de instalação e configuração em até 15 (quinze) dias após o recebimento definitivo da instalação e configuração.').
clause_of('c306_2024_et_0163','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0163','et_ocs_306_2024',paragraphs([163])).
et_provenance_page('c306_2024_et_0163','et_ocs_306_2024',pages([36])).
et_source_paragraph('et_ocs_306_2024',164,'9.10. Treinamento: Os profissionais do BNDES deverão receber treinamento na solução, conforme descrito no item 6, em até 30 (trinta) dias após a emissão do Termo de Recebimento Definitivo da Instalação e Configuração.').
et_source_item('et_ocs_306_2024',164,'9.10').
et_source_location('et_ocs_306_2024',164,pages([36])).
et_specification('et_ocs_306_2024',164,'virtual_tape_storage_solution','documented_item','9.10. Treinamento: Os profissionais do BNDES deverão receber treinamento na solução, conforme descrito no item 6, em até 30 (trinta) dias após a emissão do Termo de Recebimento Definitivo da Instalação e Configuração.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0164','9.10','9.10. Treinamento: Os profissionais do BNDES deverão receber treinamento na solução, conforme descrito no item 6, em até 30 (trinta) dias após a emissão do Termo de Recebimento Definitivo da Instalação e Configuração.').
clause_of('c306_2024_et_0164','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0164','et_ocs_306_2024',paragraphs([164])).
et_provenance_page('c306_2024_et_0164','et_ocs_306_2024',pages([36])).
et_source_paragraph('et_ocs_306_2024',165,'9.11. O BNDES realizará o pagamento pelo treinamento em até 15 (quinze) dias após a sua conclusão.').
et_source_item('et_ocs_306_2024',165,'9.11').
et_source_location('et_ocs_306_2024',165,pages([36])).
et_specification('et_ocs_306_2024',165,'virtual_tape_storage_solution','documented_item','9.11. O BNDES realizará o pagamento pelo treinamento em até 15 (quinze) dias após a sua conclusão.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0165','9.11','9.11. O BNDES realizará o pagamento pelo treinamento em até 15 (quinze) dias após a sua conclusão.').
clause_of('c306_2024_et_0165','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0165','et_ocs_306_2024',paragraphs([165])).
et_provenance_page('c306_2024_et_0165','et_ocs_306_2024',pages([36])).
et_source_paragraph('et_ocs_306_2024',166,'9.12. Substituição do equipamento: Será marcada pelo BNDES a data para que o subsistema legado seja substituído pelo equipamento fornecido através de procedimento a ser executado pela Contratada. Neste momento, diz-se que a Solução foi colocada em produção.').
et_source_item('et_ocs_306_2024',166,'9.12').
et_source_location('et_ocs_306_2024',166,pages([36,37])).
et_specification('et_ocs_306_2024',166,'virtual_tape_storage_solution','documented_item','9.12. Substituição do equipamento: Será marcada pelo BNDES a data para que o subsistema legado seja substituído pelo equipamento fornecido através de procedimento a ser executado pela Contratada. Neste momento, diz-se que a Solução foi colocada em produção.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0166','9.12','9.12. Substituição do equipamento: Será marcada pelo BNDES a data para que o subsistema legado seja substituído pelo equipamento fornecido através de procedimento a ser executado pela Contratada. Neste momento, diz-se que a Solução foi colocada em produção.').
clause_of('c306_2024_et_0166','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0166','et_ocs_306_2024',paragraphs([166])).
et_provenance_page('c306_2024_et_0166','et_ocs_306_2024',pages([36,37])).
et_source_paragraph('et_ocs_306_2024',167,'9.13. Após a Solução ser colocada em produção, a Contratada tem 30 (trinta) dias corridos para desmontar e retirar do datacenter do BNDES o subsistema legado.').
et_source_item('et_ocs_306_2024',167,'9.13').
et_source_location('et_ocs_306_2024',167,pages([37])).
et_specification('et_ocs_306_2024',167,'virtual_tape_storage_solution','documented_item','9.13. Após a Solução ser colocada em produção, a Contratada tem 30 (trinta) dias corridos para desmontar e retirar do datacenter do BNDES o subsistema legado.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0167','9.13','9.13. Após a Solução ser colocada em produção, a Contratada tem 30 (trinta) dias corridos para desmontar e retirar do datacenter do BNDES o subsistema legado.').
clause_of('c306_2024_et_0167','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0167','et_ocs_306_2024',paragraphs([167])).
et_provenance_page('c306_2024_et_0167','et_ocs_306_2024',pages([37])).
et_source_paragraph('et_ocs_306_2024',168,'9.14. Recebimento Definitivo da Solução, O Termo de Recebimento Definitivo da Solução será dado após a solução estar em produção e o subsistema legado tiver sido desmontado e retirado do data center.').
et_source_item('et_ocs_306_2024',168,'9.14').
et_source_location('et_ocs_306_2024',168,pages([37])).
et_specification('et_ocs_306_2024',168,'virtual_tape_storage_solution','documented_item','9.14. Recebimento Definitivo da Solução, O Termo de Recebimento Definitivo da Solução será dado após a solução estar em produção e o subsistema legado tiver sido desmontado e retirado do data center.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0168','9.14','9.14. Recebimento Definitivo da Solução, O Termo de Recebimento Definitivo da Solução será dado após a solução estar em produção e o subsistema legado tiver sido desmontado e retirado do data center.').
clause_of('c306_2024_et_0168','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0168','et_ocs_306_2024',paragraphs([168])).
et_provenance_page('c306_2024_et_0168','et_ocs_306_2024',pages([37])).
et_source_paragraph('et_ocs_306_2024',169,'9.15. O BNDES realizará o pagamento pelo fornecimento em até 15 (quinze) dias após o Recebimento Definitivo da Solução.').
et_source_item('et_ocs_306_2024',169,'9.15').
et_source_location('et_ocs_306_2024',169,pages([37])).
et_specification('et_ocs_306_2024',169,'virtual_tape_storage_solution','documented_item','9.15. O BNDES realizará o pagamento pelo fornecimento em até 15 (quinze) dias após o Recebimento Definitivo da Solução.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0169','9.15','9.15. O BNDES realizará o pagamento pelo fornecimento em até 15 (quinze) dias após o Recebimento Definitivo da Solução.').
clause_of('c306_2024_et_0169','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0169','et_ocs_306_2024',paragraphs([169])).
et_provenance_page('c306_2024_et_0169','et_ocs_306_2024',pages([37])).
et_source_paragraph('et_ocs_306_2024',170,'9.16. Serviço de assistência técnica: a prestação deste serviço será iniciada imediatamente após a emissão do TRD de instalação e configuração (item 9.8), juntamente com o início do prazo de garantia. Quanto ao pagamento, será efetuado em 5 parcelas anuais, conforme descrito a seguir:').
et_source_item('et_ocs_306_2024',170,'9.16').
et_source_location('et_ocs_306_2024',170,pages([37])).
et_specification('et_ocs_306_2024',170,'virtual_tape_storage_solution','documented_item','9.16. Serviço de assistência técnica: a prestação deste serviço será iniciada imediatamente após a emissão do TRD de instalação e configuração (item 9.8), juntamente com o início do prazo de garantia. Quanto ao pagamento, será efetuado em 5 parcelas anuais, conforme descrito a seguir:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0170','9.16','9.16. Serviço de assistência técnica: a prestação deste serviço será iniciada imediatamente após a emissão do TRD de instalação e configuração (item 9.8), juntamente com o início do prazo de garantia. Quanto ao pagamento, será efetuado em 5 parcelas anuais, conforme descrito a seguir:').
clause_of('c306_2024_et_0170','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0170','et_ocs_306_2024',paragraphs([170])).
et_provenance_page('c306_2024_et_0170','et_ocs_306_2024',pages([37])).
et_source_paragraph('et_ocs_306_2024',171,'9.16.1. Primeiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_source_item('et_ocs_306_2024',171,'9.16.1').
et_source_location('et_ocs_306_2024',171,pages([37])).
et_specification('et_ocs_306_2024',171,'virtual_tape_storage_solution','documented_item','9.16.1. Primeiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0171','9.16.1','9.16.1. Primeiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
clause_of('c306_2024_et_0171','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0171','et_ocs_306_2024',paragraphs([171])).
et_provenance_page('c306_2024_et_0171','et_ocs_306_2024',pages([37])).
et_source_paragraph('et_ocs_306_2024',172,'9.16.2. Segundo ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_source_item('et_ocs_306_2024',172,'9.16.2').
et_source_location('et_ocs_306_2024',172,pages([37])).
et_specification('et_ocs_306_2024',172,'virtual_tape_storage_solution','documented_item','9.16.2. Segundo ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0172','9.16.2','9.16.2. Segundo ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
clause_of('c306_2024_et_0172','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0172','et_ocs_306_2024',paragraphs([172])).
et_provenance_page('c306_2024_et_0172','et_ocs_306_2024',pages([37])).
et_source_paragraph('et_ocs_306_2024',173,'9.16.3. Terceiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_source_item('et_ocs_306_2024',173,'9.16.3').
et_source_location('et_ocs_306_2024',173,pages([37])).
et_specification('et_ocs_306_2024',173,'virtual_tape_storage_solution','documented_item','9.16.3. Terceiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0173','9.16.3','9.16.3. Terceiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
clause_of('c306_2024_et_0173','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0173','et_ocs_306_2024',paragraphs([173])).
et_provenance_page('c306_2024_et_0173','et_ocs_306_2024',pages([37])).
et_source_paragraph('et_ocs_306_2024',174,'9.16.4. Quarto ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 37º ao 48º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
et_source_item('et_ocs_306_2024',174,'9.16.4').
et_source_location('et_ocs_306_2024',174,pages([37])).
et_specification('et_ocs_306_2024',174,'virtual_tape_storage_solution','documented_item','9.16.4. Quarto ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 37º ao 48º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0174','9.16.4','9.16.4. Quarto ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 37º ao 48º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES;').
clause_of('c306_2024_et_0174','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0174','et_ocs_306_2024',paragraphs([174])).
et_provenance_page('c306_2024_et_0174','et_ocs_306_2024',pages([37])).
et_source_paragraph('et_ocs_306_2024',175,'9.16.5. Quinto ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 49º ao 60º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES.').
et_source_item('et_ocs_306_2024',175,'9.16.5').
et_source_location('et_ocs_306_2024',175,pages([37])).
et_specification('et_ocs_306_2024',175,'virtual_tape_storage_solution','documented_item','9.16.5. Quinto ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 49º ao 60º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0175','9.16.5','9.16.5. Quinto ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 49º ao 60º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES.').
clause_of('c306_2024_et_0175','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0175','et_ocs_306_2024',paragraphs([175])).
et_provenance_page('c306_2024_et_0175','et_ocs_306_2024',pages([37])).
et_source_paragraph('et_ocs_306_2024',176,'9.17. Os pagamentos a serem efetuados em favor da Contratada estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo Contratada.').
et_source_item('et_ocs_306_2024',176,'9.17').
et_source_location('et_ocs_306_2024',176,pages([37])).
et_specification('et_ocs_306_2024',176,'virtual_tape_storage_solution','documented_item','9.17. Os pagamentos a serem efetuados em favor da Contratada estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo Contratada.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0176','9.17','9.17. Os pagamentos a serem efetuados em favor da Contratada estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo Contratada.').
clause_of('c306_2024_et_0176','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0176','et_ocs_306_2024',paragraphs([176])).
et_provenance_page('c306_2024_et_0176','et_ocs_306_2024',pages([37])).
et_source_paragraph('et_ocs_306_2024',177,'9.18. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada.').
et_source_item('et_ocs_306_2024',177,'9.18').
et_source_location('et_ocs_306_2024',177,pages([37])).
et_specification('et_ocs_306_2024',177,'virtual_tape_storage_solution','documented_item','9.18. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0177','9.18','9.18. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada.').
clause_of('c306_2024_et_0177','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0177','et_ocs_306_2024',paragraphs([177])).
et_provenance_page('c306_2024_et_0177','et_ocs_306_2024',pages([37])).
et_source_paragraph('et_ocs_306_2024',178,'9.19. O Contrato a ser celebrado com a vencedora do certame deverá ter os seguintes cronogramas de execução:').
et_source_item('et_ocs_306_2024',178,'9.19').
et_source_location('et_ocs_306_2024',178,pages([38])).
et_specification('et_ocs_306_2024',178,'virtual_tape_storage_solution','documented_item','9.19. O Contrato a ser celebrado com a vencedora do certame deverá ter os seguintes cronogramas de execução:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0178','9.19','9.19. O Contrato a ser celebrado com a vencedora do certame deverá ter os seguintes cronogramas de execução:').
clause_of('c306_2024_et_0178','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0178','et_ocs_306_2024',paragraphs([178])).
et_provenance_page('c306_2024_et_0178','et_ocs_306_2024',pages([38])).
et_source_paragraph('et_ocs_306_2024',179,'9.19.1. Cronograma 1 - Instalação e configuração: Vigência Sequência Atividade Duração').
et_source_item('et_ocs_306_2024',179,'9.19.1').
et_source_location('et_ocs_306_2024',179,pages([38])).
et_specification('et_ocs_306_2024',179,'virtual_tape_storage_solution','documented_item','9.19.1. Cronograma 1 - Instalação e configuração: Vigência Sequência Atividade Duração').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0179','9.19.1','9.19.1. Cronograma 1 - Instalação e configuração: Vigência Sequência Atividade Duração').
clause_of('c306_2024_et_0179','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0179','et_ocs_306_2024',paragraphs([179])).
et_provenance_page('c306_2024_et_0179','et_ocs_306_2024',pages([38])).
et_source_paragraph('et_ocs_306_2024',180,'1 Fornecimento do equipamento Até 60 dias corridos Até 3 meses').
et_source_item('et_ocs_306_2024',180,'1').
et_source_location('et_ocs_306_2024',180,pages([38])).
et_specification('et_ocs_306_2024',180,'virtual_tape_storage_solution','documented_item','1 Fornecimento do equipamento Até 60 dias corridos Até 3 meses').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0180','1','1 Fornecimento do equipamento Até 60 dias corridos Até 3 meses').
clause_of('c306_2024_et_0180','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0180','et_ocs_306_2024',paragraphs([180])).
et_provenance_page('c306_2024_et_0180','et_ocs_306_2024',pages([38])).
et_source_paragraph('et_ocs_306_2024',181,'2 Emissão do TRP do fornecimento n/a do equipamento').
et_source_item('et_ocs_306_2024',181,'2').
et_source_location('et_ocs_306_2024',181,pages([38])).
et_specification('et_ocs_306_2024',181,'virtual_tape_storage_solution','documented_item','2 Emissão do TRP do fornecimento n/a do equipamento').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0181','2','2 Emissão do TRP do fornecimento n/a do equipamento').
clause_of('c306_2024_et_0181','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0181','et_ocs_306_2024',paragraphs([181])).
et_provenance_page('c306_2024_et_0181','et_ocs_306_2024',pages([38])).
et_source_paragraph('et_ocs_306_2024',182,'3 Serviço de instalação e Até 15 dias corridos configuração').
et_source_item('et_ocs_306_2024',182,'3').
et_source_location('et_ocs_306_2024',182,pages([38])).
et_specification('et_ocs_306_2024',182,'virtual_tape_storage_solution','documented_item','3 Serviço de instalação e Até 15 dias corridos configuração').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0182','3','3 Serviço de instalação e Até 15 dias corridos configuração').
clause_of('c306_2024_et_0182','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0182','et_ocs_306_2024',paragraphs([182])).
et_provenance_page('c306_2024_et_0182','et_ocs_306_2024',pages([38])).
et_source_paragraph('et_ocs_306_2024',183,'4 Emissão do TRD da prestação do n/a serviço de instalação e configuração').
et_source_item('et_ocs_306_2024',183,'4').
et_source_location('et_ocs_306_2024',183,pages([38])).
et_specification('et_ocs_306_2024',183,'virtual_tape_storage_solution','documented_item','4 Emissão do TRD da prestação do n/a serviço de instalação e configuração').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0183','4','4 Emissão do TRD da prestação do n/a serviço de instalação e configuração').
clause_of('c306_2024_et_0183','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0183','et_ocs_306_2024',paragraphs([183])).
et_provenance_page('c306_2024_et_0183','et_ocs_306_2024',pages([38])).
et_source_paragraph('et_ocs_306_2024',184,'60 meses 5 Serviço de assistência técnica 60 meses').
et_source_item('et_ocs_306_2024',184,'60').
et_source_location('et_ocs_306_2024',184,pages([38])).
et_specification('et_ocs_306_2024',184,'virtual_tape_storage_solution','documented_item','60 meses 5 Serviço de assistência técnica 60 meses').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0184','60','60 meses 5 Serviço de assistência técnica 60 meses').
clause_of('c306_2024_et_0184','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0184','et_ocs_306_2024',paragraphs([184])).
et_provenance_page('c306_2024_et_0184','et_ocs_306_2024',pages([38])).
et_source_paragraph('et_ocs_306_2024',185,'9.19.2. Cronograma 2 - treinamento, substituição do equipamento e assistência técnica: Vigência Sequência Atividade Duração').
et_source_item('et_ocs_306_2024',185,'9.19.2').
et_source_location('et_ocs_306_2024',185,pages([38])).
et_specification('et_ocs_306_2024',185,'virtual_tape_storage_solution','documented_item','9.19.2. Cronograma 2 - treinamento, substituição do equipamento e assistência técnica: Vigência Sequência Atividade Duração').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0185','9.19.2','9.19.2. Cronograma 2 - treinamento, substituição do equipamento e assistência técnica: Vigência Sequência Atividade Duração').
clause_of('c306_2024_et_0185','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0185','et_ocs_306_2024',paragraphs([185])).
et_provenance_page('c306_2024_et_0185','et_ocs_306_2024',pages([38])).
et_source_paragraph('et_ocs_306_2024',186,'6 Serviço de treinamento Até 7 dias corridos').
et_source_item('et_ocs_306_2024',186,'6').
et_source_location('et_ocs_306_2024',186,pages([38])).
et_specification('et_ocs_306_2024',186,'virtual_tape_storage_solution','documented_item','6 Serviço de treinamento Até 7 dias corridos').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0186','6','6 Serviço de treinamento Até 7 dias corridos').
clause_of('c306_2024_et_0186','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0186','et_ocs_306_2024',paragraphs([186])).
et_provenance_page('c306_2024_et_0186','et_ocs_306_2024',pages([38])).
et_source_paragraph('et_ocs_306_2024',187,'7 Emissão do TRP da prestação do n/a serviço de treinamento Até 2 meses após 8 Substituição do equipamento atual Até 1 dia conclusão do pelo equipamento novo cronograma 1 9 Desmontagem do equipamento Até 30 dias corridos atual e retirada do data center').
et_source_item('et_ocs_306_2024',187,'7').
et_source_location('et_ocs_306_2024',187,pages([38])).
et_specification('et_ocs_306_2024',187,'virtual_tape_storage_solution','documented_item','7 Emissão do TRP da prestação do n/a serviço de treinamento Até 2 meses após 8 Substituição do equipamento atual Até 1 dia conclusão do pelo equipamento novo cronograma 1 9 Desmontagem do equipamento Até 30 dias corridos atual e retirada do data center').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0187','7','7 Emissão do TRP da prestação do n/a serviço de treinamento Até 2 meses após 8 Substituição do equipamento atual Até 1 dia conclusão do pelo equipamento novo cronograma 1 9 Desmontagem do equipamento Até 30 dias corridos atual e retirada do data center').
clause_of('c306_2024_et_0187','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0187','et_ocs_306_2024',paragraphs([187])).
et_provenance_page('c306_2024_et_0187','et_ocs_306_2024',pages([38])).
et_source_paragraph('et_ocs_306_2024',188,'10 Emissão do TRD do fornecimento n/a da solução.').
et_source_item('et_ocs_306_2024',188,'10').
et_source_location('et_ocs_306_2024',188,pages([38])).
et_specification('et_ocs_306_2024',188,'virtual_tape_storage_solution','documented_item','10 Emissão do TRD do fornecimento n/a da solução.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0188','10','10 Emissão do TRD do fornecimento n/a da solução.').
clause_of('c306_2024_et_0188','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0188','et_ocs_306_2024',paragraphs([188])).
et_provenance_page('c306_2024_et_0188','et_ocs_306_2024',pages([38])).
et_source_paragraph('et_ocs_306_2024',189,'10. GARANTIAS').
et_source_item('et_ocs_306_2024',189,'10').
et_source_location('et_ocs_306_2024',189,pages([38])).
et_specification('et_ocs_306_2024',189,'virtual_tape_storage_solution','documented_item','10. GARANTIAS').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0189','10','10. GARANTIAS').
clause_of('c306_2024_et_0189','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0189','et_ocs_306_2024',paragraphs([189])).
et_provenance_page('c306_2024_et_0189','et_ocs_306_2024',pages([38])).
et_source_paragraph('et_ocs_306_2024',190,'10.1. GARANTIA DO EQUIPAMENTO').
et_source_item('et_ocs_306_2024',190,'10.1').
et_source_location('et_ocs_306_2024',190,pages([38])).
et_specification('et_ocs_306_2024',190,'virtual_tape_storage_solution','documented_item','10.1. GARANTIA DO EQUIPAMENTO').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0190','10.1','10.1. GARANTIA DO EQUIPAMENTO').
clause_of('c306_2024_et_0190','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0190','et_ocs_306_2024',paragraphs([190])).
et_provenance_page('c306_2024_et_0190','et_ocs_306_2024',pages([38])).
et_source_paragraph('et_ocs_306_2024',191,'10.1.1. A Contratada deverá prestar garantia de funcionamento do equipamento que assegure ao BNDES a solução de qualquer erro ou defeito apresentado pelo equipamento fornecidos, definidos no objeto deste Edital, visando o reestabelecimento das funcionalidades constantes nos respectivos manuais e documentações pertinentes.').
et_source_item('et_ocs_306_2024',191,'10.1.1').
et_source_location('et_ocs_306_2024',191,pages([38,39])).
et_specification('et_ocs_306_2024',191,'virtual_tape_storage_solution','documented_item','10.1.1. A Contratada deverá prestar garantia de funcionamento do equipamento que assegure ao BNDES a solução de qualquer erro ou defeito apresentado pelo equipamento fornecidos, definidos no objeto deste Edital, visando o reestabelecimento das funcionalidades constantes nos respectivos manuais e documentações pertinentes.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0191','10.1.1','10.1.1. A Contratada deverá prestar garantia de funcionamento do equipamento que assegure ao BNDES a solução de qualquer erro ou defeito apresentado pelo equipamento fornecidos, definidos no objeto deste Edital, visando o reestabelecimento das funcionalidades constantes nos respectivos manuais e documentações pertinentes.').
clause_of('c306_2024_et_0191','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0191','et_ocs_306_2024',paragraphs([191])).
et_provenance_page('c306_2024_et_0191','et_ocs_306_2024',pages([38,39])).
et_source_paragraph('et_ocs_306_2024',192,'10.1.2. Durante o prazo de garantia de funcionamento do equipamento devem ser prestados serviços de assistência técnica, compreendendo manutenção corretiva com fornecimento de peças de reposição às expensas da Contratada.').
et_source_item('et_ocs_306_2024',192,'10.1.2').
et_source_location('et_ocs_306_2024',192,pages([39])).
et_specification('et_ocs_306_2024',192,'virtual_tape_storage_solution','documented_item','10.1.2. Durante o prazo de garantia de funcionamento do equipamento devem ser prestados serviços de assistência técnica, compreendendo manutenção corretiva com fornecimento de peças de reposição às expensas da Contratada.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0192','10.1.2','10.1.2. Durante o prazo de garantia de funcionamento do equipamento devem ser prestados serviços de assistência técnica, compreendendo manutenção corretiva com fornecimento de peças de reposição às expensas da Contratada.').
clause_of('c306_2024_et_0192','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0192','et_ocs_306_2024',paragraphs([192])).
et_provenance_page('c306_2024_et_0192','et_ocs_306_2024',pages([39])).
et_source_paragraph('et_ocs_306_2024',193,'10.1.3. A garantia de funcionamento do equipamento deverá ser de 5 (cinco) anos, contados a partir do TRD de instalação e configuração (item 9.8), por parte do BNDES.').
et_source_item('et_ocs_306_2024',193,'10.1.3').
et_source_location('et_ocs_306_2024',193,pages([39])).
et_specification('et_ocs_306_2024',193,'virtual_tape_storage_solution','documented_item','10.1.3. A garantia de funcionamento do equipamento deverá ser de 5 (cinco) anos, contados a partir do TRD de instalação e configuração (item 9.8), por parte do BNDES.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0193','10.1.3','10.1.3. A garantia de funcionamento do equipamento deverá ser de 5 (cinco) anos, contados a partir do TRD de instalação e configuração (item 9.8), por parte do BNDES.').
clause_of('c306_2024_et_0193','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0193','et_ocs_306_2024',paragraphs([193])).
et_provenance_page('c306_2024_et_0193','et_ocs_306_2024',pages([39])).
et_source_paragraph('et_ocs_306_2024',194,'10.1.4. Esta garantia deverá ser prestada nas instalações do BNDES (on-site), em regime de 24 (vinte e quatro) horas por 7 (sete) dias (24x7) para chamadas de manutenção, inclusive em feriados e finais de semana. Deverá ser disponibilizado serviço de atendimento por telefone para abertura e acompanhamento dos chamados técnicos.').
et_source_item('et_ocs_306_2024',194,'10.1.4').
et_source_location('et_ocs_306_2024',194,pages([39])).
et_specification('et_ocs_306_2024',194,'virtual_tape_storage_solution','documented_item','10.1.4. Esta garantia deverá ser prestada nas instalações do BNDES (on-site), em regime de 24 (vinte e quatro) horas por 7 (sete) dias (24x7) para chamadas de manutenção, inclusive em feriados e finais de semana. Deverá ser disponibilizado serviço de atendimento por telefone para abertura e acompanhamento dos chamados técnicos.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0194','10.1.4','10.1.4. Esta garantia deverá ser prestada nas instalações do BNDES (on-site), em regime de 24 (vinte e quatro) horas por 7 (sete) dias (24x7) para chamadas de manutenção, inclusive em feriados e finais de semana. Deverá ser disponibilizado serviço de atendimento por telefone para abertura e acompanhamento dos chamados técnicos.').
clause_of('c306_2024_et_0194','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0194','et_ocs_306_2024',paragraphs([194])).
et_provenance_page('c306_2024_et_0194','et_ocs_306_2024',pages([39])).
et_source_paragraph('et_ocs_306_2024',195,'10.1.5. A Contratada deverá fornecer lista com todos os dados necessários para abertura de chamados técnicos (p.ex.: códigos de identificação do equipamento, descrição, versão de firmware etc.).').
et_source_item('et_ocs_306_2024',195,'10.1.5').
et_source_location('et_ocs_306_2024',195,pages([39])).
et_specification('et_ocs_306_2024',195,'virtual_tape_storage_solution','documented_item','10.1.5. A Contratada deverá fornecer lista com todos os dados necessários para abertura de chamados técnicos (p.ex.: códigos de identificação do equipamento, descrição, versão de firmware etc.).').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0195','10.1.5','10.1.5. A Contratada deverá fornecer lista com todos os dados necessários para abertura de chamados técnicos (p.ex.: códigos de identificação do equipamento, descrição, versão de firmware etc.).').
clause_of('c306_2024_et_0195','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0195','et_ocs_306_2024',paragraphs([195])).
et_provenance_page('c306_2024_et_0195','et_ocs_306_2024',pages([39])).
et_source_paragraph('et_ocs_306_2024',196,'10.1.6. Todas as peças ou componentes utilizados, substituídos nos reparos deverão ser originais e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles inicialmente fornecidos. Despesas tais como transporte, tributos e seguros do equipamento ou dos componentes substituídos são de responsabilidade da Contratada.').
et_source_item('et_ocs_306_2024',196,'10.1.6').
et_source_location('et_ocs_306_2024',196,pages([39])).
et_specification('et_ocs_306_2024',196,'virtual_tape_storage_solution','documented_item','10.1.6. Todas as peças ou componentes utilizados, substituídos nos reparos deverão ser originais e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles inicialmente fornecidos. Despesas tais como transporte, tributos e seguros do equipamento ou dos componentes substituídos são de responsabilidade da Contratada.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0196','10.1.6','10.1.6. Todas as peças ou componentes utilizados, substituídos nos reparos deverão ser originais e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles inicialmente fornecidos. Despesas tais como transporte, tributos e seguros do equipamento ou dos componentes substituídos são de responsabilidade da Contratada.').
clause_of('c306_2024_et_0196','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0196','et_ocs_306_2024',paragraphs([196])).
et_provenance_page('c306_2024_et_0196','et_ocs_306_2024',pages([39])).
et_source_paragraph('et_ocs_306_2024',197,'10.1.7. Todos os serviços prestados no âmbito da garantia de funcionamento do equipamento, bem como a eventual substituição de peças, serão realizados sem qualquer ônus para o BNDES.').
et_source_item('et_ocs_306_2024',197,'10.1.7').
et_source_location('et_ocs_306_2024',197,pages([39])).
et_specification('et_ocs_306_2024',197,'virtual_tape_storage_solution','documented_item','10.1.7. Todos os serviços prestados no âmbito da garantia de funcionamento do equipamento, bem como a eventual substituição de peças, serão realizados sem qualquer ônus para o BNDES.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0197','10.1.7','10.1.7. Todos os serviços prestados no âmbito da garantia de funcionamento do equipamento, bem como a eventual substituição de peças, serão realizados sem qualquer ônus para o BNDES.').
clause_of('c306_2024_et_0197','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0197','et_ocs_306_2024',paragraphs([197])).
et_provenance_page('c306_2024_et_0197','et_ocs_306_2024',pages([39])).
et_source_paragraph('et_ocs_306_2024',198,'10.2. GARANTIA DE FUNCIONAMENTO DO SOFTWARE').
et_source_item('et_ocs_306_2024',198,'10.2').
et_source_location('et_ocs_306_2024',198,pages([39])).
et_specification('et_ocs_306_2024',198,'virtual_tape_storage_solution','documented_item','10.2. GARANTIA DE FUNCIONAMENTO DO SOFTWARE').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0198','10.2','10.2. GARANTIA DE FUNCIONAMENTO DO SOFTWARE').
clause_of('c306_2024_et_0198','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0198','et_ocs_306_2024',paragraphs([198])).
et_provenance_page('c306_2024_et_0198','et_ocs_306_2024',pages([39])).
et_source_paragraph('et_ocs_306_2024',199,'10.2.1. Os itens de software que compõem a solução, serão garantidos na totalidade de seu funcionamento, com direito a atualização de versões, sempre que necessário, por um período e tempo igual à garantia dos itens de hardware.').
et_source_item('et_ocs_306_2024',199,'10.2.1').
et_source_location('et_ocs_306_2024',199,pages([39])).
et_specification('et_ocs_306_2024',199,'virtual_tape_storage_solution','documented_item','10.2.1. Os itens de software que compõem a solução, serão garantidos na totalidade de seu funcionamento, com direito a atualização de versões, sempre que necessário, por um período e tempo igual à garantia dos itens de hardware.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0199','10.2.1','10.2.1. Os itens de software que compõem a solução, serão garantidos na totalidade de seu funcionamento, com direito a atualização de versões, sempre que necessário, por um período e tempo igual à garantia dos itens de hardware.').
clause_of('c306_2024_et_0199','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0199','et_ocs_306_2024',paragraphs([199])).
et_provenance_page('c306_2024_et_0199','et_ocs_306_2024',pages([39])).
et_source_paragraph('et_ocs_306_2024',200,'10.2.2. Ao final do prazo de garantia, o BNDES passará a deter as licenças de uso do software por tempo indeterminado, na última versão disponível quando do término da garantia.').
et_source_item('et_ocs_306_2024',200,'10.2.2').
et_source_location('et_ocs_306_2024',200,pages([39])).
et_specification('et_ocs_306_2024',200,'virtual_tape_storage_solution','documented_item','10.2.2. Ao final do prazo de garantia, o BNDES passará a deter as licenças de uso do software por tempo indeterminado, na última versão disponível quando do término da garantia.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0200','10.2.2','10.2.2. Ao final do prazo de garantia, o BNDES passará a deter as licenças de uso do software por tempo indeterminado, na última versão disponível quando do término da garantia.').
clause_of('c306_2024_et_0200','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0200','et_ocs_306_2024',paragraphs([200])).
et_provenance_page('c306_2024_et_0200','et_ocs_306_2024',pages([39])).
et_source_paragraph('et_ocs_306_2024',201,'10.2.3. Durante o prazo de garantia deverão ser fornecidas e instaladas as correções patches').
et_source_item('et_ocs_306_2024',201,'10.2.3').
et_source_location('et_ocs_306_2024',201,pages([39])).
et_specification('et_ocs_306_2024',201,'virtual_tape_storage_solution','documented_item','10.2.3. Durante o prazo de garantia deverão ser fornecidas e instaladas as correções patches').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0201','10.2.3','10.2.3. Durante o prazo de garantia deverão ser fornecidas e instaladas as correções patches').
clause_of('c306_2024_et_0201','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0201','et_ocs_306_2024',paragraphs([201])).
et_provenance_page('c306_2024_et_0201','et_ocs_306_2024',pages([39])).
et_source_paragraph('et_ocs_306_2024',202,'10.3. GARANTIA CONTRATUAL').
et_source_item('et_ocs_306_2024',202,'10.3').
et_source_location('et_ocs_306_2024',202,pages([39])).
et_specification('et_ocs_306_2024',202,'virtual_tape_storage_solution','documented_item','10.3. GARANTIA CONTRATUAL').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0202','10.3','10.3. GARANTIA CONTRATUAL').
clause_of('c306_2024_et_0202','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0202','et_ocs_306_2024',paragraphs([202])).
et_provenance_page('c306_2024_et_0202','et_ocs_306_2024',pages([39])).
et_source_paragraph('et_ocs_306_2024',203,'10.3.1. A Contratada deverá prestar garantia contratual, no valor de 5% (cinco por cento) do valor global do Contrato, no prazo de 10 dias úteis a contar do pedido formal do gestor do Contrato o que se sucederá à assinatura, prorrogável por igual período, a critério do BNDES. A garantia somente será liberada após o cumprimento integral das obrigações da Contratada e desde que não haja pendências para com o BNDES.').
et_source_item('et_ocs_306_2024',203,'10.3.1').
et_source_location('et_ocs_306_2024',203,pages([39,40])).
et_specification('et_ocs_306_2024',203,'virtual_tape_storage_solution','documented_item','10.3.1. A Contratada deverá prestar garantia contratual, no valor de 5% (cinco por cento) do valor global do Contrato, no prazo de 10 dias úteis a contar do pedido formal do gestor do Contrato o que se sucederá à assinatura, prorrogável por igual período, a critério do BNDES. A garantia somente será liberada após o cumprimento integral das obrigações da Contratada e desde que não haja pendências para com o BNDES.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0203','10.3.1','10.3.1. A Contratada deverá prestar garantia contratual, no valor de 5% (cinco por cento) do valor global do Contrato, no prazo de 10 dias úteis a contar do pedido formal do gestor do Contrato o que se sucederá à assinatura, prorrogável por igual período, a critério do BNDES. A garantia somente será liberada após o cumprimento integral das obrigações da Contratada e desde que não haja pendências para com o BNDES.').
clause_of('c306_2024_et_0203','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0203','et_ocs_306_2024',paragraphs([203])).
et_provenance_page('c306_2024_et_0203','et_ocs_306_2024',pages([39,40])).
et_source_paragraph('et_ocs_306_2024',204,'11. NÍVEIS DE SERVIÇO').
et_source_item('et_ocs_306_2024',204,'11').
et_source_location('et_ocs_306_2024',204,pages([40])).
et_specification('et_ocs_306_2024',204,'virtual_tape_storage_solution','documented_item','11. NÍVEIS DE SERVIÇO').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0204','11','11. NÍVEIS DE SERVIÇO').
clause_of('c306_2024_et_0204','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0204','et_ocs_306_2024',paragraphs([204])).
et_provenance_page('c306_2024_et_0204','et_ocs_306_2024',pages([40])).
et_source_paragraph('et_ocs_306_2024',205,'11.1. Com relação ao serviço de assistência técnica, a Contratada deverá garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES mensalmente durante o prazo de vigência do Contrato. Número Prazo de Máximo de Severidade Descrição Solução Ocorrências por Mês Indisponibilidade do subsistema de 4 horas Crítica 1 virtualização de cartuchos. corridas Parada ou degradação de algum elemento de hardware que ocasione perda ou degradação de funcionalidade, de desempenho ou de redundância, sem que ocorra indisponibilidade do subsistema de Alta virtualização de cartuchos. 2 dias 3 Exemplos: • perda de uma porta de rede, • parada de uma ventoinha • queima de uma das fontes de alimentação Problemas com solução de contorno disponível e que pouco impactam o uso ou o desempenho do equipamento, por exemplo: • Falha em canal de Média comunicação redundante 6 dias 5 • Problemas que criam algumas restrições à operação do sistema • Falha no sistema de call- home Outros eventos de menor severidade, que não causem impacto no funcionamento do equipamento, bem como quaisquer Baixa 10 dias 5 consultas para esclarecimento de questões técnicas, inclusive sobre a utilização dos seus softwares e utilitários (BVIR, Copy Export, etc)').
et_source_item('et_ocs_306_2024',205,'11.1').
et_source_location('et_ocs_306_2024',205,pages([40,41])).
et_specification('et_ocs_306_2024',205,'virtual_tape_storage_solution','documented_item','11.1. Com relação ao serviço de assistência técnica, a Contratada deverá garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES mensalmente durante o prazo de vigência do Contrato. Número Prazo de Máximo de Severidade Descrição Solução Ocorrências por Mês Indisponibilidade do subsistema de 4 horas Crítica 1 virtualização de cartuchos. corridas Parada ou degradação de algum elemento de hardware que ocasione perda ou degradação de funcionalidade, de desempenho ou de redundância, sem que ocorra indisponibilidade do subsistema de Alta virtualização de cartuchos. 2 dias 3 Exemplos: • perda de uma porta de rede, • parada de uma ventoinha • queima de uma das fontes de alimentação Problemas com solução de contorno disponível e que pouco impactam o uso ou o desempenho do equipamento, por exemplo: • Falha em canal de Média comunicação redundante 6 dias 5 • Problemas que criam algumas restrições à operação do sistema • Falha no sistema de call- home Outros eventos de menor severidade, que não causem impacto no funcionamento do equipamento, bem como quaisquer Baixa 10 dias 5 consultas para esclarecimento de questões técnicas, inclusive sobre a utilização dos seus softwares e utilitários (BVIR, Copy Export, etc)').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0205','11.1','11.1. Com relação ao serviço de assistência técnica, a Contratada deverá garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES mensalmente durante o prazo de vigência do Contrato. Número Prazo de Máximo de Severidade Descrição Solução Ocorrências por Mês Indisponibilidade do subsistema de 4 horas Crítica 1 virtualização de cartuchos. corridas Parada ou degradação de algum elemento de hardware que ocasione perda ou degradação de funcionalidade, de desempenho ou de redundância, sem que ocorra indisponibilidade do subsistema de Alta virtualização de cartuchos. 2 dias 3 Exemplos: • perda de uma porta de rede, • parada de uma ventoinha • queima de uma das fontes de alimentação Problemas com solução de contorno disponível e que pouco impactam o uso ou o desempenho do equipamento, por exemplo: • Falha em canal de Média comunicação redundante 6 dias 5 • Problemas que criam algumas restrições à operação do sistema • Falha no sistema de call- home Outros eventos de menor severidade, que não causem impacto no funcionamento do equipamento, bem como quaisquer Baixa 10 dias 5 consultas para esclarecimento de questões técnicas, inclusive sobre a utilização dos seus softwares e utilitários (BVIR, Copy Export, etc)').
clause_of('c306_2024_et_0205','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0205','et_ocs_306_2024',paragraphs([205])).
et_provenance_page('c306_2024_et_0205','et_ocs_306_2024',pages([40,41])).
et_source_paragraph('et_ocs_306_2024',206,'11.2. Os tempos de solução correspondem ao tempo decorrido entre a abertura e o fechamento do chamado para a solução do problema.').
et_source_item('et_ocs_306_2024',206,'11.2').
et_source_location('et_ocs_306_2024',206,pages([41])).
et_specification('et_ocs_306_2024',206,'virtual_tape_storage_solution','documented_item','11.2. Os tempos de solução correspondem ao tempo decorrido entre a abertura e o fechamento do chamado para a solução do problema.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0206','11.2','11.2. Os tempos de solução correspondem ao tempo decorrido entre a abertura e o fechamento do chamado para a solução do problema.').
clause_of('c306_2024_et_0206','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0206','et_ocs_306_2024',paragraphs([206])).
et_provenance_page('c306_2024_et_0206','et_ocs_306_2024',pages([41])).
et_source_paragraph('et_ocs_306_2024',207,'11.3. Uma vez que os serviços serão prestados em regime ininterrupto, os tempos de solução serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
et_source_item('et_ocs_306_2024',207,'11.3').
et_source_location('et_ocs_306_2024',207,pages([41])).
et_specification('et_ocs_306_2024',207,'virtual_tape_storage_solution','documented_item','11.3. Uma vez que os serviços serão prestados em regime ininterrupto, os tempos de solução serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0207','11.3','11.3. Uma vez que os serviços serão prestados em regime ininterrupto, os tempos de solução serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
clause_of('c306_2024_et_0207','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0207','et_ocs_306_2024',paragraphs([207])).
et_provenance_page('c306_2024_et_0207','et_ocs_306_2024',pages([41])).
et_source_paragraph('et_ocs_306_2024',208,'11.4. Não serão considerados os tempos das paradas programadas, isto é, paradas previamente acordadas com o BNDES com antecedência mínima de 24 horas, bem como os períodos abonados pelo BNDES, em razão da ocorrência de interrupções ou degradações no funcionamento do equipamento oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional.').
et_source_item('et_ocs_306_2024',208,'11.4').
et_source_location('et_ocs_306_2024',208,pages([41])).
et_specification('et_ocs_306_2024',208,'virtual_tape_storage_solution','documented_item','11.4. Não serão considerados os tempos das paradas programadas, isto é, paradas previamente acordadas com o BNDES com antecedência mínima de 24 horas, bem como os períodos abonados pelo BNDES, em razão da ocorrência de interrupções ou degradações no funcionamento do equipamento oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0208','11.4','11.4. Não serão considerados os tempos das paradas programadas, isto é, paradas previamente acordadas com o BNDES com antecedência mínima de 24 horas, bem como os períodos abonados pelo BNDES, em razão da ocorrência de interrupções ou degradações no funcionamento do equipamento oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional.').
clause_of('c306_2024_et_0208','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0208','et_ocs_306_2024',paragraphs([208])).
et_provenance_page('c306_2024_et_0208','et_ocs_306_2024',pages([41])).
et_source_paragraph('et_ocs_306_2024',209,'11.5. Na hipótese de descumprimento dos prazos de solução, definidos na tabela acima, a Contratada estará sujeita aos ajustes de pagamento descritos no item 1212.').
et_source_item('et_ocs_306_2024',209,'11.5').
et_source_location('et_ocs_306_2024',209,pages([41])).
et_specification('et_ocs_306_2024',209,'virtual_tape_storage_solution','documented_item','11.5. Na hipótese de descumprimento dos prazos de solução, definidos na tabela acima, a Contratada estará sujeita aos ajustes de pagamento descritos no item 1212.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0209','11.5','11.5. Na hipótese de descumprimento dos prazos de solução, definidos na tabela acima, a Contratada estará sujeita aos ajustes de pagamento descritos no item 1212.').
clause_of('c306_2024_et_0209','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0209','et_ocs_306_2024',paragraphs([209])).
et_provenance_page('c306_2024_et_0209','et_ocs_306_2024',pages([41])).
et_source_paragraph('et_ocs_306_2024',210,'12. AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_306_2024',210,'12').
et_source_location('et_ocs_306_2024',210,pages([41])).
et_specification('et_ocs_306_2024',210,'virtual_tape_storage_solution','documented_item','12. AJUSTES DE PAGAMENTO').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0210','12','12. AJUSTES DE PAGAMENTO').
clause_of('c306_2024_et_0210','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0210','et_ocs_306_2024',paragraphs([210])).
et_provenance_page('c306_2024_et_0210','et_ocs_306_2024',pages([41])).
et_source_paragraph('et_ocs_306_2024',211,'12.1. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 11, por problemas alheios ao BNDES, a critério da autoridade competente, ficará sujeita à aplicação dos seguintes descontos no valor anual, calculados sobre o valor da mesma: Nível de serviço Número de ocorrências violado Prazo de solução mensais (por Severidade ocorrência excedente) 0,4% por hora Crítica 0,6% excedente 0,08% por hora Alta 0,4% excedente 0,16% por dia Média 0,3% excedente 0,08% por dia Baixa 0,25% excedente').
et_source_item('et_ocs_306_2024',211,'12.1').
et_source_location('et_ocs_306_2024',211,pages([41])).
et_specification('et_ocs_306_2024',211,'virtual_tape_storage_solution','documented_item','12.1. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 11, por problemas alheios ao BNDES, a critério da autoridade competente, ficará sujeita à aplicação dos seguintes descontos no valor anual, calculados sobre o valor da mesma: Nível de serviço Número de ocorrências violado Prazo de solução mensais (por Severidade ocorrência excedente) 0,4% por hora Crítica 0,6% excedente 0,08% por hora Alta 0,4% excedente 0,16% por dia Média 0,3% excedente 0,08% por dia Baixa 0,25% excedente').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0211','12.1','12.1. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 11, por problemas alheios ao BNDES, a critério da autoridade competente, ficará sujeita à aplicação dos seguintes descontos no valor anual, calculados sobre o valor da mesma: Nível de serviço Número de ocorrências violado Prazo de solução mensais (por Severidade ocorrência excedente) 0,4% por hora Crítica 0,6% excedente 0,08% por hora Alta 0,4% excedente 0,16% por dia Média 0,3% excedente 0,08% por dia Baixa 0,25% excedente').
clause_of('c306_2024_et_0211','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0211','et_ocs_306_2024',paragraphs([211])).
et_provenance_page('c306_2024_et_0211','et_ocs_306_2024',pages([41])).
et_source_paragraph('et_ocs_306_2024',212,'12.2. Em caso de frações de hora ou dia, os descontos estabelecidos na tabela acima serão calculados proporcionalmente.').
et_source_item('et_ocs_306_2024',212,'12.2').
et_source_location('et_ocs_306_2024',212,pages([42])).
et_specification('et_ocs_306_2024',212,'virtual_tape_storage_solution','documented_item','12.2. Em caso de frações de hora ou dia, os descontos estabelecidos na tabela acima serão calculados proporcionalmente.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0212','12.2','12.2. Em caso de frações de hora ou dia, os descontos estabelecidos na tabela acima serão calculados proporcionalmente.').
clause_of('c306_2024_et_0212','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0212','et_ocs_306_2024',paragraphs([212])).
et_provenance_page('c306_2024_et_0212','et_ocs_306_2024',pages([42])).
et_source_paragraph('et_ocs_306_2024',213,'12.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_source_item('et_ocs_306_2024',213,'12.3').
et_source_location('et_ocs_306_2024',213,pages([42])).
et_specification('et_ocs_306_2024',213,'virtual_tape_storage_solution','documented_item','12.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0213','12.3','12.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
clause_of('c306_2024_et_0213','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0213','et_ocs_306_2024',paragraphs([213])).
et_provenance_page('c306_2024_et_0213','et_ocs_306_2024',pages([42])).
et_source_paragraph('et_ocs_306_2024',214,'12.4. Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço.').
et_source_item('et_ocs_306_2024',214,'12.4').
et_source_location('et_ocs_306_2024',214,pages([42])).
et_specification('et_ocs_306_2024',214,'virtual_tape_storage_solution','documented_item','12.4. Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0214','12.4','12.4. Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço.').
clause_of('c306_2024_et_0214','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0214','et_ocs_306_2024',paragraphs([214])).
et_provenance_page('c306_2024_et_0214','et_ocs_306_2024',pages([42])).
et_source_paragraph('et_ocs_306_2024',215,'12.5. No quinto e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
et_source_item('et_ocs_306_2024',215,'12.5').
et_source_location('et_ocs_306_2024',215,pages([42])).
et_specification('et_ocs_306_2024',215,'virtual_tape_storage_solution','documented_item','12.5. No quinto e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0215','12.5','12.5. No quinto e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal.').
clause_of('c306_2024_et_0215','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0215','et_ocs_306_2024',paragraphs([215])).
et_provenance_page('c306_2024_et_0215','et_ocs_306_2024',pages([42])).
et_source_paragraph('et_ocs_306_2024',216,'12.6. Os descontos efetuados no pagamento anual do serviço serão limitados a 15% (quinze por cento) de seu valor. Na hipótese em que a soma dos ajustes de pagamento exceda este limite, a Contratada estará sujeita também às penalidades previstas no item 14.').
et_source_item('et_ocs_306_2024',216,'12.6').
et_source_location('et_ocs_306_2024',216,pages([42])).
et_specification('et_ocs_306_2024',216,'virtual_tape_storage_solution','documented_item','12.6. Os descontos efetuados no pagamento anual do serviço serão limitados a 15% (quinze por cento) de seu valor. Na hipótese em que a soma dos ajustes de pagamento exceda este limite, a Contratada estará sujeita também às penalidades previstas no item 14.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0216','12.6','12.6. Os descontos efetuados no pagamento anual do serviço serão limitados a 15% (quinze por cento) de seu valor. Na hipótese em que a soma dos ajustes de pagamento exceda este limite, a Contratada estará sujeita também às penalidades previstas no item 14.').
clause_of('c306_2024_et_0216','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0216','et_ocs_306_2024',paragraphs([216])).
et_provenance_page('c306_2024_et_0216','et_ocs_306_2024',pages([42])).
et_source_paragraph('et_ocs_306_2024',217,'13. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Caberá à Contratada cumprir as disposições regulamentares pertinentes aos serviços a serem prestados, ficando ainda responsável, além de outras obrigações estipuladas no Contrato e neste ANEXO, por:').
et_source_item('et_ocs_306_2024',217,'13').
et_source_location('et_ocs_306_2024',217,pages([42])).
et_specification('et_ocs_306_2024',217,'virtual_tape_storage_solution','documented_item','13. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Caberá à Contratada cumprir as disposições regulamentares pertinentes aos serviços a serem prestados, ficando ainda responsável, além de outras obrigações estipuladas no Contrato e neste ANEXO, por:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0217','13','13. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Caberá à Contratada cumprir as disposições regulamentares pertinentes aos serviços a serem prestados, ficando ainda responsável, além de outras obrigações estipuladas no Contrato e neste ANEXO, por:').
clause_of('c306_2024_et_0217','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0217','et_ocs_306_2024',paragraphs([217])).
et_provenance_page('c306_2024_et_0217','et_ocs_306_2024',pages([42])).
et_source_paragraph('et_ocs_306_2024',218,'13.1. Responder, em relação aos seus empregados, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público;').
et_source_item('et_ocs_306_2024',218,'13.1').
et_source_location('et_ocs_306_2024',218,pages([42])).
et_specification('et_ocs_306_2024',218,'virtual_tape_storage_solution','documented_item','13.1. Responder, em relação aos seus empregados, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0218','13.1','13.1. Responder, em relação aos seus empregados, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público;').
clause_of('c306_2024_et_0218','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0218','et_ocs_306_2024',paragraphs([218])).
et_provenance_page('c306_2024_et_0218','et_ocs_306_2024',pages([42])).
et_source_paragraph('et_ocs_306_2024',219,'13.2. Responder pelos danos causados diretamente ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução dos serviços. A fiscalização ou o acompanhamento pelo BNDES não excluirá ou reduzirá essa responsabilidade;').
et_source_item('et_ocs_306_2024',219,'13.2').
et_source_location('et_ocs_306_2024',219,pages([42])).
et_specification('et_ocs_306_2024',219,'virtual_tape_storage_solution','documented_item','13.2. Responder pelos danos causados diretamente ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução dos serviços. A fiscalização ou o acompanhamento pelo BNDES não excluirá ou reduzirá essa responsabilidade;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0219','13.2','13.2. Responder pelos danos causados diretamente ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução dos serviços. A fiscalização ou o acompanhamento pelo BNDES não excluirá ou reduzirá essa responsabilidade;').
clause_of('c306_2024_et_0219','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0219','et_ocs_306_2024',paragraphs([219])).
et_provenance_page('c306_2024_et_0219','et_ocs_306_2024',pages([42])).
et_source_paragraph('et_ocs_306_2024',220,'13.3. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_source_item('et_ocs_306_2024',220,'13.3').
et_source_location('et_ocs_306_2024',220,pages([42])).
et_specification('et_ocs_306_2024',220,'virtual_tape_storage_solution','documented_item','13.3. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0220','13.3','13.3. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c306_2024_et_0220','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0220','et_ocs_306_2024',paragraphs([220])).
et_provenance_page('c306_2024_et_0220','et_ocs_306_2024',pages([42])).
et_source_paragraph('et_ocs_306_2024',221,'13.4. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
et_source_item('et_ocs_306_2024',221,'13.4').
et_source_location('et_ocs_306_2024',221,pages([42])).
et_specification('et_ocs_306_2024',221,'virtual_tape_storage_solution','documented_item','13.4. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0221','13.4','13.4. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz;').
clause_of('c306_2024_et_0221','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0221','et_ocs_306_2024',paragraphs([221])).
et_provenance_page('c306_2024_et_0221','et_ocs_306_2024',pages([42])).
et_source_paragraph('et_ocs_306_2024',222,'13.5. Indicar profissional para atuar como interlocutor do Contrato junto ao BNDES, participando, sempre que solicitado, de reuniões de acompanhamento dos serviços prestados;').
et_source_item('et_ocs_306_2024',222,'13.5').
et_source_location('et_ocs_306_2024',222,pages([42])).
et_specification('et_ocs_306_2024',222,'virtual_tape_storage_solution','documented_item','13.5. Indicar profissional para atuar como interlocutor do Contrato junto ao BNDES, participando, sempre que solicitado, de reuniões de acompanhamento dos serviços prestados;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0222','13.5','13.5. Indicar profissional para atuar como interlocutor do Contrato junto ao BNDES, participando, sempre que solicitado, de reuniões de acompanhamento dos serviços prestados;').
clause_of('c306_2024_et_0222','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0222','et_ocs_306_2024',paragraphs([222])).
et_provenance_page('c306_2024_et_0222','et_ocs_306_2024',pages([42])).
et_source_paragraph('et_ocs_306_2024',223,'13.6. Atender prontamente quaisquer exigências do representante da Administração, no que diz respeito às necessidades do BNDES;').
et_source_item('et_ocs_306_2024',223,'13.6').
et_source_location('et_ocs_306_2024',223,pages([43])).
et_specification('et_ocs_306_2024',223,'virtual_tape_storage_solution','documented_item','13.6. Atender prontamente quaisquer exigências do representante da Administração, no que diz respeito às necessidades do BNDES;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0223','13.6','13.6. Atender prontamente quaisquer exigências do representante da Administração, no que diz respeito às necessidades do BNDES;').
clause_of('c306_2024_et_0223','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0223','et_ocs_306_2024',paragraphs([223])).
et_provenance_page('c306_2024_et_0223','et_ocs_306_2024',pages([43])).
et_source_paragraph('et_ocs_306_2024',224,'13.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_item('et_ocs_306_2024',224,'13.7').
et_source_location('et_ocs_306_2024',224,pages([43])).
et_specification('et_ocs_306_2024',224,'virtual_tape_storage_solution','documented_item','13.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0224','13.7','13.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c306_2024_et_0224','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0224','et_ocs_306_2024',paragraphs([224])).
et_provenance_page('c306_2024_et_0224','et_ocs_306_2024',pages([43])).
et_source_paragraph('et_ocs_306_2024',225,'13.8. Identificar seus funcionários com crachás da empresa e informar ao BNDES os horários que estes efetuarão serviços nas dependências do BNDES, observando todas as leis e normas regulamentadoras (NR’s) relativas à segurança do trabalho, notadamente as que integrarem a Portaria do Ministério do Trabalho MTB 3.214/78, dentre outras aplicáveis à espécie;').
et_source_item('et_ocs_306_2024',225,'13.8').
et_source_location('et_ocs_306_2024',225,pages([43])).
et_specification('et_ocs_306_2024',225,'virtual_tape_storage_solution','documented_item','13.8. Identificar seus funcionários com crachás da empresa e informar ao BNDES os horários que estes efetuarão serviços nas dependências do BNDES, observando todas as leis e normas regulamentadoras (NR’s) relativas à segurança do trabalho, notadamente as que integrarem a Portaria do Ministério do Trabalho MTB 3.214/78, dentre outras aplicáveis à espécie;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0225','13.8','13.8. Identificar seus funcionários com crachás da empresa e informar ao BNDES os horários que estes efetuarão serviços nas dependências do BNDES, observando todas as leis e normas regulamentadoras (NR’s) relativas à segurança do trabalho, notadamente as que integrarem a Portaria do Ministério do Trabalho MTB 3.214/78, dentre outras aplicáveis à espécie;').
clause_of('c306_2024_et_0225','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0225','et_ocs_306_2024',paragraphs([225])).
et_provenance_page('c306_2024_et_0225','et_ocs_306_2024',pages([43])).
et_source_paragraph('et_ocs_306_2024',226,'13.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização nos serviços executados;').
et_source_item('et_ocs_306_2024',226,'13.9').
et_source_location('et_ocs_306_2024',226,pages([43])).
et_specification('et_ocs_306_2024',226,'virtual_tape_storage_solution','documented_item','13.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização nos serviços executados;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0226','13.9','13.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização nos serviços executados;').
clause_of('c306_2024_et_0226','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0226','et_ocs_306_2024',paragraphs([226])).
et_provenance_page('c306_2024_et_0226','et_ocs_306_2024',pages([43])).
et_source_paragraph('et_ocs_306_2024',227,'13.10. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_306_2024',227,'13.10').
et_source_location('et_ocs_306_2024',227,pages([43])).
et_specification('et_ocs_306_2024',227,'virtual_tape_storage_solution','documented_item','13.10. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0227','13.10','13.10. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c306_2024_et_0227','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0227','et_ocs_306_2024',paragraphs([227])).
et_provenance_page('c306_2024_et_0227','et_ocs_306_2024',pages([43])).
et_source_paragraph('et_ocs_306_2024',228,'13.11. Apresentar, antes do início da prestação dos serviços, e para cada profissional a ser alocado para atendimento ao BNDES, o Termo de Confidencialidade assinado, observado o modelo de Termo de Confidencialidade aprovado pelo BNDES;').
et_source_item('et_ocs_306_2024',228,'13.11').
et_source_location('et_ocs_306_2024',228,pages([43])).
et_specification('et_ocs_306_2024',228,'virtual_tape_storage_solution','documented_item','13.11. Apresentar, antes do início da prestação dos serviços, e para cada profissional a ser alocado para atendimento ao BNDES, o Termo de Confidencialidade assinado, observado o modelo de Termo de Confidencialidade aprovado pelo BNDES;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0228','13.11','13.11. Apresentar, antes do início da prestação dos serviços, e para cada profissional a ser alocado para atendimento ao BNDES, o Termo de Confidencialidade assinado, observado o modelo de Termo de Confidencialidade aprovado pelo BNDES;').
clause_of('c306_2024_et_0228','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0228','et_ocs_306_2024',paragraphs([228])).
et_provenance_page('c306_2024_et_0228','et_ocs_306_2024',pages([43])).
et_source_paragraph('et_ocs_306_2024',229,'13.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem 13.10 desta Cláusula;').
et_source_item('et_ocs_306_2024',229,'13.12').
et_source_location('et_ocs_306_2024',229,pages([43])).
et_specification('et_ocs_306_2024',229,'virtual_tape_storage_solution','documented_item','13.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem 13.10 desta Cláusula;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0229','13.12','13.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem 13.10 desta Cláusula;').
clause_of('c306_2024_et_0229','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0229','et_ocs_306_2024',paragraphs([229])).
et_provenance_page('c306_2024_et_0229','et_ocs_306_2024',pages([43])).
et_source_paragraph('et_ocs_306_2024',230,'13.13. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato;').
et_source_item('et_ocs_306_2024',230,'13.13').
et_source_location('et_ocs_306_2024',230,pages([43])).
et_specification('et_ocs_306_2024',230,'virtual_tape_storage_solution','documented_item','13.13. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0230','13.13','13.13. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato;').
clause_of('c306_2024_et_0230','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0230','et_ocs_306_2024',paragraphs([230])).
et_provenance_page('c306_2024_et_0230','et_ocs_306_2024',pages([43])).
et_source_paragraph('et_ocs_306_2024',231,'13.14. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso;').
et_source_item('et_ocs_306_2024',231,'13.14').
et_source_location('et_ocs_306_2024',231,pages([43])).
et_specification('et_ocs_306_2024',231,'virtual_tape_storage_solution','documented_item','13.14. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0231','13.14','13.14. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso;').
clause_of('c306_2024_et_0231','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0231','et_ocs_306_2024',paragraphs([231])).
et_provenance_page('c306_2024_et_0231','et_ocs_306_2024',pages([43])).
et_source_paragraph('et_ocs_306_2024',232,'13.15. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
et_source_item('et_ocs_306_2024',232,'13.15').
et_source_location('et_ocs_306_2024',232,pages([43])).
et_specification('et_ocs_306_2024',232,'virtual_tape_storage_solution','documented_item','13.15. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0232','13.15','13.15. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES;').
clause_of('c306_2024_et_0232','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0232','et_ocs_306_2024',paragraphs([232])).
et_provenance_page('c306_2024_et_0232','et_ocs_306_2024',pages([43])).
et_source_paragraph('et_ocs_306_2024',233,'13.16. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo a que venha ter acesso por força do serviço;').
et_source_item('et_ocs_306_2024',233,'13.16').
et_source_location('et_ocs_306_2024',233,pages([43])).
et_specification('et_ocs_306_2024',233,'virtual_tape_storage_solution','documented_item','13.16. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo a que venha ter acesso por força do serviço;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0233','13.16','13.16. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo a que venha ter acesso por força do serviço;').
clause_of('c306_2024_et_0233','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0233','et_ocs_306_2024',paragraphs([233])).
et_provenance_page('c306_2024_et_0233','et_ocs_306_2024',pages([43])).
et_source_paragraph('et_ocs_306_2024',234,'13.17. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato;').
et_source_item('et_ocs_306_2024',234,'13.17').
et_source_location('et_ocs_306_2024',234,pages([44])).
et_specification('et_ocs_306_2024',234,'virtual_tape_storage_solution','documented_item','13.17. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0234','13.17','13.17. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato;').
clause_of('c306_2024_et_0234','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0234','et_ocs_306_2024',paragraphs([234])).
et_provenance_page('c306_2024_et_0234','et_ocs_306_2024',pages([44])).
et_source_paragraph('et_ocs_306_2024',235,'13.18. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES; e').
et_source_item('et_ocs_306_2024',235,'13.18').
et_source_location('et_ocs_306_2024',235,pages([44])).
et_specification('et_ocs_306_2024',235,'virtual_tape_storage_solution','documented_item','13.18. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES; e').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0235','13.18','13.18. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES; e').
clause_of('c306_2024_et_0235','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0235','et_ocs_306_2024',paragraphs([235])).
et_provenance_page('c306_2024_et_0235','et_ocs_306_2024',pages([44])).
et_source_paragraph('et_ocs_306_2024',236,'13.19. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha fornecido.').
et_source_item('et_ocs_306_2024',236,'13.19').
et_source_location('et_ocs_306_2024',236,pages([44])).
et_specification('et_ocs_306_2024',236,'virtual_tape_storage_solution','documented_item','13.19. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha fornecido.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0236','13.19','13.19. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha fornecido.').
clause_of('c306_2024_et_0236','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0236','et_ocs_306_2024',paragraphs([236])).
et_provenance_page('c306_2024_et_0236','et_ocs_306_2024',pages([44])).
et_source_paragraph('et_ocs_306_2024',237,'14. PENALIDADES').
et_source_item('et_ocs_306_2024',237,'14').
et_source_location('et_ocs_306_2024',237,pages([44])).
et_specification('et_ocs_306_2024',237,'virtual_tape_storage_solution','documented_item','14. PENALIDADES').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0237','14','14. PENALIDADES').
clause_of('c306_2024_et_0237','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0237','et_ocs_306_2024',paragraphs([237])).
et_provenance_page('c306_2024_et_0237','et_ocs_306_2024',pages([44])).
et_source_paragraph('et_ocs_306_2024',238,'14.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades, observados os limites e condições previstos no Contrato:').
et_source_item('et_ocs_306_2024',238,'14.1').
et_source_location('et_ocs_306_2024',238,pages([44])).
et_specification('et_ocs_306_2024',238,'virtual_tape_storage_solution','documented_item','14.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades, observados os limites e condições previstos no Contrato:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0238','14.1','14.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades, observados os limites e condições previstos no Contrato:').
clause_of('c306_2024_et_0238','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0238','et_ocs_306_2024',paragraphs([238])).
et_provenance_page('c306_2024_et_0238','et_ocs_306_2024',pages([44])).
et_source_paragraph('et_ocs_306_2024',239,'14.1.1. Advertência;').
et_source_item('et_ocs_306_2024',239,'14.1.1').
et_source_location('et_ocs_306_2024',239,pages([44])).
et_specification('et_ocs_306_2024',239,'virtual_tape_storage_solution','documented_item','14.1.1. Advertência;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0239','14.1.1','14.1.1. Advertência;').
clause_of('c306_2024_et_0239','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0239','et_ocs_306_2024',paragraphs([239])).
et_provenance_page('c306_2024_et_0239','et_ocs_306_2024',pages([44])).
et_source_paragraph('et_ocs_306_2024',240,'14.1.2. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 11 e sendo ultrapassado o limite de ajuste de pagamento estabelecido no item 12.612, de 15% (quinze por cento) do valor do pagamento anual, serão aplicadas multas de acordo com a tabela abaixo, aplicadas sobre o valor global referente ao serviço de assistência técnica previsto no Contrato: Severidade Penalidade Critica Até 0,4% Alta Até 0,25% Média Até 0,16% Baixa Até 0,08%').
et_source_item('et_ocs_306_2024',240,'14.1.2').
et_source_location('et_ocs_306_2024',240,pages([44])).
et_specification('et_ocs_306_2024',240,'virtual_tape_storage_solution','documented_item','14.1.2. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 11 e sendo ultrapassado o limite de ajuste de pagamento estabelecido no item 12.612, de 15% (quinze por cento) do valor do pagamento anual, serão aplicadas multas de acordo com a tabela abaixo, aplicadas sobre o valor global referente ao serviço de assistência técnica previsto no Contrato: Severidade Penalidade Critica Até 0,4% Alta Até 0,25% Média Até 0,16% Baixa Até 0,08%').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0240','14.1.2','14.1.2. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 11 e sendo ultrapassado o limite de ajuste de pagamento estabelecido no item 12.612, de 15% (quinze por cento) do valor do pagamento anual, serão aplicadas multas de acordo com a tabela abaixo, aplicadas sobre o valor global referente ao serviço de assistência técnica previsto no Contrato: Severidade Penalidade Critica Até 0,4% Alta Até 0,25% Média Até 0,16% Baixa Até 0,08%').
clause_of('c306_2024_et_0240','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0240','et_ocs_306_2024',paragraphs([240])).
et_provenance_page('c306_2024_et_0240','et_ocs_306_2024',pages([44])).
et_source_paragraph('et_ocs_306_2024',241,'14.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, para o descumprimento de quaisquer outras obrigações contratuais e;').
et_source_item('et_ocs_306_2024',241,'14.1.3').
et_source_location('et_ocs_306_2024',241,pages([44])).
et_specification('et_ocs_306_2024',241,'virtual_tape_storage_solution','documented_item','14.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, para o descumprimento de quaisquer outras obrigações contratuais e;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0241','14.1.3','14.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, para o descumprimento de quaisquer outras obrigações contratuais e;').
clause_of('c306_2024_et_0241','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0241','et_ocs_306_2024',paragraphs([241])).
et_provenance_page('c306_2024_et_0241','et_ocs_306_2024',pages([44])).
et_source_paragraph('et_ocs_306_2024',242,'14.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e da gravidade da infração cometida.').
et_source_item('et_ocs_306_2024',242,'14.1.4').
et_source_location('et_ocs_306_2024',242,pages([44])).
et_specification('et_ocs_306_2024',242,'virtual_tape_storage_solution','documented_item','14.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e da gravidade da infração cometida.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0242','14.1.4','14.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e da gravidade da infração cometida.').
clause_of('c306_2024_et_0242','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0242','et_ocs_306_2024',paragraphs([242])).
et_provenance_page('c306_2024_et_0242','et_ocs_306_2024',pages([44])).
et_source_paragraph('et_ocs_306_2024',243,'14.2. O total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato.').
et_source_item('et_ocs_306_2024',243,'14.2').
et_source_location('et_ocs_306_2024',243,pages([44])).
et_specification('et_ocs_306_2024',243,'virtual_tape_storage_solution','documented_item','14.2. O total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0243','14.2','14.2. O total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato.').
clause_of('c306_2024_et_0243','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0243','et_ocs_306_2024',paragraphs([243])).
et_provenance_page('c306_2024_et_0243','et_ocs_306_2024',pages([44])).
et_source_paragraph('et_ocs_306_2024',244,'14.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa.').
et_source_item('et_ocs_306_2024',244,'14.3').
et_source_location('et_ocs_306_2024',244,pages([44])).
et_specification('et_ocs_306_2024',244,'virtual_tape_storage_solution','documented_item','14.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0244','14.3','14.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa.').
clause_of('c306_2024_et_0244','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0244','et_ocs_306_2024',paragraphs([244])).
et_provenance_page('c306_2024_et_0244','et_ocs_306_2024',pages([44])).
et_source_paragraph('et_ocs_306_2024',245,'15. REAJUSTE').
et_source_item('et_ocs_306_2024',245,'15').
et_source_location('et_ocs_306_2024',245,pages([44])).
et_specification('et_ocs_306_2024',245,'virtual_tape_storage_solution','documented_item','15. REAJUSTE').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0245','15','15. REAJUSTE').
clause_of('c306_2024_et_0245','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0245','et_ocs_306_2024',paragraphs([245])).
et_provenance_page('c306_2024_et_0245','et_ocs_306_2024',pages([44])).
et_source_paragraph('et_ocs_306_2024',246,'15.1. O reajuste será efetivado pela aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da respectiva proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
et_source_item('et_ocs_306_2024',246,'15.1').
et_source_location('et_ocs_306_2024',246,pages([45])).
et_specification('et_ocs_306_2024',246,'virtual_tape_storage_solution','documented_item','15.1. O reajuste será efetivado pela aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da respectiva proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0246','15.1','15.1. O reajuste será efetivado pela aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da respectiva proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
clause_of('c306_2024_et_0246','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0246','et_ocs_306_2024',paragraphs([246])).
et_provenance_page('c306_2024_et_0246','et_ocs_306_2024',pages([45])).
et_source_paragraph('et_ocs_306_2024',247,'16. CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_306_2024',247,'16').
et_source_location('et_ocs_306_2024',247,pages([45])).
et_specification('et_ocs_306_2024',247,'virtual_tape_storage_solution','documented_item','16. CONDIÇÕES DE PAGAMENTO').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0247','16','16. CONDIÇÕES DE PAGAMENTO').
clause_of('c306_2024_et_0247','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0247','et_ocs_306_2024',paragraphs([247])).
et_provenance_page('c306_2024_et_0247','et_ocs_306_2024',pages([45])).
et_source_paragraph('et_ocs_306_2024',248,'16.1. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo ao Contratado, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
et_source_item('et_ocs_306_2024',248,'16.1').
et_source_location('et_ocs_306_2024',248,pages([45])).
et_specification('et_ocs_306_2024',248,'virtual_tape_storage_solution','documented_item','16.1. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo ao Contratado, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0248','16.1','16.1. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo ao Contratado, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES.').
clause_of('c306_2024_et_0248','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0248','et_ocs_306_2024',paragraphs([248])).
et_provenance_page('c306_2024_et_0248','et_ocs_306_2024',pages([45])).
et_source_paragraph('et_ocs_306_2024',249,'16.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado ao Contratado emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_306_2024',249,'16.2').
et_source_location('et_ocs_306_2024',249,pages([45])).
et_specification('et_ocs_306_2024',249,'virtual_tape_storage_solution','documented_item','16.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado ao Contratado emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0249','16.2','16.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado ao Contratado emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c306_2024_et_0249','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0249','et_ocs_306_2024',paragraphs([249])).
et_provenance_page('c306_2024_et_0249','et_ocs_306_2024',pages([45])).
et_source_paragraph('et_ocs_306_2024',250,'16.3. Os pagamentos relativos ao fornecimento do equipamento e aos serviços de Instalação e Configuração e de Treinamento, serão efetuados após a emissão dos respectivos Termos de Recebimento Definitivo, conforme os cronogramas descritos no item 9.19.').
et_source_item('et_ocs_306_2024',250,'16.3').
et_source_location('et_ocs_306_2024',250,pages([45])).
et_specification('et_ocs_306_2024',250,'virtual_tape_storage_solution','documented_item','16.3. Os pagamentos relativos ao fornecimento do equipamento e aos serviços de Instalação e Configuração e de Treinamento, serão efetuados após a emissão dos respectivos Termos de Recebimento Definitivo, conforme os cronogramas descritos no item 9.19.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0250','16.3','16.3. Os pagamentos relativos ao fornecimento do equipamento e aos serviços de Instalação e Configuração e de Treinamento, serão efetuados após a emissão dos respectivos Termos de Recebimento Definitivo, conforme os cronogramas descritos no item 9.19.').
clause_of('c306_2024_et_0250','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0250','et_ocs_306_2024',paragraphs([250])).
et_provenance_page('c306_2024_et_0250','et_ocs_306_2024',pages([45])).
et_source_paragraph('et_ocs_306_2024',251,'17. VIGÊNCIA DO CONTRATO').
et_source_item('et_ocs_306_2024',251,'17').
et_source_location('et_ocs_306_2024',251,pages([45])).
et_specification('et_ocs_306_2024',251,'virtual_tape_storage_solution','documented_item','17. VIGÊNCIA DO CONTRATO').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0251','17','17. VIGÊNCIA DO CONTRATO').
clause_of('c306_2024_et_0251','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0251','et_ocs_306_2024',paragraphs([251])).
et_provenance_page('c306_2024_et_0251','et_ocs_306_2024',pages([45])).
et_source_paragraph('et_ocs_306_2024',252,'17.1. A vigência do Contrato deverá ser conforme abaixo, refletindo resumidamente os cronogramas descritos no item 9.19:').
et_source_item('et_ocs_306_2024',252,'17.1').
et_source_location('et_ocs_306_2024',252,pages([45])).
et_specification('et_ocs_306_2024',252,'virtual_tape_storage_solution','documented_item','17.1. A vigência do Contrato deverá ser conforme abaixo, refletindo resumidamente os cronogramas descritos no item 9.19:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0252','17.1','17.1. A vigência do Contrato deverá ser conforme abaixo, refletindo resumidamente os cronogramas descritos no item 9.19:').
clause_of('c306_2024_et_0252','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0252','et_ocs_306_2024',paragraphs([252])).
et_provenance_page('c306_2024_et_0252','et_ocs_306_2024',pages([45])).
et_source_paragraph('et_ocs_306_2024',253,'17.1.1. de até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e').
et_source_item('et_ocs_306_2024',253,'17.1.1').
et_source_location('et_ocs_306_2024',253,pages([45])).
et_specification('et_ocs_306_2024',253,'virtual_tape_storage_solution','documented_item','17.1.1. de até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0253','17.1.1','17.1.1. de até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e').
clause_of('c306_2024_et_0253','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0253','et_ocs_306_2024',paragraphs([253])).
et_provenance_page('c306_2024_et_0253','et_ocs_306_2024',pages([45])).
et_source_paragraph('et_ocs_306_2024',254,'17.1.2. de 60 (sessenta) meses, contados da data de emissão do Termo de Recebimento Definitivo do Serviço de Instalação e Configuração, em relação aos serviços de Assistência Técnica.').
et_source_item('et_ocs_306_2024',254,'17.1.2').
et_source_location('et_ocs_306_2024',254,pages([45])).
et_specification('et_ocs_306_2024',254,'virtual_tape_storage_solution','documented_item','17.1.2. de 60 (sessenta) meses, contados da data de emissão do Termo de Recebimento Definitivo do Serviço de Instalação e Configuração, em relação aos serviços de Assistência Técnica.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0254','17.1.2','17.1.2. de 60 (sessenta) meses, contados da data de emissão do Termo de Recebimento Definitivo do Serviço de Instalação e Configuração, em relação aos serviços de Assistência Técnica.').
clause_of('c306_2024_et_0254','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0254','et_ocs_306_2024',paragraphs([254])).
et_provenance_page('c306_2024_et_0254','et_ocs_306_2024',pages([45])).
et_source_paragraph('et_ocs_306_2024',255,'18. PLANILHA DE PREÇOS E DOCUMENTAÇÃO RELACIONADA À PROPOSTA').
et_source_item('et_ocs_306_2024',255,'18').
et_source_location('et_ocs_306_2024',255,pages([45])).
et_specification('et_ocs_306_2024',255,'virtual_tape_storage_solution','documented_item','18. PLANILHA DE PREÇOS E DOCUMENTAÇÃO RELACIONADA À PROPOSTA').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0255','18','18. PLANILHA DE PREÇOS E DOCUMENTAÇÃO RELACIONADA À PROPOSTA').
clause_of('c306_2024_et_0255','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0255','et_ocs_306_2024',paragraphs([255])).
et_provenance_page('c306_2024_et_0255','et_ocs_306_2024',pages([45])).
et_source_paragraph('et_ocs_306_2024',256,'18.1. A Contratada deve apresentar Planilha de Preços, conforme modelo apresentado a seguir: Valor Total máximo Item Quantidade Valor Unitário (Qtd. X Vl. Unitário) Componentes de hardware do subsistema').
et_source_item('et_ocs_306_2024',256,'18.1').
et_source_location('et_ocs_306_2024',256,pages([45,46])).
et_specification('et_ocs_306_2024',256,'virtual_tape_storage_solution','documented_item','18.1. A Contratada deve apresentar Planilha de Preços, conforme modelo apresentado a seguir: Valor Total máximo Item Quantidade Valor Unitário (Qtd. X Vl. Unitário) Componentes de hardware do subsistema').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0256','18.1','18.1. A Contratada deve apresentar Planilha de Preços, conforme modelo apresentado a seguir: Valor Total máximo Item Quantidade Valor Unitário (Qtd. X Vl. Unitário) Componentes de hardware do subsistema').
clause_of('c306_2024_et_0256','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0256','et_ocs_306_2024',paragraphs([256])).
et_provenance_page('c306_2024_et_0256','et_ocs_306_2024',pages([45,46])).
et_source_paragraph('et_ocs_306_2024',257,'1 R$ R$ de virtualização de fitas Componentes de software do subsistema').
et_source_item('et_ocs_306_2024',257,'1').
et_source_location('et_ocs_306_2024',257,pages([46])).
et_specification('et_ocs_306_2024',257,'virtual_tape_storage_solution','documented_item','1 R$ R$ de virtualização de fitas Componentes de software do subsistema').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0257','1','1 R$ R$ de virtualização de fitas Componentes de software do subsistema').
clause_of('c306_2024_et_0257','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0257','et_ocs_306_2024',paragraphs([257])).
et_provenance_page('c306_2024_et_0257','et_ocs_306_2024',pages([46])).
et_source_paragraph('et_ocs_306_2024',258,'1 R$ R$ de virtualização de fitas R$ Assistência Técnica (por ano) 5 R$ Instalação e Configuração da Solução 1 R$ R$ Treinamento na Solução 1 R$ R$ Valor Global Máximo R$').
et_source_item('et_ocs_306_2024',258,'1').
et_source_location('et_ocs_306_2024',258,pages([46])).
et_specification('et_ocs_306_2024',258,'virtual_tape_storage_solution','documented_item','1 R$ R$ de virtualização de fitas R$ Assistência Técnica (por ano) 5 R$ Instalação e Configuração da Solução 1 R$ R$ Treinamento na Solução 1 R$ R$ Valor Global Máximo R$').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0258','1','1 R$ R$ de virtualização de fitas R$ Assistência Técnica (por ano) 5 R$ Instalação e Configuração da Solução 1 R$ R$ Treinamento na Solução 1 R$ R$ Valor Global Máximo R$').
clause_of('c306_2024_et_0258','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0258','et_ocs_306_2024',paragraphs([258])).
et_provenance_page('c306_2024_et_0258','et_ocs_306_2024',pages([46])).
et_source_paragraph('et_ocs_306_2024',259,'18.2. Caso o LICITANTE melhor classificado na etapa de lances não seja o próprio fabricante, deverá apresentar declaração de que pertence ao quadro de parceiros ou distribuidores do fabricante para fornecimento das licenças e prestação do serviço de atualização e suporte técnico correlato. Caso o BNDES julgue necessário, poderá proceder diligência ao fabricante ou consultar seu site visando à comprovação de que o LICITANTE está autorizado a revender as licenças e prestar o serviço.').
et_source_item('et_ocs_306_2024',259,'18.2').
et_source_location('et_ocs_306_2024',259,pages([46])).
et_specification('et_ocs_306_2024',259,'virtual_tape_storage_solution','documented_item','18.2. Caso o LICITANTE melhor classificado na etapa de lances não seja o próprio fabricante, deverá apresentar declaração de que pertence ao quadro de parceiros ou distribuidores do fabricante para fornecimento das licenças e prestação do serviço de atualização e suporte técnico correlato. Caso o BNDES julgue necessário, poderá proceder diligência ao fabricante ou consultar seu site visando à comprovação de que o LICITANTE está autorizado a revender as licenças e prestar o serviço.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0259','18.2','18.2. Caso o LICITANTE melhor classificado na etapa de lances não seja o próprio fabricante, deverá apresentar declaração de que pertence ao quadro de parceiros ou distribuidores do fabricante para fornecimento das licenças e prestação do serviço de atualização e suporte técnico correlato. Caso o BNDES julgue necessário, poderá proceder diligência ao fabricante ou consultar seu site visando à comprovação de que o LICITANTE está autorizado a revender as licenças e prestar o serviço.').
clause_of('c306_2024_et_0259','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0259','et_ocs_306_2024',paragraphs([259])).
et_provenance_page('c306_2024_et_0259','et_ocs_306_2024',pages([46])).
et_source_paragraph('et_ocs_306_2024',260,'18.3. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. Deverão estar contidos ainda todos os custos marginais referentes à prestação dos serviços.').
et_source_item('et_ocs_306_2024',260,'18.3').
et_source_location('et_ocs_306_2024',260,pages([46])).
et_specification('et_ocs_306_2024',260,'virtual_tape_storage_solution','documented_item','18.3. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. Deverão estar contidos ainda todos os custos marginais referentes à prestação dos serviços.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0260','18.3','18.3. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. Deverão estar contidos ainda todos os custos marginais referentes à prestação dos serviços.').
clause_of('c306_2024_et_0260','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0260','et_ocs_306_2024',paragraphs([260])).
et_provenance_page('c306_2024_et_0260','et_ocs_306_2024',pages([46])).
et_source_paragraph('et_ocs_306_2024',261,'18.4. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo clara e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_306_2024',261,'18.4').
et_source_location('et_ocs_306_2024',261,pages([46])).
et_specification('et_ocs_306_2024',261,'virtual_tape_storage_solution','documented_item','18.4. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo clara e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0261','18.4','18.4. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo clara e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c306_2024_et_0261','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0261','et_ocs_306_2024',paragraphs([261])).
et_provenance_page('c306_2024_et_0261','et_ocs_306_2024',pages([46])).
et_source_paragraph('et_ocs_306_2024',262,'18.5. Também deverá ser anexada à proposta uma declaração do próprio Licitante de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
et_source_item('et_ocs_306_2024',262,'18.5').
et_source_location('et_ocs_306_2024',262,pages([46])).
et_specification('et_ocs_306_2024',262,'virtual_tape_storage_solution','documented_item','18.5. Também deverá ser anexada à proposta uma declaração do próprio Licitante de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0262','18.5','18.5. Também deverá ser anexada à proposta uma declaração do próprio Licitante de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
clause_of('c306_2024_et_0262','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0262','et_ocs_306_2024',paragraphs([262])).
et_provenance_page('c306_2024_et_0262','et_ocs_306_2024',pages([46])).
et_source_paragraph('et_ocs_306_2024',263,'19. VALORES ESTIMADOS E MÁXIMOS').
et_source_item('et_ocs_306_2024',263,'19').
et_source_location('et_ocs_306_2024',263,pages([46])).
et_specification('et_ocs_306_2024',263,'virtual_tape_storage_solution','documented_item','19. VALORES ESTIMADOS E MÁXIMOS').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0263','19','19. VALORES ESTIMADOS E MÁXIMOS').
clause_of('c306_2024_et_0263','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0263','et_ocs_306_2024',paragraphs([263])).
et_provenance_page('c306_2024_et_0263','et_ocs_306_2024',pages([46])).
et_source_paragraph('et_ocs_306_2024',264,'19.1. O valor global máximo estimado para a contratação é de 2.047.977,81 (dois milhões, quarenta e sete mil, novecentos e setenta e sete reais e oitenta e um centavos), devendo o valor unitário de cada serviço ser considerado o máximo aceito na licitação, sendo:').
et_source_item('et_ocs_306_2024',264,'19.1').
et_source_location('et_ocs_306_2024',264,pages([46])).
et_specification('et_ocs_306_2024',264,'virtual_tape_storage_solution','documented_item','19.1. O valor global máximo estimado para a contratação é de 2.047.977,81 (dois milhões, quarenta e sete mil, novecentos e setenta e sete reais e oitenta e um centavos), devendo o valor unitário de cada serviço ser considerado o máximo aceito na licitação, sendo:').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0264','19.1','19.1. O valor global máximo estimado para a contratação é de 2.047.977,81 (dois milhões, quarenta e sete mil, novecentos e setenta e sete reais e oitenta e um centavos), devendo o valor unitário de cada serviço ser considerado o máximo aceito na licitação, sendo:').
clause_of('c306_2024_et_0264','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0264','et_ocs_306_2024',paragraphs([264])).
et_provenance_page('c306_2024_et_0264','et_ocs_306_2024',pages([46])).
et_source_paragraph('et_ocs_306_2024',265,'19.1.1. até R$ 1.115.174,54 (um milhão, cento e quinze mil, cento e setenta e quatro reais e cinquenta e quadro centavos) referentes aos componentes de hardware e de software de um subsistema de virtualização de fitas (VTS);').
et_source_item('et_ocs_306_2024',265,'19.1.1').
et_source_location('et_ocs_306_2024',265,pages([47])).
et_specification('et_ocs_306_2024',265,'virtual_tape_storage_solution','documented_item','19.1.1. até R$ 1.115.174,54 (um milhão, cento e quinze mil, cento e setenta e quatro reais e cinquenta e quadro centavos) referentes aos componentes de hardware e de software de um subsistema de virtualização de fitas (VTS);').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0265','19.1.1','19.1.1. até R$ 1.115.174,54 (um milhão, cento e quinze mil, cento e setenta e quatro reais e cinquenta e quadro centavos) referentes aos componentes de hardware e de software de um subsistema de virtualização de fitas (VTS);').
clause_of('c306_2024_et_0265','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0265','et_ocs_306_2024',paragraphs([265])).
et_provenance_page('c306_2024_et_0265','et_ocs_306_2024',pages([47])).
et_source_paragraph('et_ocs_306_2024',266,'19.1.2. até R$ 175.169,80(cento e setenta e cinco mil, cento e sessenta e nove reais e oitenta centavos) referentes ao Serviço de Instalação e Configuração;').
et_source_item('et_ocs_306_2024',266,'19.1.2').
et_source_location('et_ocs_306_2024',266,pages([47])).
et_specification('et_ocs_306_2024',266,'virtual_tape_storage_solution','documented_item','19.1.2. até R$ 175.169,80(cento e setenta e cinco mil, cento e sessenta e nove reais e oitenta centavos) referentes ao Serviço de Instalação e Configuração;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0266','19.1.2','19.1.2. até R$ 175.169,80(cento e setenta e cinco mil, cento e sessenta e nove reais e oitenta centavos) referentes ao Serviço de Instalação e Configuração;').
clause_of('c306_2024_et_0266','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0266','et_ocs_306_2024',paragraphs([266])).
et_provenance_page('c306_2024_et_0266','et_ocs_306_2024',pages([47])).
et_source_paragraph('et_ocs_306_2024',267,'19.1.3. até R$ 58.147,47 (cinquenta e oito mil, cento e quarenta e sete reais e quarenta e sete centavos) referentes ao Serviço de Treinamento;').
et_source_item('et_ocs_306_2024',267,'19.1.3').
et_source_location('et_ocs_306_2024',267,pages([47])).
et_specification('et_ocs_306_2024',267,'virtual_tape_storage_solution','documented_item','19.1.3. até R$ 58.147,47 (cinquenta e oito mil, cento e quarenta e sete reais e quarenta e sete centavos) referentes ao Serviço de Treinamento;').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0267','19.1.3','19.1.3. até R$ 58.147,47 (cinquenta e oito mil, cento e quarenta e sete reais e quarenta e sete centavos) referentes ao Serviço de Treinamento;').
clause_of('c306_2024_et_0267','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0267','et_ocs_306_2024',paragraphs([267])).
et_provenance_page('c306_2024_et_0267','et_ocs_306_2024',pages([47])).
et_source_paragraph('et_ocs_306_2024',268,'19.1.4. até R$ 699.486,00 (seiscentos e noventa e nove mil, quatrocentos e oitenta e seis reais) referentes a 5 anos do Serviço de Assistência Técnica, ou seja, até R$ 139.897,20 (cento e trinta e nove mil, oitocentos e noventa e sete reais e vinte centavos) por ano.').
et_source_item('et_ocs_306_2024',268,'19.1.4').
et_source_location('et_ocs_306_2024',268,pages([47])).
et_specification('et_ocs_306_2024',268,'virtual_tape_storage_solution','documented_item','19.1.4. até R$ 699.486,00 (seiscentos e noventa e nove mil, quatrocentos e oitenta e seis reais) referentes a 5 anos do Serviço de Assistência Técnica, ou seja, até R$ 139.897,20 (cento e trinta e nove mil, oitocentos e noventa e sete reais e vinte centavos) por ano.').
contract_clause('contrato_ocs_306_2024','c306_2024_et_0268','19.1.4','19.1.4. até R$ 699.486,00 (seiscentos e noventa e nove mil, quatrocentos e oitenta e seis reais) referentes a 5 anos do Serviço de Assistência Técnica, ou seja, até R$ 139.897,20 (cento e trinta e nove mil, oitocentos e noventa e sete reais e vinte centavos) por ano.').
clause_of('c306_2024_et_0268','contrato_ocs_306_2024').
et_provenance('c306_2024_et_0268','et_ocs_306_2024',paragraphs([268])).
et_provenance_page('c306_2024_et_0268','et_ocs_306_2024',pages([47])).
et_document_link('et_ocs_306_2024','contrato_ocs_306_2024','c306_2024_main_0004').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a aquisição de solução de virtualização de fitas magnéticas, bem como a prestação de serviços de instalação, treinamento e assistência técnica, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 019/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c306_2024_norm_0001','contrato_ocs_306_2024').
contract_provenance('c306_2024_norm_0001','doc_ocs_306_2024',paragraphs([4])).
contract_provenance_page('c306_2024_norm_0001','doc_ocs_306_2024',pages([1])).
document_unit_parent('c306_2024_norm_0001','c306_2024_main_0004').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
contract_legal_relation('c306_2024_norm_0001','duty_to_act','c306_2024_provider','perform_contracted_service','none','general').
contract_action_target('c306_2024_norm_0001','perform_contracted_service','contracted_scope').
legal_relation_instance('c306_2024_norm_0001','duty_to_act','c306_2024_provider','perform_contracted_service').
instance_of('c306_2024_lm_0001','duty_to_act').
instance_of('c306_2024_lm_0001','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0001','c306_2024_norm_0001').
legal_moment_bearer('c306_2024_lm_0001','c306_2024_provider').
legal_moment_action('c306_2024_lm_0001','perform_contracted_service').
legal_moment_condition('c306_2024_lm_0001','none').
legal_moment_part_of_agreement('c306_2024_lm_0001','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0002','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.998.999,00 (um milhão, novecentos e noventa e oito mil, novecentos e noventa e nove reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c306_2024_norm_0002','contrato_ocs_306_2024').
contract_provenance('c306_2024_norm_0002','doc_ocs_306_2024',paragraphs([13])).
contract_provenance_page('c306_2024_norm_0002','doc_ocs_306_2024',pages([2])).
document_unit_parent('c306_2024_norm_0002','c306_2024_main_0013').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c306_2024_norm_0002','duty_to_act','c306_2024_customer','pay_contract_price','according_to_contract_payment_conditions','general').
contract_action_target('c306_2024_norm_0002','pay_contract_price','contract_price').
instance_of('c306_2024_lm_0002','duty_to_act').
instance_of('c306_2024_lm_0002','sc_burden_or_lack').
legal_moment_source('c306_2024_lm_0002','c306_2024_norm_0002').
legal_moment_bearer('c306_2024_lm_0002','c306_2024_customer').
legal_moment_action('c306_2024_lm_0002','pay_contract_price').
legal_moment_condition('c306_2024_lm_0002','according_to_contract_payment_conditions').
legal_moment_part_of_agreement('c306_2024_lm_0002','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0003','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c306_2024_norm_0003','contrato_ocs_306_2024').
contract_provenance('c306_2024_norm_0003','doc_ocs_306_2024',paragraphs([10])).
contract_provenance_page('c306_2024_norm_0003','doc_ocs_306_2024',pages([2])).
document_unit_parent('c306_2024_norm_0003','c306_2024_main_0010').
action_type('meet_contract_service_levels').
action_label('meet_contract_service_levels','meet contract service levels').
contract_legal_relation('c306_2024_norm_0003','duty_to_act','c306_2024_provider','meet_contract_service_levels','none','general').
contract_action_target('c306_2024_norm_0003','meet_contract_service_levels','contracted_service_levels').
legal_relation_instance('c306_2024_norm_0003','duty_to_act','c306_2024_provider','meet_contract_service_levels').
instance_of('c306_2024_lm_0003','duty_to_act').
instance_of('c306_2024_lm_0003','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0003','c306_2024_norm_0003').
legal_moment_bearer('c306_2024_lm_0003','c306_2024_provider').
legal_moment_action('c306_2024_lm_0003','meet_contract_service_levels').
legal_moment_condition('c306_2024_lm_0003','none').
legal_moment_part_of_agreement('c306_2024_lm_0003','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0004','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c306_2024_norm_0004','contrato_ocs_306_2024').
contract_provenance('c306_2024_norm_0004','doc_ocs_306_2024',paragraphs([149])).
contract_provenance_page('c306_2024_norm_0004','doc_ocs_306_2024',pages([14])).
document_unit_parent('c306_2024_norm_0004','c306_2024_main_0149').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
contract_legal_relation('c306_2024_norm_0004','duty_to_act','c306_2024_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c306_2024_norm_0004','comply_with_signed_confidentiality_term','representative_confidentiality_term').
legal_relation_instance('c306_2024_norm_0004','duty_to_act','c306_2024_provider','comply_with_signed_confidentiality_term').
instance_of('c306_2024_lm_0004','duty_to_act').
instance_of('c306_2024_lm_0004','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0004','c306_2024_norm_0004').
legal_moment_bearer('c306_2024_lm_0004','c306_2024_provider').
legal_moment_action('c306_2024_lm_0004','comply_with_signed_confidentiality_term').
legal_moment_condition('c306_2024_lm_0004','none').
legal_moment_part_of_agreement('c306_2024_lm_0004','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0005','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c306_2024_norm_0005','contrato_ocs_306_2024').
contract_provenance('c306_2024_norm_0005','doc_ocs_306_2024',paragraphs([176])).
contract_provenance_page('c306_2024_norm_0005','doc_ocs_306_2024',pages([17])).
document_unit_parent('c306_2024_norm_0005','c306_2024_main_0176').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c306_2024_norm_0005','right_to_action','c306_2024_customer','audit_contract_execution','none','general').
contract_action_target('c306_2024_norm_0005','audit_contract_execution','contract_execution').
legal_relation_instance('c306_2024_norm_0005','right_to_action','c306_2024_customer','audit_contract_execution').
instance_of('c306_2024_lm_0005','right_to_action').
instance_of('c306_2024_lm_0005','sc_entitlement').
legal_moment_source('c306_2024_lm_0005','c306_2024_norm_0005').
legal_moment_bearer('c306_2024_lm_0005','c306_2024_customer').
legal_moment_action('c306_2024_lm_0005','audit_contract_execution').
legal_moment_condition('c306_2024_lm_0005','none').
legal_moment_part_of_agreement('c306_2024_lm_0005','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0006','5.1','5.1. Após o fornecimento dos componentes de hardware e software, a Contratada deverá realizar a instalação e a configuração da solução de virtualização de mídias magnéticas no data center do BNDES, bem como a desativação do subsistema de virtualização de fitas legado que será descontinuado após a conclusão da instalação e da configuração da solução.').
clause_of('c306_2024_norm_0006','contrato_ocs_306_2024').
et_provenance('c306_2024_norm_0006','et_ocs_306_2024',paragraphs([58])).
et_provenance_page('c306_2024_norm_0006','et_ocs_306_2024',pages([28])).
document_unit_parent('c306_2024_norm_0006','c306_2024_et_0058').
action_type('install_storage_in_customer_datacenters').
action_label('install_storage_in_customer_datacenters','install storage in customer datacenters').
et_legal_relation('c306_2024_norm_0006','duty_to_act','c306_2024_provider','install_storage_in_customer_datacenters','none','general').
et_action_target('c306_2024_norm_0006','install_storage_in_customer_datacenters','customer_datacenters').
et_clause_scope('c306_2024_norm_0006','general').
legal_relation_instance('c306_2024_norm_0006','duty_to_act','c306_2024_provider','install_storage_in_customer_datacenters').
instance_of('c306_2024_lm_0006','duty_to_act').
instance_of('c306_2024_lm_0006','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0006','c306_2024_norm_0006').
legal_moment_bearer('c306_2024_lm_0006','c306_2024_provider').
legal_moment_action('c306_2024_lm_0006','install_storage_in_customer_datacenters').
legal_moment_condition('c306_2024_lm_0006','none').
legal_moment_part_of_agreement('c306_2024_lm_0006','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0007','5.4.1','5.4.1. viabilizar e parametrizar o acesso do mainframe principal ao subsistema de virtualização de fitas;').
clause_of('c306_2024_norm_0007','contrato_ocs_306_2024').
et_provenance('c306_2024_norm_0007','et_ocs_306_2024',paragraphs([65])).
et_provenance_page('c306_2024_norm_0007','et_ocs_306_2024',pages([29])).
document_unit_parent('c306_2024_norm_0007','c306_2024_et_0065').
action_type('configure_mainframe_access_to_virtual_tapes').
action_label('configure_mainframe_access_to_virtual_tapes','configure mainframe access to virtual tapes').
et_legal_relation('c306_2024_norm_0007','duty_to_act','c306_2024_provider','configure_mainframe_access_to_virtual_tapes','under_customer_supervision','general').
et_action_target('c306_2024_norm_0007','configure_mainframe_access_to_virtual_tapes','customer_virtual_tape_subsystem').
et_clause_scope('c306_2024_norm_0007','general').
instance_of('c306_2024_lm_0007','duty_to_act').
instance_of('c306_2024_lm_0007','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0007','c306_2024_norm_0007').
legal_moment_bearer('c306_2024_lm_0007','c306_2024_provider').
legal_moment_action('c306_2024_lm_0007','configure_mainframe_access_to_virtual_tapes').
legal_moment_condition('c306_2024_lm_0007','under_customer_supervision').
legal_moment_part_of_agreement('c306_2024_lm_0007','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0008','5.4.2','5.4.2. substituição do subsistema de virtualização de fitas atualmente em uso no BNDES, sem perda de dados, considerando que:').
clause_of('c306_2024_norm_0008','contrato_ocs_306_2024').
et_provenance('c306_2024_norm_0008','et_ocs_306_2024',paragraphs([66])).
et_provenance_page('c306_2024_norm_0008','et_ocs_306_2024',pages([29])).
document_unit_parent('c306_2024_norm_0008','c306_2024_et_0066').
action_type('replace_storage_subsystem_without_data_loss').
action_label('replace_storage_subsystem_without_data_loss','replace storage subsystem without data loss').
et_legal_relation('c306_2024_norm_0008','duty_to_act','c306_2024_provider','replace_storage_subsystem_without_data_loss','under_customer_supervision','general').
et_action_target('c306_2024_norm_0008','replace_storage_subsystem_without_data_loss','customer_virtual_tape_subsystem').
et_clause_scope('c306_2024_norm_0008','general').
instance_of('c306_2024_lm_0008','duty_to_act').
instance_of('c306_2024_lm_0008','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0008','c306_2024_norm_0008').
legal_moment_bearer('c306_2024_lm_0008','c306_2024_provider').
legal_moment_action('c306_2024_lm_0008','replace_storage_subsystem_without_data_loss').
legal_moment_condition('c306_2024_lm_0008','under_customer_supervision').
legal_moment_part_of_agreement('c306_2024_lm_0008','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0009','5.4.3','5.4.3. viabilizar a monitoração do subsistema de virtualização de fitas; e').
clause_of('c306_2024_norm_0009','contrato_ocs_306_2024').
et_provenance('c306_2024_norm_0009','et_ocs_306_2024',paragraphs([69])).
et_provenance_page('c306_2024_norm_0009','et_ocs_306_2024',pages([29])).
document_unit_parent('c306_2024_norm_0009','c306_2024_et_0069').
action_type('enable_monitoring_of_storage_subsystem').
action_label('enable_monitoring_of_storage_subsystem','enable monitoring of storage subsystem').
et_legal_relation('c306_2024_norm_0009','duty_to_act','c306_2024_provider','enable_monitoring_of_storage_subsystem','under_customer_supervision','general').
et_action_target('c306_2024_norm_0009','enable_monitoring_of_storage_subsystem','customer_virtual_tape_subsystem').
et_clause_scope('c306_2024_norm_0009','general').
instance_of('c306_2024_lm_0009','duty_to_act').
instance_of('c306_2024_lm_0009','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0009','c306_2024_norm_0009').
legal_moment_bearer('c306_2024_lm_0009','c306_2024_provider').
legal_moment_action('c306_2024_lm_0009','enable_monitoring_of_storage_subsystem').
legal_moment_condition('c306_2024_lm_0009','under_customer_supervision').
legal_moment_part_of_agreement('c306_2024_lm_0009','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0010','5.6','5.6. Após a conclusão da instalação e da configuração, a Contratada deverá entregar documentação que descreva as características técnicas da instalação e da configuração da solução do BNDES. A documentação deve, minimamente, contemplar os pontos listados a seguir:').
clause_of('c306_2024_norm_0010','contrato_ocs_306_2024').
et_provenance('c306_2024_norm_0010','et_ocs_306_2024',paragraphs([73])).
et_provenance_page('c306_2024_norm_0010','et_ocs_306_2024',pages([29])).
document_unit_parent('c306_2024_norm_0010','c306_2024_et_0073').
action_type('deliver_installation_configuration_documentation').
action_label('deliver_installation_configuration_documentation','deliver installation configuration documentation').
et_legal_relation('c306_2024_norm_0010','duty_to_act','c306_2024_provider','deliver_installation_configuration_documentation','after_installation_and_configuration','general').
et_action_target('c306_2024_norm_0010','deliver_installation_configuration_documentation','customer_virtual_tape_subsystem').
et_clause_scope('c306_2024_norm_0010','general').
instance_of('c306_2024_lm_0010','duty_to_act').
instance_of('c306_2024_lm_0010','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0010','c306_2024_norm_0010').
legal_moment_bearer('c306_2024_lm_0010','c306_2024_provider').
legal_moment_action('c306_2024_lm_0010','deliver_installation_configuration_documentation').
legal_moment_condition('c306_2024_lm_0010','after_installation_and_configuration').
legal_moment_part_of_agreement('c306_2024_lm_0010','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0011','5.7 / 5.7.1','5.7. Após a conclusão da instalação e da configuração, a Contratada deverá, após anuência do BNDES, realizar a desativação do subsistema legado de virtualização de fitas (modelo IBM TS7760) que será substituído pela solução, o que inclui: 5.7.1. remover todos os dados armazenados no subsistema legado de virtualização de fitas (usando feature codes de “cleanup” e “remove from cluster” no TS7760) e certificar com o fabricante que a remoção foi bem- sucedida;').
clause_of('c306_2024_norm_0011','contrato_ocs_306_2024').
et_provenance('c306_2024_norm_0011','et_ocs_306_2024',paragraphs([78,79])).
et_provenance_page('c306_2024_norm_0011','et_ocs_306_2024',pages([30])).
document_unit_parent('c306_2024_norm_0011','c306_2024_et_0078').
action_type('delete_all_stored_data_and_provide_proof').
action_label('delete_all_stored_data_and_provide_proof','delete all stored data and provide proof').
et_legal_relation('c306_2024_norm_0011','duty_to_act','c306_2024_provider','delete_all_stored_data_and_provide_proof','after_customer_approval_for_legacy_deactivation','general').
et_action_target('c306_2024_norm_0011','delete_all_stored_data_and_provide_proof','customer_stored_data').
et_clause_scope('c306_2024_norm_0011','general').
instance_of('c306_2024_lm_0011','duty_to_act').
instance_of('c306_2024_lm_0011','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0011','c306_2024_norm_0011').
legal_moment_bearer('c306_2024_lm_0011','c306_2024_provider').
legal_moment_action('c306_2024_lm_0011','delete_all_stored_data_and_provide_proof').
legal_moment_condition('c306_2024_lm_0011','after_customer_approval_for_legacy_deactivation').
legal_moment_part_of_agreement('c306_2024_lm_0011','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0012','5.7 / 5.7.2 / 5.7.3','5.7. Após a conclusão da instalação e da configuração, a Contratada deverá, após anuência do BNDES, realizar a desativação do subsistema legado de virtualização de fitas (modelo IBM TS7760) que será substituído pela solução, o que inclui: 5.7.2. desmontar o subsistema legado de virtualização de fitas; e 5.7.3. retirar do data center do BNDES os componentes do subsistema legado de virtualização de fitas para armazenamento no mesmo endereço, a ser informado oportunamente pelo BNDES.').
clause_of('c306_2024_norm_0012','contrato_ocs_306_2024').
et_provenance('c306_2024_norm_0012','et_ocs_306_2024',paragraphs([78,80,81])).
et_provenance_page('c306_2024_norm_0012','et_ocs_306_2024',pages([30])).
document_unit_parent('c306_2024_norm_0012','c306_2024_et_0078').
action_type('dismantle_and_remove_legacy_storage').
action_label('dismantle_and_remove_legacy_storage','dismantle and remove legacy storage').
et_legal_relation('c306_2024_norm_0012','duty_to_act','c306_2024_provider','dismantle_and_remove_legacy_storage','after_customer_approval_for_legacy_deactivation','general').
et_action_target('c306_2024_norm_0012','dismantle_and_remove_legacy_storage','customer_legacy_storage').
et_clause_scope('c306_2024_norm_0012','general').
instance_of('c306_2024_lm_0012','duty_to_act').
instance_of('c306_2024_lm_0012','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0012','c306_2024_norm_0012').
legal_moment_bearer('c306_2024_lm_0012','c306_2024_provider').
legal_moment_action('c306_2024_lm_0012','dismantle_and_remove_legacy_storage').
legal_moment_condition('c306_2024_lm_0012','after_customer_approval_for_legacy_deactivation').
legal_moment_part_of_agreement('c306_2024_lm_0012','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0013','6.1','6.1. Após a conclusão da instalação do equipamento, a Contratada deverá ministrar treinamento, para colaboradores do BNDES, voltado à operação e à administração da solução de virtualização de mídias magnéticas.').
clause_of('c306_2024_norm_0013','contrato_ocs_306_2024').
et_provenance('c306_2024_norm_0013','et_ocs_306_2024',paragraphs([83])).
et_provenance_page('c306_2024_norm_0013','et_ocs_306_2024',pages([30])).
document_unit_parent('c306_2024_norm_0013','c306_2024_et_0083').
action_type('train_customer_staff_in_storage_operation').
action_label('train_customer_staff_in_storage_operation','train customer staff in storage operation').
et_legal_relation('c306_2024_norm_0013','duty_to_act','c306_2024_provider','train_customer_staff_in_storage_operation','after_installation','general').
et_action_target('c306_2024_norm_0013','train_customer_staff_in_storage_operation','customer_virtual_tape_subsystem').
et_clause_scope('c306_2024_norm_0013','general').
instance_of('c306_2024_lm_0013','duty_to_act').
instance_of('c306_2024_lm_0013','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0013','c306_2024_norm_0013').
legal_moment_bearer('c306_2024_lm_0013','c306_2024_provider').
legal_moment_action('c306_2024_lm_0013','train_customer_staff_in_storage_operation').
legal_moment_condition('c306_2024_lm_0013','after_installation').
legal_moment_part_of_agreement('c306_2024_lm_0013','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0014','7.6','7.6. Os serviços deverão ser prestados nas instalações do BNDES (on-site), em regime de 24 horas por 7 dias (24 x 7) para chamados de manutenção, inclusive em feriados e finais de semana.').
clause_of('c306_2024_norm_0014','contrato_ocs_306_2024').
et_provenance('c306_2024_norm_0014','et_ocs_306_2024',paragraphs([113])).
et_provenance_page('c306_2024_norm_0014','et_ocs_306_2024',pages([32])).
document_unit_parent('c306_2024_norm_0014','c306_2024_et_0113').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
et_legal_relation('c306_2024_norm_0014','duty_to_act','c306_2024_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c306_2024_norm_0014','make_technician_available_for_on_site_support','customer_facilities').
et_clause_scope('c306_2024_norm_0014','general').
legal_relation_instance('c306_2024_norm_0014','duty_to_act','c306_2024_provider','make_technician_available_for_on_site_support').
instance_of('c306_2024_lm_0014','duty_to_act').
instance_of('c306_2024_lm_0014','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0014','c306_2024_norm_0014').
legal_moment_bearer('c306_2024_lm_0014','c306_2024_provider').
legal_moment_action('c306_2024_lm_0014','make_technician_available_for_on_site_support').
legal_moment_condition('c306_2024_lm_0014','none').
legal_moment_part_of_agreement('c306_2024_lm_0014','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0015','7.4.3','7.4.3. Mediante solicitação do BNDES, deverão ser fornecidas e instaladas atualizações, correções e novas versões tão logo estas se tornem disponíveis.').
clause_of('c306_2024_norm_0015','contrato_ocs_306_2024').
et_provenance('c306_2024_norm_0015','et_ocs_306_2024',paragraphs([106])).
et_provenance_page('c306_2024_norm_0015','et_ocs_306_2024',pages([31])).
document_unit_parent('c306_2024_norm_0015','c306_2024_et_0106').
action_type('install_requested_software_versions').
action_label('install_requested_software_versions','install requested software versions').
et_legal_relation('c306_2024_norm_0015','duty_to_act','c306_2024_provider','install_requested_software_versions','upon_customer_request','general').
et_action_target('c306_2024_norm_0015','install_requested_software_versions','customer_virtual_tape_subsystem').
et_clause_scope('c306_2024_norm_0015','general').
instance_of('c306_2024_lm_0015','duty_to_act').
instance_of('c306_2024_lm_0015','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0015','c306_2024_norm_0015').
legal_moment_bearer('c306_2024_lm_0015','c306_2024_provider').
legal_moment_action('c306_2024_lm_0015','install_requested_software_versions').
legal_moment_condition('c306_2024_lm_0015','upon_customer_request').
legal_moment_part_of_agreement('c306_2024_lm_0015','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0016','7.4.4','7.4.4. Itens de software, como microcódigo, firmware, drivers e ferramentas de administração, deverão ser mantidos atualizados com correções e/ou novas versões, de modo a preservar a disponibilidade, compatibilidade e funcionalidades do equipamento.').
clause_of('c306_2024_norm_0016','contrato_ocs_306_2024').
et_provenance('c306_2024_norm_0016','et_ocs_306_2024',paragraphs([110])).
et_provenance_page('c306_2024_norm_0016','et_ocs_306_2024',pages([32])).
document_unit_parent('c306_2024_norm_0016','c306_2024_et_0110').
action_type('update_software_firmware_and_administrative_tools').
action_label('update_software_firmware_and_administrative_tools','update software firmware and administrative tools').
et_legal_relation('c306_2024_norm_0016','duty_to_act','c306_2024_provider','update_software_firmware_and_administrative_tools','none','general').
et_action_target('c306_2024_norm_0016','update_software_firmware_and_administrative_tools','customer_virtual_tape_subsystem').
et_clause_scope('c306_2024_norm_0016','general').
legal_relation_instance('c306_2024_norm_0016','duty_to_act','c306_2024_provider','update_software_firmware_and_administrative_tools').
instance_of('c306_2024_lm_0016','duty_to_act').
instance_of('c306_2024_lm_0016','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0016','c306_2024_norm_0016').
legal_moment_bearer('c306_2024_lm_0016','c306_2024_provider').
legal_moment_action('c306_2024_lm_0016','update_software_firmware_and_administrative_tools').
legal_moment_condition('c306_2024_lm_0016','none').
legal_moment_part_of_agreement('c306_2024_lm_0016','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0017','10.1.4','10.1.4. Esta garantia deverá ser prestada nas instalações do BNDES (on-site), em regime de 24 (vinte e quatro) horas por 7 (sete) dias (24x7) para chamadas de manutenção, inclusive em feriados e finais de semana. Deverá ser disponibilizado serviço de atendimento por telefone para abertura e acompanhamento dos chamados técnicos.').
clause_of('c306_2024_norm_0017','contrato_ocs_306_2024').
et_provenance('c306_2024_norm_0017','et_ocs_306_2024',paragraphs([194])).
et_provenance_page('c306_2024_norm_0017','et_ocs_306_2024',pages([39])).
document_unit_parent('c306_2024_norm_0017','c306_2024_et_0194').
et_legal_relation('c306_2024_norm_0017','duty_to_act','c306_2024_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c306_2024_norm_0017','make_technician_available_for_on_site_support','customer_facilities').
et_clause_scope('c306_2024_norm_0017','general').
legal_relation_instance('c306_2024_norm_0017','duty_to_act','c306_2024_provider','make_technician_available_for_on_site_support').
instance_of('c306_2024_lm_0017','duty_to_act').
instance_of('c306_2024_lm_0017','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0017','c306_2024_norm_0017').
legal_moment_bearer('c306_2024_lm_0017','c306_2024_provider').
legal_moment_action('c306_2024_lm_0017','make_technician_available_for_on_site_support').
legal_moment_condition('c306_2024_lm_0017','none').
legal_moment_part_of_agreement('c306_2024_lm_0017','contrato_ocs_306_2024').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0018','13.9','13.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização nos serviços executados;').
clause_of('c306_2024_norm_0018','contrato_ocs_306_2024').
et_provenance('c306_2024_norm_0018','et_ocs_306_2024',paragraphs([226])).
et_provenance_page('c306_2024_norm_0018','et_ocs_306_2024',pages([43])).
document_unit_parent('c306_2024_norm_0018','c306_2024_et_0226').
et_legal_relation('c306_2024_norm_0018','right_to_action','c306_2024_customer','audit_contract_execution','none','general').
et_action_target('c306_2024_norm_0018','audit_contract_execution','contracted_scope').
et_clause_scope('c306_2024_norm_0018','general').
legal_relation_instance('c306_2024_norm_0018','right_to_action','c306_2024_customer','audit_contract_execution').
instance_of('c306_2024_lm_0018','right_to_action').
instance_of('c306_2024_lm_0018','sc_entitlement').
legal_moment_source('c306_2024_lm_0018','c306_2024_norm_0018').
legal_moment_bearer('c306_2024_lm_0018','c306_2024_customer').
legal_moment_action('c306_2024_lm_0018','audit_contract_execution').
legal_moment_condition('c306_2024_lm_0018','none').
legal_moment_part_of_agreement('c306_2024_lm_0018','contrato_ocs_306_2024').
annex_document_status('contrato_ocs_306_2024',1,'executed_contract_annex').
annex_source_unit('doc_ocs_306_2024',1,'page_24',[24],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 24').
annex_source_unit('doc_ocs_306_2024',1,'page_25',[25],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO 1.1. Aquisição de solução de virtualização de mídias magnéticas (fita/cartucho) para o ambiente de plataforma alta (mainframe) do BNDES, composta por um subsistema modelo IBM TS7770 (3948-VED) de virtualização de fitas, contemplando os serviços descritos a seguir: 1.1.1. Fornecimento dos componentes de hardware (equipamento e cabeamento) e software necessários ao funcionamento da solução; 1.1.2. Serviço de instalação e configuração da solução, incluindo a preservação dos dados e a desativação do subsistema legado de virtualização de fitas; 1.1.3. Serviço de treinamento na operação e na administração da solução; 1.1.4. Serviço de assistência técnica. 2. DEFINIÇÕES TÉCNICAS 2.1. Capacidade Líquida de armazenamento de dados é definida como a capacidade disponível e livre para uso nas mídias consideradas, sem utilização de compressão e/ou compactação de dados. 2.1.1. Para efeito do cálculo de capacidade líquida em "bytes" deverá ser utilizada a seguinte correspondência: 1 Megabyte (MB) = 1.000.000 Bytes; 1 Gigabyte (GB) = 1.000 Megabytes; 1 Terabyte (TB) = 1.000 Gigabytes; 1 Petabyte (PB) = 1.000 Terabytes. 2.2. Host é o equipamento de processamento de dados que faz uso do subsistema de armazenamento secundário de dados, qual seja, o mainframe. 2.3. Hot Plug e hot swap são termos intercambiáveis e referem-se à característica de permitir a troca de componentes de um equipamento, com o mesmo ligado, sem a necessidade de interromper seu funcionamento normal e sem danos a sua operação ou qualquer de seus componentes. 2.4. TCP/IP é um conjunto de protocolos de comunicação em rede. 2.5. FICON (Fibre Connection) é um protocolo Fibre Channel camada 4 usado para mapear a infraestrutura e protocolo de cabeamento entre control unit e canais IBM para serviços e infraestrutura padrão de Fibre Channel. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 25').
annex_source_unit('doc_ocs_306_2024',1,'page_26',[26],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3. AMBIENTE DO BNDES 3.1.1. Um mainframe IBM zSeries z14-ZR1 (3907-N03), localizado no data center principal, rodando z/OS versão 2.5 e superiores. 3.1.1.1. o mainframe dispõe de 6 portas FICON disponíveis, para conexão a novos equipamentos, a saber: 3.1.1.1.1. 4 portas FICON Express 16S LX e 3.1.1.1.2. 2 portas FICON Express 16S SX; 3.1.1.2. o mainframe dispõe de 3 (três) portas ethernet OSA-Express 1000BASE-T SFP disponíveis, para conexão a novos equipamentos; 3.1.1.3. o software utilizado para backup do mainframe é o ADRDSSU; 3.1.1.4. o backup dos bancos de dados do mainframe é feito por utilitário próprio do ADABAS; 3.1.1.5. o software de armazenamento hierárquico no mainframe é o IBM DFHSM; 3.1.2. Um subsistema de virtualização de fitas modelo IBM TS7760 (3597-VEC), sem conexão com biblioteca de fitas; 3.1.3. Um subsistema de virtualização de fitas modelo IBM TS7770T (3597-VED) instalado do data center de Contingência para replicação de todas as fitas virtuais gravadas no TS7760 (operação no modo grid); 3.1.4. Uma unidade de armazenamento de dados (storage) Hitachi modelo VSP- 5200; 4. FORNECIMENTO DOS COMPONENTES DE HARDWARE E SOFTWARE 4.1. A Contratada deverá fornecer para o BNDES uma solução de virtualização de mídias magnéticas composta por um subsistema modelo IBM TS7770 3948-VED. 4.1.1. O modelo TS7770 3948-VED, ora especificado, é o único modelo subsequente ao que está instalado hoje no BNDES, constituindo a única opção de atualização deste equipamento. 4.2. A Contratada deverá fornecer todos os componentes de hardware originais necessários à implantação e ao funcionamento da solução, tais como bastidores, cabos e interfaces de conexão para ligação do subsistema de virtualização de fitas com o mainframe. 4.3. O subsistema de virtualização de fitas deverá ser novo e sem uso, sem reforma ou recondicionado. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 26').
annex_source_unit('doc_ocs_306_2024',1,'page_27',[27],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 4.4. O subsistema de virtualização de fitas não deverá estar descontinuado pelo fabricante, tampouco deve ter previsão de ser descontinuado, durante a vigência prevista para o Contrato. 4.5. Caso a operação ou a administração do subsistema de virtualização de fitas dependa de software a ser instalado no mainframe do BNDES, a Contratada deverá fornecer todas as licenças de software necessárias e ficará responsável por prover quaisquer licenças adicionais, caso necessário, se houver expansão da capacidade ou mudança de hardware do mainframe. 4.6. O subsistema de virtualização de fitas deverá observar os requisitos listados nos subitens a seguir: 4.6.1. Deverá ser compatível com mainframe zSeries atual do BNDES (CPU IBM zSeries z14-ZR1 (3907-N03), e assegurar a compatibilidade no caso de evoluções no hardware ou no software do mainframe; 4.6.2. Deverá ser compatível com o sistema operacional z/OS 2.5 e superiores, com DFSMS (Data Facility Storage Management Subsystem) e com futuras versões de software que forem adquiridas pelo BNDES e que executem sobre o z/OS; 4.6.3. Deverá ser capaz de operar em conjunto com o outro subsistema de virtualização de fitas IBM TS7770T, para replicação das fitas virtuais (grid); 4.6.4. Deverá ter capacidade líquida de armazenamento (em disco) de, no mínimo, 80 (oitenta) TB de dados em formato nativo (sem compressão); 4.6.5. Deverá possuir pelo menos 4 (quatro) interfaces FICON de, no mínimo, 16 Gbps tipo short wave (SX) para conexão ao mainframe; Deverá possuir no mínimo 4 (quatro) interfaces de rede padrão Gigabit Ethernet (802.3ab – 1000BASE-T) para replicação de dados; 4.6.6. Deverá possuir capacidade de vazão (throughput) de no mínimo 600 MB/s. 4.6.7. Deverá possuir capacidade de virtualização de, no mínimo, 256 (duzentos e cinquenta e seis) dispositivos de leitura/gravação (drives) de fita; 4.6.8. Deverá implementar a virtualização inteiramente por hardware, sem onerar a capacidade de processamento do mainframe; 4.6.9. Deverá executar a desfragmentação automática das mídias sem onerar a capacidade de processamento do mainframe; 4.6.10. Deverá permitir a realização de cópias automáticas de cartuchos virtuais (cópias de segurança) entre subsistemas de virtualização de fitas por meio de replicação de dados; 4.6.11. Deverá admitir alimentação elétrica a partir de, no mínimo, 2 (duas) fontes externas independentes, com voltagens de 200-220 (duzentos a duzentos Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 27').
annex_source_unit('doc_ocs_306_2024',1,'page_28',[28],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 e vinte) volts, 60 Hz, de tal forma que, em caso de falha de uma das fontes ou em caso de interrupção de alimentação elétrica para uma as fontes, o subsistema continue a funcionar; 4.6.12. Deverá possuir funcionalidade de hot swap ou hot plug para os componentes de hardware; 4.6.13. Deverá possuir software de gerenciamento do hardware com capacidade de detecção de falhas e geração de alertas; 4.6.14. Deverá possuir facilidade de monitoração e gerenciamento remoto por meio de terminal 3270, SSH ou interface web (HTTP/HTTPS); 4.6.15. Deverá possuir monitoramento proativo que permita a detecção, o isolamento de falhas, o registro em log e a realização de chamadas de suporte remoto ("call home") ao fabricante, automaticamente pelo equipamento, para manutenções preventivas ou corretivas; 4.6.16. Deverá permitir a atualização de softwares e microcódigo sem a interrupção do funcionamento do subsistema e do acesso aos dados pelo mainframe; 4.6.17. Deverá observar a restrição do peso do piso elevado dos data centers do BNDES que suportam, no máximo, 1000 kg/m2 (mil quilogramas por metro quadrado). 5. SERVIÇO DE INSTALAÇÃO E CONFIGURAÇÃO DO EQUIPAMENTO E DESATIVAÇÃO DO LEGADO 5.1. Após o fornecimento dos componentes de hardware e software, a Contratada deverá realizar a instalação e a configuração da solução de virtualização de mídias magnéticas no data center do BNDES, bem como a desativação do subsistema de virtualização de fitas legado que será descontinuado após a conclusão da instalação e da configuração da solução. 5.2. A Contratada deverá realizar a instalação do subsistema de virtualização de fitas, com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui: 5.2.1. desembalar e levar todos os componentes de hardware para o data center do BNDES; 5.2.2. montar o subsistema no local designado pelo BNDES; e 5.2.3. implantar todo o cabeamento necessário à alimentação elétrica do subsistema, bem como à ligação do subsistema com o mainframe e com os equipamentos utilizados para a replicação das fitas (grid). Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 28').
annex_source_unit('doc_ocs_306_2024',1,'page_29',[29],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 5.3. Durante a instalação, a Contratada deverá respeitar as normas e os padrões de leiaute adotados nos data centers do BNDES com vistas a evitar quaisquer impactos aos demais ativos e a preservar a homogeneidade do ambiente. 5.4. A Contratada deverá realizar a configuração da solução de virtualização de mídias magnéticas, com o acompanhamento e sob a supervisão da equipe do BNDES, o que inclui: 5.4.1. viabilizar e parametrizar o acesso do mainframe principal ao subsistema de virtualização de fitas; 5.4.2. substituição do subsistema de virtualização de fitas atualmente em uso no BNDES, sem perda de dados, considerando que: 5.4.2.1. O equipamento atual não tem conexão com biblioteca de fitas; 5.4.2.2. Existem cerca de 31.000 fitas virtuais em uso, que ocupam 42 Tb no total. 5.4.3. viabilizar a monitoração do subsistema de virtualização de fitas; e 5.4.4. disponibilizar todos os recursos e todas as funcionalidades necessários ao pleno atendimento dos requisitos estabelecidos neste Anexo. 5.5. A Contratada deverá realizar a instalação e a configuração da solução em dias úteis, no horário compreendido entre 10:00 e 18:00. 5.5.1. A realização de quaisquer atividades relacionadas à instalação ou à configuração em dias ou horários distintos daqueles previstos no item anterior estará sujeita à anuência prévia do BNDES. 5.6. Após a conclusão da instalação e da configuração, a Contratada deverá entregar documentação que descreva as características técnicas da instalação e da configuração da solução do BNDES. A documentação deve, minimamente, contemplar os pontos listados a seguir: 5.6.1. Descrição das configurações realizadas no subsistema de virtualização de fitas e no mainframe; 5.6.2. Descrição dos parâmetros de monitoração e acionamento remoto do suporte configurados no subsistema de virtualização de fitas; 5.6.3. Descrição dos principais componentes da solução e, quando aplicável, suas respectivas versões; 5.6.4. Diagrama de topologia que ilustre as ligações físicas do subsistema de virtualização de fitas. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 29').
annex_source_unit('doc_ocs_306_2024',1,'page_30',[30],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 5.7. Após a conclusão da instalação e da configuração, a Contratada deverá, após anuência do BNDES, realizar a desativação do subsistema legado de virtualização de fitas (modelo IBM TS7760) que será substituído pela solução, o que inclui: 5.7.1. remover todos os dados armazenados no subsistema legado de virtualização de fitas (usando feature codes de “cleanup” e “remove from cluster” no TS7760) e certificar com o fabricante que a remoção foi bem- sucedida; 5.7.2. desmontar o subsistema legado de virtualização de fitas; e 5.7.3. retirar do data center do BNDES os componentes do subsistema legado de virtualização de fitas para armazenamento no mesmo endereço, a ser informado oportunamente pelo BNDES. 6. TREINAMENTO 6.1. Após a conclusão da instalação do equipamento, a Contratada deverá ministrar treinamento, para colaboradores do BNDES, voltado à operação e à administração da solução de virtualização de mídias magnéticas. 6.2. O treinamento será ministrado de maneira remota, em dias úteis, em horário compreendido entre as 9:00 e as 18:00. 6.3. O treinamento deverá terá uma carga horária total de 20 (vinte) horas que, a critério do BNDES, poderá ser distribuída em 5 (cinco) dias com 4 (quatro) horas diárias. 6.4. O horário da turma do treinamento será determinado pelo BNDES. 6.5. A turma do treinamento será composta por até 10 (dez) colaboradores do BNDES. 6.6. O treinamento deverá abordar, no mínimo, os seguintes tópicos: 6.6.1. arquitetura e principais características do subsistema de virtualização de fitas; 6.6.2. características da replicação de dados entre subsistemas de virtualização de fitas (grid); 6.6.3. configurações de canais e softwares do mainframe; 6.6.4. realização de atividades típicas de operação; 6.6.5. monitoração do funcionamento da solução; 6.6.6. diagnóstico e resolução de problemas típicos; Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 30').
annex_source_unit('doc_ocs_306_2024',1,'page_31',[31],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 6.6.7. Utilização da interface de administração web (Management Interface); e 6.6.8. Uso dos utilitários IBM Hydra Bulk Volume Information Retrieval (BVIR) e Copy Export. 6.7. A Contratada será responsável por preparar e fornecer todo o material necessário à realização do treinamento (como apresentações, apostilas etc.). 6.8. É permitida a subcontratação do serviço de treinamento. 7. ASSISTÊNCIA TÉCNICA 7.1. A Contratada deverá prestar serviço de assistência técnica à solução de virtualização de mídias magnéticas. 7.2. A prestação do serviço de assistência técnica se iniciará a partir da emissão do TRD do serviço de instalação e configuração e vigerá pelo prazo de 60 (sessenta) meses. 7.3. Durante o prazo de prestação do serviço, todos os eventuais erros ou falhas identificados como decorrentes do funcionamento do subsistema devem ser corrigidos pela Contratada sem ônus adicionais para o BNDES. 7.4. A Contratada deverá garantir o fornecimento de novas versões e correções para os itens de software pelo período de prestação do serviço. 7.4.1. Os itens de software mencionados ao longo desta seção se referem aos componentes de software integrados aos componentes de hardware, como BIOS, firmwares, drivers, utilitários e afins do equipamento. 7.4.2. Os itens de software incluídos serão garantidos na totalidade de seu funcionamento durante o período de prestação do serviço, também em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados. 7.4.3. Mediante solicitação do BNDES, deverão ser fornecidas e instaladas atualizações, correções e novas versões tão logo estas se tornem disponíveis. 7.4.3.1. Caberá ao BNDES a decisão por migrar ou permanecer em determinada versão (release) de software. 7.4.3.2. Não existindo manuais em português do Brasil, serão aceitos, alternativamente, manuais em inglês. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 31').
annex_source_unit('doc_ocs_306_2024',1,'page_32',[32],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7.4.3.3. O BNDES deverá ser comunicado a cada lançamento de atualização de correção dos produtos. 7.4.4. Itens de software, como microcódigo, firmware, drivers e ferramentas de administração, deverão ser mantidos atualizados com correções e/ou novas versões, de modo a preservar a disponibilidade, compatibilidade e funcionalidades do equipamento. 7.4.5. Ao final do período de prestação do serviço, o BNDES deverá ter as licenças de uso dos softwares por tempo indeterminado, na última versão disponível na ocasião. 7.5. A Contratada deverá designar um profissional responsável pelo acompanhamento das solicitações de assistência técnica abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos enviados pela Contratada, que forem responsáveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados. 7.6. Os serviços deverão ser prestados nas instalações do BNDES (on-site), em regime de 24 horas por 7 dias (24 x 7) para chamados de manutenção, inclusive em feriados e finais de semana. 7.7. Deverá ser disponibilizado pela Contratada um serviço de acionamento automático do suporte (call-home) para todo o equipamento, de forma que sejam enviados alertas automáticos à Contratada em caso de problemas. 7.7.1. Esse serviço deverá ser prestado em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana. 7.7.2. O custo referente ao envio de alertas será de responsabilidade da Contratada. 7.7.3. O acionamento automático do suporte deve ensejar a abertura de um chamado pela Contratada, que deverá observar os acordos de nível de serviço previstos no item 11. 7.8. Ao receber um alerta do serviço de acionamento automático de suporte ou um chamado aberto pelo BNDES, a Contratada deverá providenciar a solução do problema, enviando um técnico ao BNDES, caso necessário. 7.9. O fechamento de chamados, independentemente de serem originados do acionamento automático de suporte ou da abertura manual pelo BNDES, somente poderá ser realizado mediante aprovação do BNDES. 7.10. O Gestor do Contrato no BNDES poderá, por solicitação da Contratada ou a seu critério (caso ocorram fatos relevantes, intempestivos e supervenientes à abertura dos chamados), suspender temporariamente a apuração dos acordos de nível de serviço. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 32').
annex_source_unit('doc_ocs_306_2024',1,'page_33',[33],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7.11. O prazo de resolução para chamados técnicos, acionados pelo call-home ou pelo BNDES, a eventos de indisponibilidade ou manutenção deverá obedecer aos acordos de nível de serviço definidos no item 11. 7.11.1. A contagem do tempo de solução será iniciada no momento da comunicação do problema através de um chamado, registrado pelo BNDES ou pelo call-home, findando-se no instante de resolução do problema. O estabelecimento do instante de resolução do problema é realizado pelo BNDES após análise do relatório do técnico que realizar a intervenção no equipamento. 7.11.2. O intervalo de tempo entre a chegada do técnico ao BNDES e a liberação do equipamento para manutenção não será contabilizado no tempo total de solução do chamado. 7.11.3. Os prazos de solução são estabelecidos de acordo com a severidade do problema. As severidades e suas descrições são estabelecidas na tabela constante do item 11. Caso o evento não seja contemplado nas descrições da referida tabela, ficará a cargo do BNDES o estabelecimento da severidade associada ao evento. 7.12. As manutenções corretiva e preventiva deverão conservar o equipamento em condições normais de funcionamento, bem como restaurar estas condições em caso de falhas, compreendendo: reparo e prevenção de quebras ou defeitos, regulagens, ajustes mecânicos e eletrônicos, lubrificações, limpeza interna, teste geral de operação, substituição de peças defeituosas, gastas ou quebradas pelo uso normal e correção/atualização de componentes de software. 7.12.1. Considera-se manutenção preventiva o serviço de manutenção previamente agendado com o BNDES e prestado antes que o equipamento se torne indisponível ou tenha seu desempenho significativamente reduzido. 7.12.2. Considera-se manutenção corretiva o serviço de manutenção prestado após abertura de chamado pelo BNDES e quando o equipamento se torna indisponível ou tem seu desempenho significativamente reduzido. 7.13. A manutenção preventiva do equipamento deverá ser realizada de acordo com os manuais técnicos e recomendações do fabricante, em dias e horários previamente agendados pelo BNDES, podendo ocorrer em fins de semana e feriados. Serviços que demandarem interrupção no funcionamento do equipamento deverão ser agendados com antecedência mínima de 72 (setenta e duas) horas. 7.14. Componentes de hardware que apresentarem defeitos, vício de origem ou de projeto deverão ser substituídos. 7.14.1. As peças e componentes deverão ser providenciados pela Contratada. Despesas referentes às peças de substituição, incluindo transporte, Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 33').
annex_source_unit('doc_ocs_306_2024',1,'page_34',[34],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 impostos, seguros e quaisquer outras, serão de responsabilidade da Contratada. 7.14.2. Todas as peças ou componentes utilizados ou substituídos nos reparos deverão ser originais do fabricante, novos e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles originalmente fornecidos. 7.14.3. No caso de descontinuidade do modelo de peça a ser trocada, a Contratada deverá efetuar a reposição por outra de modelo compatível com os demais elementos do subsistema de virtualização de fitas, e que possua especificações técnicas iguais ou superiores às daquelas descontinuadas. 7.14.4. O tempo para o recebimento das peças de reposição não será expurgado do tempo de paralisação. 7.15. A Contratada deverá enviar para o Gestor do Contrato no BNDES, mensalmente (até o quinto dia útil do mês subsequente) um relatório dos chamados abertos no mês, O relatório deve conter, minimamente, as seguintes informações para cada chamado aberto no mês: 7.15.1. número (identificador); 7.15.2. severidade; 7.15.3. descrição do problema identificado ou da demanda que ocasionou a abertura; 7.15.4. datas e horas de abertura e fechamento; 7.15.5. tempo de duração do chamado; 7.15.6. indicação se o chamado violou os acordos de nível de serviço previstos em Contrato e, em caso afirmativo, em quanto tempo; 7.15.7. descrição das ações tomadas pela Contratada para a resolução. 7.16. A Contratada deverá providenciar a atualização periódica do firmware (microcódigo) do equipamento, de forma a garantir o seu perfeito funcionamento. Este processo poderá ser feito pelo BNDES desde que a Contratada disponibilize ferramenta apropriada com a devida documentação. Devem estar inclusos todos os custos para a atualização periódica de firmware. 8. VISTORIA 8.1. É facultado às empresas interessadas vistoriar as instalações do data center do BNDES com o objetivo de avaliar as condições da execução dos serviços no local; e esclarecer as dúvidas inerentes ao objeto deste certame, visando uma adequada formulação da proposta. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 34').
annex_source_unit('doc_ocs_306_2024',1,'page_35',[35],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 8.2. Em nenhuma hipótese o LICITANTE poderá alegar o desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nestas especificações técnicas. 8.3. A vistoria poderá ser realizada até o dia útil anterior a data da sessão pública. 8.4. A vistoria deverá ser marcada previamente, no horário de 10 às 18 horas em dias úteis e com uma antecedência mínima de 1 (um) dia útil observando-se a data limite para sua realização conforme subitem 8.3, por mensagem de correio eletrônico enviada e entregue para o endereço licitacoes.infra@bndes.gov.br no servidor de correio eletrônico do BNDES. 8.5. Durante a vistoria, as empresas interessadas serão acompanhadas por um empregado do BNDES. 8.6. As empresas interessadas deverão apresentar a Declaração de Vistoria e o Termo de Confidencialidade de Vistoria, conforme modelo apresentado no Edital, devidamente preenchido e assinado pelo preposto da sociedade de sua representação. 8.7. Nesta vistoria, as empresas interessadas poderão verificar as condições e o grau de dificuldade para realização dos serviços, podendo ser efetuados os exames e as medições necessárias. 8.8. A vistoria poderá ser realizada quantas vezes a empresa interessada julgar necessário para a elaboração de sua Proposta de Preços, sendo de sua exclusiva responsabilidade o levantamento dos dados quantitativos e qualitativos necessários para o total conhecimento de todas as particularidades dos serviços, não sendo aceitas, para efeitos legais, posteriores alegações de desconhecimento das condições de execução do objeto, decorrente de erros ou imperícias no levantamento realizado. 8.9. Durante a vistoria, nas instalações do BNDES, não será permitido o porte de imãs, de aparelhos que gerem campos eletromagnéticos, de aparelhos de comunicação de voz e de dados de qualquer tipo, de câmeras fotográficas e de vídeo, de alimentos, de bebidas e de materiais para fumantes. 8.10. O porte e a utilização de qualquer equipamento eventualmente necessário para as análises dos quesitos técnicos durante a vistoria devem ser previamente autorizados pelo BNDES ou por profissional por ele designado. 9. CONDIÇÕES DE ENTREGA/EXECUÇÃO, RECEBIMENTO E PAGAMENTO DO EQUIPAMENTO E DOS SERVIÇOS 9.1. O equipamento e o software deverão ser entregues no BNDES. A entrega deverá ser realizada em dias úteis, no período entre 10:00 e 18:00, em horário a Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 35').
annex_source_unit('doc_ocs_306_2024',1,'page_36',[36],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 combinar com o BNDES. Será responsabilidade da Contratada a movimentação do equipamento para o interior do data center do BNDES e a sua instalação. A. Rio de Janeiro EDSERJ – Edifício de Serviços do BNDES Avenida República do Chile 100, Subsolo 2 Centro – CEP: 20031-917 – Rio de Janeiro – RJ 9.2. O equipamento e o software deverão vir acompanhados dos manuais originais de instalação e operação de todos os seus componentes. 9.3. O equipamento deverá vir acompanhado dos cabos, conexões e conectores originais necessários para instalação e operação de todos os seus componentes, considerando uma distância máxima de 30 (trinta) metros entre eles. 9.4. As mídias fornecidas deverão ser entregues identificadas (etiquetadas) e pré- formatadas para utilização. 9.5. Fornecimento: Todos os componentes da solução deverão ser entregues no BNDES, nas localidades mencionadas no item 9.1 em até 60 (sessenta) dias corridos a contar da assinatura do Contrato. 9.6. Recebimento Provisório do Fornecimento: O Termo do Recebimento Provisório do Fornecimento será emitido após a entrega do equipamento no seu devido endereço conforme definido em 9.1. 9.7. Instalação e Configuração: Todos os componentes de hardware e software da solução deverão ser instalados e configurados, conforme descrito no item 5, em até 15 (quinze) dias corridos após o fornecimento. 9.8. Recebimento Definitivo da Instalação e Configuração: O Termo de Recebimento Definitivo da Instalação e Configuração será emitido após a conclusão da instalação e configuração do equipamento. 9.9. O BNDES realizará o pagamento pelo serviço de instalação e configuração em até 15 (quinze) dias após o recebimento definitivo da instalação e configuração. 9.10. Treinamento: Os profissionais do BNDES deverão receber treinamento na solução, conforme descrito no item 6, em até 30 (trinta) dias após a emissão do Termo de Recebimento Definitivo da Instalação e Configuração. 9.11. O BNDES realizará o pagamento pelo treinamento em até 15 (quinze) dias após a sua conclusão. 9.12. Substituição do equipamento: Será marcada pelo BNDES a data para que o subsistema legado seja substituído pelo equipamento fornecido através de Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 36').
annex_source_unit('doc_ocs_306_2024',1,'page_37',[37],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 procedimento a ser executado pela Contratada. Neste momento, diz-se que a Solução foi colocada em produção. 9.13. Após a Solução ser colocada em produção, a Contratada tem 30 (trinta) dias corridos para desmontar e retirar do datacenter do BNDES o subsistema legado. 9.14. Recebimento Definitivo da Solução, O Termo de Recebimento Definitivo da Solução será dado após a solução estar em produção e o subsistema legado tiver sido desmontado e retirado do data center. 9.15. O BNDES realizará o pagamento pelo fornecimento em até 15 (quinze) dias após o Recebimento Definitivo da Solução. 9.16. Serviço de assistência técnica: a prestação deste serviço será iniciada imediatamente após a emissão do TRD de instalação e configuração (item 9.8), juntamente com o início do prazo de garantia. Quanto ao pagamento, será efetuado em 5 parcelas anuais, conforme descrito a seguir: 9.16.1. Primeiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES; 9.16.2. Segundo ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES; 9.16.3. Terceiro ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES; 9.16.4. Quarto ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 37º ao 48º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES; 9.16.5. Quinto ano: Mediante comprovação de que a Contratada firmou o serviço junto à fabricante em favor do BNDES para prestação do 49º ao 60º meses de contrato, após emissão de Termo de recebimento emitido pelo BNDES. 9.17. Os pagamentos a serem efetuados em favor da Contratada estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo Contratada. 9.18. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela Contratada. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 37').
annex_source_unit('doc_ocs_306_2024',1,'page_38',[38],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 9.19. O Contrato a ser celebrado com a vencedora do certame deverá ter os seguintes cronogramas de execução: 9.19.1. Cronograma 1 - Instalação e configuração: Vigência Sequência Atividade Duração 1 Fornecimento do equipamento Até 60 dias corridos Até 3 meses 2 Emissão do TRP do fornecimento n/a do equipamento 3 Serviço de instalação e Até 15 dias corridos configuração 4 Emissão do TRD da prestação do n/a serviço de instalação e configuração 60 meses 5 Serviço de assistência técnica 60 meses 9.19.2. Cronograma 2 - treinamento, substituição do equipamento e assistência técnica: Vigência Sequência Atividade Duração 6 Serviço de treinamento Até 7 dias corridos 7 Emissão do TRP da prestação do n/a serviço de treinamento Até 2 meses após 8 Substituição do equipamento atual Até 1 dia conclusão do pelo equipamento novo cronograma 1 9 Desmontagem do equipamento Até 30 dias corridos atual e retirada do data center 10 Emissão do TRD do fornecimento n/a da solução. 10. GARANTIAS 10.1. GARANTIA DO EQUIPAMENTO 10.1.1. A Contratada deverá prestar garantia de funcionamento do equipamento que assegure ao BNDES a solução de qualquer erro ou defeito apresentado Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 38').
annex_source_unit('doc_ocs_306_2024',1,'page_39',[39],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 pelo equipamento fornecidos, definidos no objeto deste Edital, visando o reestabelecimento das funcionalidades constantes nos respectivos manuais e documentações pertinentes. 10.1.2. Durante o prazo de garantia de funcionamento do equipamento devem ser prestados serviços de assistência técnica, compreendendo manutenção corretiva com fornecimento de peças de reposição às expensas da Contratada. 10.1.3. A garantia de funcionamento do equipamento deverá ser de 5 (cinco) anos, contados a partir do TRD de instalação e configuração (item 9.8), por parte do BNDES. 10.1.4. Esta garantia deverá ser prestada nas instalações do BNDES (on-site), em regime de 24 (vinte e quatro) horas por 7 (sete) dias (24x7) para chamadas de manutenção, inclusive em feriados e finais de semana. Deverá ser disponibilizado serviço de atendimento por telefone para abertura e acompanhamento dos chamados técnicos. 10.1.5. A Contratada deverá fornecer lista com todos os dados necessários para abertura de chamados técnicos (p.ex.: códigos de identificação do equipamento, descrição, versão de firmware etc.). 10.1.6. Todas as peças ou componentes utilizados, substituídos nos reparos deverão ser originais e possuir, no mínimo, o mesmo desempenho e as mesmas garantias daqueles inicialmente fornecidos. Despesas tais como transporte, tributos e seguros do equipamento ou dos componentes substituídos são de responsabilidade da Contratada. 10.1.7. Todos os serviços prestados no âmbito da garantia de funcionamento do equipamento, bem como a eventual substituição de peças, serão realizados sem qualquer ônus para o BNDES. 10.2. GARANTIA DE FUNCIONAMENTO DO SOFTWARE 10.2.1. Os itens de software que compõem a solução, serão garantidos na totalidade de seu funcionamento, com direito a atualização de versões, sempre que necessário, por um período e tempo igual à garantia dos itens de hardware. 10.2.2. Ao final do prazo de garantia, o BNDES passará a deter as licenças de uso do software por tempo indeterminado, na última versão disponível quando do término da garantia. 10.2.3. Durante o prazo de garantia deverão ser fornecidas e instaladas as correções patches 10.3. GARANTIA CONTRATUAL 10.3.1. A Contratada deverá prestar garantia contratual, no valor de 5% (cinco por cento) do valor global do Contrato, no prazo de 10 dias úteis a contar do Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 39').
annex_source_unit('doc_ocs_306_2024',1,'page_40',[40],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 pedido formal do gestor do Contrato o que se sucederá à assinatura, prorrogável por igual período, a critério do BNDES. A garantia somente será liberada após o cumprimento integral das obrigações da Contratada e desde que não haja pendências para com o BNDES. 11. NÍVEIS DE SERVIÇO 11.1. Com relação ao serviço de assistência técnica, a Contratada deverá garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES mensalmente durante o prazo de vigência do Contrato. Número Prazo de Máximo de Severidade Descrição Solução Ocorrências por Mês Indisponibilidade do subsistema de 4 horas Crítica 1 virtualização de cartuchos. corridas Parada ou degradação de algum elemento de hardware que ocasione perda ou degradação de funcionalidade, de desempenho ou de redundância, sem que ocorra indisponibilidade do subsistema de Alta virtualização de cartuchos. 2 dias 3 Exemplos: • perda de uma porta de rede, • parada de uma ventoinha • queima de uma das fontes de alimentação Problemas com solução de contorno disponível e que pouco impactam o uso ou o desempenho do equipamento, por exemplo: • Falha em canal de Média comunicação redundante 6 dias 5 • Problemas que criam algumas restrições à operação do sistema • Falha no sistema de call- home Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 40').
annex_source_unit('doc_ocs_306_2024',1,'page_41',[41],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Outros eventos de menor severidade, que não causem impacto no funcionamento do equipamento, bem como quaisquer Baixa 10 dias 5 consultas para esclarecimento de questões técnicas, inclusive sobre a utilização dos seus softwares e utilitários (BVIR, Copy Export, etc) 11.2. Os tempos de solução correspondem ao tempo decorrido entre a abertura e o fechamento do chamado para a solução do problema. 11.3. Uma vez que os serviços serão prestados em regime ininterrupto, os tempos de solução serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados. 11.4. Não serão considerados os tempos das paradas programadas, isto é, paradas previamente acordadas com o BNDES com antecedência mínima de 24 horas, bem como os períodos abonados pelo BNDES, em razão da ocorrência de interrupções ou degradações no funcionamento do equipamento oriundas de manutenções realizadas pelo BNDES em seu ambiente computacional. 11.5. Na hipótese de descumprimento dos prazos de solução, definidos na tabela acima, a Contratada estará sujeita aos ajustes de pagamento descritos no item 1212. 12. AJUSTES DE PAGAMENTO 12.1. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 11, por problemas alheios ao BNDES, a critério da autoridade competente, ficará sujeita à aplicação dos seguintes descontos no valor anual, calculados sobre o valor da mesma: Nível de serviço Número de ocorrências violado Prazo de solução mensais (por Severidade ocorrência excedente) 0,4% por hora Crítica 0,6% excedente 0,08% por hora Alta 0,4% excedente 0,16% por dia Média 0,3% excedente 0,08% por dia Baixa 0,25% excedente Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 41').
annex_source_unit('doc_ocs_306_2024',1,'page_42',[42],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 12.2. Em caso de frações de hora ou dia, os descontos estabelecidos na tabela acima serão calculados proporcionalmente. 12.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. 12.4. Os ajustes serão aplicados sobre o valor do pagamento anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço. 12.5. No quinto e último ano do contrato, os descumprimentos dos níveis mínimos de serviço serão passíveis única e exclusivamente de multa contratual, prevista na seção de penalidades, observado o devido processo legal. 12.6. Os descontos efetuados no pagamento anual do serviço serão limitados a 15% (quinze por cento) de seu valor. Na hipótese em que a soma dos ajustes de pagamento exceda este limite, a Contratada estará sujeita também às penalidades previstas no item 14. 13. OBRIGAÇÕES ESPECIAIS DA CONTRATADA Caberá à Contratada cumprir as disposições regulamentares pertinentes aos serviços a serem prestados, ficando ainda responsável, além de outras obrigações estipuladas no Contrato e neste ANEXO, por: 13.1. Responder, em relação aos seus empregados, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público; 13.2. Responder pelos danos causados diretamente ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução dos serviços. A fiscalização ou o acompanhamento pelo BNDES não excluirá ou reduzirá essa responsabilidade; 13.3. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 13.4. Implantar, de forma adequada, a supervisão permanente dos serviços, de modo a obter uma operação correta e eficaz; 13.5. Indicar profissional para atuar como interlocutor do Contrato junto ao BNDES, participando, sempre que solicitado, de reuniões de acompanhamento dos serviços prestados; Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 42').
annex_source_unit('doc_ocs_306_2024',1,'page_43',[43],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 13.6. Atender prontamente quaisquer exigências do representante da Administração, no que diz respeito às necessidades do BNDES; 13.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 13.8. Identificar seus funcionários com crachás da empresa e informar ao BNDES os horários que estes efetuarão serviços nas dependências do BNDES, observando todas as leis e normas regulamentadoras (NR’s) relativas à segurança do trabalho, notadamente as que integrarem a Portaria do Ministério do Trabalho MTB 3.214/78, dentre outras aplicáveis à espécie; 13.9. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização nos serviços executados; 13.10. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 13.11. Apresentar, antes do início da prestação dos serviços, e para cada profissional a ser alocado para atendimento ao BNDES, o Termo de Confidencialidade assinado, observado o modelo de Termo de Confidencialidade aprovado pelo BNDES; 13.12. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem 13.10 desta Cláusula; 13.13. Limitar o acesso às informações aos seus gerentes, diretores, empregados e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato; 13.14. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso; 13.15. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES; 13.16. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo a que venha ter acesso por força do serviço; Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 43').
annex_source_unit('doc_ocs_306_2024',1,'page_44',[44],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 13.17. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam avisadas de sua natureza confidencial e da obrigação relacionada a este fato; 13.18. Cumprir e obedecer a Política Corporativa de Segurança da Informação do BNDES; e 13.19. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha fornecido. 14. PENALIDADES 14.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades, observados os limites e condições previstos no Contrato: 14.1.1. Advertência; 14.1.2. Na hipótese de a Contratada deixar de garantir os níveis mínimos de serviço previstos no item 11 e sendo ultrapassado o limite de ajuste de pagamento estabelecido no item 12.612, de 15% (quinze por cento) do valor do pagamento anual, serão aplicadas multas de acordo com a tabela abaixo, aplicadas sobre o valor global referente ao serviço de assistência técnica previsto no Contrato: Severidade Penalidade Critica Até 0,4% Alta Até 0,25% Média Até 0,16% Baixa Até 0,08% 14.1.3. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato, para o descumprimento de quaisquer outras obrigações contratuais e; 14.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado em razão da natureza e da gravidade da infração cometida. 14.2. O total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do Contrato. 14.3. Em qualquer hipótese de aplicação de penalidades serão assegurados à Contratada o contraditório e a ampla defesa. 15. REAJUSTE Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 44').
annex_source_unit('doc_ocs_306_2024',1,'page_45',[45],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 15.1. O reajuste será efetivado pela aplicação do Índice de Custo da Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da respectiva proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001. 16. CONDIÇÕES DE PAGAMENTO 16.1. As faturas serão analisadas pelo Gestor do Contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão, cabendo ao Contratado, caso sejam encontradas divergências, emitir novas faturas com o valor correto ou comprovar a correção dos valores contestados pelo BNDES. 16.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correção dos valores, será facultado ao Contratado emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 16.3. Os pagamentos relativos ao fornecimento do equipamento e aos serviços de Instalação e Configuração e de Treinamento, serão efetuados após a emissão dos respectivos Termos de Recebimento Definitivo, conforme os cronogramas descritos no item 9.19. 17. VIGÊNCIA DO CONTRATO 17.1. A vigência do Contrato deverá ser conforme abaixo, refletindo resumidamente os cronogramas descritos no item 9.19: 17.1.1. de até 7 (sete) meses, a contar da data da assinatura do contrato, em relação ao Serviço de Instalação e Configuração e ao Serviço de Treinamento; e 17.1.2. de 60 (sessenta) meses, contados da data de emissão do Termo de Recebimento Definitivo do Serviço de Instalação e Configuração, em relação aos serviços de Assistência Técnica. 18. PLANILHA DE PREÇOS E DOCUMENTAÇÃO RELACIONADA À PROPOSTA 18.1. A Contratada deve apresentar Planilha de Preços, conforme modelo apresentado a seguir: Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 45').
annex_source_unit('doc_ocs_306_2024',1,'page_46',[46],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Valor Total máximo Item Quantidade Valor Unitário (Qtd. X Vl. Unitário) Componentes de hardware do subsistema 1 R$ R$ de virtualização de fitas Componentes de software do subsistema 1 R$ R$ de virtualização de fitas R$ Assistência Técnica (por ano) 5 R$ Instalação e Configuração da Solução 1 R$ R$ Treinamento na Solução 1 R$ R$ Valor Global Máximo R$ 18.2. Caso o LICITANTE melhor classificado na etapa de lances não seja o próprio fabricante, deverá apresentar declaração de que pertence ao quadro de parceiros ou distribuidores do fabricante para fornecimento das licenças e prestação do serviço de atualização e suporte técnico correlato. Caso o BNDES julgue necessário, poderá proceder diligência ao fabricante ou consultar seu site visando à comprovação de que o LICITANTE está autorizado a revender as licenças e prestar o serviço. 18.3. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. Deverão estar contidos ainda todos os custos marginais referentes à prestação dos serviços. 18.4. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo clara e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 18.5. Também deverá ser anexada à proposta uma declaração do próprio Licitante de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). 19. VALORES ESTIMADOS E MÁXIMOS 19.1. O valor global máximo estimado para a contratação é de 2.047.977,81 (dois milhões, quarenta e sete mil, novecentos e setenta e sete reais e oitenta e um centavos), devendo o valor unitário de cada serviço ser considerado o máximo aceito na licitação, sendo: Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 46').
annex_source_unit('doc_ocs_306_2024',1,'page_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 19.1.1. até R$ 1.115.174,54 (um milhão, cento e quinze mil, cento e setenta e quatro reais e cinquenta e quadro centavos) referentes aos componentes de hardware e de software de um subsistema de virtualização de fitas (VTS); 19.1.2. até R$ 175.169,80(cento e setenta e cinco mil, cento e sessenta e nove reais e oitenta centavos) referentes ao Serviço de Instalação e Configuração; 19.1.3. até R$ 58.147,47 (cinquenta e oito mil, cento e quarenta e sete reais e quarenta e sete centavos) referentes ao Serviço de Treinamento; 19.1.4. até R$ 699.486,00 (seiscentos e noventa e nove mil, quatrocentos e oitenta e seis reais) referentes a 5 anos do Serviço de Assistência Técnica, ou seja, até R$ 139.897,20 (cento e trinta e nove mil, oitocentos e noventa e sete reais e vinte centavos) por ano. Elaborado por: Revisado por: Sergio Oddone Alexandre Britto Goulart Analista de Sistemas Gerente Substituto ATI/DESET/GPRO ATI/DESET/GPRO 47').
annex_document_status('contrato_ocs_306_2024',2,'executed_contract_annex').
annex_source_unit('doc_ocs_306_2024',2,'page_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II – PROPOSTA 48').
annex_source_unit('doc_ocs_306_2024',2,'page_49',[49],'(41) 2118-7015 0 governo@vsdata.com.br @ MATRIZ -Av. Silva Ja rdim, 2600 - CJ 204 - Curitiba/ PR 0 PROPOSTA COMERCIAL Ao, Banco Nacional de Desenvolvimento Econômico e Social- BNDES Pregão Eletrônico 019/2024 Objeto: Contratação de solução de virtualização de fitas magnéticas para o data center principal e de serviços associados de instalação, t reinamento e assistência técnica 1. DADOS DO FORNECEDOR: NOME DA EMPRESA: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNPJ Nº : 07.268.152/0004-61 ENDEREÇO: ROO. ANTONIO HEIL, 6250 -KM 06 GALPAOC MODULO 38 BAIRRO: ITAIPAVACIDADE: ITAJAI ESTADO: se CEP: 88.318-112 FONE/ FAX DO REPRESENTANTE: 41 21 18-7015 E-MAIL: goveroo@vsdata .com.br @ySdata.com.br RESPONSÁVEL PELA ASSINATURA DO CONTRATO/ PREPOSTO: Dados da autoridade competente que assinará o contrato: Nome: Carlos Eduardo Vianna Santos Cargo: Diretor Documento de Identidade: UF/PR: 2. CONTAS BANCÁRIAS: \\IS~TA FLIAL 9C -- BANCO CNPJ AGl:NCIA C /C ITAÚ 07 .268.152/0004-61 BANCO DO BRASIL 07 .268.152/0004-61 CAIXA 07 .268.152/0004-61 A proposta foi elaborada de acordo com a carga tributéria vigente, referente ao exercício de 2024. No caso de alterações de impostos, alíquotas ou classificação fiscal os preços poderão ser reajustados Para sua referência, o Contrato de licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe.. ibm.com/systems/support/warranty/pdfs/machcode/2125-S468-06_O9-2O1S_pt_BR.pdf CLOUD:''.RA O dynatrace :··"''."· - - - - IBM MicroSfrafegy NUTANIX ORACLE I Partoer • RedHat suse').
annex_source_unit('doc_ocs_306_2024',2,'page_50',[50],'(41) 2118-7015 0 governo@vsdata.com .br @ MATRIZ -Av. Silva Ja rdim, 2600 - CJ 204 - Curitiba/ PR 0 3. DO PREÇO OFERTADO AO OBJETO SOLICITADO: . . , . Valor Total máximo (Qtd. Item Quantidade Valor Urntano (R$) * Vl. Unitario- . , . R$) Componentes de hardware do 1 1.110.000,00 1.110.000,00 subsistema de virtualização de fitas Componentes de software do 1 0,00 0,00 subsistema de virtua lização de fitas Assistência Técnica (por ano) 5 131.565,84 657.829,20 Instalação e Configuração da Solução 1 175.169,80 175.169,80 Treinamento na Solução 1 56.000,00 56.000,00 Valor Global Máximo 1.998.999,00 A VS DATA declara ter ciência e aceitar todas as exigências do Edital d,o Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$1 .998.999,00, observado os valores unitários cotados nas planilhas acima Valor por Extenso: Um Milhão Novecentos e noventa e oito mil novecentos e noventa e nove reais com zero centavos. 4. DESCRIÇÃO DOS EQUIPAMENTOS Estamos ofertando a solução IBM TS7770Virtual Tape Library (Hydra), em resposta ao edital pregão eletrônico nº 019/2024, com os seguintes componentes: • 01 (um) Tape Frame tipo 3948 modelo F07 com os seguintes componentes internos já instalados: • 01 (um) TS7700 Server tipo 3948 modelo VED; • 01 (um) TS7700 Cache Cont roller tipo 3948 modelo CSB; • 01 (um) TS7700 Cache Module tipo 3948 modelo XSB. A proposta foi elaborada de acordo com a carga tributéria vigente, referente ao exercício de 2024. No caso de alterações de impostos, alíquotas ou classificação fiscal os preços poderão ser reajustados Para sua referência, o Contrato de licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe.. ibm.com/systems/support/warranty/pdfs/machcode/Z125-S468-06_O9-2O1S_pt_BR.pdf CLOUD:''.RA O dynatrace :··"''."· - - - - IBM MicroSfrafegy NUTANIX ORACLE I Partoer • RedHat suse').
annex_source_unit('doc_ocs_306_2024',2,'page_51',[51],'(41) 2118-7015 0 governo@vsdata.com .br @ MATRIZ -Av. Silva Ja rdim, 2600 - CJ 204 - Curitiba/ PR 0 IBM TS7770 Virtual Tape Library A solução IBM TS7770 ofertada é nova, sem uso, sem reforma ou recond icionado, com todos os componentes originais do fabricante e está devidamente licenciada para atender ao requerimento de capacidade de 80TB de cache, com as seguintes características: • Habilitado com 04 (quatro) portas Gigabit Ethernet 1O0OBASE-T (conector do tipo RJ45) para conexão em Grid com outro equipamento da família TS7700; • Emulação de até 256 devices virtuais; • 04 (quatro) portas Ficons de 16Gbps Shortwave com seus respectivos SFP+; • 04 (quatro) cabos LC/LC de 31 metros cada; • Throughput de G00MB/s; • 128GB de memória interna; A solução IBM TS7770 ofertada é totalmente compatível com o Main fram e zSeries atual do BNDES (CPU IBM zSeries z14-ZR1 (3907-N03) e com o sistema operacional z/OS 2.5 e superiores e com DFSMS (Data Facility Storage Management Subsystem). A solução IBM TS7770 ofertada possui a garantia de 05 (cinco) anos, com atendimento 24x7 (vinte e quatro horas x sete dias por semana) e tempo de solução de atendimento de 4 horas (ExpertCare). Juntamente com a solução IBM TS7770 estamos ofertando o serviço de instalação, configuração e migração dos dados do atual TS7760 do BNDES para a nova solução. Para este serviço foram considerados aproximadamente 43TIB (quarenta e três te bibytes) de dasos para migração, distribuídos em aproximadamente 32.500 (trinta e dois mil e quinhentos} volumes lógicos. Assim como estamos ofertando a re moção do atual TS7760 do Grid e retirada do data center do BNDES para o mesmo endereço, a ser informado oportunamente pelo BNDES. Juntamente com o equipamento IBM TS7770 eestamos ofertando um treinamento da solução, de acordo com os requerimentos publicados. A proposta foi elaborada de acordo com a carga t ributéria vigente, referente ao exercício de 2024. No caso de alterações de impostos, alíquotas ou classificação fiscal os preços poderão ser reajustados Para sua referência, o Contrato de licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe.. ibm.com/systems/support/warranty/pdfs/machcode/2125-S468-06_O9-2O1S_pt_BR.pdf CLOUD:''.RA O dynatrace :··"''."· - - - - IBM MicroSfrafegy NUTANIX ORACLE I Partoer • RedHat suse').
annex_source_unit('doc_ocs_306_2024',2,'page_52',[52],'(41) 2118-7015 0 governo@vsd at a.com .br @ M ATRIZ-Av. Silva Ja rdi m, 2600 - CJ 204 - Curitiba/ PR 0 A solução IBM TS7770 ofertada atende plenamente a todos os requerimentos do edital pregão eletrônico nº 019/2024. Para maiores informações dos equipamentos ofertados os seguintes sites poderão ser consultados: httos:11www.iPm.com1pr-pt1products1tszzoo https·//www lbm comtdowntoads/cas/XBJX30KW https://www.i bm ,com/docs/en/ts7700-yjrtual-tape/5.4, l ?topjc• oyeryjew-tszzoo-product-i ntrod uctioo https://www.ibm.com/docs/en/announcements/ts7700-release-53?region=LA https://www.jbm com/docs/en/announcements/ts7700-54-deljvers-next-level-cybersecurity-reliabjljty- support-busjness-across-hybrid-multicloud-deplovments?region=LA 5. CONDIÇÕES COMERCIAIS: A) Validade da Proposta: 60 (sessenta) dias, a contar da data da sessão pública. B) Prazo de Entrega da solução: 60dias, contados a partir do primeiro dia útil subsequente à assinatura do Contrato. C) Declaramos ter ciência e aceitar todas as exigências do Edital do Pregão em refe rência, bem corno todas as condições de execução do objeto D) Estão incluídos nessa proposta todas as despesas e custos, diretos e indiretos (tais corno tributos, encargos sociais e trabalhistas, contribuições. transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto a ser contratado. E) Declaramos que nos preços propostos encontram-se incluídos todos os tributos. encargos sociais, trabalhistas e financeiros, taxas, seguros e quaisquer outros ônus que porventura possam recair sobre o objeto a ser contratado na presente licitação e que estou de acordo com todas as normas da solicitação de propostas e seus anexos; F) Declaramos que esta proposta foi elaborada de forma independente. G) Declaramos que não obtivemos vantagens comerciais junto ao fabricante/ registro de oportunidade. H) Declaramos ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME n° 01 /2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU. a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa 1) Declaramos que o valor proposto inclui t odas as despesas e custos, diretos e indiretos (t ais como tributos. encargos sociais e trabalhistas. contribuições. transporte. viagens. seguro e insumos). necessários ao cumprimento integral do obj eto. J) Declaramos que a proposta comercial atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO 1) do edital, "ESPECIFICAÇÕES TÉCNICAS". A proposta foi elaborada de acordo com a carga tributéria vigente, referente ao exercício de 2024. No caso de alterações de impostos, alíquotas ou classificação fiscal os preços poderão ser reajustados Para sua referência, o Contrato de licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe. ibm.com/systems/support/warranty/pdfs/machcode/2125-S468-06_O9-2O1S_pt_BR.pdf CLOUD:''.RA O dynatrace :··--:-· - - - - IBM MicroSfrafegy NUTANIX ORACLE I Partoer • RedHat suse').
annex_source_unit('doc_ocs_306_2024',2,'page_53',[53],'(41) 2118-7015 0 governo@vsdata.com.br @ MATRIZ -Av. Silva Jardim, 2600 - CJ 204 - Curitiba/ PR 0 Dados para Correspondência (envio de contrato, atas, oficio, empenho): VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA Av. Silva Jardim, 2600 - Conj 204 Andar 02-Agua Verde, Curitiba -PR CEP: 80240- 020 Setor de Licitação. Tel.: (41) 2118-7035- E-mail: goyerno@ysdata com.br ITAJAI , 09 de Setembro de 2024. Assinado de forma digital por LETICYA HILARIO RADDI LETICYA HILARIO RADDI MIRA ~ Jlht.U 1$:$3:14 -0JW VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNPJ 07.268.152/0004-61 Leticya Hilário Raddi Mira (R <l·• ■ l) (CPF )) Diretora de ALianças e Operações (Procuradora) A proposta foi elaborada de acordo com a carga tributária vigente, referente ao exerclcio de 2024. No caso de alterações de impostos, allquotas ou classificação fiscal os preços poderão ser reajustados Para sua referência, o Contrato de Licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Zl25·5468·06_09-201S_pt_BR.pdf CLOUD:''.RA O dyn,-::itr,-::ice .... ~.~- I"''..,.. ,l;H''i Mie~ NUTANIX DRACLE 1 Pa,toe, ~ - RedMat ~ SUSE').
annex_source_unit('doc_ocs_306_2024',2,'page_54',[54],'(41) 2118-7015 0 governo@vsdata.com .br @ MATRIZ -Av. Silva Ja rdim, 2600 - CJ 204 - Curitiba/ PR 0 DECLARAÇÃO DE INEXIST~NCIA DE IMPEDIMENTOS DE PARTICIPAÇÃO E DE CONTRATAÇÃO Ao BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL- BNDES PREGÃO ELETRÔNICO N. 19/2024 A empresa VS DATA COMÉRCIO E DISTRIBUIÇÃO LTDA, inscrita no CNPJ 07.268.152/0004-61 (filial) com sede na RODOVIA ANTONIO HEIL, 6250- KM 01, ltaipava, ltajaí/SC, por intermédio de sua representante legal infra-assinado, DECLARA, sob as penalidades da lei, que: A inexistência de impedimentos normativos à participação de licitações e à contratação com o BNDES ou suas subsidiárias1. declarando que: 1. em relação ao art. 38 da Lei n.0 13.303/2016: a) não possui administrador ou sócio detentor de mais de 5% (cinco por cento) do capital social que seja diretor ou empregado do BN DES ou de suas subsidiárias; b) não está cumprindo penalidade de suspensão temporária de participação em licitação e impedimento de contratar com o BNDES ou com suas subsidiárias; e) não foi declarada inidônea pela União, por Estado ou pelo Distrito Federal, enquanto perdurarem os efeitos da sanção; d) não possui sócio ou administrador que seja sócio de outra empresa que está suspensa, impedida ou declarada inidônea; e) não possui sócio ou administrador que tenha sido sócio ou administrador de outra empresa suspensa. impedida ou declarada inidônea, no período dos fatos que deram ensejo à sanção; f) que não tem, nos seus quadros de diretoria, pessoa que participou, em razão de vínculo de mesma natureza, de empresa declarada inidônea;e g) que não possui sócio que tenha terminado seu prazo de gestão ou rompido seu vínculo com o BNDES ou suas subsidiárias há menos de 6 (seis) meses; e h) não é empregado ou dirigente de empresas do Sistema BNDES; li. não está proibido de licitar e contratar com a Administração Pública, bem como de receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público2; Ili. em relação à Política de Equidade de Gênero e Valorização da Diversidade do Sistema BNDES (Res. CA nº 08/2020 - BNDES)3, inexiste decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, ou importem em crime contra o meio ambiente; A proposta foi elaborada de acordo com a carga tributéria vigente, referente ao exercício de 2024. No caso de alterações de impostos, alíquotas ou classificação fiscal os preços poderão ser reajustados Para sua referência, o Contrato de licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe.. ibm.com/systems/support/warranty/pdfs/machcode/2125-S468-06_O9-2O1S_pt_BR.pdf CLOUD:''.RA O dynatrace :··"''."· - - - - IBM MicroSfrafegy NUTANIX ORACLE I Partoer • RedHat suse').
annex_source_unit('doc_ocs_306_2024',2,'page_55',[55],'(41) 2118-7015 0 governo@vsdata.com.br @ M ATRIZ -Av. Silva Jardim, 2600 - CJ 204 - Curitiba/ PR 0 IV. em relação à Política para Transações com Partes Relacionadas (Res. CA n° 15/2021 - BNDES): a) não é controlada por Superintendente, Diretor ou membro de Órgão previsto no estatuto social das empresas do Sistema BNDES; b) não é controlada por cônjuge, companheiro ou parentes, consanguíneos ou afins, até o 2º grau, de qualquer pessoa refe rida no inciso (i) acima; V. não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos; VI. disporá, no momento da contratação, de todos os recursos humanos e operacionais necessários à execução do objeto contratado, nos termos exigidos pelas especificações técnicas; VII. se compromete a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas acima; VIII. está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la; e IX. não designará, para a execução dos serviços ora contratados, profissionais que sejam cônjuge, companheiro(a) ou parente, em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema BNDES. ltajaí/SC, 05 de Setembro de 2024. VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNPJ 07.268.152/0004-61 Leticya Hilário Raddi Mira (R <l·• ■ l) (CP Diretora de ALianças e Operações (Procuradora) A proposta foi elaborada de acordo com a carga tributária vigente, referente ao exerclcio de 2024. No caso de alterações de impostos, allquotas ou classificação fiscal os preços poderão ser reajustados Para sua referência, o Contrato de Licença IBM para códigos de máquina e mais instruções são explicadas no link abaixo: https://public.dhe.ibm.com/systems/support/warranty/pdfs/machcode/Zl 25·5468-06_09-201S_pt_BR.pdf CLOUD:''.RA O dyn,-::itr,-::ice .... ~.~- I"''..,.. ,l;H''i Mie~ NUTANIX DRACLE 1 Pa,toe, ~ - RedMat ~ SUSE').
annex_document_status('contrato_ocs_306_2024',3,'executed_contract_annex').
annex_source_unit('doc_ocs_306_2024',3,'page_57',[57],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Diligência da Contratada na contratual por culpa da serviços de suporte e orientação execução contratual. Contratada. técnica e aplicação de 02. O pagamento referente ao penalidades. período de 1 ano só é efetuado após a comprovação de que o serviço de assistência técnica está ativo no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de assistência técnica. Contrato próprios do risco ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de assistência técnica. das atividades necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na ATI/DESET 57 Elaborado por: Revisado por: Leonardo Ferreira Moura Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
annex_source_unit('doc_ocs_306_2024',3,'page_58',[58],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação. Aumento do custo do produto 01. Reajuste pelo ICTI. e/ou do serviço. ATI/DESET 58 Elaborado por: Revisado por: Leonardo Ferreira Moura Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
annex_source_unit('doc_ocs_306_2024',3,'page_59',[59],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Perda da condição de parceira Período sem cobertura dos 01. Negociação com fabricante comercial do fabricante por serviços de suporte e orientação para manter a prestação do parte da Contratada técnica. serviço. 02. Convocação do segundo colocado no certame. Alterações no modelo de Possível redução no número de 01. Negociação com fabricante comercialização e prestação do incidentes que podem ser para se adequar ao novo serviço pela fabricante abertos e eventual aumento do modelo. custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação da 01. Mapeamento de atualização e/ou correção solução. customizações e planejamento fornecida nos termos dos das ações de implementação. serviços de assistência técnica, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. ATI/DESET 59 Elaborado por: Revisado por: Leonardo Ferreira Moura Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
annex_source_unit('doc_ocs_306_2024',3,'page_60',[60],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação com necessário, ou ainda de valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. ATI/DESET 60 Elaborado por: Revisado por: Leonardo Ferreira Moura Alexandre Britto Goulart Roberto P. Nemirovsky Analista de Sistemas Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO ATI/DESET/GPRO').
annex_document_status('contrato_ocs_306_2024',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_306_2024',4,'page_62',[62],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA CONTRATOS ADMINISTRATIVOS VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 306/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 62').
annex_source_unit('doc_ocs_306_2024',4,'page_63',[63],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 306/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 306/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 306/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único 63').
annex_source_unit('doc_ocs_306_2024',4,'page_64',[64],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 306/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 64').
annex_source_unit('doc_ocs_306_2024',4,'page_65',[65],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 306/2024. DE ACORDO, RESPONSÁVEL 65').
annex_source_unit('doc_ocs_306_2024',4,'clausula_primeira',[62],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 306/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_306_2024',4,'clausula_primeira','c306_2024_provider','acknowledges_contact_with_bndes_system_private_information').
contract_clause('contrato_ocs_306_2024','c306_2024_norm_0019','ANEXO IV / CLÁUSULA PRIMEIRA','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 306/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c306_2024_norm_0019','contrato_ocs_306_2024').
annex_provenance('c306_2024_norm_0019','doc_ocs_306_2024',4,'clausula_primeira',[62]).
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
annex_legal_relation('c306_2024_norm_0019','duty_to_act','c306_2024_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c306_2024_norm_0019','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
legal_relation_instance('c306_2024_norm_0019','duty_to_act','c306_2024_provider','maintain_confidentiality_of_private_bndes_system_information').
instance_of('c306_2024_lm_0019','duty_to_act').
instance_of('c306_2024_lm_0019','hsp_burden_or_lack').
legal_moment_source('c306_2024_lm_0019','c306_2024_norm_0019').
legal_moment_bearer('c306_2024_lm_0019','c306_2024_provider').
legal_moment_action('c306_2024_lm_0019','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c306_2024_lm_0019','none').
legal_moment_part_of_agreement('c306_2024_lm_0019','contrato_ocs_306_2024').
contract_risk_allocation('contrato_ocs_306_2024','c306_2024_risk_57_102','Riscos atinentes ao tempo da execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','01. Diligência da Contratada na execução contratual. 02. O pagamento referente ao período de 1 ano só é efetuado após a comprovação de que o serviço de assistência técnica está ativo no sistema de licenciamento do fabricante.','Contratada').
contract_risk_allocation_source('c306_2024_risk_57_102','doc_ocs_306_2024',57,102).
contract_risk_allocation('contrato_ocs_306_2024','c306_2024_risk_57_103','Riscos atinentes ao tempo da execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de assistência técnica.','01. Planejamento empresarial.','Contratada').
contract_risk_allocation_source('c306_2024_risk_57_103','doc_ocs_306_2024',57,103).
contract_risk_allocation('contrato_ocs_306_2024','c306_2024_risk_57_202','Riscos atinentes ao tempo da execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de assistência técnica.','01. Cumprimento pelo BNDES das atividades necessárias a regular execução contratual. 02. O pagamento só é iniciado após o início da comprovação da prestação do serviço.','BNDES').
contract_risk_allocation_source('c306_2024_risk_57_202','doc_ocs_306_2024',57,202).
contract_risk_allocation('contrato_ocs_306_2024','c306_2024_risk_58_202','Riscos da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','01. Planejamento tributário.','Contratada').
contract_risk_allocation_source('c306_2024_risk_58_202','doc_ocs_306_2024',58,202).
contract_risk_allocation('contrato_ocs_306_2024','c306_2024_risk_58_203','Riscos da Atividade Empresarial','Variação da inflação.','Aumento do custo do produto e/ou do serviço.','01. Reajuste pelo ICTI.','Contratada').
contract_risk_allocation_source('c306_2024_risk_58_203','doc_ocs_306_2024',58,203).
contract_risk_allocation('contrato_ocs_306_2024','c306_2024_risk_59_102','Riscos da Atividade Empresarial','Perda da condição de parceira comercial do fabricante por parte da Contratada','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Negociação com fabricante para manter a prestação do serviço. 02. Convocação do segundo colocado no certame.','BNDES').
contract_risk_allocation_source('c306_2024_risk_59_102','doc_ocs_306_2024',59,102).
contract_risk_allocation('contrato_ocs_306_2024','c306_2024_risk_59_103','Riscos da Atividade Empresarial','Alterações no modelo de comercialização e prestação do serviço pela fabricante','Possível redução no número de incidentes que podem ser abertos e eventual aumento do custo para prestação do serviço.','01. Negociação com fabricante para se adequar ao novo modelo.','BNDES').
contract_risk_allocation_source('c306_2024_risk_59_103','doc_ocs_306_2024',59,103).
contract_risk_allocation('contrato_ocs_306_2024','c306_2024_risk_59_202','Riscos Técnicos e Operacionais','Impossibilidade de instalação de atualização e/ou correção fornecida nos termos dos serviços de assistência técnica, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço.','Problemas na operação da solução.','01. Mapeamento de customizações e planejamento das ações de implementação.','BNDES').
contract_risk_allocation_source('c306_2024_risk_59_202','doc_ocs_306_2024',59,202).
contract_risk_allocation('contrato_ocs_306_2024','c306_2024_risk_60_102','Riscos Tributários e Fiscais','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','01. Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c306_2024_risk_60_102','doc_ocs_306_2024',60,102).
