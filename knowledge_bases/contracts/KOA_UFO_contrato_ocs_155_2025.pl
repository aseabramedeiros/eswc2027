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

% === ABox: OCS 155/2025 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_155_2025','Contrato_OCS_155_2025.pdf','a0f3a53151398d97c15db6168d709a1ccc938fd147dbd4e50ede7fba34c040ae',58).
fkm_document_for_contract('doc_ocs_155_2025','contrato_ocs_155_2025').
source_page('doc_ocs_155_2025',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 155/2025 CONTRATO SAP Nº 4400006425 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ABOUTNET INFORMÁTICA LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ABOUTNET INFORMÁTICA LTDA, com sede e foro na Rua Mediterrâneo, 27, Sala 11, Jardim do Mar, São Bernardo do Campo/SP, CEP 09.750-420 inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.751.724/0001-16, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 010/2025 - BNDES, autorizado em 25/03/2025, por intermédio da IP ATI/DESET nº 007/2025, de 21/03/2025, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1').
source_page('doc_ocs_155_2025',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de subscrições da solução de Secure Web Gateway (SWG) do fabricante Skyhigh, para 4.302 (quatro mil, trezentos e dois) usuários, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 010/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração da seguinte forma: I. Até 1 (um) mês, a contar da assinatura do contrato, para a entrega e validação das subscrições, conforme prazos estabelecidos no item 09 do Anexo I (Termo de Referência), encerrando-se com a emissão do “Termo de Recebimento Definitivo – Primeiro Período”; II. 36 (trinta e seis) meses, contados da emissão do primeiro registro das subscrições no site do fabricante na conta do BNDES e emissão do “Termo de Recebimento Definitivo – Primeiro Período”, no que se refere ao serviço de subscrição do software, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO. 2').
source_page('doc_ocs_155_2025',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.600.344,00 (um milhão, seiscentos mil, trezentos e quarenta e quatro reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. 3').
source_page('doc_ocs_155_2025',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente de forma antecipada, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser 4').
source_page('doc_ocs_155_2025',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; 5').
source_page('doc_ocs_155_2025',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, 6').
source_page('doc_ocs_155_2025',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. 7').
source_page('doc_ocs_155_2025',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quarto No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1% (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento). Parágrafo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 14/04/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou 8').
source_page('doc_ocs_155_2025',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; 9').
source_page('doc_ocs_155_2025',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. 10').
source_page('doc_ocs_155_2025',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 80.017,20 (oitenta mil e dezessete reais e vinte centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do 11').
source_page('doc_ocs_155_2025',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; 12').
source_page('doc_ocs_155_2025',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; 13').
source_page('doc_ocs_155_2025',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; É responsabilidade do preposto: Acompanhar o processo de atualizações da solução; Manter atualizados os meios de abertura de chamados; Agir como interlocutor ou designar técnico responsável para acompanhar chamados técnicos abertos; Garantir que os prazos estabelecidos sejam cumpridos. XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato; XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço; 14').
source_page('doc_ocs_155_2025',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XIV. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; XV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais; XVI. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais; XVII. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; XVIII. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; XIX. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado; XX. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA. CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir 15').
source_page('doc_ocs_155_2025',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. 16').
source_page('doc_ocs_155_2025',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob 17').
source_page('doc_ocs_155_2025',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV(Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros 18').
source_page('doc_ocs_155_2025',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO 19').
source_page('doc_ocs_155_2025',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, 20').
source_page('doc_ocs_155_2025',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Carlos Frederico Liberato Lopes, Danilo Michalczuk Taveira ou Gedir Fabiano de Moraes Goncalves; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; 21').
source_page('doc_ocs_155_2025',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de 22').
source_page('doc_ocs_155_2025',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e 23').
source_page('doc_ocs_155_2025',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). 24').
source_page('doc_ocs_155_2025',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. 25').
source_page('doc_ocs_155_2025',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; e XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. 26').
source_page('doc_ocs_155_2025',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. 27').
source_page('doc_ocs_155_2025',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ ABOUTNET INFORMÁTICA LTDA Testemunhas: __________________________________ __________________________________ 28').
source_page('doc_ocs_155_2025',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO 1.1. O objeto consiste na celebração de contrato com vistas à contratação de subscrições da solução de Secure Web Gateway (SWG) do fabricante Skyhigh, para 4.302 (quatro mil, trezentos e dois) usuários, pelo período de 36 (trinta e seis) meses com possibilidade de prorrogação até 60 (sessenta) meses, e prestação do serviço de suporte técnico. 1.1.1. SKUs que compõem a solução: Tabela 1- SKUs dos produtos atuais e os novos SKUs do fabricante SKUs atuais Novos SKUs do fabricante WSGYCM-AA- WSGECE-AA-HI - Skyhigh SWG Software – HI Subscription GAMECE-AA- GAMECE-AA-HI - Skyhigh Gateway Anti-Malware HI 1.1.2. Os SKUs que compõem a ferramenta Skyhigh Secure Web Gateway (SWG) listados na tabela acima serão denominados, doravante, para simplificar, como “solução”. 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 2- Unidades Funcionais Unidades Funcionais A. Rio de Janeiro DC1 EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - CEP: 22783-111 Rio de Janeiro - RJ 29').
source_page('doc_ocs_155_2025',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 C. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo - SP D. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília - DF D. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife - PE 2.2. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas Unidades Funcionais dentro do mesmo município sem prejuízo ao serviço de suporte técnico, entregas, instalação ou garantia prestados pela CONTRATADA. 3. ESPECIFICAÇÕES TÉCNICAS 3.1. O BNDES possui 3 (três) ambientes com a solução Skyhigh Secure Web Gateway instalada, conforme pode ser visto na Tabela 3- Ambientes Web Gateway Tabela 3- Ambientes Web Gateway: Tabela 3- Ambientes Web Gateway Quantidade de vCPUs Memória GB Ambientes máquinas virtuais Teste - TST 3 4 24 Produção - PRD 4 12 64 Rede Wifi - PRD Wi-Fi 2 4 4 3.1.1. Os ambientes estão configurados como cluster ativo-ativo na versão 12.2.x. 3.1.2. A autenticação do ambiente PRD Wi-Fi é configurada como proxy transparente e os demais possuem autenticação integrada com o Microsoft Active Directory. 3.2. É facultado ao BNDES adicionar novos clusters de SWG, como por exemplo, nas suas Unidades Funcionais. 30').
source_page('doc_ocs_155_2025',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.3. O BNDES possui duas máquinas virtuais ePolicy Orchestrator 5.10 que fazem parte da solução Skyhigh e devem ser cobertos pelo serviço de suporte técnico. 3.4. Os SKUs que constam no cadastro do fabricante para a conta do BNDES e os novos SKUs, que são objetos dessa contratação de subscrição para atualização e suporte técnico, estão listados no item 1.1.1. e foram validados pelo fabricante. 3.5. Subscrições da solução e Suporte técnico 3.5.1. As subscrições da solução Skyhigh contemplam o direito de uso do software e suas funcionalidades, atualizações, novas versões e o suporte técnico do fabricante de todos os softwares fornecidos em atendimento ao objeto e deverão iniciar-se a partir do registro das subscrições no site do fabricante em nome do BNDES, devendo permanecer ativas por um período de 12 (doze) meses corridos, contados a partir desta data. As subscrições deverão ser renovadas pela Contratada anualmente no site do fabricante. 3.5.2. Durante a vigência das subscrições, deve ser garantido ao BNDES, sem ônus adicionais, o acesso direto ao sítio do fabricante para que o BNDES possa acessar a base de conhecimento do suporte e abrir/acompanhar chamados de suporte técnico junto ao fabricante. 3.5.3. Além do serviço de suporte técnico do fabricante, a CONTRATADA deverá prestar serviço de suporte técnico remoto, sempre que necessário, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, podendo, a critério do BNDES, o atendimento ser prestado eventualmente nas instalações do BNDES (on-site). 3.5.4. O serviço de suporte técnico englobará as seguintes atividades, cuja classificação e prazos de SLA serão definidos dentre os abaixo, a critério do BNDES, no momento da abertura dos chamados, sem ônus adicionais para o BNDES: 3.5.4.1. Severidade 1 - Manutenção corretiva urgente da solução, com tempo de início de atendimento de até 2 (duas) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail; 3.5.4.2. Severidade 2 - Manutenção corretiva normal da solução, com tempo de início de atendimento de até 4 (quatro) horas corridas após a requisição formal do BNDES ou acionamento automático (call-home), por meio de telefone ou e-mail; 3.5.4.3. Severidade 3 - Atendimento, para a resolução de problemas de operação e configuração da solução, com tempo de início de atendimento de até 1 (um) dia útil após a requisição formal do BNDES, por meio de telefone ou e-mail; 3.5.4.4. Severidade 4 - Manutenção preventiva da solução, com tempo de início de atendimento de até 2 (dois) dias úteis após a comunicação formal do BNDES, por meio de telefone ou e-mail; 31').
source_page('doc_ocs_155_2025',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.5.4.4.1. Considera-se manutenção preventiva as atualizações de versões dos softwares que compõem a Solução; 3.5.4.4.2. A CONTRATADA deverá orientar e acompanhar as atualizações da solução, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, conforme item 3.5.2. 3.5.5. Dúvidas e esclarecimentos menores sobre a solução serão categorizadas como Severidade 4;Tabela 4- Tempos de atendimento acordados (SLA) 3.5.6. A Tabela 4- Tempos de atendimento acordados (SLA) sumariza os tempos de atendimento. Tabela 4- Tempos de atendimento acordados (SLA) Severidade Início de atendimento 1 Até 2 (duas) horas corridas 2 Até 4 (quatro) horas corridas 3 Até 1 (um) dia útil 4 Até 2 (dois) dias úteis 3.5.7. Considerar-se-á como tempo de início de atendimento o período compreendido entre o envio da requisição formal do BNDES através de telefone ou e-mail e o contato do técnico da Contratada com a equipe técnica do BNDES. 3.5.8. Ao final de cada mês, a CONTRATADA deverá emitir um relatório contendo, no mínimo: 3.5.8.1. Número do chamado; 3.5.8.2. Data e hora da abertura do chamado; 3.5.8.3. Data e hora do início e do término do atendimento; 3.5.8.4. Descrição do atendimento prestado com detalhamento do incidente e das Providências adotadas. 3.5.9. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento das solicitações de suporte técnico abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico. 3.5.10. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES. 3.5.11. Caso seja necessária a presença de um técnico do fabricante da solução ou de seu representante autorizado nas dependências do BNDES, a CONTRATADA deverá avisar o BNDES com antecedência mínima de 2 (duas) horas. 32').
source_page('doc_ocs_155_2025',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 4. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO 4.1. Os ajustes de pagamento estabelecidos neste item serão comunicados pelo BNDES à CONTRATADA juntamente com o(s) respectivo(s) Termo(s) de Recebimento da Solução e/ou dos Serviços. 4.1.1. Na hipótese do não atendimento dos prazos estabelecidos nos itens 5.1 ou 5.85.8 destas Especificações Técnicas, serão aplicados os seguintes percentuais de ajuste nos pagamentos: Período de Ajuste no pagamento do serviço descumprimento De 1 (um) até 10 (dez) Redução de 0,2% (dois décimos por cento) por dias corridos de atraso dia corrido sobre o valor anual. Superior a 10 (dez) Redução de 2% (dois por cento) do pagamento dias corridos de atraso referente ao valor do serviço referente aos 10 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item 11. 4.1.2. O BNDES avaliará, no momento do pagamento correspondente aos termos de recebimento definitivos, item 5.2, o cumprimento pela CONTRATADA dos níveis de serviço definidos no item 3.5.4 do período do último ano que se passou. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 20% sobre o valor total da fatura, sendo calculados conforme a tabela a seguir: Tabela 5- Resumo do SLA Severidade Tempo início atendimento Ajuste de pagamento Redução de 0,5% do valor 1 Até 2 (duas) horas corridas da fatura anual do serviço por hora corrida de atraso Redução de 0,1% do valor 2 Até 4 (quatro) horas corridas da fatura anual do serviço por hora corrida de atraso Redução de 0,05% do valor 3 Até 1 (um) dia corrido da fatura anual do serviço por hora corrida de atraso 33').
source_page('doc_ocs_155_2025',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Redução de 0,005% do valor 4 Até 2 (dois) dias corridos da fatura anual do serviço por hora corrida de atraso 4.2. Para cada chamado individualmente descumprido, independentemente da Severidade, será aplicado no máximo um desconto de 2,5%. 4.3. O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Fração de hora a ser Intervalo (em considerada no minutos de atraso) desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1,00 4.4. Após o pagamento correspondente ao último período de 12 meses, Termo de Recebimento Definitivo – Terceiro Período, os ajustes de pagamento devido aos eventuais descumprimentos dos níveis mínimos de serviço serão aplicáveis única e exclusivamente por meio de ressarcimento financeiro pago pela Contratada ao BNDES (pagamento de boleto bancário, transferência para conta ou outra forma que o BNDES informar). 4.5. Os ajustes estabelecidos no item 4 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura. 4.6. Os prazos máximos estipulados no item 3.5.4 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato. 4.7. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 4.8. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 4.9. O Gestor do Contrato também poderá alterar o tipo de chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. 4.10. O somatório dos percentuais de desconto relacionados ao serviço está limitado a 20% do valor da fatura/nota fiscal em que os descontos serão aplicados. Caso os 34').
source_page('doc_ocs_155_2025',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: 4.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; 4.10.2. A CONTRATADA tenha superado o desconto máximo de 20% (vinte por cento) estabelecido no caput, sem apresentar um plano de ação, solicitado e aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado. 4.10.3. O pagamento dos ajustes ou da multa estabelecida poderá ser efetuado na fatura que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último ano de vigência do Contrato de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro. 5. PRAZOS E CONDIÇÕES DE ENTREGA 5.1. A CONTRATADA deverá entregar em até 15 (quinze) dias corridos a partir da assinatura do contrato, a comprovação do registro do serviço de subscrição com o fabricante da solução por 12 (doze) meses e disponibilizar as licenças de ativação da solução. O início da vigência do contrato será a partir da sua assinatura ou do dia 10/05/2025, o que ocorrer por último. 5.2. Anualmente a CONTRATADA deverá entregar, em até 15 (quinze) dias corridos antes do vencimento das subscrições, a comprovação do registro do serviço de subscrição com o fabricante da solução por mais 12 (doze) meses e disponibilizar as licenças de ativação da solução. 5.2.1. Após a verificação da conformidade das subscrições, será emitido o “Termo de Recebimento Definitivo – Primeiro Período” pelo primeiro período de 1 (um) ano referente as quantidades de subscrições solicitadas e ativadas. 5.2.2. Após 1 (um) ano da data de ativação inicial das subscrições a Comissão de Recebimento irá verificar a conformidade das subscrições para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Segundo Período”. 5.2.3. Após 2 (dois) anos da data de ativação inicial das subscrições a Comissão de Recebimento irá verificar a conformidade das subscrições para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Terceiro Período”. 5.2.4. A vigência de cada período das subscrições será de 12 (doze) meses, a contar da data de ativação das subscrições, conforme item 5.1 acima. 35').
source_page('doc_ocs_155_2025',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 5.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante. 5.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a ativação das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias. 5.5. A CONTRATADA deverá realizar uma Reunião de Abertura do Projeto com a equipe do BNDES onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto; 5.6. A CONTRATADA deve informar o telefone direto e e-mail para comunicação com o preposto; 5.7. A CONTRATADA deve apresentar os Termos de Confidencialidade assinados pelos profissionais envolvidos na execução dos serviços ao BNDES, bem como pelos representantes legais da empresa, conforme itens 14.1.5 e 14.1.4 destas especificações técnicas; 5.8. A CONTRATADA deverá solucionar, obrigatoriamente, em até 5 (cinco) dias corridos, contados a partir da notificação à Equipe Técnica da CONTRATADA, quaisquer problemas detectados pela Comissão de Recebimento BNDES, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos ou alteração dos compromissos assumidos junto ao BNDES. 6. CONDIÇÕES GERAIS 6.1. As condições descritas ao longo destas especificações técnicas representam os requisitos essenciais exigidos pelo BNDES, cabendo a CONTRATADA fornecer todos os componentes de software necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus para o BNDES, componentes com recursos adicionais e até mesmo superiores para os serviços a serem prestados, desde que não haja prejuízo de nenhuma das funcionalidades especificadas. 6.2. Todos os softwares não poderão ter sido mencionados pelo fabricante em qualquer relatório referente a existência de data futura de fim de fornecimento, garantia ou suporte técnico que seja inferior à data de término da prestação de serviço de suporte na data da sessão de abertura das propostas e no momento da entrega. Para aferir esta informação, a equipe técnica do BNDES fará a consulta ao site do fabricante na Internet, onde deverá constar o produto e/ou material como em produção. 6.3. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos. 36').
source_page('doc_ocs_155_2025',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7. REQUISITOS DA PROPOSTA 7.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos. 7.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados: 7.2.1. Descrição clara do OBJETO a que se refere. 7.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. 7.2.3. Identificação do responsável, com seu CPF e e-mail. 7.2.4. Data e assinatura do responsável. 7.2.5. Prazo de validade da proposta. 7.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital. 7.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. 7.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. 7.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 7.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 7.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. 7.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel. 7.9. As LICITANTES não poderão alterar a estrutura da planilha de formação de preços sem anuência do BNDES. 7.10. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos: 7.10.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; 7.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas. 37').
source_page('doc_ocs_155_2025',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas. 7.12. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). 8. REQUISITOS PARA HABILITAÇÃO 8.1. Deve ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa, sem ressalvas quanto à qualidade, objeto da mesma natureza ou similar ao respectivo item da presente licitação. 8.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação a venda da solução com a prestação de serviço de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 sistema de filtro de conteúdo web McAfee Secure Web Gateway ou Skyhigh Secure Web Gateway. 8.3. O atestado deverá conter as seguintes informações mínimas: 8.3.1. Nome comercial da(s) sociedade(s) atestante(s); 8.3.2. O período de execução do serviço; 8.3.3. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; e 8.3.4. Data da emissão do(s) atestado(s). 8.4. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação. 9. PRAZO DE VIGÊNCIA DO CONTRATO 9.1. O CONTRATO a ser celebrado com a vencedora do certame deverá observar as seguintes vigências: 9.1.1. Até 1(um) mês, a contar da assinatura do contrato, para a entrega e validação das subscrições, conforme prazos estabelecidos, e uma margem de segurança, encerrando- se com a emissão do “Termo de Recebimento Definitivo – Primeiro Período”; 38').
source_page('doc_ocs_155_2025',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 9.1.2. 36 (trinta e seis) meses, com possibilidade de prorrogação até 60 (sessenta) meses, contados da emissão do primeiro registro das subscrições no site do fabricante na conta do BNDES e emissão do “Termo de Recebimento Definitivo – Primeiro Período”, no que se refere ao serviço de subscrição do software. 10. CONDIÇÕES DE PAGAMENTO 10.1. O BNDES efetuará o pagamento referente as subscrições, conforme abaixo: 10.1.1. Após a emissão do “Termo de Recebimento Definitivo – Primeiro Período” de acordo com o item 5.2.1, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas; 10.1.2. Após a emissão do “Termo de Recebimento Definitivo – Segundo Período” de acordo com item 5.2.2, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas; 10.1.3. Após a emissão do “Termo de Recebimento Definitivo – Terceiro Período” de acordo com item 5.2.3, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas; 10.2. O BNDES realizará pagamento apenas das subscrições ativas cujo respectivo Termo de Recebimento Definitivo tenha sido emitido. 10.3. Serão observados os seguintes procedimentos e prazos relativos ao pagamento dos serviços contratados: 10.3.1. Após a emissão de cada Termo de Recebimento Definitivo será pago o valor anual referente ao serviço, constantes do referido termo, em até 10 (dez) dias úteis, após a apresentação da Nota Fiscal/Fatura do serviço. 10.3.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico ele deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento; 10.3.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, a CONTRATADA deverá emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 10.4. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão. 39').
source_page('doc_ocs_155_2025',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 11. PENALIDADES 11.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades: 11.1.1. Advertência; 11.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos; 11.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e 11.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. 11.2. O valor da multa poderá ser descontado da nota fiscal, da garantia contratual ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 11.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa. 11.4. O somatório de todas as penalidades aplicadas em razão do item 11.1 estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual. 11.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. 12. GARANTIA CONTRATUAL 12.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016. 13. REAJUSTE 13.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica 40').
source_page('doc_ocs_155_2025',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 14. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S) 14.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada: 14.1.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço; 14.1.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES; 14.1.2.1. É responsabilidade do preposto: 14.1.2.1.1. Acompanhar o processo de atualizações da solução; 14.1.2.1.2. Manter atualizados os meios de abertura de chamados; 14.1.2.1.3. Agir como interlocutor ou designar técnico responsável para acompanhar chamados técnicos abertos; 14.1.2.1.4. Garantir que os prazos estabelecidos no item 3.5 sejam cumpridos. 14.1.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 14.1.4. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais; 14.1.5. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais; 14.1.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; 14.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 14.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado; 14.1.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização 41').
source_page('doc_ocs_155_2025',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA. 15. VALOR ESTIMADO DA LICITAÇÃO 15.1.1. O valor global máximo estimado para a contratação é de R$ 1.677.263,76 (um milhão, seiscentos e setenta e sete mil, duzentos e sessenta e três reais e setenta e seis centavos). 15.2. Cabe ressaltar que o valor global estimado para o item constitui o máximo aceitável pelo BNDES no procedimento licitatório. Valor unitário Quantidade Valor total anual Objeto anual (A1) (A3) (A2) Subscrição da solução e R$ 559.087,92 suporte técnico da 4.302 R$10,83 - Contratada = A1 x A2 R$ 1.677.263,76 Valor global (36 meses) è = A3 x 3 Figura 1 - Valores máximos estimado 42').
source_page('doc_ocs_155_2025',43,'ABOUTNET lNFORMATICA LTDA - EPP C.N.P.J.: 07.751.724/0001-16 I.E. 799.118.325.112 Fone/Fax: 11 5612 8200 ANEXO li - PROPOSTA PREGÃO ELETRÔNICO Nº 010/2025 - BNDES LICITANTE: ABOUTNET INFORMATICA LTDA CNPJ: 07.751.724/0001-16 ENDEREÇO: Rua Mediterrâneo, 27, Conj. 11 -Jardim do Mar - São Bernardo do Campo/ SP TELEFONE: (11) 5612-8200 E-MAIL: aboutnet@aboutnet.com.br REPRESENTANTE LEGAL: Delson Athayde Alves NACIONA_LIDADE: Brasileiro ESTADO CIVIL:- PROFISSAO: Empresário FUNÇAO NA SOCIEDADE: Diretor Financeiro RG: CPF: ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ/FILIAL): RAZÃO SOCIAL: ABOUTNET INFORMATICA LTDA CNPJ: 07.751.724/0001-16 ENDEREÇO: Rua Mediterrâneo, 27, Conj. 11 -Jardim do Mar - São Bernardo do Campo/ SP DESCRIÇÃO DO OBJETO OFERTADO: prestação continuada de serviços de subscrições da solução de Secure Web Gateway (SWG) do fabricante Skyhigh, para 4.302 (quatro mil, trezentos e dois) usuários, conforme as especificações do edital e seus anexos. O Licitante ABOUTNET INFORMATICA LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de A$ 1.600.344,00 (Um milhão, seiscentos mil, trezentos e quarenta e quatro reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ ME nº 01 /2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante ABOUTNET INFORMATICA LTDA informa que a validade da presente proposta é de 60 (Sessenta) dias. RUA MEDITERRÂNEO, 27, CJ. 11- ]D. Do MAR- CEP: 09750-420 - SÃO BERNARDO DO CAMPO - SP').
source_page('doc_ocs_155_2025',44,'ABOUTNET INFORMATICA LTDA - EPP C.N.P.J.: 07.751.724/0001-16 I.E. 799.118.325.112 Fone/Fax: 11 5612 8200 Rio de Janeiro, 14 de Abril de 2025. Documento assinado digitalmente DELSONATHAYDEALVES Data: 14/ 04/ 2025 16:09:14-0300 Verifique em https://validar.iti.gov.br ______________________________ Delson Athayde Alves CPF: ****Empresa Optante Pelo Simples Nacional***** RUA MEDITERRÂNEO, 27, CJ. 11 - JD. DO MAR - CEP: 09750-420 - SÃO BERNARDO DO CAMPO - SP').
source_page('doc_ocs_155_2025',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Alocação Descrição Consequência Medidas Mitigadoras Risco do Risco Diligência da Contratada na Período sem execução contratual. Atraso na cobertura dos O pagamento execução do serviços de referente ao período objeto contratual suporte e de 1 ano só é efetuado Contratada por culpa da orientação técnica após a comprovação Contratada. e aplicação de da subscrição no penalidades. sistema de licenciamento do fabricante. Fatos retardadores ou impeditivos da execução do Atraso na entrega Contrato do licenciamento. Planejamento Contratada próprios do risco Solução SWG empresarial. Risco Atinente ordinário da para de funcionar. Ao Tempo da atividade Execução empresarial ou da execução. Cumprimento pelo BNDES das atividades Atraso na Atraso na entrega necessárias a regular execução do do licenciamento. execução contratual. objeto contratual BNDES Solução SWG O pagamento só é por culpa do para de funcionar. iniciado após o início BNDES da comprovação da prestação do serviço. Perda da 01. Negociação com Período sem condição de fabricante para manter cobertura dos parceira a prestação do serviços de comercial do serviço. BNDES suporte e fabricante por 02. Convocação do orientação parte da segundo colocado no técnica. Contratada certame. 45').
source_page('doc_ocs_155_2025',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de Aumento do custo força maior, bem do produto e/ou Revisão de preço. BNDES como o do serviço. retardamento determinado pelo BNDES, que comprovadamen te repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou de mudança da Aumento ou Risco da atividade diminuição do Planejamento Atividade empresarial, Contratada lucro da tributário. Empresarial bem como por Contratada. erro da Contratada na avaliação da hipótese de incidência tributária. 46').
source_page('doc_ocs_155_2025',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Instrumentos Aumento do custo Variação da taxa financeiros do produto e/ou Contratada de câmbio de proteção cambial do serviço. (hedge). Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em Aumento do custo geral e para a Reajuste anual de do produto e/ou BNDES execução do preço. do serviço. objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos na linha anterior, quando superior Planejamento Aumento do custo Contratada ao índice de empresarial. do produto e/ou reajuste previsto do serviço. na Cláusula de Equilíbrio Econômico- Financeiro do Contrato. Perda da Período sem Negociação com condição de cobertura dos fabricante para manter parceira serviços de a prestação do BNDES comercial do suporte e serviço. fabricante por orientação Convocação do parte da técnica. segundo colocado no 47').
source_page('doc_ocs_155_2025',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Contratada certame. Responsabilizaç Geração de ão do BNDES custos Ressarcimento, pela por verbas trabalhistas e/ou Contratada, ou trabalhistas e previdenciários retenção de Riscos previdenciárias para o BNDES, pagamento e Trabalhista e dos profissionais Contratada além de eventuais compensação com Previdenciário da Contratada honorários valores a esta devidos, alocados na advocatícios, da quantia despendida execução do multas e verbas pelo BNDES. objeto sucumbenciais. contratual. Responsabilizaç ão do BNDES por recolhimento Ressarcimento, indevido em pela Contratada, valor menor ou ou retenção de Risco maior que o Débito ou pagamento e Tributário necessário, ou crédito tributário compensação Contratada e Fiscal (não ainda de ou fiscal (não com valores a tributário). ausência de tributário). estas devidos, da recolhimento, quantia quando devido, despendida pelo sem que haja BNDES. culpa do BNDES. Impossibilidade de instalação de atualização e/ou correção Mapeamento de fornecida nos Riscos Problemas na customizações e termos dos técnicos e operação do planejamento na BNDES serviços de operacionais software implementação de suporte, em melhorias do software decorrência de customização realizada pelo BNDES e/ou 48').
source_page('doc_ocs_155_2025',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 terceiro a seu serviço. 49').
source_page('doc_ocs_155_2025',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV –TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ABOUTNET INFORMÁTICA LTDA, com sede e foro na Rua Mediterrâneo, 27, Sala 11, Jardim do Mar, São Bernardo do Campo/SP, CEP 09.750-420 inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.751.724/0001-16, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 155/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 50').
source_page('doc_ocs_155_2025',51,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 155/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 155/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 155/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 51').
source_page('doc_ocs_155_2025',52,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 155/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados 52').
source_page('doc_ocs_155_2025',53,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 155/2025. DE ACORDO, RESPONSÁVEL 53').
source_page('doc_ocs_155_2025',54,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 155/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 54').
source_page('doc_ocs_155_2025',55,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 155/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 155/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 155/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 55').
source_page('doc_ocs_155_2025',56,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 155/2025, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 56').
source_page('doc_ocs_155_2025',57,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 155/2025, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 57').
source_page('doc_ocs_155_2025',58,'Lista de Assinaturas Sistema SMD / Trâmite: 171039').
instance_of('contrato_ocs_155_2025','legal_service_agreement').
instance_of('c155_2025_provider','agent').
instance_of('c155_2025_customer','agent').
contract('contrato_ocs_155_2025').
plays_role('c155_2025_provider','hired_service_provider_role','contrato_ocs_155_2025').
plays_role('c155_2025_customer','service_customer_role','contrato_ocs_155_2025').
contract_metadata('contrato_ocs_155_2025','numero_ocs','155/2025').
contract_metadata_source('contrato_ocs_155_2025','numero_ocs','doc_ocs_155_2025',1).
contract_metadata('contrato_ocs_155_2025','numero_sap','4400006425').
contract_metadata_source('contrato_ocs_155_2025','numero_sap','doc_ocs_155_2025',1).
contract_metadata('contrato_ocs_155_2025','contratado','ABOUTNET INFORMÁTICA LTDA').
contract_metadata_source('contrato_ocs_155_2025','contratado','doc_ocs_155_2025',1).
contract_metadata('contrato_ocs_155_2025','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_155_2025','contratante','doc_ocs_155_2025',1).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00001','Preambulo','CONTRATO SAP Nº 4400006425').
clause_of('c155_2025_main_00001','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',1,'Preambulo','CONTRATO SAP Nº 4400006425').
contract_source_location('doc_ocs_155_2025',1,pages([1])).
contract_provenance('c155_2025_main_00001','doc_ocs_155_2025',paragraphs([1])).
contract_provenance_page('c155_2025_main_00001','doc_ocs_155_2025',pages([1])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ABOUTNET INFORMÁTICA LTDA, NA FORMA ABAIXO:').
clause_of('c155_2025_main_00002','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E ABOUTNET INFORMÁTICA LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_155_2025',2,pages([1])).
contract_provenance('c155_2025_main_00002','doc_ocs_155_2025',paragraphs([2])).
contract_provenance_page('c155_2025_main_00002','doc_ocs_155_2025',pages([1])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ABOUTNET INFORMÁTICA LTDA, com sede e foro na Rua Mediterrâneo, 27, Sala 11, Jardim do Mar, São Bernardo do Campo/SP, CEP 09.750-420 inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.751.724/0001-16, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 010/2025 - BNDES, autorizado em 25/03/2025, por intermédio da IP ATI/DESET nº 007/2025, de 21/03/2025, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c155_2025_main_00003','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e ABOUTNET INFORMÁTICA LTDA, com sede e foro na Rua Mediterrâneo, 27, Sala 11, Jardim do Mar, São Bernardo do Campo/SP, CEP 09.750-420 inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.751.724/0001-16, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 010/2025 - BNDES, autorizado em 25/03/2025, por intermédio da IP ATI/DESET nº 007/2025, de 21/03/2025, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_155_2025',3,pages([1])).
contract_provenance('c155_2025_main_00003','doc_ocs_155_2025',paragraphs([3])).
contract_provenance_page('c155_2025_main_00003','doc_ocs_155_2025',pages([1])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de subscrições da solução de Secure Web Gateway (SWG) do fabricante Skyhigh, para 4.302 (quatro mil, trezentos e dois) usuários, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 010/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c155_2025_main_00004','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de subscrições da solução de Secure Web Gateway (SWG) do fabricante Skyhigh, para 4.302 (quatro mil, trezentos e dois) usuários, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 010/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_155_2025',4,pages([2])).
contract_provenance('c155_2025_main_00004','doc_ocs_155_2025',paragraphs([4])).
contract_provenance_page('c155_2025_main_00004','doc_ocs_155_2025',pages([2])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração da seguinte forma:').
clause_of('c155_2025_main_00005','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração da seguinte forma:').
contract_source_location('doc_ocs_155_2025',5,pages([2])).
contract_provenance('c155_2025_main_00005','doc_ocs_155_2025',paragraphs([5])).
contract_provenance_page('c155_2025_main_00005','doc_ocs_155_2025',pages([2])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','I. Até 1 (um) mês, a contar da assinatura do contrato, para a entrega e validação das subscrições, conforme prazos estabelecidos no item 09 do Anexo I (Termo de Referência), encerrando-se com a emissão do “Termo de Recebimento Definitivo – Primeiro Período”;').
clause_of('c155_2025_main_00006','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','I. Até 1 (um) mês, a contar da assinatura do contrato, para a entrega e validação das subscrições, conforme prazos estabelecidos no item 09 do Anexo I (Termo de Referência), encerrando-se com a emissão do “Termo de Recebimento Definitivo – Primeiro Período”;').
contract_source_location('doc_ocs_155_2025',6,pages([2])).
contract_provenance('c155_2025_main_00006','doc_ocs_155_2025',paragraphs([6])).
contract_provenance_page('c155_2025_main_00006','doc_ocs_155_2025',pages([2])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00007','CLÁUSULA SEGUNDA – VIGÊNCIA','II. 36 (trinta e seis) meses, contados da emissão do primeiro registro das subscrições no site do fabricante na conta do BNDES e emissão do “Termo de Recebimento Definitivo – Primeiro Período”, no que se refere ao serviço de subscrição do software, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
clause_of('c155_2025_main_00007','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',7,'CLÁUSULA SEGUNDA – VIGÊNCIA','II. 36 (trinta e seis) meses, contados da emissão do primeiro registro das subscrições no site do fabricante na conta do BNDES e emissão do “Termo de Recebimento Definitivo – Primeiro Período”, no que se refere ao serviço de subscrição do software, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses.').
contract_source_location('doc_ocs_155_2025',7,pages([2])).
contract_provenance('c155_2025_main_00007','doc_ocs_155_2025',paragraphs([7])).
contract_provenance_page('c155_2025_main_00007','doc_ocs_155_2025',pages([2])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c155_2025_main_00008','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_155_2025',8,pages([2])).
contract_provenance('c155_2025_main_00008','doc_ocs_155_2025',paragraphs([8])).
contract_provenance_page('c155_2025_main_00008','doc_ocs_155_2025',pages([2])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c155_2025_main_00009','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_155_2025',9,pages([2])).
contract_provenance('c155_2025_main_00009','doc_ocs_155_2025',paragraphs([9])).
contract_provenance_page('c155_2025_main_00009','doc_ocs_155_2025',pages([2])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00010','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO.').
clause_of('c155_2025_main_00010','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',10,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO.').
contract_source_location('doc_ocs_155_2025',10,pages([2])).
contract_provenance('c155_2025_main_00010','doc_ocs_155_2025',paragraphs([10])).
contract_provenance_page('c155_2025_main_00010','doc_ocs_155_2025',pages([2])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00011','CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c155_2025_main_00011','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',11,'CLÁUSULA SEGUNDA – VIGÊNCIA','Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_155_2025',11,pages([3])).
contract_provenance('c155_2025_main_00011','doc_ocs_155_2025',paragraphs([11])).
contract_provenance_page('c155_2025_main_00011','doc_ocs_155_2025',pages([3])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00012','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c155_2025_main_00012','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',12,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_155_2025',12,pages([3])).
contract_provenance('c155_2025_main_00012','doc_ocs_155_2025',paragraphs([12])).
contract_provenance_page('c155_2025_main_00012','doc_ocs_155_2025',pages([3])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00013','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c155_2025_main_00013','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',13,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_155_2025',13,pages([3])).
contract_provenance('c155_2025_main_00013','doc_ocs_155_2025',paragraphs([13])).
contract_provenance_page('c155_2025_main_00013','doc_ocs_155_2025',pages([3])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00014','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c155_2025_main_00014','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',14,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_155_2025',14,pages([3])).
contract_provenance('c155_2025_main_00014','doc_ocs_155_2025',paragraphs([14])).
contract_provenance_page('c155_2025_main_00014','doc_ocs_155_2025',pages([3])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00015','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c155_2025_main_00015','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',15,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_155_2025',15,pages([3])).
contract_provenance('c155_2025_main_00015','doc_ocs_155_2025',paragraphs([15])).
contract_provenance_page('c155_2025_main_00015','doc_ocs_155_2025',pages([3])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00016','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.600.344,00 (um milhão, seiscentos mil, trezentos e quarenta e quatro reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na').
clause_of('c155_2025_main_00016','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',16,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 1.600.344,00 (um milhão, seiscentos mil, trezentos e quarenta e quatro reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na').
contract_source_location('doc_ocs_155_2025',16,pages([3])).
contract_provenance('c155_2025_main_00016','doc_ocs_155_2025',paragraphs([16])).
contract_provenance_page('c155_2025_main_00016','doc_ocs_155_2025',pages([3])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00017','Cláusula de Pagamento deste Instrumento.','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c155_2025_main_00017','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',17,'Cláusula de Pagamento deste Instrumento.','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_155_2025',17,pages([4])).
contract_provenance('c155_2025_main_00017','doc_ocs_155_2025',paragraphs([17])).
contract_provenance_page('c155_2025_main_00017','doc_ocs_155_2025',pages([4])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00018','Cláusula de Pagamento deste Instrumento.','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c155_2025_main_00018','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',18,'Cláusula de Pagamento deste Instrumento.','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_155_2025',18,pages([4])).
contract_provenance('c155_2025_main_00018','doc_ocs_155_2025',paragraphs([18])).
contract_provenance_page('c155_2025_main_00018','doc_ocs_155_2025',pages([4])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00019','Cláusula de Pagamento deste Instrumento.','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c155_2025_main_00019','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',19,'Cláusula de Pagamento deste Instrumento.','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_155_2025',19,pages([4])).
contract_provenance('c155_2025_main_00019','doc_ocs_155_2025',paragraphs([19])).
contract_provenance_page('c155_2025_main_00019','doc_ocs_155_2025',pages([4])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00020','Cláusula de Pagamento deste Instrumento.','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c155_2025_main_00020','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',20,'Cláusula de Pagamento deste Instrumento.','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_155_2025',20,pages([4])).
contract_provenance('c155_2025_main_00020','doc_ocs_155_2025',paragraphs([20])).
contract_provenance_page('c155_2025_main_00020','doc_ocs_155_2025',pages([4])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente de forma antecipada, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c155_2025_main_00021','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',21,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, anualmente de forma antecipada, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_155_2025',21,pages([4])).
contract_provenance('c155_2025_main_00021','doc_ocs_155_2025',paragraphs([21])).
contract_provenance_page('c155_2025_main_00021','doc_ocs_155_2025',pages([4])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser').
clause_of('c155_2025_main_00022','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser').
contract_source_location('doc_ocs_155_2025',22,pages([4])).
contract_provenance('c155_2025_main_00022','doc_ocs_155_2025',paragraphs([22])).
contract_provenance_page('c155_2025_main_00022','doc_ocs_155_2025',pages([4])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c155_2025_main_00023','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',23,'CLÁUSULA SÉTIMA – PAGAMENTO','apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_155_2025',23,pages([5])).
contract_provenance('c155_2025_main_00023','doc_ocs_155_2025',paragraphs([23])).
contract_provenance_page('c155_2025_main_00023','doc_ocs_155_2025',pages([5])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c155_2025_main_00024','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',24,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_155_2025',24,pages([5])).
contract_provenance('c155_2025_main_00024','doc_ocs_155_2025',paragraphs([24])).
contract_provenance_page('c155_2025_main_00024','doc_ocs_155_2025',pages([5])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c155_2025_main_00025','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',25,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_155_2025',25,pages([5])).
contract_provenance('c155_2025_main_00025','doc_ocs_155_2025',paragraphs([25])).
contract_provenance_page('c155_2025_main_00025','doc_ocs_155_2025',pages([5])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c155_2025_main_00026','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',26,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_155_2025',26,pages([5])).
contract_provenance('c155_2025_main_00026','doc_ocs_155_2025',paragraphs([26])).
contract_provenance_page('c155_2025_main_00026','doc_ocs_155_2025',pages([5])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c155_2025_main_00027','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',27,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_155_2025',27,pages([5])).
contract_provenance('c155_2025_main_00027','doc_ocs_155_2025',paragraphs([27])).
contract_provenance_page('c155_2025_main_00027','doc_ocs_155_2025',pages([5])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c155_2025_main_00028','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',28,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_155_2025',28,pages([5])).
contract_provenance('c155_2025_main_00028','doc_ocs_155_2025',paragraphs([28])).
contract_provenance_page('c155_2025_main_00028','doc_ocs_155_2025',pages([5])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c155_2025_main_00029','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',29,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_155_2025',29,pages([5])).
contract_provenance('c155_2025_main_00029','doc_ocs_155_2025',paragraphs([29])).
contract_provenance_page('c155_2025_main_00029','doc_ocs_155_2025',pages([5])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c155_2025_main_00030','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',30,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_155_2025',30,pages([6])).
contract_provenance('c155_2025_main_00030','doc_ocs_155_2025',paragraphs([30])).
contract_provenance_page('c155_2025_main_00030','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c155_2025_main_00031','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',31,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_155_2025',31,pages([6])).
contract_provenance('c155_2025_main_00031','doc_ocs_155_2025',paragraphs([31])).
contract_provenance_page('c155_2025_main_00031','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c155_2025_main_00032','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',32,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_155_2025',32,pages([6])).
contract_provenance('c155_2025_main_00032','doc_ocs_155_2025',paragraphs([32])).
contract_provenance_page('c155_2025_main_00032','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c155_2025_main_00033','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',33,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_155_2025',33,pages([6])).
contract_provenance('c155_2025_main_00033','doc_ocs_155_2025',paragraphs([33])).
contract_provenance_page('c155_2025_main_00033','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c155_2025_main_00034','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',34,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_155_2025',34,pages([6])).
contract_provenance('c155_2025_main_00034','doc_ocs_155_2025',paragraphs([34])).
contract_provenance_page('c155_2025_main_00034','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c155_2025_main_00035','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',35,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_155_2025',35,pages([6])).
contract_provenance('c155_2025_main_00035','doc_ocs_155_2025',paragraphs([35])).
contract_provenance_page('c155_2025_main_00035','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c155_2025_main_00036','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',36,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_155_2025',36,pages([6])).
contract_provenance('c155_2025_main_00036','doc_ocs_155_2025',paragraphs([36])).
contract_provenance_page('c155_2025_main_00036','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c155_2025_main_00037','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',37,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_155_2025',37,pages([6])).
contract_provenance('c155_2025_main_00037','doc_ocs_155_2025',paragraphs([37])).
contract_provenance_page('c155_2025_main_00037','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c155_2025_main_00038','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',38,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_155_2025',38,pages([6])).
contract_provenance('c155_2025_main_00038','doc_ocs_155_2025',paragraphs([38])).
contract_provenance_page('c155_2025_main_00038','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c155_2025_main_00039','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',39,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_155_2025',39,pages([6])).
contract_provenance('c155_2025_main_00039','doc_ocs_155_2025',paragraphs([39])).
contract_provenance_page('c155_2025_main_00039','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c155_2025_main_00040','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',40,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_155_2025',40,pages([6])).
contract_provenance('c155_2025_main_00040','doc_ocs_155_2025',paragraphs([40])).
contract_provenance_page('c155_2025_main_00040','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c155_2025_main_00041','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',41,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_155_2025',41,pages([6])).
contract_provenance('c155_2025_main_00041','doc_ocs_155_2025',paragraphs([41])).
contract_provenance_page('c155_2025_main_00041','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c155_2025_main_00042','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',42,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_155_2025',42,pages([6])).
contract_provenance('c155_2025_main_00042','doc_ocs_155_2025',paragraphs([42])).
contract_provenance_page('c155_2025_main_00042','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c155_2025_main_00043','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',43,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_155_2025',43,pages([6])).
contract_provenance('c155_2025_main_00043','doc_ocs_155_2025',paragraphs([43])).
contract_provenance_page('c155_2025_main_00043','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c155_2025_main_00044','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',44,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_155_2025',44,pages([6])).
contract_provenance('c155_2025_main_00044','doc_ocs_155_2025',paragraphs([44])).
contract_provenance_page('c155_2025_main_00044','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador,').
clause_of('c155_2025_main_00045','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',45,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador,').
contract_source_location('doc_ocs_155_2025',45,pages([6])).
contract_provenance('c155_2025_main_00045','doc_ocs_155_2025',paragraphs([45])).
contract_provenance_page('c155_2025_main_00045','doc_ocs_155_2025',pages([6])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c155_2025_main_00046','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',46,'CLÁUSULA SÉTIMA – PAGAMENTO','salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_155_2025',46,pages([7])).
contract_provenance('c155_2025_main_00046','doc_ocs_155_2025',paragraphs([46])).
contract_provenance_page('c155_2025_main_00046','doc_ocs_155_2025',pages([7])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c155_2025_main_00047','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',47,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_155_2025',47,pages([7])).
contract_provenance('c155_2025_main_00047','doc_ocs_155_2025',paragraphs([47])).
contract_provenance_page('c155_2025_main_00047','doc_ocs_155_2025',pages([7])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c155_2025_main_00048','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',48,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_155_2025',48,pages([7])).
contract_provenance('c155_2025_main_00048','doc_ocs_155_2025',paragraphs([48])).
contract_provenance_page('c155_2025_main_00048','doc_ocs_155_2025',pages([7])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c155_2025_main_00049','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',49,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_155_2025',49,pages([7])).
contract_provenance('c155_2025_main_00049','doc_ocs_155_2025',paragraphs([49])).
contract_provenance_page('c155_2025_main_00049','doc_ocs_155_2025',pages([7])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c155_2025_main_00050','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',50,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_155_2025',50,pages([7])).
contract_provenance('c155_2025_main_00050','doc_ocs_155_2025',paragraphs([50])).
contract_provenance_page('c155_2025_main_00050','doc_ocs_155_2025',pages([7])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c155_2025_main_00051','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',51,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_155_2025',51,pages([7])).
contract_provenance('c155_2025_main_00051','doc_ocs_155_2025',paragraphs([51])).
contract_provenance_page('c155_2025_main_00051','doc_ocs_155_2025',pages([7])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00052','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c155_2025_main_00052','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',52,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_155_2025',52,pages([7])).
contract_provenance('c155_2025_main_00052','doc_ocs_155_2025',paragraphs([52])).
contract_provenance_page('c155_2025_main_00052','doc_ocs_155_2025',pages([7])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00053','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c155_2025_main_00053','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',53,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_155_2025',53,pages([7])).
contract_provenance('c155_2025_main_00053','doc_ocs_155_2025',paragraphs([53])).
contract_provenance_page('c155_2025_main_00053','doc_ocs_155_2025',pages([7])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00054','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c155_2025_main_00054','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',54,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_155_2025',54,pages([7])).
contract_provenance('c155_2025_main_00054','doc_ocs_155_2025',paragraphs([54])).
contract_provenance_page('c155_2025_main_00054','doc_ocs_155_2025',pages([7])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00055','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c155_2025_main_00055','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',55,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_155_2025',55,pages([8])).
contract_provenance('c155_2025_main_00055','doc_ocs_155_2025',paragraphs([55])).
contract_provenance_page('c155_2025_main_00055','doc_ocs_155_2025',pages([8])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00056','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1% (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
clause_of('c155_2025_main_00056','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',56,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1% (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
contract_source_location('doc_ocs_155_2025',56,pages([8])).
contract_provenance('c155_2025_main_00056','doc_ocs_155_2025',paragraphs([56])).
contract_provenance_page('c155_2025_main_00056','doc_ocs_155_2025',pages([8])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00057','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c155_2025_main_00057','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',57,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_155_2025',57,pages([8])).
contract_provenance('c155_2025_main_00057','doc_ocs_155_2025',paragraphs([57])).
contract_provenance_page('c155_2025_main_00057','doc_ocs_155_2025',pages([8])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c155_2025_main_00058','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_155_2025',58,pages([8])).
contract_provenance('c155_2025_main_00058','doc_ocs_155_2025',paragraphs([58])).
contract_provenance_page('c155_2025_main_00058','doc_ocs_155_2025',pages([8])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 14/04/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c155_2025_main_00059','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 14/04/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_155_2025',59,pages([8])).
contract_provenance('c155_2025_main_00059','doc_ocs_155_2025',paragraphs([59])).
contract_provenance_page('c155_2025_main_00059','doc_ocs_155_2025',pages([8])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou').
clause_of('c155_2025_main_00060','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou').
contract_source_location('doc_ocs_155_2025',60,pages([8])).
contract_provenance('c155_2025_main_00060','doc_ocs_155_2025',paragraphs([60])).
contract_provenance_page('c155_2025_main_00060','doc_ocs_155_2025',pages([8])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c155_2025_main_00061','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_155_2025',61,pages([9])).
contract_provenance('c155_2025_main_00061','doc_ocs_155_2025',paragraphs([61])).
contract_provenance_page('c155_2025_main_00061','doc_ocs_155_2025',pages([9])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c155_2025_main_00062','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_155_2025',62,pages([9])).
contract_provenance('c155_2025_main_00062','doc_ocs_155_2025',paragraphs([62])).
contract_provenance_page('c155_2025_main_00062','doc_ocs_155_2025',pages([9])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c155_2025_main_00063','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_155_2025',63,pages([9])).
contract_provenance('c155_2025_main_00063','doc_ocs_155_2025',paragraphs([63])).
contract_provenance_page('c155_2025_main_00063','doc_ocs_155_2025',pages([9])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c155_2025_main_00064','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_155_2025',64,pages([9])).
contract_provenance('c155_2025_main_00064','doc_ocs_155_2025',paragraphs([64])).
contract_provenance_page('c155_2025_main_00064','doc_ocs_155_2025',pages([9])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c155_2025_main_00065','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_155_2025',65,pages([9])).
contract_provenance('c155_2025_main_00065','doc_ocs_155_2025',paragraphs([65])).
contract_provenance_page('c155_2025_main_00065','doc_ocs_155_2025',pages([9])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c155_2025_main_00066','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_155_2025',66,pages([9])).
contract_provenance('c155_2025_main_00066','doc_ocs_155_2025',paragraphs([66])).
contract_provenance_page('c155_2025_main_00066','doc_ocs_155_2025',pages([9])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c155_2025_main_00067','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_155_2025',67,pages([9])).
contract_provenance('c155_2025_main_00067','doc_ocs_155_2025',paragraphs([67])).
contract_provenance_page('c155_2025_main_00067','doc_ocs_155_2025',pages([9])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c155_2025_main_00068','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_155_2025',68,pages([9])).
contract_provenance('c155_2025_main_00068','doc_ocs_155_2025',paragraphs([68])).
contract_provenance_page('c155_2025_main_00068','doc_ocs_155_2025',pages([9])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c155_2025_main_00069','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_155_2025',69,pages([10])).
contract_provenance('c155_2025_main_00069','doc_ocs_155_2025',paragraphs([69])).
contract_provenance_page('c155_2025_main_00069','doc_ocs_155_2025',pages([10])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00070','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c155_2025_main_00070','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',70,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_155_2025',70,pages([10])).
contract_provenance('c155_2025_main_00070','doc_ocs_155_2025',paragraphs([70])).
contract_provenance_page('c155_2025_main_00070','doc_ocs_155_2025',pages([10])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00071','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c155_2025_main_00071','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',71,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_155_2025',71,pages([10])).
contract_provenance('c155_2025_main_00071','doc_ocs_155_2025',paragraphs([71])).
contract_provenance_page('c155_2025_main_00071','doc_ocs_155_2025',pages([10])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00072','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c155_2025_main_00072','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',72,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_155_2025',72,pages([10])).
contract_provenance('c155_2025_main_00072','doc_ocs_155_2025',paragraphs([72])).
contract_provenance_page('c155_2025_main_00072','doc_ocs_155_2025',pages([10])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00073','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c155_2025_main_00073','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',73,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_155_2025',73,pages([10])).
contract_provenance('c155_2025_main_00073','doc_ocs_155_2025',paragraphs([73])).
contract_provenance_page('c155_2025_main_00073','doc_ocs_155_2025',pages([10])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00074','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c155_2025_main_00074','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',74,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_155_2025',74,pages([10])).
contract_provenance('c155_2025_main_00074','doc_ocs_155_2025',paragraphs([74])).
contract_provenance_page('c155_2025_main_00074','doc_ocs_155_2025',pages([10])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00075','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c155_2025_main_00075','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',75,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_155_2025',75,pages([10])).
contract_provenance('c155_2025_main_00075','doc_ocs_155_2025',paragraphs([75])).
contract_provenance_page('c155_2025_main_00075','doc_ocs_155_2025',pages([10])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00076','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c155_2025_main_00076','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',76,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_155_2025',76,pages([10])).
contract_provenance('c155_2025_main_00076','doc_ocs_155_2025',paragraphs([76])).
contract_provenance_page('c155_2025_main_00076','doc_ocs_155_2025',pages([10])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00077','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c155_2025_main_00077','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',77,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_155_2025',77,pages([11])).
contract_provenance('c155_2025_main_00077','doc_ocs_155_2025',paragraphs([77])).
contract_provenance_page('c155_2025_main_00077','doc_ocs_155_2025',pages([11])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 80.017,20 (oitenta mil e dezessete reais e vinte centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c155_2025_main_00078','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 80.017,20 (oitenta mil e dezessete reais e vinte centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_155_2025',78,pages([11])).
contract_provenance('c155_2025_main_00078','doc_ocs_155_2025',paragraphs([78])).
contract_provenance_page('c155_2025_main_00078','doc_ocs_155_2025',pages([11])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c155_2025_main_00079','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_155_2025',79,pages([11])).
contract_provenance('c155_2025_main_00079','doc_ocs_155_2025',paragraphs([79])).
contract_provenance_page('c155_2025_main_00079','doc_ocs_155_2025',pages([11])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c155_2025_main_00080','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_155_2025',80,pages([11])).
contract_provenance('c155_2025_main_00080','doc_ocs_155_2025',paragraphs([80])).
contract_provenance_page('c155_2025_main_00080','doc_ocs_155_2025',pages([11])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do').
clause_of('c155_2025_main_00081','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do').
contract_source_location('doc_ocs_155_2025',81,pages([11])).
contract_provenance('c155_2025_main_00081','doc_ocs_155_2025',paragraphs([81])).
contract_provenance_page('c155_2025_main_00081','doc_ocs_155_2025',pages([11])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c155_2025_main_00082','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_155_2025',82,pages([12])).
contract_provenance('c155_2025_main_00082','doc_ocs_155_2025',paragraphs([82])).
contract_provenance_page('c155_2025_main_00082','doc_ocs_155_2025',pages([12])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c155_2025_main_00083','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_155_2025',83,pages([12])).
contract_provenance('c155_2025_main_00083','doc_ocs_155_2025',paragraphs([83])).
contract_provenance_page('c155_2025_main_00083','doc_ocs_155_2025',pages([12])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c155_2025_main_00084','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_155_2025',84,pages([12])).
contract_provenance('c155_2025_main_00084','doc_ocs_155_2025',paragraphs([84])).
contract_provenance_page('c155_2025_main_00084','doc_ocs_155_2025',pages([12])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00085','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c155_2025_main_00085','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',85,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_155_2025',85,pages([12])).
contract_provenance('c155_2025_main_00085','doc_ocs_155_2025',paragraphs([85])).
contract_provenance_page('c155_2025_main_00085','doc_ocs_155_2025',pages([12])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00086','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c155_2025_main_00086','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',86,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_155_2025',86,pages([12])).
contract_provenance('c155_2025_main_00086','doc_ocs_155_2025',paragraphs([86])).
contract_provenance_page('c155_2025_main_00086','doc_ocs_155_2025',pages([12])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00087','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of('c155_2025_main_00087','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',87,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_155_2025',87,pages([12])).
contract_provenance('c155_2025_main_00087','doc_ocs_155_2025',paragraphs([87])).
contract_provenance_page('c155_2025_main_00087','doc_ocs_155_2025',pages([12])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00088','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c155_2025_main_00088','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',88,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_155_2025',88,pages([12])).
contract_provenance('c155_2025_main_00088','doc_ocs_155_2025',paragraphs([88])).
contract_provenance_page('c155_2025_main_00088','doc_ocs_155_2025',pages([12])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00089','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c155_2025_main_00089','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',89,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_155_2025',89,pages([12])).
contract_provenance('c155_2025_main_00089','doc_ocs_155_2025',paragraphs([89])).
contract_provenance_page('c155_2025_main_00089','doc_ocs_155_2025',pages([12])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00090','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c155_2025_main_00090','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',90,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_155_2025',90,pages([13])).
contract_provenance('c155_2025_main_00090','doc_ocs_155_2025',paragraphs([90])).
contract_provenance_page('c155_2025_main_00090','doc_ocs_155_2025',pages([13])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00091','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c155_2025_main_00091','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',91,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_155_2025',91,pages([13])).
contract_provenance('c155_2025_main_00091','doc_ocs_155_2025',paragraphs([91])).
contract_provenance_page('c155_2025_main_00091','doc_ocs_155_2025',pages([13])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00092','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c155_2025_main_00092','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',92,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_155_2025',92,pages([13])).
contract_provenance('c155_2025_main_00092','doc_ocs_155_2025',paragraphs([92])).
contract_provenance_page('c155_2025_main_00092','doc_ocs_155_2025',pages([13])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00093','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c155_2025_main_00093','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',93,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_155_2025',93,pages([13])).
contract_provenance('c155_2025_main_00093','doc_ocs_155_2025',paragraphs([93])).
contract_provenance_page('c155_2025_main_00093','doc_ocs_155_2025',pages([13])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00094','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c155_2025_main_00094','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',94,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_155_2025',94,pages([13])).
contract_provenance('c155_2025_main_00094','doc_ocs_155_2025',paragraphs([94])).
contract_provenance_page('c155_2025_main_00094','doc_ocs_155_2025',pages([13])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00095','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c155_2025_main_00095','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',95,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_155_2025',95,pages([13])).
contract_provenance('c155_2025_main_00095','doc_ocs_155_2025',paragraphs([95])).
contract_provenance_page('c155_2025_main_00095','doc_ocs_155_2025',pages([13])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c155_2025_main_00096','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_155_2025',96,pages([13])).
contract_provenance('c155_2025_main_00096','doc_ocs_155_2025',paragraphs([96])).
contract_provenance_page('c155_2025_main_00096','doc_ocs_155_2025',pages([13])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c155_2025_main_00097','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_155_2025',97,pages([13])).
contract_provenance('c155_2025_main_00097','doc_ocs_155_2025',paragraphs([97])).
contract_provenance_page('c155_2025_main_00097','doc_ocs_155_2025',pages([13])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c155_2025_main_00098','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_155_2025',98,pages([13])).
contract_provenance('c155_2025_main_00098','doc_ocs_155_2025',paragraphs([98])).
contract_provenance_page('c155_2025_main_00098','doc_ocs_155_2025',pages([13])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c155_2025_main_00099','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_155_2025',99,pages([13])).
contract_provenance('c155_2025_main_00099','doc_ocs_155_2025',paragraphs([99])).
contract_provenance_page('c155_2025_main_00099','doc_ocs_155_2025',pages([13])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c155_2025_main_00100','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_155_2025',100,pages([13])).
contract_provenance('c155_2025_main_00100','doc_ocs_155_2025',paragraphs([100])).
contract_provenance_page('c155_2025_main_00100','doc_ocs_155_2025',pages([13])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c155_2025_main_00101','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_155_2025',101,pages([14])).
contract_provenance('c155_2025_main_00101','doc_ocs_155_2025',paragraphs([101])).
contract_provenance_page('c155_2025_main_00101','doc_ocs_155_2025',pages([14])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c155_2025_main_00102','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_155_2025',102,pages([14])).
contract_provenance('c155_2025_main_00102','doc_ocs_155_2025',paragraphs([102])).
contract_provenance_page('c155_2025_main_00102','doc_ocs_155_2025',pages([14])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c155_2025_main_00103','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_155_2025',103,pages([14])).
contract_provenance('c155_2025_main_00103','doc_ocs_155_2025',paragraphs([103])).
contract_provenance_page('c155_2025_main_00103','doc_ocs_155_2025',pages([14])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c155_2025_main_00104','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_155_2025',104,pages([14])).
contract_provenance('c155_2025_main_00104','doc_ocs_155_2025',paragraphs([104])).
contract_provenance_page('c155_2025_main_00104','doc_ocs_155_2025',pages([14])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00105','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c155_2025_main_00105','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',105,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_155_2025',105,pages([14])).
contract_provenance('c155_2025_main_00105','doc_ocs_155_2025',paragraphs([105])).
contract_provenance_page('c155_2025_main_00105','doc_ocs_155_2025',pages([14])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00106','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; É responsabilidade do preposto: Acompanhar o processo de atualizações da solução; Manter atualizados os meios de abertura de chamados; Agir como interlocutor ou designar técnico responsável para acompanhar chamados técnicos abertos; Garantir que os prazos estabelecidos sejam cumpridos.').
clause_of('c155_2025_main_00106','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',106,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; É responsabilidade do preposto: Acompanhar o processo de atualizações da solução; Manter atualizados os meios de abertura de chamados; Agir como interlocutor ou designar técnico responsável para acompanhar chamados técnicos abertos; Garantir que os prazos estabelecidos sejam cumpridos.').
contract_source_location('doc_ocs_155_2025',106,pages([14])).
contract_provenance('c155_2025_main_00106','doc_ocs_155_2025',paragraphs([106])).
contract_provenance_page('c155_2025_main_00106','doc_ocs_155_2025',pages([14])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00107','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
clause_of('c155_2025_main_00107','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',107,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
contract_source_location('doc_ocs_155_2025',107,pages([14])).
contract_provenance('c155_2025_main_00107','doc_ocs_155_2025',paragraphs([107])).
contract_provenance_page('c155_2025_main_00107','doc_ocs_155_2025',pages([14])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00108','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c155_2025_main_00108','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',108,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_155_2025',108,pages([14])).
contract_provenance('c155_2025_main_00108','doc_ocs_155_2025',paragraphs([108])).
contract_provenance_page('c155_2025_main_00108','doc_ocs_155_2025',pages([14])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00109','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço;').
clause_of('c155_2025_main_00109','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',109,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço;').
contract_source_location('doc_ocs_155_2025',109,pages([14])).
contract_provenance('c155_2025_main_00109','doc_ocs_155_2025',paragraphs([109])).
contract_provenance_page('c155_2025_main_00109','doc_ocs_155_2025',pages([14])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00110','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c155_2025_main_00110','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',110,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
contract_source_location('doc_ocs_155_2025',110,pages([15])).
contract_provenance('c155_2025_main_00110','doc_ocs_155_2025',paragraphs([110])).
contract_provenance_page('c155_2025_main_00110','doc_ocs_155_2025',pages([15])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00111','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
clause_of('c155_2025_main_00111','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',111,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
contract_source_location('doc_ocs_155_2025',111,pages([15])).
contract_provenance('c155_2025_main_00111','doc_ocs_155_2025',paragraphs([111])).
contract_provenance_page('c155_2025_main_00111','doc_ocs_155_2025',pages([15])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00112','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVI. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
clause_of('c155_2025_main_00112','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',112,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVI. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
contract_source_location('doc_ocs_155_2025',112,pages([15])).
contract_provenance('c155_2025_main_00112','doc_ocs_155_2025',paragraphs([112])).
contract_provenance_page('c155_2025_main_00112','doc_ocs_155_2025',pages([15])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00113','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVII. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
clause_of('c155_2025_main_00113','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',113,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVII. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
contract_source_location('doc_ocs_155_2025',113,pages([15])).
contract_provenance('c155_2025_main_00113','doc_ocs_155_2025',paragraphs([113])).
contract_provenance_page('c155_2025_main_00113','doc_ocs_155_2025',pages([15])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00114','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVIII. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c155_2025_main_00114','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',114,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVIII. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
contract_source_location('doc_ocs_155_2025',114,pages([15])).
contract_provenance('c155_2025_main_00114','doc_ocs_155_2025',paragraphs([114])).
contract_provenance_page('c155_2025_main_00114','doc_ocs_155_2025',pages([15])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00115','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIX. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of('c155_2025_main_00115','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',115,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIX. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
contract_source_location('doc_ocs_155_2025',115,pages([15])).
contract_provenance('c155_2025_main_00115','doc_ocs_155_2025',paragraphs([115])).
contract_provenance_page('c155_2025_main_00115','doc_ocs_155_2025',pages([15])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00116','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XX. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
clause_of('c155_2025_main_00116','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',116,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XX. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
contract_source_location('doc_ocs_155_2025',116,pages([15])).
contract_provenance('c155_2025_main_00116','doc_ocs_155_2025',paragraphs([116])).
contract_provenance_page('c155_2025_main_00116','doc_ocs_155_2025',pages([15])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00117','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c155_2025_main_00117','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',117,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_155_2025',117,pages([15])).
contract_provenance('c155_2025_main_00117','doc_ocs_155_2025',paragraphs([117])).
contract_provenance_page('c155_2025_main_00117','doc_ocs_155_2025',pages([15])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00118','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c155_2025_main_00118','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',118,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_155_2025',118,pages([15])).
contract_provenance('c155_2025_main_00118','doc_ocs_155_2025',paragraphs([118])).
contract_provenance_page('c155_2025_main_00118','doc_ocs_155_2025',pages([15])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00119','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir').
clause_of('c155_2025_main_00119','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',119,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir').
contract_source_location('doc_ocs_155_2025',119,pages([15])).
contract_provenance('c155_2025_main_00119','doc_ocs_155_2025',paragraphs([119])).
contract_provenance_page('c155_2025_main_00119','doc_ocs_155_2025',pages([15])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00120','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c155_2025_main_00120','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',120,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_155_2025',120,pages([16])).
contract_provenance('c155_2025_main_00120','doc_ocs_155_2025',paragraphs([120])).
contract_provenance_page('c155_2025_main_00120','doc_ocs_155_2025',pages([16])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00121','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c155_2025_main_00121','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',121,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_155_2025',121,pages([16])).
contract_provenance('c155_2025_main_00121','doc_ocs_155_2025',paragraphs([121])).
contract_provenance_page('c155_2025_main_00121','doc_ocs_155_2025',pages([16])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00122','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c155_2025_main_00122','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',122,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_155_2025',122,pages([16])).
contract_provenance('c155_2025_main_00122','doc_ocs_155_2025',paragraphs([122])).
contract_provenance_page('c155_2025_main_00122','doc_ocs_155_2025',pages([16])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00123','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c155_2025_main_00123','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',123,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_155_2025',123,pages([16])).
contract_provenance('c155_2025_main_00123','doc_ocs_155_2025',paragraphs([123])).
contract_provenance_page('c155_2025_main_00123','doc_ocs_155_2025',pages([16])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00124','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c155_2025_main_00124','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',124,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_155_2025',124,pages([16])).
contract_provenance('c155_2025_main_00124','doc_ocs_155_2025',paragraphs([124])).
contract_provenance_page('c155_2025_main_00124','doc_ocs_155_2025',pages([16])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00125','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c155_2025_main_00125','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',125,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_155_2025',125,pages([16])).
contract_provenance('c155_2025_main_00125','doc_ocs_155_2025',paragraphs([125])).
contract_provenance_page('c155_2025_main_00125','doc_ocs_155_2025',pages([16])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00126','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c155_2025_main_00126','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',126,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_155_2025',126,pages([16])).
contract_provenance('c155_2025_main_00126','doc_ocs_155_2025',paragraphs([126])).
contract_provenance_page('c155_2025_main_00126','doc_ocs_155_2025',pages([16])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00127','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c155_2025_main_00127','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',127,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_155_2025',127,pages([16])).
contract_provenance('c155_2025_main_00127','doc_ocs_155_2025',paragraphs([127])).
contract_provenance_page('c155_2025_main_00127','doc_ocs_155_2025',pages([16])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00128','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c155_2025_main_00128','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',128,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_155_2025',128,pages([16])).
contract_provenance('c155_2025_main_00128','doc_ocs_155_2025',paragraphs([128])).
contract_provenance_page('c155_2025_main_00128','doc_ocs_155_2025',pages([16])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00129','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c155_2025_main_00129','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',129,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_155_2025',129,pages([17])).
contract_provenance('c155_2025_main_00129','doc_ocs_155_2025',paragraphs([129])).
contract_provenance_page('c155_2025_main_00129','doc_ocs_155_2025',pages([17])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00130','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c155_2025_main_00130','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',130,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_155_2025',130,pages([17])).
contract_provenance('c155_2025_main_00130','doc_ocs_155_2025',paragraphs([130])).
contract_provenance_page('c155_2025_main_00130','doc_ocs_155_2025',pages([17])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00131','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c155_2025_main_00131','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',131,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_155_2025',131,pages([17])).
contract_provenance('c155_2025_main_00131','doc_ocs_155_2025',paragraphs([131])).
contract_provenance_page('c155_2025_main_00131','doc_ocs_155_2025',pages([17])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00132','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c155_2025_main_00132','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',132,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_155_2025',132,pages([17])).
contract_provenance('c155_2025_main_00132','doc_ocs_155_2025',paragraphs([132])).
contract_provenance_page('c155_2025_main_00132','doc_ocs_155_2025',pages([17])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00133','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c155_2025_main_00133','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',133,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_155_2025',133,pages([17])).
contract_provenance('c155_2025_main_00133','doc_ocs_155_2025',paragraphs([133])).
contract_provenance_page('c155_2025_main_00133','doc_ocs_155_2025',pages([17])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00134','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c155_2025_main_00134','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',134,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_155_2025',134,pages([17])).
contract_provenance('c155_2025_main_00134','doc_ocs_155_2025',paragraphs([134])).
contract_provenance_page('c155_2025_main_00134','doc_ocs_155_2025',pages([17])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00135','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob').
clause_of('c155_2025_main_00135','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',135,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob').
contract_source_location('doc_ocs_155_2025',135,pages([17])).
contract_provenance('c155_2025_main_00135','doc_ocs_155_2025',paragraphs([135])).
contract_provenance_page('c155_2025_main_00135','doc_ocs_155_2025',pages([17])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00136','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c155_2025_main_00136','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',136,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_155_2025',136,pages([18])).
contract_provenance('c155_2025_main_00136','doc_ocs_155_2025',paragraphs([136])).
contract_provenance_page('c155_2025_main_00136','doc_ocs_155_2025',pages([18])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00137','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c155_2025_main_00137','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',137,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_155_2025',137,pages([18])).
contract_provenance('c155_2025_main_00137','doc_ocs_155_2025',paragraphs([137])).
contract_provenance_page('c155_2025_main_00137','doc_ocs_155_2025',pages([18])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00138','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV(Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c155_2025_main_00138','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',138,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV(Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_155_2025',138,pages([18])).
contract_provenance('c155_2025_main_00138','doc_ocs_155_2025',paragraphs([138])).
contract_provenance_page('c155_2025_main_00138','doc_ocs_155_2025',pages([18])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00139','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros').
clause_of('c155_2025_main_00139','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',139,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros').
contract_source_location('doc_ocs_155_2025',139,pages([18])).
contract_provenance('c155_2025_main_00139','doc_ocs_155_2025',paragraphs([139])).
contract_provenance_page('c155_2025_main_00139','doc_ocs_155_2025',pages([18])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00140','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO').
clause_of('c155_2025_main_00140','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',140,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO').
contract_source_location('doc_ocs_155_2025',140,pages([19])).
contract_provenance('c155_2025_main_00140','doc_ocs_155_2025',paragraphs([140])).
contract_provenance_page('c155_2025_main_00140','doc_ocs_155_2025',pages([19])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00141','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c155_2025_main_00141','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',141,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_155_2025',141,pages([20])).
contract_provenance('c155_2025_main_00141','doc_ocs_155_2025',paragraphs([141])).
contract_provenance_page('c155_2025_main_00141','doc_ocs_155_2025',pages([20])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00142','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c155_2025_main_00142','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',142,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_155_2025',142,pages([20])).
contract_provenance('c155_2025_main_00142','doc_ocs_155_2025',paragraphs([142])).
contract_provenance_page('c155_2025_main_00142','doc_ocs_155_2025',pages([20])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00143','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c155_2025_main_00143','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',143,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_155_2025',143,pages([20])).
contract_provenance('c155_2025_main_00143','doc_ocs_155_2025',paragraphs([143])).
contract_provenance_page('c155_2025_main_00143','doc_ocs_155_2025',pages([20])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00144','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c155_2025_main_00144','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',144,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_155_2025',144,pages([20])).
contract_provenance('c155_2025_main_00144','doc_ocs_155_2025',paragraphs([144])).
contract_provenance_page('c155_2025_main_00144','doc_ocs_155_2025',pages([20])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00145','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO,').
clause_of('c155_2025_main_00145','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',145,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO,').
contract_source_location('doc_ocs_155_2025',145,pages([20])).
contract_provenance('c155_2025_main_00145','doc_ocs_155_2025',paragraphs([145])).
contract_provenance_page('c155_2025_main_00145','doc_ocs_155_2025',pages([20])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00146','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c155_2025_main_00146','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',146,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_155_2025',146,pages([21])).
contract_provenance('c155_2025_main_00146','doc_ocs_155_2025',paragraphs([146])).
contract_provenance_page('c155_2025_main_00146','doc_ocs_155_2025',pages([21])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00147','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c155_2025_main_00147','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',147,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_155_2025',147,pages([21])).
contract_provenance('c155_2025_main_00147','doc_ocs_155_2025',paragraphs([147])).
contract_provenance_page('c155_2025_main_00147','doc_ocs_155_2025',pages([21])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00148','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c155_2025_main_00148','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',148,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_155_2025',148,pages([21])).
contract_provenance('c155_2025_main_00148','doc_ocs_155_2025',paragraphs([148])).
contract_provenance_page('c155_2025_main_00148','doc_ocs_155_2025',pages([21])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00149','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c155_2025_main_00149','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',149,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_155_2025',149,pages([21])).
contract_provenance('c155_2025_main_00149','doc_ocs_155_2025',paragraphs([149])).
contract_provenance_page('c155_2025_main_00149','doc_ocs_155_2025',pages([21])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00150','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c155_2025_main_00150','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',150,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_155_2025',150,pages([21])).
contract_provenance('c155_2025_main_00150','doc_ocs_155_2025',paragraphs([150])).
contract_provenance_page('c155_2025_main_00150','doc_ocs_155_2025',pages([21])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00151','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c155_2025_main_00151','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',151,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_155_2025',151,pages([21])).
contract_provenance('c155_2025_main_00151','doc_ocs_155_2025',paragraphs([151])).
contract_provenance_page('c155_2025_main_00151','doc_ocs_155_2025',pages([21])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00152','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Carlos Frederico Liberato Lopes, Danilo Michalczuk Taveira ou Gedir Fabiano de Moraes Goncalves;').
clause_of('c155_2025_main_00152','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',152,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Carlos Frederico Liberato Lopes, Danilo Michalczuk Taveira ou Gedir Fabiano de Moraes Goncalves;').
contract_source_location('doc_ocs_155_2025',152,pages([21])).
contract_provenance('c155_2025_main_00152','doc_ocs_155_2025',paragraphs([152])).
contract_provenance_page('c155_2025_main_00152','doc_ocs_155_2025',pages([21])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00153','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c155_2025_main_00153','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',153,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_155_2025',153,pages([21])).
contract_provenance('c155_2025_main_00153','doc_ocs_155_2025',paragraphs([153])).
contract_provenance_page('c155_2025_main_00153','doc_ocs_155_2025',pages([21])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00154','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c155_2025_main_00154','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',154,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_155_2025',154,pages([21])).
contract_provenance('c155_2025_main_00154','doc_ocs_155_2025',paragraphs([154])).
contract_provenance_page('c155_2025_main_00154','doc_ocs_155_2025',pages([21])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00155','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c155_2025_main_00155','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',155,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_155_2025',155,pages([22])).
contract_provenance('c155_2025_main_00155','doc_ocs_155_2025',paragraphs([155])).
contract_provenance_page('c155_2025_main_00155','doc_ocs_155_2025',pages([22])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00156','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c155_2025_main_00156','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',156,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_155_2025',156,pages([22])).
contract_provenance('c155_2025_main_00156','doc_ocs_155_2025',paragraphs([156])).
contract_provenance_page('c155_2025_main_00156','doc_ocs_155_2025',pages([22])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00157','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c155_2025_main_00157','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',157,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_155_2025',157,pages([22])).
contract_provenance('c155_2025_main_00157','doc_ocs_155_2025',paragraphs([157])).
contract_provenance_page('c155_2025_main_00157','doc_ocs_155_2025',pages([22])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00158','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c155_2025_main_00158','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',158,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_155_2025',158,pages([22])).
contract_provenance('c155_2025_main_00158','doc_ocs_155_2025',paragraphs([158])).
contract_provenance_page('c155_2025_main_00158','doc_ocs_155_2025',pages([22])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00159','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c155_2025_main_00159','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',159,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_155_2025',159,pages([22])).
contract_provenance('c155_2025_main_00159','doc_ocs_155_2025',paragraphs([159])).
contract_provenance_page('c155_2025_main_00159','doc_ocs_155_2025',pages([22])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00160','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c155_2025_main_00160','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',160,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_155_2025',160,pages([22])).
contract_provenance('c155_2025_main_00160','doc_ocs_155_2025',paragraphs([160])).
contract_provenance_page('c155_2025_main_00160','doc_ocs_155_2025',pages([22])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00161','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de').
clause_of('c155_2025_main_00161','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',161,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de').
contract_source_location('doc_ocs_155_2025',161,pages([22])).
contract_provenance('c155_2025_main_00161','doc_ocs_155_2025',paragraphs([161])).
contract_provenance_page('c155_2025_main_00161','doc_ocs_155_2025',pages([22])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00162','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c155_2025_main_00162','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',162,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_155_2025',162,pages([23])).
contract_provenance('c155_2025_main_00162','doc_ocs_155_2025',paragraphs([162])).
contract_provenance_page('c155_2025_main_00162','doc_ocs_155_2025',pages([23])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00163','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c155_2025_main_00163','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',163,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_155_2025',163,pages([23])).
contract_provenance('c155_2025_main_00163','doc_ocs_155_2025',paragraphs([163])).
contract_provenance_page('c155_2025_main_00163','doc_ocs_155_2025',pages([23])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00164','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c155_2025_main_00164','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',164,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_155_2025',164,pages([23])).
contract_provenance('c155_2025_main_00164','doc_ocs_155_2025',paragraphs([164])).
contract_provenance_page('c155_2025_main_00164','doc_ocs_155_2025',pages([23])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00165','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c155_2025_main_00165','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',165,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_155_2025',165,pages([23])).
contract_provenance('c155_2025_main_00165','doc_ocs_155_2025',paragraphs([165])).
contract_provenance_page('c155_2025_main_00165','doc_ocs_155_2025',pages([23])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00166','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c155_2025_main_00166','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',166,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_155_2025',166,pages([23])).
contract_provenance('c155_2025_main_00166','doc_ocs_155_2025',paragraphs([166])).
contract_provenance_page('c155_2025_main_00166','doc_ocs_155_2025',pages([23])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00167','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c155_2025_main_00167','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',167,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_155_2025',167,pages([23])).
contract_provenance('c155_2025_main_00167','doc_ocs_155_2025',paragraphs([167])).
contract_provenance_page('c155_2025_main_00167','doc_ocs_155_2025',pages([23])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00168','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c155_2025_main_00168','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',168,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_155_2025',168,pages([23])).
contract_provenance('c155_2025_main_00168','doc_ocs_155_2025',paragraphs([168])).
contract_provenance_page('c155_2025_main_00168','doc_ocs_155_2025',pages([23])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00169','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c155_2025_main_00169','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',169,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_155_2025',169,pages([23])).
contract_provenance('c155_2025_main_00169','doc_ocs_155_2025',paragraphs([169])).
contract_provenance_page('c155_2025_main_00169','doc_ocs_155_2025',pages([23])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00170','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
clause_of('c155_2025_main_00170','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',170,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_155_2025',170,pages([23])).
contract_provenance('c155_2025_main_00170','doc_ocs_155_2025',paragraphs([170])).
contract_provenance_page('c155_2025_main_00170','doc_ocs_155_2025',pages([23])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00171','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c155_2025_main_00171','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',171,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_155_2025',171,pages([23])).
contract_provenance('c155_2025_main_00171','doc_ocs_155_2025',paragraphs([171])).
contract_provenance_page('c155_2025_main_00171','doc_ocs_155_2025',pages([23])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00172','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c155_2025_main_00172','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',172,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_155_2025',172,pages([24])).
contract_provenance('c155_2025_main_00172','doc_ocs_155_2025',paragraphs([172])).
contract_provenance_page('c155_2025_main_00172','doc_ocs_155_2025',pages([24])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00173','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c155_2025_main_00173','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',173,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_155_2025',173,pages([24])).
contract_provenance('c155_2025_main_00173','doc_ocs_155_2025',paragraphs([173])).
contract_provenance_page('c155_2025_main_00173','doc_ocs_155_2025',pages([24])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00174','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c155_2025_main_00174','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',174,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_155_2025',174,pages([24])).
contract_provenance('c155_2025_main_00174','doc_ocs_155_2025',paragraphs([174])).
contract_provenance_page('c155_2025_main_00174','doc_ocs_155_2025',pages([24])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00175','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c155_2025_main_00175','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',175,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_155_2025',175,pages([24])).
contract_provenance('c155_2025_main_00175','doc_ocs_155_2025',paragraphs([175])).
contract_provenance_page('c155_2025_main_00175','doc_ocs_155_2025',pages([24])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00176','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c155_2025_main_00176','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',176,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_155_2025',176,pages([24])).
contract_provenance('c155_2025_main_00176','doc_ocs_155_2025',paragraphs([176])).
contract_provenance_page('c155_2025_main_00176','doc_ocs_155_2025',pages([24])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00177','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c155_2025_main_00177','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',177,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_155_2025',177,pages([24])).
contract_provenance('c155_2025_main_00177','doc_ocs_155_2025',paragraphs([177])).
contract_provenance_page('c155_2025_main_00177','doc_ocs_155_2025',pages([24])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00178','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c155_2025_main_00178','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',178,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_155_2025',178,pages([24])).
contract_provenance('c155_2025_main_00178','doc_ocs_155_2025',paragraphs([178])).
contract_provenance_page('c155_2025_main_00178','doc_ocs_155_2025',pages([24])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00179','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c155_2025_main_00179','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',179,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_155_2025',179,pages([24])).
contract_provenance('c155_2025_main_00179','doc_ocs_155_2025',paragraphs([179])).
contract_provenance_page('c155_2025_main_00179','doc_ocs_155_2025',pages([24])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00180','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c155_2025_main_00180','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',180,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_155_2025',180,pages([25])).
contract_provenance('c155_2025_main_00180','doc_ocs_155_2025',paragraphs([180])).
contract_provenance_page('c155_2025_main_00180','doc_ocs_155_2025',pages([25])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00181','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c155_2025_main_00181','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',181,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_155_2025',181,pages([25])).
contract_provenance('c155_2025_main_00181','doc_ocs_155_2025',paragraphs([181])).
contract_provenance_page('c155_2025_main_00181','doc_ocs_155_2025',pages([25])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00182','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c155_2025_main_00182','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',182,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_155_2025',182,pages([25])).
contract_provenance('c155_2025_main_00182','doc_ocs_155_2025',paragraphs([182])).
contract_provenance_page('c155_2025_main_00182','doc_ocs_155_2025',pages([25])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00183','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c155_2025_main_00183','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',183,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_155_2025',183,pages([25])).
contract_provenance('c155_2025_main_00183','doc_ocs_155_2025',paragraphs([183])).
contract_provenance_page('c155_2025_main_00183','doc_ocs_155_2025',pages([25])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00184','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c155_2025_main_00184','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',184,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_155_2025',184,pages([25])).
contract_provenance('c155_2025_main_00184','doc_ocs_155_2025',paragraphs([184])).
contract_provenance_page('c155_2025_main_00184','doc_ocs_155_2025',pages([25])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00185','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c155_2025_main_00185','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',185,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_155_2025',185,pages([25])).
contract_provenance('c155_2025_main_00185','doc_ocs_155_2025',paragraphs([185])).
contract_provenance_page('c155_2025_main_00185','doc_ocs_155_2025',pages([25])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00186','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c155_2025_main_00186','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',186,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_155_2025',186,pages([25])).
contract_provenance('c155_2025_main_00186','doc_ocs_155_2025',paragraphs([186])).
contract_provenance_page('c155_2025_main_00186','doc_ocs_155_2025',pages([25])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00187','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c155_2025_main_00187','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',187,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_155_2025',187,pages([25])).
contract_provenance('c155_2025_main_00187','doc_ocs_155_2025',paragraphs([187])).
contract_provenance_page('c155_2025_main_00187','doc_ocs_155_2025',pages([25])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00188','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c155_2025_main_00188','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',188,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_155_2025',188,pages([25])).
contract_provenance('c155_2025_main_00188','doc_ocs_155_2025',paragraphs([188])).
contract_provenance_page('c155_2025_main_00188','doc_ocs_155_2025',pages([25])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00189','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c155_2025_main_00189','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',189,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_155_2025',189,pages([25])).
contract_provenance('c155_2025_main_00189','doc_ocs_155_2025',paragraphs([189])).
contract_provenance_page('c155_2025_main_00189','doc_ocs_155_2025',pages([25])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00190','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c155_2025_main_00190','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',190,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_155_2025',190,pages([26])).
contract_provenance('c155_2025_main_00190','doc_ocs_155_2025',paragraphs([190])).
contract_provenance_page('c155_2025_main_00190','doc_ocs_155_2025',pages([26])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00191','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c155_2025_main_00191','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',191,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_155_2025',191,pages([26])).
contract_provenance('c155_2025_main_00191','doc_ocs_155_2025',paragraphs([191])).
contract_provenance_page('c155_2025_main_00191','doc_ocs_155_2025',pages([26])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00192','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c155_2025_main_00192','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',192,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_155_2025',192,pages([26])).
contract_provenance('c155_2025_main_00192','doc_ocs_155_2025',paragraphs([192])).
contract_provenance_page('c155_2025_main_00192','doc_ocs_155_2025',pages([26])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00193','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c155_2025_main_00193','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',193,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_155_2025',193,pages([26])).
contract_provenance('c155_2025_main_00193','doc_ocs_155_2025',paragraphs([193])).
contract_provenance_page('c155_2025_main_00193','doc_ocs_155_2025',pages([26])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00194','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c155_2025_main_00194','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',194,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_155_2025',194,pages([26])).
contract_provenance('c155_2025_main_00194','doc_ocs_155_2025',paragraphs([194])).
contract_provenance_page('c155_2025_main_00194','doc_ocs_155_2025',pages([26])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00195','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c155_2025_main_00195','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',195,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_155_2025',195,pages([26])).
contract_provenance('c155_2025_main_00195','doc_ocs_155_2025',paragraphs([195])).
contract_provenance_page('c155_2025_main_00195','doc_ocs_155_2025',pages([26])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00196','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c155_2025_main_00196','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',196,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_155_2025',196,pages([26])).
contract_provenance('c155_2025_main_00196','doc_ocs_155_2025',paragraphs([196])).
contract_provenance_page('c155_2025_main_00196','doc_ocs_155_2025',pages([26])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00197','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c155_2025_main_00197','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',197,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_155_2025',197,pages([26])).
contract_provenance('c155_2025_main_00197','doc_ocs_155_2025',paragraphs([197])).
contract_provenance_page('c155_2025_main_00197','doc_ocs_155_2025',pages([26])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00198','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c155_2025_main_00198','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',198,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_155_2025',198,pages([26])).
contract_provenance('c155_2025_main_00198','doc_ocs_155_2025',paragraphs([198])).
contract_provenance_page('c155_2025_main_00198','doc_ocs_155_2025',pages([26])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00199','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c155_2025_main_00199','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',199,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_155_2025',199,pages([26])).
contract_provenance('c155_2025_main_00199','doc_ocs_155_2025',paragraphs([199])).
contract_provenance_page('c155_2025_main_00199','doc_ocs_155_2025',pages([26])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00200','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c155_2025_main_00200','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',200,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_155_2025',200,pages([26])).
contract_provenance('c155_2025_main_00200','doc_ocs_155_2025',paragraphs([200])).
contract_provenance_page('c155_2025_main_00200','doc_ocs_155_2025',pages([26])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00201','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO; e').
clause_of('c155_2025_main_00201','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',201,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO; e').
contract_source_location('doc_ocs_155_2025',201,pages([26])).
contract_provenance('c155_2025_main_00201','doc_ocs_155_2025',paragraphs([201])).
contract_provenance_page('c155_2025_main_00201','doc_ocs_155_2025',pages([26])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00202','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c155_2025_main_00202','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',202,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_155_2025',202,pages([26])).
contract_provenance('c155_2025_main_00202','doc_ocs_155_2025',paragraphs([202])).
contract_provenance_page('c155_2025_main_00202','doc_ocs_155_2025',pages([26])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00203','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c155_2025_main_00203','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',203,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_155_2025',203,pages([27])).
contract_provenance('c155_2025_main_00203','doc_ocs_155_2025',paragraphs([203])).
contract_provenance_page('c155_2025_main_00203','doc_ocs_155_2025',pages([27])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00204','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c155_2025_main_00204','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',204,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_155_2025',204,pages([27])).
contract_provenance('c155_2025_main_00204','doc_ocs_155_2025',paragraphs([204])).
contract_provenance_page('c155_2025_main_00204','doc_ocs_155_2025',pages([27])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00205','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c155_2025_main_00205','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',205,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_155_2025',205,pages([27])).
contract_provenance('c155_2025_main_00205','doc_ocs_155_2025',paragraphs([205])).
contract_provenance_page('c155_2025_main_00205','doc_ocs_155_2025',pages([27])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00206','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c155_2025_main_00206','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',206,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_155_2025',206,pages([27])).
contract_provenance('c155_2025_main_00206','doc_ocs_155_2025',paragraphs([206])).
contract_provenance_page('c155_2025_main_00206','doc_ocs_155_2025',pages([27])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00207','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c155_2025_main_00207','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',207,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_155_2025',207,pages([27])).
contract_provenance('c155_2025_main_00207','doc_ocs_155_2025',paragraphs([207])).
contract_provenance_page('c155_2025_main_00207','doc_ocs_155_2025',pages([27])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00208','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c155_2025_main_00208','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',208,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_155_2025',208,pages([27])).
contract_provenance('c155_2025_main_00208','doc_ocs_155_2025',paragraphs([208])).
contract_provenance_page('c155_2025_main_00208','doc_ocs_155_2025',pages([27])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00209','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c155_2025_main_00209','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',209,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_155_2025',209,pages([27])).
contract_provenance('c155_2025_main_00209','doc_ocs_155_2025',paragraphs([209])).
contract_provenance_page('c155_2025_main_00209','doc_ocs_155_2025',pages([27])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00210','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c155_2025_main_00210','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',210,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_155_2025',210,pages([28])).
contract_provenance('c155_2025_main_00210','doc_ocs_155_2025',paragraphs([210])).
contract_provenance_page('c155_2025_main_00210','doc_ocs_155_2025',pages([28])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00211','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c155_2025_main_00211','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',211,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_155_2025',211,pages([28])).
contract_provenance('c155_2025_main_00211','doc_ocs_155_2025',paragraphs([211])).
contract_provenance_page('c155_2025_main_00211','doc_ocs_155_2025',pages([28])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00212','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ ABOUTNET INFORMÁTICA LTDA').
clause_of('c155_2025_main_00212','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',212,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ ABOUTNET INFORMÁTICA LTDA').
contract_source_location('doc_ocs_155_2025',212,pages([28])).
contract_provenance('c155_2025_main_00212','doc_ocs_155_2025',paragraphs([212])).
contract_provenance_page('c155_2025_main_00212','doc_ocs_155_2025',pages([28])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00213','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
clause_of('c155_2025_main_00213','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',213,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
contract_source_location('doc_ocs_155_2025',213,pages([28])).
contract_provenance('c155_2025_main_00213','doc_ocs_155_2025',paragraphs([213])).
contract_provenance_page('c155_2025_main_00213','doc_ocs_155_2025',pages([28])).
contract_clause('contrato_ocs_155_2025','c155_2025_main_00214','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','__________________________________ __________________________________').
clause_of('c155_2025_main_00214','contrato_ocs_155_2025').
contract_source_unit('doc_ocs_155_2025',214,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','__________________________________ __________________________________').
contract_source_location('doc_ocs_155_2025',214,pages([28])).
contract_provenance('c155_2025_main_00214','doc_ocs_155_2025',paragraphs([214])).
contract_provenance_page('c155_2025_main_00214','doc_ocs_155_2025',pages([28])).
contract_clause('contrato_ocs_155_2025','c155_2025_et_00001','Preambulo','ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c155_2025_et_00001','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',1,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_155_2025',1,'pagina_29').
et_source_location('et_ocs_155_2025',1,pages([29])).
et_specification('et_ocs_155_2025',1,'secure_web_gateway_subscription_and_support','documented_item','ANEXO I – TERMO DE REFERÊNCIA').
et_provenance('c155_2025_et_00001','et_ocs_155_2025',paragraphs([1])).
et_provenance_page('c155_2025_et_00001','et_ocs_155_2025',pages([29])).
et_clause_scope('c155_2025_et_00001','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00002','ET 1','1. OBJETO').
clause_of('c155_2025_et_00002','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',2,'1. OBJETO').
et_source_item('et_ocs_155_2025',2,'1').
et_source_location('et_ocs_155_2025',2,pages([29])).
et_specification('et_ocs_155_2025',2,'secure_web_gateway_subscription_and_support','documented_item','1. OBJETO').
et_provenance('c155_2025_et_00002','et_ocs_155_2025',paragraphs([2])).
et_provenance_page('c155_2025_et_00002','et_ocs_155_2025',pages([29])).
et_clause_scope('c155_2025_et_00002','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00003','ET 1.1','1.1. O objeto consiste na celebração de contrato com vistas à contratação de subscrições da solução de Secure Web Gateway (SWG) do fabricante Skyhigh, para 4.302 (quatro mil, trezentos e dois) usuários, pelo período de 36 (trinta e seis) meses com possibilidade de prorrogação até 60 (sessenta) meses, e prestação do serviço de suporte técnico.').
clause_of('c155_2025_et_00003','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',3,'1.1. O objeto consiste na celebração de contrato com vistas à contratação de subscrições da solução de Secure Web Gateway (SWG) do fabricante Skyhigh, para 4.302 (quatro mil, trezentos e dois) usuários, pelo período de 36 (trinta e seis) meses com possibilidade de prorrogação até 60 (sessenta) meses, e prestação do serviço de suporte técnico.').
et_source_item('et_ocs_155_2025',3,'1.1').
et_source_location('et_ocs_155_2025',3,pages([29])).
et_specification('et_ocs_155_2025',3,'secure_web_gateway_subscription_and_support','documented_item','1.1. O objeto consiste na celebração de contrato com vistas à contratação de subscrições da solução de Secure Web Gateway (SWG) do fabricante Skyhigh, para 4.302 (quatro mil, trezentos e dois) usuários, pelo período de 36 (trinta e seis) meses com possibilidade de prorrogação até 60 (sessenta) meses, e prestação do serviço de suporte técnico.').
et_provenance('c155_2025_et_00003','et_ocs_155_2025',paragraphs([3])).
et_provenance_page('c155_2025_et_00003','et_ocs_155_2025',pages([29])).
et_clause_scope('c155_2025_et_00003','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00004','ET 1.1.1','1.1.1. SKUs que compõem a solução: Tabela 1- SKUs dos produtos atuais e os novos SKUs do fabricante SKUs atuais Novos SKUs do fabricante WSGYCM-AA- WSGECE-AA-HI - Skyhigh SWG Software – HI Subscription GAMECE-AA- GAMECE-AA-HI - Skyhigh Gateway Anti-Malware HI').
clause_of('c155_2025_et_00004','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',4,'1.1.1. SKUs que compõem a solução: Tabela 1- SKUs dos produtos atuais e os novos SKUs do fabricante SKUs atuais Novos SKUs do fabricante WSGYCM-AA- WSGECE-AA-HI - Skyhigh SWG Software – HI Subscription GAMECE-AA- GAMECE-AA-HI - Skyhigh Gateway Anti-Malware HI').
et_source_item('et_ocs_155_2025',4,'1.1.1').
et_source_location('et_ocs_155_2025',4,pages([29])).
et_specification('et_ocs_155_2025',4,'secure_web_gateway_subscription_and_support','documented_item','1.1.1. SKUs que compõem a solução: Tabela 1- SKUs dos produtos atuais e os novos SKUs do fabricante SKUs atuais Novos SKUs do fabricante WSGYCM-AA- WSGECE-AA-HI - Skyhigh SWG Software – HI Subscription GAMECE-AA- GAMECE-AA-HI - Skyhigh Gateway Anti-Malware HI').
et_provenance('c155_2025_et_00004','et_ocs_155_2025',paragraphs([4])).
et_provenance_page('c155_2025_et_00004','et_ocs_155_2025',pages([29])).
et_clause_scope('c155_2025_et_00004','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00005','ET 1.1.2','1.1.2. Os SKUs que compõem a ferramenta Skyhigh Secure Web Gateway (SWG) listados na tabela acima serão denominados, doravante, para simplificar, como “solução”.').
clause_of('c155_2025_et_00005','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',5,'1.1.2. Os SKUs que compõem a ferramenta Skyhigh Secure Web Gateway (SWG) listados na tabela acima serão denominados, doravante, para simplificar, como “solução”.').
et_source_item('et_ocs_155_2025',5,'1.1.2').
et_source_location('et_ocs_155_2025',5,pages([29])).
et_specification('et_ocs_155_2025',5,'secure_web_gateway_subscription_and_support','documented_item','1.1.2. Os SKUs que compõem a ferramenta Skyhigh Secure Web Gateway (SWG) listados na tabela acima serão denominados, doravante, para simplificar, como “solução”.').
et_provenance('c155_2025_et_00005','et_ocs_155_2025',paragraphs([5])).
et_provenance_page('c155_2025_et_00005','et_ocs_155_2025',pages([29])).
et_clause_scope('c155_2025_et_00005','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00006','ET 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c155_2025_et_00006','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',6,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_155_2025',6,'2').
et_source_location('et_ocs_155_2025',6,pages([29])).
et_specification('et_ocs_155_2025',6,'secure_web_gateway_subscription_and_support','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_provenance('c155_2025_et_00006','et_ocs_155_2025',paragraphs([6])).
et_provenance_page('c155_2025_et_00006','et_ocs_155_2025',pages([29])).
et_clause_scope('c155_2025_et_00006','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00007','ET 2.1','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 2- Unidades Funcionais Unidades Funcionais A. Rio de Janeiro DC1 EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - CEP: 22783-111 Rio de Janeiro - RJ').
clause_of('c155_2025_et_00007','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',7,'2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 2- Unidades Funcionais Unidades Funcionais A. Rio de Janeiro DC1 EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - CEP: 22783-111 Rio de Janeiro - RJ').
et_source_item('et_ocs_155_2025',7,'2.1').
et_source_location('et_ocs_155_2025',7,pages([29])).
et_specification('et_ocs_155_2025',7,'secure_web_gateway_subscription_and_support','documented_item','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 2- Unidades Funcionais Unidades Funcionais A. Rio de Janeiro DC1 EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Estrada dos Bandeirantes, 10.916 Vargem Pequena - CEP: 22783-111 Rio de Janeiro - RJ').
et_provenance('c155_2025_et_00007','et_ocs_155_2025',paragraphs([7])).
et_provenance_page('c155_2025_et_00007','et_ocs_155_2025',pages([29])).
et_clause_scope('c155_2025_et_00007','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00008','ET 2.1','C. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo - SP D. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília - DF D. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife - PE').
clause_of('c155_2025_et_00008','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',8,'C. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo - SP D. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília - DF D. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife - PE').
et_source_item('et_ocs_155_2025',8,'pagina_30').
et_source_location('et_ocs_155_2025',8,pages([30])).
et_specification('et_ocs_155_2025',8,'secure_web_gateway_subscription_and_support','documented_item','C. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo - SP D. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília - DF D. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife - PE').
et_provenance('c155_2025_et_00008','et_ocs_155_2025',paragraphs([8])).
et_provenance_page('c155_2025_et_00008','et_ocs_155_2025',pages([30])).
et_clause_scope('c155_2025_et_00008','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00009','ET 2.2','2.2. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas Unidades Funcionais dentro do mesmo município sem prejuízo ao serviço de suporte técnico, entregas, instalação ou garantia prestados pela CONTRATADA.').
clause_of('c155_2025_et_00009','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',9,'2.2. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas Unidades Funcionais dentro do mesmo município sem prejuízo ao serviço de suporte técnico, entregas, instalação ou garantia prestados pela CONTRATADA.').
et_source_item('et_ocs_155_2025',9,'2.2').
et_source_location('et_ocs_155_2025',9,pages([30])).
et_specification('et_ocs_155_2025',9,'secure_web_gateway_subscription_and_support','documented_item','2.2. Durante a vigência do CONTRATO o BNDES poderá trocar de endereço de suas Unidades Funcionais dentro do mesmo município sem prejuízo ao serviço de suporte técnico, entregas, instalação ou garantia prestados pela CONTRATADA.').
et_provenance('c155_2025_et_00009','et_ocs_155_2025',paragraphs([9])).
et_provenance_page('c155_2025_et_00009','et_ocs_155_2025',pages([30])).
et_clause_scope('c155_2025_et_00009','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00010','ET 3','3. ESPECIFICAÇÕES TÉCNICAS').
clause_of('c155_2025_et_00010','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',10,'3. ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_155_2025',10,'3').
et_source_location('et_ocs_155_2025',10,pages([30])).
et_specification('et_ocs_155_2025',10,'secure_web_gateway_subscription_and_support','documented_item','3. ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c155_2025_et_00010','et_ocs_155_2025',paragraphs([10])).
et_provenance_page('c155_2025_et_00010','et_ocs_155_2025',pages([30])).
et_clause_scope('c155_2025_et_00010','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00011','ET 3.1','3.1. O BNDES possui 3 (três) ambientes com a solução Skyhigh Secure Web Gateway instalada, conforme pode ser visto na Tabela 3- Ambientes Web Gateway Tabela 3- Ambientes Web Gateway: Tabela 3- Ambientes Web Gateway Quantidade de vCPUs Memória GB Ambientes máquinas virtuais Teste - TST 3 4 24 Produção - PRD 4 12 64 Rede Wifi - PRD Wi-Fi 2 4 4').
clause_of('c155_2025_et_00011','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',11,'3.1. O BNDES possui 3 (três) ambientes com a solução Skyhigh Secure Web Gateway instalada, conforme pode ser visto na Tabela 3- Ambientes Web Gateway Tabela 3- Ambientes Web Gateway: Tabela 3- Ambientes Web Gateway Quantidade de vCPUs Memória GB Ambientes máquinas virtuais Teste - TST 3 4 24 Produção - PRD 4 12 64 Rede Wifi - PRD Wi-Fi 2 4 4').
et_source_item('et_ocs_155_2025',11,'3.1').
et_source_location('et_ocs_155_2025',11,pages([30])).
et_specification('et_ocs_155_2025',11,'secure_web_gateway_subscription_and_support','documented_item','3.1. O BNDES possui 3 (três) ambientes com a solução Skyhigh Secure Web Gateway instalada, conforme pode ser visto na Tabela 3- Ambientes Web Gateway Tabela 3- Ambientes Web Gateway: Tabela 3- Ambientes Web Gateway Quantidade de vCPUs Memória GB Ambientes máquinas virtuais Teste - TST 3 4 24 Produção - PRD 4 12 64 Rede Wifi - PRD Wi-Fi 2 4 4').
et_provenance('c155_2025_et_00011','et_ocs_155_2025',paragraphs([11])).
et_provenance_page('c155_2025_et_00011','et_ocs_155_2025',pages([30])).
et_clause_scope('c155_2025_et_00011','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00012','ET 3.1.1','3.1.1. Os ambientes estão configurados como cluster ativo-ativo na versão 12.2.x.').
clause_of('c155_2025_et_00012','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',12,'3.1.1. Os ambientes estão configurados como cluster ativo-ativo na versão 12.2.x.').
et_source_item('et_ocs_155_2025',12,'3.1.1').
et_source_location('et_ocs_155_2025',12,pages([30])).
et_specification('et_ocs_155_2025',12,'secure_web_gateway_subscription_and_support','documented_item','3.1.1. Os ambientes estão configurados como cluster ativo-ativo na versão 12.2.x.').
et_provenance('c155_2025_et_00012','et_ocs_155_2025',paragraphs([12])).
et_provenance_page('c155_2025_et_00012','et_ocs_155_2025',pages([30])).
et_clause_scope('c155_2025_et_00012','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00013','ET 3.1.2','3.1.2. A autenticação do ambiente PRD Wi-Fi é configurada como proxy transparente e os demais possuem autenticação integrada com o Microsoft Active Directory.').
clause_of('c155_2025_et_00013','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',13,'3.1.2. A autenticação do ambiente PRD Wi-Fi é configurada como proxy transparente e os demais possuem autenticação integrada com o Microsoft Active Directory.').
et_source_item('et_ocs_155_2025',13,'3.1.2').
et_source_location('et_ocs_155_2025',13,pages([30])).
et_specification('et_ocs_155_2025',13,'secure_web_gateway_subscription_and_support','documented_item','3.1.2. A autenticação do ambiente PRD Wi-Fi é configurada como proxy transparente e os demais possuem autenticação integrada com o Microsoft Active Directory.').
et_provenance('c155_2025_et_00013','et_ocs_155_2025',paragraphs([13])).
et_provenance_page('c155_2025_et_00013','et_ocs_155_2025',pages([30])).
et_clause_scope('c155_2025_et_00013','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00014','ET 3.2','3.2. É facultado ao BNDES adicionar novos clusters de SWG, como por exemplo, nas suas Unidades Funcionais.').
clause_of('c155_2025_et_00014','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',14,'3.2. É facultado ao BNDES adicionar novos clusters de SWG, como por exemplo, nas suas Unidades Funcionais.').
et_source_item('et_ocs_155_2025',14,'3.2').
et_source_location('et_ocs_155_2025',14,pages([30])).
et_specification('et_ocs_155_2025',14,'secure_web_gateway_subscription_and_support','documented_item','3.2. É facultado ao BNDES adicionar novos clusters de SWG, como por exemplo, nas suas Unidades Funcionais.').
et_provenance('c155_2025_et_00014','et_ocs_155_2025',paragraphs([14])).
et_provenance_page('c155_2025_et_00014','et_ocs_155_2025',pages([30])).
et_clause_scope('c155_2025_et_00014','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00015','ET 3.3','3.3. O BNDES possui duas máquinas virtuais ePolicy Orchestrator 5.10 que fazem parte da solução Skyhigh e devem ser cobertos pelo serviço de suporte técnico.').
clause_of('c155_2025_et_00015','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',15,'3.3. O BNDES possui duas máquinas virtuais ePolicy Orchestrator 5.10 que fazem parte da solução Skyhigh e devem ser cobertos pelo serviço de suporte técnico.').
et_source_item('et_ocs_155_2025',15,'3.3').
et_source_location('et_ocs_155_2025',15,pages([31])).
et_specification('et_ocs_155_2025',15,'secure_web_gateway_subscription_and_support','documented_item','3.3. O BNDES possui duas máquinas virtuais ePolicy Orchestrator 5.10 que fazem parte da solução Skyhigh e devem ser cobertos pelo serviço de suporte técnico.').
et_provenance('c155_2025_et_00015','et_ocs_155_2025',paragraphs([15])).
et_provenance_page('c155_2025_et_00015','et_ocs_155_2025',pages([31])).
et_clause_scope('c155_2025_et_00015','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00016','ET 3.4','3.4. Os SKUs que constam no cadastro do fabricante para a conta do BNDES e os novos SKUs, que são objetos dessa contratação de subscrição para atualização e suporte técnico, estão listados no item 1.1.1. e foram validados pelo fabricante.').
clause_of('c155_2025_et_00016','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',16,'3.4. Os SKUs que constam no cadastro do fabricante para a conta do BNDES e os novos SKUs, que são objetos dessa contratação de subscrição para atualização e suporte técnico, estão listados no item 1.1.1. e foram validados pelo fabricante.').
et_source_item('et_ocs_155_2025',16,'3.4').
et_source_location('et_ocs_155_2025',16,pages([31])).
et_specification('et_ocs_155_2025',16,'secure_web_gateway_subscription_and_support','documented_item','3.4. Os SKUs que constam no cadastro do fabricante para a conta do BNDES e os novos SKUs, que são objetos dessa contratação de subscrição para atualização e suporte técnico, estão listados no item 1.1.1. e foram validados pelo fabricante.').
et_provenance('c155_2025_et_00016','et_ocs_155_2025',paragraphs([16])).
et_provenance_page('c155_2025_et_00016','et_ocs_155_2025',pages([31])).
et_clause_scope('c155_2025_et_00016','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00017','ET 3.5','3.5. Subscrições da solução e Suporte técnico').
clause_of('c155_2025_et_00017','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',17,'3.5. Subscrições da solução e Suporte técnico').
et_source_item('et_ocs_155_2025',17,'3.5').
et_source_location('et_ocs_155_2025',17,pages([31])).
et_specification('et_ocs_155_2025',17,'secure_web_gateway_subscription_and_support','documented_item','3.5. Subscrições da solução e Suporte técnico').
et_provenance('c155_2025_et_00017','et_ocs_155_2025',paragraphs([17])).
et_provenance_page('c155_2025_et_00017','et_ocs_155_2025',pages([31])).
et_clause_scope('c155_2025_et_00017','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00018','ET 3.5.1','3.5.1. As subscrições da solução Skyhigh contemplam o direito de uso do software e suas funcionalidades, atualizações, novas versões e o suporte técnico do fabricante de todos os softwares fornecidos em atendimento ao objeto e deverão iniciar-se a partir do registro das subscrições no site do fabricante em nome do BNDES, devendo permanecer ativas por um período de 12 (doze) meses corridos, contados a partir desta data. As subscrições deverão ser renovadas pela Contratada anualmente no site do fabricante.').
clause_of('c155_2025_et_00018','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',18,'3.5.1. As subscrições da solução Skyhigh contemplam o direito de uso do software e suas funcionalidades, atualizações, novas versões e o suporte técnico do fabricante de todos os softwares fornecidos em atendimento ao objeto e deverão iniciar-se a partir do registro das subscrições no site do fabricante em nome do BNDES, devendo permanecer ativas por um período de 12 (doze) meses corridos, contados a partir desta data. As subscrições deverão ser renovadas pela Contratada anualmente no site do fabricante.').
et_source_item('et_ocs_155_2025',18,'3.5.1').
et_source_location('et_ocs_155_2025',18,pages([31])).
et_specification('et_ocs_155_2025',18,'secure_web_gateway_subscription_and_support','documented_item','3.5.1. As subscrições da solução Skyhigh contemplam o direito de uso do software e suas funcionalidades, atualizações, novas versões e o suporte técnico do fabricante de todos os softwares fornecidos em atendimento ao objeto e deverão iniciar-se a partir do registro das subscrições no site do fabricante em nome do BNDES, devendo permanecer ativas por um período de 12 (doze) meses corridos, contados a partir desta data. As subscrições deverão ser renovadas pela Contratada anualmente no site do fabricante.').
et_provenance('c155_2025_et_00018','et_ocs_155_2025',paragraphs([18])).
et_provenance_page('c155_2025_et_00018','et_ocs_155_2025',pages([31])).
et_clause_scope('c155_2025_et_00018','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00019','ET 3.5.2','3.5.2. Durante a vigência das subscrições, deve ser garantido ao BNDES, sem ônus adicionais, o acesso direto ao sítio do fabricante para que o BNDES possa acessar a base de conhecimento do suporte e abrir/acompanhar chamados de suporte técnico junto ao fabricante.').
clause_of('c155_2025_et_00019','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',19,'3.5.2. Durante a vigência das subscrições, deve ser garantido ao BNDES, sem ônus adicionais, o acesso direto ao sítio do fabricante para que o BNDES possa acessar a base de conhecimento do suporte e abrir/acompanhar chamados de suporte técnico junto ao fabricante.').
et_source_item('et_ocs_155_2025',19,'3.5.2').
et_source_location('et_ocs_155_2025',19,pages([31])).
et_specification('et_ocs_155_2025',19,'secure_web_gateway_subscription_and_support','documented_item','3.5.2. Durante a vigência das subscrições, deve ser garantido ao BNDES, sem ônus adicionais, o acesso direto ao sítio do fabricante para que o BNDES possa acessar a base de conhecimento do suporte e abrir/acompanhar chamados de suporte técnico junto ao fabricante.').
et_provenance('c155_2025_et_00019','et_ocs_155_2025',paragraphs([19])).
et_provenance_page('c155_2025_et_00019','et_ocs_155_2025',pages([31])).
et_clause_scope('c155_2025_et_00019','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00020','ET 3.5.3','3.5.3. Além do serviço de suporte técnico do fabricante, a CONTRATADA deverá prestar serviço de suporte técnico remoto, sempre que necessário, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, podendo, a critério do BNDES, o atendimento ser prestado eventualmente nas instalações do BNDES (on-site).').
clause_of('c155_2025_et_00020','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',20,'3.5.3. Além do serviço de suporte técnico do fabricante, a CONTRATADA deverá prestar serviço de suporte técnico remoto, sempre que necessário, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, podendo, a critério do BNDES, o atendimento ser prestado eventualmente nas instalações do BNDES (on-site).').
et_source_item('et_ocs_155_2025',20,'3.5.3').
et_source_location('et_ocs_155_2025',20,pages([31])).
et_specification('et_ocs_155_2025',20,'secure_web_gateway_subscription_and_support','documented_item','3.5.3. Além do serviço de suporte técnico do fabricante, a CONTRATADA deverá prestar serviço de suporte técnico remoto, sempre que necessário, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, podendo, a critério do BNDES, o atendimento ser prestado eventualmente nas instalações do BNDES (on-site).').
et_provenance('c155_2025_et_00020','et_ocs_155_2025',paragraphs([20])).
et_provenance_page('c155_2025_et_00020','et_ocs_155_2025',pages([31])).
et_clause_scope('c155_2025_et_00020','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00021','ET 3.5.4','3.5.4. O serviço de suporte técnico englobará as seguintes atividades, cuja classificação e prazos de SLA serão definidos dentre os abaixo, a critério do BNDES, no momento da abertura dos chamados, sem ônus adicionais para o BNDES:').
clause_of('c155_2025_et_00021','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',21,'3.5.4. O serviço de suporte técnico englobará as seguintes atividades, cuja classificação e prazos de SLA serão definidos dentre os abaixo, a critério do BNDES, no momento da abertura dos chamados, sem ônus adicionais para o BNDES:').
et_source_item('et_ocs_155_2025',21,'3.5.4').
et_source_location('et_ocs_155_2025',21,pages([31])).
et_specification('et_ocs_155_2025',21,'secure_web_gateway_subscription_and_support','documented_item','3.5.4. O serviço de suporte técnico englobará as seguintes atividades, cuja classificação e prazos de SLA serão definidos dentre os abaixo, a critério do BNDES, no momento da abertura dos chamados, sem ônus adicionais para o BNDES:').
et_provenance('c155_2025_et_00021','et_ocs_155_2025',paragraphs([21])).
et_provenance_page('c155_2025_et_00021','et_ocs_155_2025',pages([31])).
et_clause_scope('c155_2025_et_00021','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00022','ET 3.5.4.1','3.5.4.1. Severidade 1 - Manutenção corretiva urgente da solução, com tempo de início de atendimento de até 2 (duas) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail;').
clause_of('c155_2025_et_00022','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',22,'3.5.4.1. Severidade 1 - Manutenção corretiva urgente da solução, com tempo de início de atendimento de até 2 (duas) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail;').
et_source_item('et_ocs_155_2025',22,'3.5.4.1').
et_source_location('et_ocs_155_2025',22,pages([31])).
et_specification('et_ocs_155_2025',22,'secure_web_gateway_subscription_and_support','documented_item','3.5.4.1. Severidade 1 - Manutenção corretiva urgente da solução, com tempo de início de atendimento de até 2 (duas) horas corridas após a requisição formal do BNDES, por meio de telefone ou e-mail;').
et_provenance('c155_2025_et_00022','et_ocs_155_2025',paragraphs([22])).
et_provenance_page('c155_2025_et_00022','et_ocs_155_2025',pages([31])).
et_clause_scope('c155_2025_et_00022','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00023','ET 3.5.4.2','3.5.4.2. Severidade 2 - Manutenção corretiva normal da solução, com tempo de início de atendimento de até 4 (quatro) horas corridas após a requisição formal do BNDES ou acionamento automático (call-home), por meio de telefone ou e-mail;').
clause_of('c155_2025_et_00023','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',23,'3.5.4.2. Severidade 2 - Manutenção corretiva normal da solução, com tempo de início de atendimento de até 4 (quatro) horas corridas após a requisição formal do BNDES ou acionamento automático (call-home), por meio de telefone ou e-mail;').
et_source_item('et_ocs_155_2025',23,'3.5.4.2').
et_source_location('et_ocs_155_2025',23,pages([31])).
et_specification('et_ocs_155_2025',23,'secure_web_gateway_subscription_and_support','documented_item','3.5.4.2. Severidade 2 - Manutenção corretiva normal da solução, com tempo de início de atendimento de até 4 (quatro) horas corridas após a requisição formal do BNDES ou acionamento automático (call-home), por meio de telefone ou e-mail;').
et_provenance('c155_2025_et_00023','et_ocs_155_2025',paragraphs([23])).
et_provenance_page('c155_2025_et_00023','et_ocs_155_2025',pages([31])).
et_clause_scope('c155_2025_et_00023','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00024','ET 3.5.4.3','3.5.4.3. Severidade 3 - Atendimento, para a resolução de problemas de operação e configuração da solução, com tempo de início de atendimento de até 1 (um) dia útil após a requisição formal do BNDES, por meio de telefone ou e-mail;').
clause_of('c155_2025_et_00024','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',24,'3.5.4.3. Severidade 3 - Atendimento, para a resolução de problemas de operação e configuração da solução, com tempo de início de atendimento de até 1 (um) dia útil após a requisição formal do BNDES, por meio de telefone ou e-mail;').
et_source_item('et_ocs_155_2025',24,'3.5.4.3').
et_source_location('et_ocs_155_2025',24,pages([31])).
et_specification('et_ocs_155_2025',24,'secure_web_gateway_subscription_and_support','documented_item','3.5.4.3. Severidade 3 - Atendimento, para a resolução de problemas de operação e configuração da solução, com tempo de início de atendimento de até 1 (um) dia útil após a requisição formal do BNDES, por meio de telefone ou e-mail;').
et_provenance('c155_2025_et_00024','et_ocs_155_2025',paragraphs([24])).
et_provenance_page('c155_2025_et_00024','et_ocs_155_2025',pages([31])).
et_clause_scope('c155_2025_et_00024','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00025','ET 3.5.4.4','3.5.4.4. Severidade 4 - Manutenção preventiva da solução, com tempo de início de atendimento de até 2 (dois) dias úteis após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
clause_of('c155_2025_et_00025','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',25,'3.5.4.4. Severidade 4 - Manutenção preventiva da solução, com tempo de início de atendimento de até 2 (dois) dias úteis após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
et_source_item('et_ocs_155_2025',25,'3.5.4.4').
et_source_location('et_ocs_155_2025',25,pages([31])).
et_specification('et_ocs_155_2025',25,'secure_web_gateway_subscription_and_support','documented_item','3.5.4.4. Severidade 4 - Manutenção preventiva da solução, com tempo de início de atendimento de até 2 (dois) dias úteis após a comunicação formal do BNDES, por meio de telefone ou e-mail;').
et_provenance('c155_2025_et_00025','et_ocs_155_2025',paragraphs([25])).
et_provenance_page('c155_2025_et_00025','et_ocs_155_2025',pages([31])).
et_clause_scope('c155_2025_et_00025','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00026','ET 3.5.4.4.1','3.5.4.4.1. Considera-se manutenção preventiva as atualizações de versões dos softwares que compõem a Solução;').
clause_of('c155_2025_et_00026','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',26,'3.5.4.4.1. Considera-se manutenção preventiva as atualizações de versões dos softwares que compõem a Solução;').
et_source_item('et_ocs_155_2025',26,'3.5.4.4.1').
et_source_location('et_ocs_155_2025',26,pages([32])).
et_specification('et_ocs_155_2025',26,'secure_web_gateway_subscription_and_support','documented_item','3.5.4.4.1. Considera-se manutenção preventiva as atualizações de versões dos softwares que compõem a Solução;').
et_provenance('c155_2025_et_00026','et_ocs_155_2025',paragraphs([26])).
et_provenance_page('c155_2025_et_00026','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_et_00026','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00027','ET 3.5.4.4.2','3.5.4.4.2. A CONTRATADA deverá orientar e acompanhar as atualizações da solução, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, conforme item 3.5.2.').
clause_of('c155_2025_et_00027','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',27,'3.5.4.4.2. A CONTRATADA deverá orientar e acompanhar as atualizações da solução, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, conforme item 3.5.2.').
et_source_item('et_ocs_155_2025',27,'3.5.4.4.2').
et_source_location('et_ocs_155_2025',27,pages([32])).
et_specification('et_ocs_155_2025',27,'secure_web_gateway_subscription_and_support','documented_item','3.5.4.4.2. A CONTRATADA deverá orientar e acompanhar as atualizações da solução, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, conforme item 3.5.2.').
et_provenance('c155_2025_et_00027','et_ocs_155_2025',paragraphs([27])).
et_provenance_page('c155_2025_et_00027','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_et_00027','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00028','ET 3.5.5','3.5.5. Dúvidas e esclarecimentos menores sobre a solução serão categorizadas como Severidade 4;Tabela 4- Tempos de atendimento acordados (SLA)').
clause_of('c155_2025_et_00028','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',28,'3.5.5. Dúvidas e esclarecimentos menores sobre a solução serão categorizadas como Severidade 4;Tabela 4- Tempos de atendimento acordados (SLA)').
et_source_item('et_ocs_155_2025',28,'3.5.5').
et_source_location('et_ocs_155_2025',28,pages([32])).
et_specification('et_ocs_155_2025',28,'secure_web_gateway_subscription_and_support','documented_item','3.5.5. Dúvidas e esclarecimentos menores sobre a solução serão categorizadas como Severidade 4;Tabela 4- Tempos de atendimento acordados (SLA)').
et_provenance('c155_2025_et_00028','et_ocs_155_2025',paragraphs([28])).
et_provenance_page('c155_2025_et_00028','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_et_00028','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00029','ET 3.5.6','3.5.6. A Tabela 4- Tempos de atendimento acordados (SLA) sumariza os tempos de atendimento. Tabela 4- Tempos de atendimento acordados (SLA) Severidade Início de atendimento 1 Até 2 (duas) horas corridas 2 Até 4 (quatro) horas corridas 3 Até 1 (um) dia útil 4 Até 2 (dois) dias úteis').
clause_of('c155_2025_et_00029','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',29,'3.5.6. A Tabela 4- Tempos de atendimento acordados (SLA) sumariza os tempos de atendimento. Tabela 4- Tempos de atendimento acordados (SLA) Severidade Início de atendimento 1 Até 2 (duas) horas corridas 2 Até 4 (quatro) horas corridas 3 Até 1 (um) dia útil 4 Até 2 (dois) dias úteis').
et_source_item('et_ocs_155_2025',29,'3.5.6').
et_source_location('et_ocs_155_2025',29,pages([32])).
et_specification('et_ocs_155_2025',29,'secure_web_gateway_subscription_and_support','documented_item','3.5.6. A Tabela 4- Tempos de atendimento acordados (SLA) sumariza os tempos de atendimento. Tabela 4- Tempos de atendimento acordados (SLA) Severidade Início de atendimento 1 Até 2 (duas) horas corridas 2 Até 4 (quatro) horas corridas 3 Até 1 (um) dia útil 4 Até 2 (dois) dias úteis').
et_provenance('c155_2025_et_00029','et_ocs_155_2025',paragraphs([29])).
et_provenance_page('c155_2025_et_00029','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_et_00029','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00030','ET 3.5.7','3.5.7. Considerar-se-á como tempo de início de atendimento o período compreendido entre o envio da requisição formal do BNDES através de telefone ou e-mail e o contato do técnico da Contratada com a equipe técnica do BNDES.').
clause_of('c155_2025_et_00030','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',30,'3.5.7. Considerar-se-á como tempo de início de atendimento o período compreendido entre o envio da requisição formal do BNDES através de telefone ou e-mail e o contato do técnico da Contratada com a equipe técnica do BNDES.').
et_source_item('et_ocs_155_2025',30,'3.5.7').
et_source_location('et_ocs_155_2025',30,pages([32])).
et_specification('et_ocs_155_2025',30,'secure_web_gateway_subscription_and_support','documented_item','3.5.7. Considerar-se-á como tempo de início de atendimento o período compreendido entre o envio da requisição formal do BNDES através de telefone ou e-mail e o contato do técnico da Contratada com a equipe técnica do BNDES.').
et_provenance('c155_2025_et_00030','et_ocs_155_2025',paragraphs([30])).
et_provenance_page('c155_2025_et_00030','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_et_00030','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00031','ET 3.5.8','3.5.8. Ao final de cada mês, a CONTRATADA deverá emitir um relatório contendo, no mínimo:').
clause_of('c155_2025_et_00031','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',31,'3.5.8. Ao final de cada mês, a CONTRATADA deverá emitir um relatório contendo, no mínimo:').
et_source_item('et_ocs_155_2025',31,'3.5.8').
et_source_location('et_ocs_155_2025',31,pages([32])).
et_specification('et_ocs_155_2025',31,'secure_web_gateway_subscription_and_support','documented_item','3.5.8. Ao final de cada mês, a CONTRATADA deverá emitir um relatório contendo, no mínimo:').
et_provenance('c155_2025_et_00031','et_ocs_155_2025',paragraphs([31])).
et_provenance_page('c155_2025_et_00031','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_et_00031','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00032','ET 3.5.8.1','3.5.8.1. Número do chamado;').
clause_of('c155_2025_et_00032','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',32,'3.5.8.1. Número do chamado;').
et_source_item('et_ocs_155_2025',32,'3.5.8.1').
et_source_location('et_ocs_155_2025',32,pages([32])).
et_specification('et_ocs_155_2025',32,'secure_web_gateway_subscription_and_support','documented_item','3.5.8.1. Número do chamado;').
et_provenance('c155_2025_et_00032','et_ocs_155_2025',paragraphs([32])).
et_provenance_page('c155_2025_et_00032','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_et_00032','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00033','ET 3.5.8.2','3.5.8.2. Data e hora da abertura do chamado;').
clause_of('c155_2025_et_00033','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',33,'3.5.8.2. Data e hora da abertura do chamado;').
et_source_item('et_ocs_155_2025',33,'3.5.8.2').
et_source_location('et_ocs_155_2025',33,pages([32])).
et_specification('et_ocs_155_2025',33,'secure_web_gateway_subscription_and_support','documented_item','3.5.8.2. Data e hora da abertura do chamado;').
et_provenance('c155_2025_et_00033','et_ocs_155_2025',paragraphs([33])).
et_provenance_page('c155_2025_et_00033','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_et_00033','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00034','ET 3.5.8.3','3.5.8.3. Data e hora do início e do término do atendimento;').
clause_of('c155_2025_et_00034','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',34,'3.5.8.3. Data e hora do início e do término do atendimento;').
et_source_item('et_ocs_155_2025',34,'3.5.8.3').
et_source_location('et_ocs_155_2025',34,pages([32])).
et_specification('et_ocs_155_2025',34,'secure_web_gateway_subscription_and_support','documented_item','3.5.8.3. Data e hora do início e do término do atendimento;').
et_provenance('c155_2025_et_00034','et_ocs_155_2025',paragraphs([34])).
et_provenance_page('c155_2025_et_00034','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_et_00034','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00035','ET 3.5.8.4','3.5.8.4. Descrição do atendimento prestado com detalhamento do incidente e das Providências adotadas.').
clause_of('c155_2025_et_00035','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',35,'3.5.8.4. Descrição do atendimento prestado com detalhamento do incidente e das Providências adotadas.').
et_source_item('et_ocs_155_2025',35,'3.5.8.4').
et_source_location('et_ocs_155_2025',35,pages([32])).
et_specification('et_ocs_155_2025',35,'secure_web_gateway_subscription_and_support','documented_item','3.5.8.4. Descrição do atendimento prestado com detalhamento do incidente e das Providências adotadas.').
et_provenance('c155_2025_et_00035','et_ocs_155_2025',paragraphs([35])).
et_provenance_page('c155_2025_et_00035','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_et_00035','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00036','ET 3.5.9','3.5.9. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento das solicitações de suporte técnico abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
clause_of('c155_2025_et_00036','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',36,'3.5.9. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento das solicitações de suporte técnico abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
et_source_item('et_ocs_155_2025',36,'3.5.9').
et_source_location('et_ocs_155_2025',36,pages([32])).
et_specification('et_ocs_155_2025',36,'secure_web_gateway_subscription_and_support','documented_item','3.5.9. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento das solicitações de suporte técnico abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
et_provenance('c155_2025_et_00036','et_ocs_155_2025',paragraphs([36])).
et_provenance_page('c155_2025_et_00036','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_et_00036','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00037','ET 3.5.10','3.5.10. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
clause_of('c155_2025_et_00037','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',37,'3.5.10. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
et_source_item('et_ocs_155_2025',37,'3.5.10').
et_source_location('et_ocs_155_2025',37,pages([32])).
et_specification('et_ocs_155_2025',37,'secure_web_gateway_subscription_and_support','documented_item','3.5.10. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
et_provenance('c155_2025_et_00037','et_ocs_155_2025',paragraphs([37])).
et_provenance_page('c155_2025_et_00037','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_et_00037','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00038','ET 3.5.11','3.5.11. Caso seja necessária a presença de um técnico do fabricante da solução ou de seu representante autorizado nas dependências do BNDES, a CONTRATADA deverá avisar o BNDES com antecedência mínima de 2 (duas) horas.').
clause_of('c155_2025_et_00038','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',38,'3.5.11. Caso seja necessária a presença de um técnico do fabricante da solução ou de seu representante autorizado nas dependências do BNDES, a CONTRATADA deverá avisar o BNDES com antecedência mínima de 2 (duas) horas.').
et_source_item('et_ocs_155_2025',38,'3.5.11').
et_source_location('et_ocs_155_2025',38,pages([32])).
et_specification('et_ocs_155_2025',38,'secure_web_gateway_subscription_and_support','documented_item','3.5.11. Caso seja necessária a presença de um técnico do fabricante da solução ou de seu representante autorizado nas dependências do BNDES, a CONTRATADA deverá avisar o BNDES com antecedência mínima de 2 (duas) horas.').
et_provenance('c155_2025_et_00038','et_ocs_155_2025',paragraphs([38])).
et_provenance_page('c155_2025_et_00038','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_et_00038','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00039','ET 4','4. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
clause_of('c155_2025_et_00039','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',39,'4. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_155_2025',39,'4').
et_source_location('et_ocs_155_2025',39,pages([33])).
et_specification('et_ocs_155_2025',39,'secure_web_gateway_subscription_and_support','documented_item','4. ACORDO DE NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_provenance('c155_2025_et_00039','et_ocs_155_2025',paragraphs([39])).
et_provenance_page('c155_2025_et_00039','et_ocs_155_2025',pages([33])).
et_clause_scope('c155_2025_et_00039','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00040','ET 4.1','4.1. Os ajustes de pagamento estabelecidos neste item serão comunicados pelo BNDES à CONTRATADA juntamente com o(s) respectivo(s) Termo(s) de Recebimento da Solução e/ou dos Serviços.').
clause_of('c155_2025_et_00040','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',40,'4.1. Os ajustes de pagamento estabelecidos neste item serão comunicados pelo BNDES à CONTRATADA juntamente com o(s) respectivo(s) Termo(s) de Recebimento da Solução e/ou dos Serviços.').
et_source_item('et_ocs_155_2025',40,'4.1').
et_source_location('et_ocs_155_2025',40,pages([33])).
et_specification('et_ocs_155_2025',40,'secure_web_gateway_subscription_and_support','documented_item','4.1. Os ajustes de pagamento estabelecidos neste item serão comunicados pelo BNDES à CONTRATADA juntamente com o(s) respectivo(s) Termo(s) de Recebimento da Solução e/ou dos Serviços.').
et_provenance('c155_2025_et_00040','et_ocs_155_2025',paragraphs([40])).
et_provenance_page('c155_2025_et_00040','et_ocs_155_2025',pages([33])).
et_clause_scope('c155_2025_et_00040','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00041','ET 4.1.1','4.1.1. Na hipótese do não atendimento dos prazos estabelecidos nos itens 5.1 ou 5.85.8 destas Especificações Técnicas, serão aplicados os seguintes percentuais de ajuste nos pagamentos: Período de Ajuste no pagamento do serviço descumprimento De 1 (um) até 10 (dez) Redução de 0,2% (dois décimos por cento) por dias corridos de atraso dia corrido sobre o valor anual. Superior a 10 (dez) Redução de 2% (dois por cento) do pagamento dias corridos de atraso referente ao valor do serviço referente aos 10 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item').
clause_of('c155_2025_et_00041','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',41,'4.1.1. Na hipótese do não atendimento dos prazos estabelecidos nos itens 5.1 ou 5.85.8 destas Especificações Técnicas, serão aplicados os seguintes percentuais de ajuste nos pagamentos: Período de Ajuste no pagamento do serviço descumprimento De 1 (um) até 10 (dez) Redução de 0,2% (dois décimos por cento) por dias corridos de atraso dia corrido sobre o valor anual. Superior a 10 (dez) Redução de 2% (dois por cento) do pagamento dias corridos de atraso referente ao valor do serviço referente aos 10 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item').
et_source_item('et_ocs_155_2025',41,'4.1.1').
et_source_location('et_ocs_155_2025',41,pages([33])).
et_specification('et_ocs_155_2025',41,'secure_web_gateway_subscription_and_support','documented_item','4.1.1. Na hipótese do não atendimento dos prazos estabelecidos nos itens 5.1 ou 5.85.8 destas Especificações Técnicas, serão aplicados os seguintes percentuais de ajuste nos pagamentos: Período de Ajuste no pagamento do serviço descumprimento De 1 (um) até 10 (dez) Redução de 0,2% (dois décimos por cento) por dias corridos de atraso dia corrido sobre o valor anual. Superior a 10 (dez) Redução de 2% (dois por cento) do pagamento dias corridos de atraso referente ao valor do serviço referente aos 10 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item').
et_provenance('c155_2025_et_00041','et_ocs_155_2025',paragraphs([41])).
et_provenance_page('c155_2025_et_00041','et_ocs_155_2025',pages([33])).
et_clause_scope('c155_2025_et_00041','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00042','ET 11','11.').
clause_of('c155_2025_et_00042','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',42,'11.').
et_source_item('et_ocs_155_2025',42,'11').
et_source_location('et_ocs_155_2025',42,pages([33])).
et_specification('et_ocs_155_2025',42,'secure_web_gateway_subscription_and_support','documented_item','11.').
et_provenance('c155_2025_et_00042','et_ocs_155_2025',paragraphs([42])).
et_provenance_page('c155_2025_et_00042','et_ocs_155_2025',pages([33])).
et_clause_scope('c155_2025_et_00042','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00043','ET 4.1.2','4.1.2. O BNDES avaliará, no momento do pagamento correspondente aos termos de recebimento definitivos, item 5.2, o cumprimento pela CONTRATADA dos níveis de serviço definidos no item 3.5.4 do período do último ano que se passou. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 20% sobre o valor total da fatura, sendo calculados conforme a tabela a seguir: Tabela 5- Resumo do SLA Severidade Tempo início atendimento Ajuste de pagamento Redução de 0,5% do valor 1 Até 2 (duas) horas corridas da fatura anual do serviço por hora corrida de atraso Redução de 0,1% do valor 2 Até 4 (quatro) horas corridas da fatura anual do serviço por hora corrida de atraso Redução de 0,05% do valor 3 Até 1 (um) dia corrido da fatura anual do serviço por hora corrida de atraso').
clause_of('c155_2025_et_00043','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',43,'4.1.2. O BNDES avaliará, no momento do pagamento correspondente aos termos de recebimento definitivos, item 5.2, o cumprimento pela CONTRATADA dos níveis de serviço definidos no item 3.5.4 do período do último ano que se passou. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 20% sobre o valor total da fatura, sendo calculados conforme a tabela a seguir: Tabela 5- Resumo do SLA Severidade Tempo início atendimento Ajuste de pagamento Redução de 0,5% do valor 1 Até 2 (duas) horas corridas da fatura anual do serviço por hora corrida de atraso Redução de 0,1% do valor 2 Até 4 (quatro) horas corridas da fatura anual do serviço por hora corrida de atraso Redução de 0,05% do valor 3 Até 1 (um) dia corrido da fatura anual do serviço por hora corrida de atraso').
et_source_item('et_ocs_155_2025',43,'4.1.2').
et_source_location('et_ocs_155_2025',43,pages([33])).
et_specification('et_ocs_155_2025',43,'secure_web_gateway_subscription_and_support','documented_item','4.1.2. O BNDES avaliará, no momento do pagamento correspondente aos termos de recebimento definitivos, item 5.2, o cumprimento pela CONTRATADA dos níveis de serviço definidos no item 3.5.4 do período do último ano que se passou. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 20% sobre o valor total da fatura, sendo calculados conforme a tabela a seguir: Tabela 5- Resumo do SLA Severidade Tempo início atendimento Ajuste de pagamento Redução de 0,5% do valor 1 Até 2 (duas) horas corridas da fatura anual do serviço por hora corrida de atraso Redução de 0,1% do valor 2 Até 4 (quatro) horas corridas da fatura anual do serviço por hora corrida de atraso Redução de 0,05% do valor 3 Até 1 (um) dia corrido da fatura anual do serviço por hora corrida de atraso').
et_provenance('c155_2025_et_00043','et_ocs_155_2025',paragraphs([43])).
et_provenance_page('c155_2025_et_00043','et_ocs_155_2025',pages([33])).
et_clause_scope('c155_2025_et_00043','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00044','ET 4.1.2','Redução de 0,005% do valor 4 Até 2 (dois) dias corridos da fatura anual do serviço por hora corrida de atraso').
clause_of('c155_2025_et_00044','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',44,'Redução de 0,005% do valor 4 Até 2 (dois) dias corridos da fatura anual do serviço por hora corrida de atraso').
et_source_item('et_ocs_155_2025',44,'pagina_34').
et_source_location('et_ocs_155_2025',44,pages([34])).
et_specification('et_ocs_155_2025',44,'secure_web_gateway_subscription_and_support','documented_item','Redução de 0,005% do valor 4 Até 2 (dois) dias corridos da fatura anual do serviço por hora corrida de atraso').
et_provenance('c155_2025_et_00044','et_ocs_155_2025',paragraphs([44])).
et_provenance_page('c155_2025_et_00044','et_ocs_155_2025',pages([34])).
et_clause_scope('c155_2025_et_00044','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00045','ET 4.2','4.2. Para cada chamado individualmente descumprido, independentemente da Severidade, será aplicado no máximo um desconto de 2,5%.').
clause_of('c155_2025_et_00045','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',45,'4.2. Para cada chamado individualmente descumprido, independentemente da Severidade, será aplicado no máximo um desconto de 2,5%.').
et_source_item('et_ocs_155_2025',45,'4.2').
et_source_location('et_ocs_155_2025',45,pages([34])).
et_specification('et_ocs_155_2025',45,'secure_web_gateway_subscription_and_support','documented_item','4.2. Para cada chamado individualmente descumprido, independentemente da Severidade, será aplicado no máximo um desconto de 2,5%.').
et_provenance('c155_2025_et_00045','et_ocs_155_2025',paragraphs([45])).
et_provenance_page('c155_2025_et_00045','et_ocs_155_2025',pages([34])).
et_clause_scope('c155_2025_et_00045','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00046','ET 4.3','4.3. O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Fração de hora a ser Intervalo (em considerada no minutos de atraso) desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1,00').
clause_of('c155_2025_et_00046','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',46,'4.3. O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Fração de hora a ser Intervalo (em considerada no minutos de atraso) desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1,00').
et_source_item('et_ocs_155_2025',46,'4.3').
et_source_location('et_ocs_155_2025',46,pages([34])).
et_specification('et_ocs_155_2025',46,'secure_web_gateway_subscription_and_support','documented_item','4.3. O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Fração de hora a ser Intervalo (em considerada no minutos de atraso) desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1,00').
et_provenance('c155_2025_et_00046','et_ocs_155_2025',paragraphs([46])).
et_provenance_page('c155_2025_et_00046','et_ocs_155_2025',pages([34])).
et_clause_scope('c155_2025_et_00046','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00047','ET 4.4','4.4. Após o pagamento correspondente ao último período de 12 meses, Termo de Recebimento Definitivo – Terceiro Período, os ajustes de pagamento devido aos eventuais descumprimentos dos níveis mínimos de serviço serão aplicáveis única e exclusivamente por meio de ressarcimento financeiro pago pela Contratada ao BNDES (pagamento de boleto bancário, transferência para conta ou outra forma que o BNDES informar).').
clause_of('c155_2025_et_00047','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',47,'4.4. Após o pagamento correspondente ao último período de 12 meses, Termo de Recebimento Definitivo – Terceiro Período, os ajustes de pagamento devido aos eventuais descumprimentos dos níveis mínimos de serviço serão aplicáveis única e exclusivamente por meio de ressarcimento financeiro pago pela Contratada ao BNDES (pagamento de boleto bancário, transferência para conta ou outra forma que o BNDES informar).').
et_source_item('et_ocs_155_2025',47,'4.4').
et_source_location('et_ocs_155_2025',47,pages([34])).
et_specification('et_ocs_155_2025',47,'secure_web_gateway_subscription_and_support','documented_item','4.4. Após o pagamento correspondente ao último período de 12 meses, Termo de Recebimento Definitivo – Terceiro Período, os ajustes de pagamento devido aos eventuais descumprimentos dos níveis mínimos de serviço serão aplicáveis única e exclusivamente por meio de ressarcimento financeiro pago pela Contratada ao BNDES (pagamento de boleto bancário, transferência para conta ou outra forma que o BNDES informar).').
et_provenance('c155_2025_et_00047','et_ocs_155_2025',paragraphs([47])).
et_provenance_page('c155_2025_et_00047','et_ocs_155_2025',pages([34])).
et_clause_scope('c155_2025_et_00047','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00048','ET 4.5','4.5. Os ajustes estabelecidos no item 4 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
clause_of('c155_2025_et_00048','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',48,'4.5. Os ajustes estabelecidos no item 4 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
et_source_item('et_ocs_155_2025',48,'4.5').
et_source_location('et_ocs_155_2025',48,pages([34])).
et_specification('et_ocs_155_2025',48,'secure_web_gateway_subscription_and_support','documented_item','4.5. Os ajustes estabelecidos no item 4 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
et_provenance('c155_2025_et_00048','et_ocs_155_2025',paragraphs([48])).
et_provenance_page('c155_2025_et_00048','et_ocs_155_2025',pages([34])).
et_clause_scope('c155_2025_et_00048','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00049','ET 4.6','4.6. Os prazos máximos estipulados no item 3.5.4 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
clause_of('c155_2025_et_00049','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',49,'4.6. Os prazos máximos estipulados no item 3.5.4 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_source_item('et_ocs_155_2025',49,'4.6').
et_source_location('et_ocs_155_2025',49,pages([34])).
et_specification('et_ocs_155_2025',49,'secure_web_gateway_subscription_and_support','documented_item','4.6. Os prazos máximos estipulados no item 3.5.4 poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_provenance('c155_2025_et_00049','et_ocs_155_2025',paragraphs([49])).
et_provenance_page('c155_2025_et_00049','et_ocs_155_2025',pages([34])).
et_clause_scope('c155_2025_et_00049','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00050','ET 4.7','4.7. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c155_2025_et_00050','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',50,'4.7. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_155_2025',50,'4.7').
et_source_location('et_ocs_155_2025',50,pages([34])).
et_specification('et_ocs_155_2025',50,'secure_web_gateway_subscription_and_support','documented_item','4.7. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_provenance('c155_2025_et_00050','et_ocs_155_2025',paragraphs([50])).
et_provenance_page('c155_2025_et_00050','et_ocs_155_2025',pages([34])).
et_clause_scope('c155_2025_et_00050','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00051','ET 4.8','4.8. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c155_2025_et_00051','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',51,'4.8. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_155_2025',51,'4.8').
et_source_location('et_ocs_155_2025',51,pages([34])).
et_specification('et_ocs_155_2025',51,'secure_web_gateway_subscription_and_support','documented_item','4.8. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_provenance('c155_2025_et_00051','et_ocs_155_2025',paragraphs([51])).
et_provenance_page('c155_2025_et_00051','et_ocs_155_2025',pages([34])).
et_clause_scope('c155_2025_et_00051','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00052','ET 4.9','4.9. O Gestor do Contrato também poderá alterar o tipo de chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c155_2025_et_00052','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',52,'4.9. O Gestor do Contrato também poderá alterar o tipo de chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_155_2025',52,'4.9').
et_source_location('et_ocs_155_2025',52,pages([34])).
et_specification('et_ocs_155_2025',52,'secure_web_gateway_subscription_and_support','documented_item','4.9. O Gestor do Contrato também poderá alterar o tipo de chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_provenance('c155_2025_et_00052','et_ocs_155_2025',paragraphs([52])).
et_provenance_page('c155_2025_et_00052','et_ocs_155_2025',pages([34])).
et_clause_scope('c155_2025_et_00052','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00053','ET 4.10','4.10. O somatório dos percentuais de desconto relacionados ao serviço está limitado a 20% do valor da fatura/nota fiscal em que os descontos serão aplicados. Caso os').
clause_of('c155_2025_et_00053','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',53,'4.10. O somatório dos percentuais de desconto relacionados ao serviço está limitado a 20% do valor da fatura/nota fiscal em que os descontos serão aplicados. Caso os').
et_source_item('et_ocs_155_2025',53,'4.10').
et_source_location('et_ocs_155_2025',53,pages([34])).
et_specification('et_ocs_155_2025',53,'secure_web_gateway_subscription_and_support','documented_item','4.10. O somatório dos percentuais de desconto relacionados ao serviço está limitado a 20% do valor da fatura/nota fiscal em que os descontos serão aplicados. Caso os').
et_provenance('c155_2025_et_00053','et_ocs_155_2025',paragraphs([53])).
et_provenance_page('c155_2025_et_00053','et_ocs_155_2025',pages([34])).
et_clause_scope('c155_2025_et_00053','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00054','ET 4.10','descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
clause_of('c155_2025_et_00054','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',54,'descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_item('et_ocs_155_2025',54,'pagina_35').
et_source_location('et_ocs_155_2025',54,pages([35])).
et_specification('et_ocs_155_2025',54,'secure_web_gateway_subscription_and_support','documented_item','descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_provenance('c155_2025_et_00054','et_ocs_155_2025',paragraphs([54])).
et_provenance_page('c155_2025_et_00054','et_ocs_155_2025',pages([35])).
et_clause_scope('c155_2025_et_00054','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00055','ET 4.10.1','4.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
clause_of('c155_2025_et_00055','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',55,'4.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_item('et_ocs_155_2025',55,'4.10.1').
et_source_location('et_ocs_155_2025',55,pages([35])).
et_specification('et_ocs_155_2025',55,'secure_web_gateway_subscription_and_support','documented_item','4.10.1. Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_provenance('c155_2025_et_00055','et_ocs_155_2025',paragraphs([55])).
et_provenance_page('c155_2025_et_00055','et_ocs_155_2025',pages([35])).
et_clause_scope('c155_2025_et_00055','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00056','ET 4.10.2','4.10.2. A CONTRATADA tenha superado o desconto máximo de 20% (vinte por cento) estabelecido no caput, sem apresentar um plano de ação, solicitado e aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
clause_of('c155_2025_et_00056','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',56,'4.10.2. A CONTRATADA tenha superado o desconto máximo de 20% (vinte por cento) estabelecido no caput, sem apresentar um plano de ação, solicitado e aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_source_item('et_ocs_155_2025',56,'4.10.2').
et_source_location('et_ocs_155_2025',56,pages([35])).
et_specification('et_ocs_155_2025',56,'secure_web_gateway_subscription_and_support','documented_item','4.10.2. A CONTRATADA tenha superado o desconto máximo de 20% (vinte por cento) estabelecido no caput, sem apresentar um plano de ação, solicitado e aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_provenance('c155_2025_et_00056','et_ocs_155_2025',paragraphs([56])).
et_provenance_page('c155_2025_et_00056','et_ocs_155_2025',pages([35])).
et_clause_scope('c155_2025_et_00056','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00057','ET 4.10.3','4.10.3. O pagamento dos ajustes ou da multa estabelecida poderá ser efetuado na fatura que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último ano de vigência do Contrato de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro.').
clause_of('c155_2025_et_00057','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',57,'4.10.3. O pagamento dos ajustes ou da multa estabelecida poderá ser efetuado na fatura que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último ano de vigência do Contrato de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro.').
et_source_item('et_ocs_155_2025',57,'4.10.3').
et_source_location('et_ocs_155_2025',57,pages([35])).
et_specification('et_ocs_155_2025',57,'secure_web_gateway_subscription_and_support','documented_item','4.10.3. O pagamento dos ajustes ou da multa estabelecida poderá ser efetuado na fatura que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último ano de vigência do Contrato de prestação do serviço, quando o desconto deverá ser pago pela CONTRATADA por meio de ressarcimento financeiro.').
et_provenance('c155_2025_et_00057','et_ocs_155_2025',paragraphs([57])).
et_provenance_page('c155_2025_et_00057','et_ocs_155_2025',pages([35])).
et_clause_scope('c155_2025_et_00057','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00058','ET 5','5. PRAZOS E CONDIÇÕES DE ENTREGA').
clause_of('c155_2025_et_00058','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',58,'5. PRAZOS E CONDIÇÕES DE ENTREGA').
et_source_item('et_ocs_155_2025',58,'5').
et_source_location('et_ocs_155_2025',58,pages([35])).
et_specification('et_ocs_155_2025',58,'secure_web_gateway_subscription_and_support','documented_item','5. PRAZOS E CONDIÇÕES DE ENTREGA').
et_provenance('c155_2025_et_00058','et_ocs_155_2025',paragraphs([58])).
et_provenance_page('c155_2025_et_00058','et_ocs_155_2025',pages([35])).
et_clause_scope('c155_2025_et_00058','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00059','ET 5.1','5.1. A CONTRATADA deverá entregar em até 15 (quinze) dias corridos a partir da assinatura do contrato, a comprovação do registro do serviço de subscrição com o fabricante da solução por 12 (doze) meses e disponibilizar as licenças de ativação da solução. O início da vigência do contrato será a partir da sua assinatura ou do dia 10/05/2025, o que ocorrer por último.').
clause_of('c155_2025_et_00059','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',59,'5.1. A CONTRATADA deverá entregar em até 15 (quinze) dias corridos a partir da assinatura do contrato, a comprovação do registro do serviço de subscrição com o fabricante da solução por 12 (doze) meses e disponibilizar as licenças de ativação da solução. O início da vigência do contrato será a partir da sua assinatura ou do dia 10/05/2025, o que ocorrer por último.').
et_source_item('et_ocs_155_2025',59,'5.1').
et_source_location('et_ocs_155_2025',59,pages([35])).
et_specification('et_ocs_155_2025',59,'secure_web_gateway_subscription_and_support','documented_item','5.1. A CONTRATADA deverá entregar em até 15 (quinze) dias corridos a partir da assinatura do contrato, a comprovação do registro do serviço de subscrição com o fabricante da solução por 12 (doze) meses e disponibilizar as licenças de ativação da solução. O início da vigência do contrato será a partir da sua assinatura ou do dia 10/05/2025, o que ocorrer por último.').
et_provenance('c155_2025_et_00059','et_ocs_155_2025',paragraphs([59])).
et_provenance_page('c155_2025_et_00059','et_ocs_155_2025',pages([35])).
et_clause_scope('c155_2025_et_00059','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00060','ET 5.2','5.2. Anualmente a CONTRATADA deverá entregar, em até 15 (quinze) dias corridos antes do vencimento das subscrições, a comprovação do registro do serviço de subscrição com o fabricante da solução por mais 12 (doze) meses e disponibilizar as licenças de ativação da solução.').
clause_of('c155_2025_et_00060','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',60,'5.2. Anualmente a CONTRATADA deverá entregar, em até 15 (quinze) dias corridos antes do vencimento das subscrições, a comprovação do registro do serviço de subscrição com o fabricante da solução por mais 12 (doze) meses e disponibilizar as licenças de ativação da solução.').
et_source_item('et_ocs_155_2025',60,'5.2').
et_source_location('et_ocs_155_2025',60,pages([35])).
et_specification('et_ocs_155_2025',60,'secure_web_gateway_subscription_and_support','documented_item','5.2. Anualmente a CONTRATADA deverá entregar, em até 15 (quinze) dias corridos antes do vencimento das subscrições, a comprovação do registro do serviço de subscrição com o fabricante da solução por mais 12 (doze) meses e disponibilizar as licenças de ativação da solução.').
et_provenance('c155_2025_et_00060','et_ocs_155_2025',paragraphs([60])).
et_provenance_page('c155_2025_et_00060','et_ocs_155_2025',pages([35])).
et_clause_scope('c155_2025_et_00060','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00061','ET 5.2.1','5.2.1. Após a verificação da conformidade das subscrições, será emitido o “Termo de Recebimento Definitivo – Primeiro Período” pelo primeiro período de 1 (um) ano referente as quantidades de subscrições solicitadas e ativadas.').
clause_of('c155_2025_et_00061','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',61,'5.2.1. Após a verificação da conformidade das subscrições, será emitido o “Termo de Recebimento Definitivo – Primeiro Período” pelo primeiro período de 1 (um) ano referente as quantidades de subscrições solicitadas e ativadas.').
et_source_item('et_ocs_155_2025',61,'5.2.1').
et_source_location('et_ocs_155_2025',61,pages([35])).
et_specification('et_ocs_155_2025',61,'secure_web_gateway_subscription_and_support','documented_item','5.2.1. Após a verificação da conformidade das subscrições, será emitido o “Termo de Recebimento Definitivo – Primeiro Período” pelo primeiro período de 1 (um) ano referente as quantidades de subscrições solicitadas e ativadas.').
et_provenance('c155_2025_et_00061','et_ocs_155_2025',paragraphs([61])).
et_provenance_page('c155_2025_et_00061','et_ocs_155_2025',pages([35])).
et_clause_scope('c155_2025_et_00061','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00062','ET 5.2.2','5.2.2. Após 1 (um) ano da data de ativação inicial das subscrições a Comissão de Recebimento irá verificar a conformidade das subscrições para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Segundo Período”.').
clause_of('c155_2025_et_00062','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',62,'5.2.2. Após 1 (um) ano da data de ativação inicial das subscrições a Comissão de Recebimento irá verificar a conformidade das subscrições para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Segundo Período”.').
et_source_item('et_ocs_155_2025',62,'5.2.2').
et_source_location('et_ocs_155_2025',62,pages([35])).
et_specification('et_ocs_155_2025',62,'secure_web_gateway_subscription_and_support','documented_item','5.2.2. Após 1 (um) ano da data de ativação inicial das subscrições a Comissão de Recebimento irá verificar a conformidade das subscrições para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Segundo Período”.').
et_provenance('c155_2025_et_00062','et_ocs_155_2025',paragraphs([62])).
et_provenance_page('c155_2025_et_00062','et_ocs_155_2025',pages([35])).
et_clause_scope('c155_2025_et_00062','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00063','ET 5.2.3','5.2.3. Após 2 (dois) anos da data de ativação inicial das subscrições a Comissão de Recebimento irá verificar a conformidade das subscrições para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Terceiro Período”.').
clause_of('c155_2025_et_00063','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',63,'5.2.3. Após 2 (dois) anos da data de ativação inicial das subscrições a Comissão de Recebimento irá verificar a conformidade das subscrições para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Terceiro Período”.').
et_source_item('et_ocs_155_2025',63,'5.2.3').
et_source_location('et_ocs_155_2025',63,pages([35])).
et_specification('et_ocs_155_2025',63,'secure_web_gateway_subscription_and_support','documented_item','5.2.3. Após 2 (dois) anos da data de ativação inicial das subscrições a Comissão de Recebimento irá verificar a conformidade das subscrições para, em caso de conformidade das subscrições, emitir o “Termo de Recebimento Definitivo – Terceiro Período”.').
et_provenance('c155_2025_et_00063','et_ocs_155_2025',paragraphs([63])).
et_provenance_page('c155_2025_et_00063','et_ocs_155_2025',pages([35])).
et_clause_scope('c155_2025_et_00063','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00064','ET 5.2.4','5.2.4. A vigência de cada período das subscrições será de 12 (doze) meses, a contar da data de ativação das subscrições, conforme item 5.1 acima.').
clause_of('c155_2025_et_00064','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',64,'5.2.4. A vigência de cada período das subscrições será de 12 (doze) meses, a contar da data de ativação das subscrições, conforme item 5.1 acima.').
et_source_item('et_ocs_155_2025',64,'5.2.4').
et_source_location('et_ocs_155_2025',64,pages([35])).
et_specification('et_ocs_155_2025',64,'secure_web_gateway_subscription_and_support','documented_item','5.2.4. A vigência de cada período das subscrições será de 12 (doze) meses, a contar da data de ativação das subscrições, conforme item 5.1 acima.').
et_provenance('c155_2025_et_00064','et_ocs_155_2025',paragraphs([64])).
et_provenance_page('c155_2025_et_00064','et_ocs_155_2025',pages([35])).
et_clause_scope('c155_2025_et_00064','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00065','ET 5.3','5.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante.').
clause_of('c155_2025_et_00065','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',65,'5.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante.').
et_source_item('et_ocs_155_2025',65,'5.3').
et_source_location('et_ocs_155_2025',65,pages([36])).
et_specification('et_ocs_155_2025',65,'secure_web_gateway_subscription_and_support','documented_item','5.3. A CONTRATADA deverá comprovar a autenticidade das subscrições por meio de Nota Fiscal ou Guia de Importação, ficando a critério do BNDES a comprovação junto ao fabricante.').
et_provenance('c155_2025_et_00065','et_ocs_155_2025',paragraphs([65])).
et_provenance_page('c155_2025_et_00065','et_ocs_155_2025',pages([36])).
et_clause_scope('c155_2025_et_00065','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00066','ET 5.4','5.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a ativação das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias.').
clause_of('c155_2025_et_00066','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',66,'5.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a ativação das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias.').
et_source_item('et_ocs_155_2025',66,'5.4').
et_source_location('et_ocs_155_2025',66,pages([36])).
et_specification('et_ocs_155_2025',66,'secure_web_gateway_subscription_and_support','documented_item','5.4. A Comissão de Recebimento terá o prazo de até 10 (dez) dias corridos após a ativação das subscrições, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas, podendo solicitar ao Contratado as correções que se fizerem necessárias.').
et_provenance('c155_2025_et_00066','et_ocs_155_2025',paragraphs([66])).
et_provenance_page('c155_2025_et_00066','et_ocs_155_2025',pages([36])).
et_clause_scope('c155_2025_et_00066','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00067','ET 5.5','5.5. A CONTRATADA deverá realizar uma Reunião de Abertura do Projeto com a equipe do BNDES onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto;').
clause_of('c155_2025_et_00067','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',67,'5.5. A CONTRATADA deverá realizar uma Reunião de Abertura do Projeto com a equipe do BNDES onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto;').
et_source_item('et_ocs_155_2025',67,'5.5').
et_source_location('et_ocs_155_2025',67,pages([36])).
et_specification('et_ocs_155_2025',67,'secure_web_gateway_subscription_and_support','documented_item','5.5. A CONTRATADA deverá realizar uma Reunião de Abertura do Projeto com a equipe do BNDES onde serão apresentadas as equipes envolvidas e discutidos e esclarecidos todos os questionamentos técnicos para execução do projeto;').
et_provenance('c155_2025_et_00067','et_ocs_155_2025',paragraphs([67])).
et_provenance_page('c155_2025_et_00067','et_ocs_155_2025',pages([36])).
et_clause_scope('c155_2025_et_00067','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00068','ET 5.6','5.6. A CONTRATADA deve informar o telefone direto e e-mail para comunicação com o preposto;').
clause_of('c155_2025_et_00068','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',68,'5.6. A CONTRATADA deve informar o telefone direto e e-mail para comunicação com o preposto;').
et_source_item('et_ocs_155_2025',68,'5.6').
et_source_location('et_ocs_155_2025',68,pages([36])).
et_specification('et_ocs_155_2025',68,'secure_web_gateway_subscription_and_support','documented_item','5.6. A CONTRATADA deve informar o telefone direto e e-mail para comunicação com o preposto;').
et_provenance('c155_2025_et_00068','et_ocs_155_2025',paragraphs([68])).
et_provenance_page('c155_2025_et_00068','et_ocs_155_2025',pages([36])).
et_clause_scope('c155_2025_et_00068','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00069','ET 5.7','5.7. A CONTRATADA deve apresentar os Termos de Confidencialidade assinados pelos profissionais envolvidos na execução dos serviços ao BNDES, bem como pelos representantes legais da empresa, conforme itens 14.1.5 e 14.1.4 destas especificações técnicas;').
clause_of('c155_2025_et_00069','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',69,'5.7. A CONTRATADA deve apresentar os Termos de Confidencialidade assinados pelos profissionais envolvidos na execução dos serviços ao BNDES, bem como pelos representantes legais da empresa, conforme itens 14.1.5 e 14.1.4 destas especificações técnicas;').
et_source_item('et_ocs_155_2025',69,'5.7').
et_source_location('et_ocs_155_2025',69,pages([36])).
et_specification('et_ocs_155_2025',69,'secure_web_gateway_subscription_and_support','documented_item','5.7. A CONTRATADA deve apresentar os Termos de Confidencialidade assinados pelos profissionais envolvidos na execução dos serviços ao BNDES, bem como pelos representantes legais da empresa, conforme itens 14.1.5 e 14.1.4 destas especificações técnicas;').
et_provenance('c155_2025_et_00069','et_ocs_155_2025',paragraphs([69])).
et_provenance_page('c155_2025_et_00069','et_ocs_155_2025',pages([36])).
et_clause_scope('c155_2025_et_00069','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00070','ET 5.8','5.8. A CONTRATADA deverá solucionar, obrigatoriamente, em até 5 (cinco) dias corridos, contados a partir da notificação à Equipe Técnica da CONTRATADA, quaisquer problemas detectados pela Comissão de Recebimento BNDES, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos ou alteração dos compromissos assumidos junto ao BNDES.').
clause_of('c155_2025_et_00070','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',70,'5.8. A CONTRATADA deverá solucionar, obrigatoriamente, em até 5 (cinco) dias corridos, contados a partir da notificação à Equipe Técnica da CONTRATADA, quaisquer problemas detectados pela Comissão de Recebimento BNDES, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos ou alteração dos compromissos assumidos junto ao BNDES.').
et_source_item('et_ocs_155_2025',70,'5.8').
et_source_location('et_ocs_155_2025',70,pages([36])).
et_specification('et_ocs_155_2025',70,'secure_web_gateway_subscription_and_support','documented_item','5.8. A CONTRATADA deverá solucionar, obrigatoriamente, em até 5 (cinco) dias corridos, contados a partir da notificação à Equipe Técnica da CONTRATADA, quaisquer problemas detectados pela Comissão de Recebimento BNDES, sem que isto venha a justificar qualquer dilação nos prazos, aumento dos custos previstos ou alteração dos compromissos assumidos junto ao BNDES.').
et_provenance('c155_2025_et_00070','et_ocs_155_2025',paragraphs([70])).
et_provenance_page('c155_2025_et_00070','et_ocs_155_2025',pages([36])).
et_clause_scope('c155_2025_et_00070','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00071','ET 6','6. CONDIÇÕES GERAIS').
clause_of('c155_2025_et_00071','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',71,'6. CONDIÇÕES GERAIS').
et_source_item('et_ocs_155_2025',71,'6').
et_source_location('et_ocs_155_2025',71,pages([36])).
et_specification('et_ocs_155_2025',71,'secure_web_gateway_subscription_and_support','documented_item','6. CONDIÇÕES GERAIS').
et_provenance('c155_2025_et_00071','et_ocs_155_2025',paragraphs([71])).
et_provenance_page('c155_2025_et_00071','et_ocs_155_2025',pages([36])).
et_clause_scope('c155_2025_et_00071','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00072','ET 6.1','6.1. As condições descritas ao longo destas especificações técnicas representam os requisitos essenciais exigidos pelo BNDES, cabendo a CONTRATADA fornecer todos os componentes de software necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus para o BNDES, componentes com recursos adicionais e até mesmo superiores para os serviços a serem prestados, desde que não haja prejuízo de nenhuma das funcionalidades especificadas.').
clause_of('c155_2025_et_00072','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',72,'6.1. As condições descritas ao longo destas especificações técnicas representam os requisitos essenciais exigidos pelo BNDES, cabendo a CONTRATADA fornecer todos os componentes de software necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus para o BNDES, componentes com recursos adicionais e até mesmo superiores para os serviços a serem prestados, desde que não haja prejuízo de nenhuma das funcionalidades especificadas.').
et_source_item('et_ocs_155_2025',72,'6.1').
et_source_location('et_ocs_155_2025',72,pages([36])).
et_specification('et_ocs_155_2025',72,'secure_web_gateway_subscription_and_support','documented_item','6.1. As condições descritas ao longo destas especificações técnicas representam os requisitos essenciais exigidos pelo BNDES, cabendo a CONTRATADA fornecer todos os componentes de software necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam fornecidos, sem ônus para o BNDES, componentes com recursos adicionais e até mesmo superiores para os serviços a serem prestados, desde que não haja prejuízo de nenhuma das funcionalidades especificadas.').
et_provenance('c155_2025_et_00072','et_ocs_155_2025',paragraphs([72])).
et_provenance_page('c155_2025_et_00072','et_ocs_155_2025',pages([36])).
et_clause_scope('c155_2025_et_00072','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00073','ET 6.2','6.2. Todos os softwares não poderão ter sido mencionados pelo fabricante em qualquer relatório referente a existência de data futura de fim de fornecimento, garantia ou suporte técnico que seja inferior à data de término da prestação de serviço de suporte na data da sessão de abertura das propostas e no momento da entrega. Para aferir esta informação, a equipe técnica do BNDES fará a consulta ao site do fabricante na Internet, onde deverá constar o produto e/ou material como em produção.').
clause_of('c155_2025_et_00073','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',73,'6.2. Todos os softwares não poderão ter sido mencionados pelo fabricante em qualquer relatório referente a existência de data futura de fim de fornecimento, garantia ou suporte técnico que seja inferior à data de término da prestação de serviço de suporte na data da sessão de abertura das propostas e no momento da entrega. Para aferir esta informação, a equipe técnica do BNDES fará a consulta ao site do fabricante na Internet, onde deverá constar o produto e/ou material como em produção.').
et_source_item('et_ocs_155_2025',73,'6.2').
et_source_location('et_ocs_155_2025',73,pages([36])).
et_specification('et_ocs_155_2025',73,'secure_web_gateway_subscription_and_support','documented_item','6.2. Todos os softwares não poderão ter sido mencionados pelo fabricante em qualquer relatório referente a existência de data futura de fim de fornecimento, garantia ou suporte técnico que seja inferior à data de término da prestação de serviço de suporte na data da sessão de abertura das propostas e no momento da entrega. Para aferir esta informação, a equipe técnica do BNDES fará a consulta ao site do fabricante na Internet, onde deverá constar o produto e/ou material como em produção.').
et_provenance('c155_2025_et_00073','et_ocs_155_2025',paragraphs([73])).
et_provenance_page('c155_2025_et_00073','et_ocs_155_2025',pages([36])).
et_clause_scope('c155_2025_et_00073','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00074','ET 6.3','6.3. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
clause_of('c155_2025_et_00074','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',74,'6.3. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
et_source_item('et_ocs_155_2025',74,'6.3').
et_source_location('et_ocs_155_2025',74,pages([36])).
et_specification('et_ocs_155_2025',74,'secure_web_gateway_subscription_and_support','documented_item','6.3. A equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar consultas ao site do fabricante na Internet, com o objetivo de esclarecer dúvidas quanto ao atendimento dos requisitos técnicos mínimos exigidos.').
et_provenance('c155_2025_et_00074','et_ocs_155_2025',paragraphs([74])).
et_provenance_page('c155_2025_et_00074','et_ocs_155_2025',pages([36])).
et_clause_scope('c155_2025_et_00074','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00075','ET 7','7. REQUISITOS DA PROPOSTA').
clause_of('c155_2025_et_00075','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',75,'7. REQUISITOS DA PROPOSTA').
et_source_item('et_ocs_155_2025',75,'7').
et_source_location('et_ocs_155_2025',75,pages([37])).
et_specification('et_ocs_155_2025',75,'secure_web_gateway_subscription_and_support','documented_item','7. REQUISITOS DA PROPOSTA').
et_provenance('c155_2025_et_00075','et_ocs_155_2025',paragraphs([75])).
et_provenance_page('c155_2025_et_00075','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00075','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00076','ET 7.1','7.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
clause_of('c155_2025_et_00076','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',76,'7.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_155_2025',76,'7.1').
et_source_location('et_ocs_155_2025',76,pages([37])).
et_specification('et_ocs_155_2025',76,'secure_web_gateway_subscription_and_support','documented_item','7.1. Cada LICITANTE deverá cotar, em valores unitários e globais, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_provenance('c155_2025_et_00076','et_ocs_155_2025',paragraphs([76])).
et_provenance_page('c155_2025_et_00076','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00076','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00077','ET 7.2','7.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
clause_of('c155_2025_et_00077','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',77,'7.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_source_item('et_ocs_155_2025',77,'7.2').
et_source_location('et_ocs_155_2025',77,pages([37])).
et_specification('et_ocs_155_2025',77,'secure_web_gateway_subscription_and_support','documented_item','7.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_provenance('c155_2025_et_00077','et_ocs_155_2025',paragraphs([77])).
et_provenance_page('c155_2025_et_00077','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00077','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00078','ET 7.2.1','7.2.1. Descrição clara do OBJETO a que se refere.').
clause_of('c155_2025_et_00078','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',78,'7.2.1. Descrição clara do OBJETO a que se refere.').
et_source_item('et_ocs_155_2025',78,'7.2.1').
et_source_location('et_ocs_155_2025',78,pages([37])).
et_specification('et_ocs_155_2025',78,'secure_web_gateway_subscription_and_support','documented_item','7.2.1. Descrição clara do OBJETO a que se refere.').
et_provenance('c155_2025_et_00078','et_ocs_155_2025',paragraphs([78])).
et_provenance_page('c155_2025_et_00078','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00078','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00079','ET 7.2.2','7.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
clause_of('c155_2025_et_00079','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',79,'7.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_source_item('et_ocs_155_2025',79,'7.2.2').
et_source_location('et_ocs_155_2025',79,pages([37])).
et_specification('et_ocs_155_2025',79,'secure_web_gateway_subscription_and_support','documented_item','7.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_provenance('c155_2025_et_00079','et_ocs_155_2025',paragraphs([79])).
et_provenance_page('c155_2025_et_00079','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00079','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00080','ET 7.2.3','7.2.3. Identificação do responsável, com seu CPF e e-mail.').
clause_of('c155_2025_et_00080','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',80,'7.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_source_item('et_ocs_155_2025',80,'7.2.3').
et_source_location('et_ocs_155_2025',80,pages([37])).
et_specification('et_ocs_155_2025',80,'secure_web_gateway_subscription_and_support','documented_item','7.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_provenance('c155_2025_et_00080','et_ocs_155_2025',paragraphs([80])).
et_provenance_page('c155_2025_et_00080','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00080','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00081','ET 7.2.4','7.2.4. Data e assinatura do responsável.').
clause_of('c155_2025_et_00081','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',81,'7.2.4. Data e assinatura do responsável.').
et_source_item('et_ocs_155_2025',81,'7.2.4').
et_source_location('et_ocs_155_2025',81,pages([37])).
et_specification('et_ocs_155_2025',81,'secure_web_gateway_subscription_and_support','documented_item','7.2.4. Data e assinatura do responsável.').
et_provenance('c155_2025_et_00081','et_ocs_155_2025',paragraphs([81])).
et_provenance_page('c155_2025_et_00081','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00081','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00082','ET 7.2.5','7.2.5. Prazo de validade da proposta.').
clause_of('c155_2025_et_00082','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',82,'7.2.5. Prazo de validade da proposta.').
et_source_item('et_ocs_155_2025',82,'7.2.5').
et_source_location('et_ocs_155_2025',82,pages([37])).
et_specification('et_ocs_155_2025',82,'secure_web_gateway_subscription_and_support','documented_item','7.2.5. Prazo de validade da proposta.').
et_provenance('c155_2025_et_00082','et_ocs_155_2025',paragraphs([82])).
et_provenance_page('c155_2025_et_00082','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00082','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00083','ET 7.2.6','7.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital.').
clause_of('c155_2025_et_00083','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',83,'7.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital.').
et_source_item('et_ocs_155_2025',83,'7.2.6').
et_source_location('et_ocs_155_2025',83,pages([37])).
et_specification('et_ocs_155_2025',83,'secure_web_gateway_subscription_and_support','documented_item','7.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital.').
et_provenance('c155_2025_et_00083','et_ocs_155_2025',paragraphs([83])).
et_provenance_page('c155_2025_et_00083','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00083','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00084','ET 7.3','7.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
clause_of('c155_2025_et_00084','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',84,'7.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_source_item('et_ocs_155_2025',84,'7.3').
et_source_location('et_ocs_155_2025',84,pages([37])).
et_specification('et_ocs_155_2025',84,'secure_web_gateway_subscription_and_support','documented_item','7.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_provenance('c155_2025_et_00084','et_ocs_155_2025',paragraphs([84])).
et_provenance_page('c155_2025_et_00084','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00084','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00085','ET 7.4','7.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
clause_of('c155_2025_et_00085','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',85,'7.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_source_item('et_ocs_155_2025',85,'7.4').
et_source_location('et_ocs_155_2025',85,pages([37])).
et_specification('et_ocs_155_2025',85,'secure_web_gateway_subscription_and_support','documented_item','7.4. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_provenance('c155_2025_et_00085','et_ocs_155_2025',paragraphs([85])).
et_provenance_page('c155_2025_et_00085','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00085','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00086','ET 7.5','7.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c155_2025_et_00086','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',86,'7.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_155_2025',86,'7.5').
et_source_location('et_ocs_155_2025',86,pages([37])).
et_specification('et_ocs_155_2025',86,'secure_web_gateway_subscription_and_support','documented_item','7.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_provenance('c155_2025_et_00086','et_ocs_155_2025',paragraphs([86])).
et_provenance_page('c155_2025_et_00086','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00086','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00087','ET 7.6','7.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c155_2025_et_00087','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',87,'7.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_155_2025',87,'7.6').
et_source_location('et_ocs_155_2025',87,pages([37])).
et_specification('et_ocs_155_2025',87,'secure_web_gateway_subscription_and_support','documented_item','7.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_provenance('c155_2025_et_00087','et_ocs_155_2025',paragraphs([87])).
et_provenance_page('c155_2025_et_00087','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00087','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00088','ET 7.7','7.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
clause_of('c155_2025_et_00088','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',88,'7.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_source_item('et_ocs_155_2025',88,'7.7').
et_source_location('et_ocs_155_2025',88,pages([37])).
et_specification('et_ocs_155_2025',88,'secure_web_gateway_subscription_and_support','documented_item','7.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_provenance('c155_2025_et_00088','et_ocs_155_2025',paragraphs([88])).
et_provenance_page('c155_2025_et_00088','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00088','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00089','ET 7.8','7.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
clause_of('c155_2025_et_00089','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',89,'7.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_source_item('et_ocs_155_2025',89,'7.8').
et_source_location('et_ocs_155_2025',89,pages([37])).
et_specification('et_ocs_155_2025',89,'secure_web_gateway_subscription_and_support','documented_item','7.8. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_provenance('c155_2025_et_00089','et_ocs_155_2025',paragraphs([89])).
et_provenance_page('c155_2025_et_00089','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00089','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00090','ET 7.9','7.9. As LICITANTES não poderão alterar a estrutura da planilha de formação de preços sem anuência do BNDES.').
clause_of('c155_2025_et_00090','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',90,'7.9. As LICITANTES não poderão alterar a estrutura da planilha de formação de preços sem anuência do BNDES.').
et_source_item('et_ocs_155_2025',90,'7.9').
et_source_location('et_ocs_155_2025',90,pages([37])).
et_specification('et_ocs_155_2025',90,'secure_web_gateway_subscription_and_support','documented_item','7.9. As LICITANTES não poderão alterar a estrutura da planilha de formação de preços sem anuência do BNDES.').
et_provenance('c155_2025_et_00090','et_ocs_155_2025',paragraphs([90])).
et_provenance_page('c155_2025_et_00090','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00090','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00091','ET 7.10','7.10. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
clause_of('c155_2025_et_00091','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',91,'7.10. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
et_source_item('et_ocs_155_2025',91,'7.10').
et_source_location('et_ocs_155_2025',91,pages([37])).
et_specification('et_ocs_155_2025',91,'secure_web_gateway_subscription_and_support','documented_item','7.10. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
et_provenance('c155_2025_et_00091','et_ocs_155_2025',paragraphs([91])).
et_provenance_page('c155_2025_et_00091','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00091','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00092','ET 7.10.1','7.10.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
clause_of('c155_2025_et_00092','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',92,'7.10.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
et_source_item('et_ocs_155_2025',92,'7.10.1').
et_source_location('et_ocs_155_2025',92,pages([37])).
et_specification('et_ocs_155_2025',92,'secure_web_gateway_subscription_and_support','documented_item','7.10.1. Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
et_provenance('c155_2025_et_00092','et_ocs_155_2025',paragraphs([92])).
et_provenance_page('c155_2025_et_00092','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00092','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00093','ET 7.10.2','7.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas.').
clause_of('c155_2025_et_00093','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',93,'7.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas.').
et_source_item('et_ocs_155_2025',93,'7.10.2').
et_source_location('et_ocs_155_2025',93,pages([37])).
et_specification('et_ocs_155_2025',93,'secure_web_gateway_subscription_and_support','documented_item','7.10.2. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas.').
et_provenance('c155_2025_et_00093','et_ocs_155_2025',paragraphs([93])).
et_provenance_page('c155_2025_et_00093','et_ocs_155_2025',pages([37])).
et_clause_scope('c155_2025_et_00093','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00094','ET 7.11','7.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
clause_of('c155_2025_et_00094','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',94,'7.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_source_item('et_ocs_155_2025',94,'7.11').
et_source_location('et_ocs_155_2025',94,pages([38])).
et_specification('et_ocs_155_2025',94,'secure_web_gateway_subscription_and_support','documented_item','7.11. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_provenance('c155_2025_et_00094','et_ocs_155_2025',paragraphs([94])).
et_provenance_page('c155_2025_et_00094','et_ocs_155_2025',pages([38])).
et_clause_scope('c155_2025_et_00094','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00095','ET 7.12','7.12. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
clause_of('c155_2025_et_00095','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',95,'7.12. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
et_source_item('et_ocs_155_2025',95,'7.12').
et_source_location('et_ocs_155_2025',95,pages([38])).
et_specification('et_ocs_155_2025',95,'secure_web_gateway_subscription_and_support','documented_item','7.12. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
et_provenance('c155_2025_et_00095','et_ocs_155_2025',paragraphs([95])).
et_provenance_page('c155_2025_et_00095','et_ocs_155_2025',pages([38])).
et_clause_scope('c155_2025_et_00095','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00096','ET 8','8. REQUISITOS PARA HABILITAÇÃO').
clause_of('c155_2025_et_00096','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',96,'8. REQUISITOS PARA HABILITAÇÃO').
et_source_item('et_ocs_155_2025',96,'8').
et_source_location('et_ocs_155_2025',96,pages([38])).
et_specification('et_ocs_155_2025',96,'secure_web_gateway_subscription_and_support','documented_item','8. REQUISITOS PARA HABILITAÇÃO').
et_provenance('c155_2025_et_00096','et_ocs_155_2025',paragraphs([96])).
et_provenance_page('c155_2025_et_00096','et_ocs_155_2025',pages([38])).
et_clause_scope('c155_2025_et_00096','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00097','ET 8.1','8.1. Deve ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa, sem ressalvas quanto à qualidade, objeto da mesma natureza ou similar ao respectivo item da presente licitação.').
clause_of('c155_2025_et_00097','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',97,'8.1. Deve ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa, sem ressalvas quanto à qualidade, objeto da mesma natureza ou similar ao respectivo item da presente licitação.').
et_source_item('et_ocs_155_2025',97,'8.1').
et_source_location('et_ocs_155_2025',97,pages([38])).
et_specification('et_ocs_155_2025',97,'secure_web_gateway_subscription_and_support','documented_item','8.1. Deve ser apresentado atestado de capacidade técnica, expedido por pessoa jurídica de direito público ou privado, que comprove que o LICITANTE executou ou executa, sem ressalvas quanto à qualidade, objeto da mesma natureza ou similar ao respectivo item da presente licitação.').
et_provenance('c155_2025_et_00097','et_ocs_155_2025',paragraphs([97])).
et_provenance_page('c155_2025_et_00097','et_ocs_155_2025',pages([38])).
et_clause_scope('c155_2025_et_00097','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00098','ET 8.2','8.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação a venda da solução com a prestação de serviço de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 sistema de filtro de conteúdo web McAfee Secure Web Gateway ou Skyhigh Secure Web Gateway.').
clause_of('c155_2025_et_00098','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',98,'8.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação a venda da solução com a prestação de serviço de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 sistema de filtro de conteúdo web McAfee Secure Web Gateway ou Skyhigh Secure Web Gateway.').
et_source_item('et_ocs_155_2025',98,'8.2').
et_source_location('et_ocs_155_2025',98,pages([38])).
et_specification('et_ocs_155_2025',98,'secure_web_gateway_subscription_and_support','documented_item','8.2. Consideram-se objetos da mesma natureza ou similares ao da presente Licitação a venda da solução com a prestação de serviço de suporte técnico por, pelo menos, 12 (doze) meses consecutivos, para no mínimo 1 sistema de filtro de conteúdo web McAfee Secure Web Gateway ou Skyhigh Secure Web Gateway.').
et_provenance('c155_2025_et_00098','et_ocs_155_2025',paragraphs([98])).
et_provenance_page('c155_2025_et_00098','et_ocs_155_2025',pages([38])).
et_clause_scope('c155_2025_et_00098','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00099','ET 8.3','8.3. O atestado deverá conter as seguintes informações mínimas:').
clause_of('c155_2025_et_00099','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',99,'8.3. O atestado deverá conter as seguintes informações mínimas:').
et_source_item('et_ocs_155_2025',99,'8.3').
et_source_location('et_ocs_155_2025',99,pages([38])).
et_specification('et_ocs_155_2025',99,'secure_web_gateway_subscription_and_support','documented_item','8.3. O atestado deverá conter as seguintes informações mínimas:').
et_provenance('c155_2025_et_00099','et_ocs_155_2025',paragraphs([99])).
et_provenance_page('c155_2025_et_00099','et_ocs_155_2025',pages([38])).
et_clause_scope('c155_2025_et_00099','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00100','ET 8.3.1','8.3.1. Nome comercial da(s) sociedade(s) atestante(s);').
clause_of('c155_2025_et_00100','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',100,'8.3.1. Nome comercial da(s) sociedade(s) atestante(s);').
et_source_item('et_ocs_155_2025',100,'8.3.1').
et_source_location('et_ocs_155_2025',100,pages([38])).
et_specification('et_ocs_155_2025',100,'secure_web_gateway_subscription_and_support','documented_item','8.3.1. Nome comercial da(s) sociedade(s) atestante(s);').
et_provenance('c155_2025_et_00100','et_ocs_155_2025',paragraphs([100])).
et_provenance_page('c155_2025_et_00100','et_ocs_155_2025',pages([38])).
et_clause_scope('c155_2025_et_00100','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00101','ET 8.3.2','8.3.2. O período de execução do serviço;').
clause_of('c155_2025_et_00101','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',101,'8.3.2. O período de execução do serviço;').
et_source_item('et_ocs_155_2025',101,'8.3.2').
et_source_location('et_ocs_155_2025',101,pages([38])).
et_specification('et_ocs_155_2025',101,'secure_web_gateway_subscription_and_support','documented_item','8.3.2. O período de execução do serviço;').
et_provenance('c155_2025_et_00101','et_ocs_155_2025',paragraphs([101])).
et_provenance_page('c155_2025_et_00101','et_ocs_155_2025',pages([38])).
et_clause_scope('c155_2025_et_00101','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00102','ET 8.3.3','8.3.3. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; e').
clause_of('c155_2025_et_00102','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',102,'8.3.3. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; e').
et_source_item('et_ocs_155_2025',102,'8.3.3').
et_source_location('et_ocs_155_2025',102,pages([38])).
et_specification('et_ocs_155_2025',102,'secure_web_gateway_subscription_and_support','documented_item','8.3.3. Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; e').
et_provenance('c155_2025_et_00102','et_ocs_155_2025',paragraphs([102])).
et_provenance_page('c155_2025_et_00102','et_ocs_155_2025',pages([38])).
et_clause_scope('c155_2025_et_00102','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00103','ET 8.3.4','8.3.4. Data da emissão do(s) atestado(s).').
clause_of('c155_2025_et_00103','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',103,'8.3.4. Data da emissão do(s) atestado(s).').
et_source_item('et_ocs_155_2025',103,'8.3.4').
et_source_location('et_ocs_155_2025',103,pages([38])).
et_specification('et_ocs_155_2025',103,'secure_web_gateway_subscription_and_support','documented_item','8.3.4. Data da emissão do(s) atestado(s).').
et_provenance('c155_2025_et_00103','et_ocs_155_2025',paragraphs([103])).
et_provenance_page('c155_2025_et_00103','et_ocs_155_2025',pages([38])).
et_clause_scope('c155_2025_et_00103','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00104','ET 8.4','8.4. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
clause_of('c155_2025_et_00104','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',104,'8.4. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
et_source_item('et_ocs_155_2025',104,'8.4').
et_source_location('et_ocs_155_2025',104,pages([38])).
et_specification('et_ocs_155_2025',104,'secure_web_gateway_subscription_and_support','documented_item','8.4. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
et_provenance('c155_2025_et_00104','et_ocs_155_2025',paragraphs([104])).
et_provenance_page('c155_2025_et_00104','et_ocs_155_2025',pages([38])).
et_clause_scope('c155_2025_et_00104','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00105','ET 9','9. PRAZO DE VIGÊNCIA DO CONTRATO').
clause_of('c155_2025_et_00105','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',105,'9. PRAZO DE VIGÊNCIA DO CONTRATO').
et_source_item('et_ocs_155_2025',105,'9').
et_source_location('et_ocs_155_2025',105,pages([38])).
et_specification('et_ocs_155_2025',105,'secure_web_gateway_subscription_and_support','documented_item','9. PRAZO DE VIGÊNCIA DO CONTRATO').
et_provenance('c155_2025_et_00105','et_ocs_155_2025',paragraphs([105])).
et_provenance_page('c155_2025_et_00105','et_ocs_155_2025',pages([38])).
et_clause_scope('c155_2025_et_00105','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00106','ET 9.1','9.1. O CONTRATO a ser celebrado com a vencedora do certame deverá observar as seguintes vigências:').
clause_of('c155_2025_et_00106','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',106,'9.1. O CONTRATO a ser celebrado com a vencedora do certame deverá observar as seguintes vigências:').
et_source_item('et_ocs_155_2025',106,'9.1').
et_source_location('et_ocs_155_2025',106,pages([38])).
et_specification('et_ocs_155_2025',106,'secure_web_gateway_subscription_and_support','documented_item','9.1. O CONTRATO a ser celebrado com a vencedora do certame deverá observar as seguintes vigências:').
et_provenance('c155_2025_et_00106','et_ocs_155_2025',paragraphs([106])).
et_provenance_page('c155_2025_et_00106','et_ocs_155_2025',pages([38])).
et_clause_scope('c155_2025_et_00106','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00107','ET 9.1.1','9.1.1. Até 1(um) mês, a contar da assinatura do contrato, para a entrega e validação das subscrições, conforme prazos estabelecidos, e uma margem de segurança, encerrando- se com a emissão do “Termo de Recebimento Definitivo – Primeiro Período”;').
clause_of('c155_2025_et_00107','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',107,'9.1.1. Até 1(um) mês, a contar da assinatura do contrato, para a entrega e validação das subscrições, conforme prazos estabelecidos, e uma margem de segurança, encerrando- se com a emissão do “Termo de Recebimento Definitivo – Primeiro Período”;').
et_source_item('et_ocs_155_2025',107,'9.1.1').
et_source_location('et_ocs_155_2025',107,pages([38])).
et_specification('et_ocs_155_2025',107,'secure_web_gateway_subscription_and_support','documented_item','9.1.1. Até 1(um) mês, a contar da assinatura do contrato, para a entrega e validação das subscrições, conforme prazos estabelecidos, e uma margem de segurança, encerrando- se com a emissão do “Termo de Recebimento Definitivo – Primeiro Período”;').
et_provenance('c155_2025_et_00107','et_ocs_155_2025',paragraphs([107])).
et_provenance_page('c155_2025_et_00107','et_ocs_155_2025',pages([38])).
et_clause_scope('c155_2025_et_00107','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00108','ET 9.1.2','9.1.2. 36 (trinta e seis) meses, com possibilidade de prorrogação até 60 (sessenta) meses, contados da emissão do primeiro registro das subscrições no site do fabricante na conta do BNDES e emissão do “Termo de Recebimento Definitivo – Primeiro Período”, no que se refere ao serviço de subscrição do software.').
clause_of('c155_2025_et_00108','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',108,'9.1.2. 36 (trinta e seis) meses, com possibilidade de prorrogação até 60 (sessenta) meses, contados da emissão do primeiro registro das subscrições no site do fabricante na conta do BNDES e emissão do “Termo de Recebimento Definitivo – Primeiro Período”, no que se refere ao serviço de subscrição do software.').
et_source_item('et_ocs_155_2025',108,'9.1.2').
et_source_location('et_ocs_155_2025',108,pages([39])).
et_specification('et_ocs_155_2025',108,'secure_web_gateway_subscription_and_support','documented_item','9.1.2. 36 (trinta e seis) meses, com possibilidade de prorrogação até 60 (sessenta) meses, contados da emissão do primeiro registro das subscrições no site do fabricante na conta do BNDES e emissão do “Termo de Recebimento Definitivo – Primeiro Período”, no que se refere ao serviço de subscrição do software.').
et_provenance('c155_2025_et_00108','et_ocs_155_2025',paragraphs([108])).
et_provenance_page('c155_2025_et_00108','et_ocs_155_2025',pages([39])).
et_clause_scope('c155_2025_et_00108','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00109','ET 10','10. CONDIÇÕES DE PAGAMENTO').
clause_of('c155_2025_et_00109','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',109,'10. CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_155_2025',109,'10').
et_source_location('et_ocs_155_2025',109,pages([39])).
et_specification('et_ocs_155_2025',109,'secure_web_gateway_subscription_and_support','documented_item','10. CONDIÇÕES DE PAGAMENTO').
et_provenance('c155_2025_et_00109','et_ocs_155_2025',paragraphs([109])).
et_provenance_page('c155_2025_et_00109','et_ocs_155_2025',pages([39])).
et_clause_scope('c155_2025_et_00109','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00110','ET 10.1','10.1. O BNDES efetuará o pagamento referente as subscrições, conforme abaixo:').
clause_of('c155_2025_et_00110','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',110,'10.1. O BNDES efetuará o pagamento referente as subscrições, conforme abaixo:').
et_source_item('et_ocs_155_2025',110,'10.1').
et_source_location('et_ocs_155_2025',110,pages([39])).
et_specification('et_ocs_155_2025',110,'secure_web_gateway_subscription_and_support','documented_item','10.1. O BNDES efetuará o pagamento referente as subscrições, conforme abaixo:').
et_provenance('c155_2025_et_00110','et_ocs_155_2025',paragraphs([110])).
et_provenance_page('c155_2025_et_00110','et_ocs_155_2025',pages([39])).
et_clause_scope('c155_2025_et_00110','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00111','ET 10.1.1','10.1.1. Após a emissão do “Termo de Recebimento Definitivo – Primeiro Período” de acordo com o item 5.2.1, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
clause_of('c155_2025_et_00111','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',111,'10.1.1. Após a emissão do “Termo de Recebimento Definitivo – Primeiro Período” de acordo com o item 5.2.1, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
et_source_item('et_ocs_155_2025',111,'10.1.1').
et_source_location('et_ocs_155_2025',111,pages([39])).
et_specification('et_ocs_155_2025',111,'secure_web_gateway_subscription_and_support','documented_item','10.1.1. Após a emissão do “Termo de Recebimento Definitivo – Primeiro Período” de acordo com o item 5.2.1, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
et_provenance('c155_2025_et_00111','et_ocs_155_2025',paragraphs([111])).
et_provenance_page('c155_2025_et_00111','et_ocs_155_2025',pages([39])).
et_clause_scope('c155_2025_et_00111','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00112','ET 10.1.2','10.1.2. Após a emissão do “Termo de Recebimento Definitivo – Segundo Período” de acordo com item 5.2.2, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
clause_of('c155_2025_et_00112','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',112,'10.1.2. Após a emissão do “Termo de Recebimento Definitivo – Segundo Período” de acordo com item 5.2.2, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
et_source_item('et_ocs_155_2025',112,'10.1.2').
et_source_location('et_ocs_155_2025',112,pages([39])).
et_specification('et_ocs_155_2025',112,'secure_web_gateway_subscription_and_support','documented_item','10.1.2. Após a emissão do “Termo de Recebimento Definitivo – Segundo Período” de acordo com item 5.2.2, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
et_provenance('c155_2025_et_00112','et_ocs_155_2025',paragraphs([112])).
et_provenance_page('c155_2025_et_00112','et_ocs_155_2025',pages([39])).
et_clause_scope('c155_2025_et_00112','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00113','ET 10.1.3','10.1.3. Após a emissão do “Termo de Recebimento Definitivo – Terceiro Período” de acordo com item 5.2.3, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
clause_of('c155_2025_et_00113','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',113,'10.1.3. Após a emissão do “Termo de Recebimento Definitivo – Terceiro Período” de acordo com item 5.2.3, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
et_source_item('et_ocs_155_2025',113,'10.1.3').
et_source_location('et_ocs_155_2025',113,pages([39])).
et_specification('et_ocs_155_2025',113,'secure_web_gateway_subscription_and_support','documented_item','10.1.3. Após a emissão do “Termo de Recebimento Definitivo – Terceiro Período” de acordo com item 5.2.3, será pago o valor de 1 (um) ano da quantidade de subscrições solicitadas;').
et_provenance('c155_2025_et_00113','et_ocs_155_2025',paragraphs([113])).
et_provenance_page('c155_2025_et_00113','et_ocs_155_2025',pages([39])).
et_clause_scope('c155_2025_et_00113','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00114','ET 10.2','10.2. O BNDES realizará pagamento apenas das subscrições ativas cujo respectivo Termo de Recebimento Definitivo tenha sido emitido.').
clause_of('c155_2025_et_00114','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',114,'10.2. O BNDES realizará pagamento apenas das subscrições ativas cujo respectivo Termo de Recebimento Definitivo tenha sido emitido.').
et_source_item('et_ocs_155_2025',114,'10.2').
et_source_location('et_ocs_155_2025',114,pages([39])).
et_specification('et_ocs_155_2025',114,'secure_web_gateway_subscription_and_support','documented_item','10.2. O BNDES realizará pagamento apenas das subscrições ativas cujo respectivo Termo de Recebimento Definitivo tenha sido emitido.').
et_provenance('c155_2025_et_00114','et_ocs_155_2025',paragraphs([114])).
et_provenance_page('c155_2025_et_00114','et_ocs_155_2025',pages([39])).
et_clause_scope('c155_2025_et_00114','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00115','ET 10.3','10.3. Serão observados os seguintes procedimentos e prazos relativos ao pagamento dos serviços contratados:').
clause_of('c155_2025_et_00115','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',115,'10.3. Serão observados os seguintes procedimentos e prazos relativos ao pagamento dos serviços contratados:').
et_source_item('et_ocs_155_2025',115,'10.3').
et_source_location('et_ocs_155_2025',115,pages([39])).
et_specification('et_ocs_155_2025',115,'secure_web_gateway_subscription_and_support','documented_item','10.3. Serão observados os seguintes procedimentos e prazos relativos ao pagamento dos serviços contratados:').
et_provenance('c155_2025_et_00115','et_ocs_155_2025',paragraphs([115])).
et_provenance_page('c155_2025_et_00115','et_ocs_155_2025',pages([39])).
et_clause_scope('c155_2025_et_00115','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00116','ET 10.3.1','10.3.1. Após a emissão de cada Termo de Recebimento Definitivo será pago o valor anual referente ao serviço, constantes do referido termo, em até 10 (dez) dias úteis, após a apresentação da Nota Fiscal/Fatura do serviço.').
clause_of('c155_2025_et_00116','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',116,'10.3.1. Após a emissão de cada Termo de Recebimento Definitivo será pago o valor anual referente ao serviço, constantes do referido termo, em até 10 (dez) dias úteis, após a apresentação da Nota Fiscal/Fatura do serviço.').
et_source_item('et_ocs_155_2025',116,'10.3.1').
et_source_location('et_ocs_155_2025',116,pages([39])).
et_specification('et_ocs_155_2025',116,'secure_web_gateway_subscription_and_support','documented_item','10.3.1. Após a emissão de cada Termo de Recebimento Definitivo será pago o valor anual referente ao serviço, constantes do referido termo, em até 10 (dez) dias úteis, após a apresentação da Nota Fiscal/Fatura do serviço.').
et_provenance('c155_2025_et_00116','et_ocs_155_2025',paragraphs([116])).
et_provenance_page('c155_2025_et_00116','et_ocs_155_2025',pages([39])).
et_clause_scope('c155_2025_et_00116','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00117','ET 10.3.2','10.3.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico ele deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento;').
clause_of('c155_2025_et_00117','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',117,'10.3.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico ele deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento;').
et_source_item('et_ocs_155_2025',117,'10.3.2').
et_source_location('et_ocs_155_2025',117,pages([39])).
et_specification('et_ocs_155_2025',117,'secure_web_gateway_subscription_and_support','documented_item','10.3.2. Para toda efetivação de pagamento, a CONTRATADA deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico ele deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento;').
et_provenance('c155_2025_et_00117','et_ocs_155_2025',paragraphs([117])).
et_provenance_page('c155_2025_et_00117','et_ocs_155_2025',pages([39])).
et_clause_scope('c155_2025_et_00117','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00118','ET 10.3.3','10.3.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, a CONTRATADA deverá emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c155_2025_et_00118','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',118,'10.3.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, a CONTRATADA deverá emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_155_2025',118,'10.3.3').
et_source_location('et_ocs_155_2025',118,pages([39])).
et_specification('et_ocs_155_2025',118,'secure_web_gateway_subscription_and_support','documented_item','10.3.3. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, a CONTRATADA deverá emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_provenance('c155_2025_et_00118','et_ocs_155_2025',paragraphs([118])).
et_provenance_page('c155_2025_et_00118','et_ocs_155_2025',pages([39])).
et_clause_scope('c155_2025_et_00118','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00119','ET 10.4','10.4. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
clause_of('c155_2025_et_00119','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',119,'10.4. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
et_source_item('et_ocs_155_2025',119,'10.4').
et_source_location('et_ocs_155_2025',119,pages([39])).
et_specification('et_ocs_155_2025',119,'secure_web_gateway_subscription_and_support','documented_item','10.4. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
et_provenance('c155_2025_et_00119','et_ocs_155_2025',paragraphs([119])).
et_provenance_page('c155_2025_et_00119','et_ocs_155_2025',pages([39])).
et_clause_scope('c155_2025_et_00119','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00120','ET 11','11. PENALIDADES').
clause_of('c155_2025_et_00120','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',120,'11. PENALIDADES').
et_source_item('et_ocs_155_2025',120,'11').
et_source_location('et_ocs_155_2025',120,pages([40])).
et_specification('et_ocs_155_2025',120,'secure_web_gateway_subscription_and_support','documented_item','11. PENALIDADES').
et_provenance('c155_2025_et_00120','et_ocs_155_2025',paragraphs([120])).
et_provenance_page('c155_2025_et_00120','et_ocs_155_2025',pages([40])).
et_clause_scope('c155_2025_et_00120','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00121','ET 11.1','11.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
clause_of('c155_2025_et_00121','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',121,'11.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_source_item('et_ocs_155_2025',121,'11.1').
et_source_location('et_ocs_155_2025',121,pages([40])).
et_specification('et_ocs_155_2025',121,'secure_web_gateway_subscription_and_support','documented_item','11.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_provenance('c155_2025_et_00121','et_ocs_155_2025',paragraphs([121])).
et_provenance_page('c155_2025_et_00121','et_ocs_155_2025',pages([40])).
et_clause_scope('c155_2025_et_00121','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00122','ET 11.1.1','11.1.1. Advertência;').
clause_of('c155_2025_et_00122','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',122,'11.1.1. Advertência;').
et_source_item('et_ocs_155_2025',122,'11.1.1').
et_source_location('et_ocs_155_2025',122,pages([40])).
et_specification('et_ocs_155_2025',122,'secure_web_gateway_subscription_and_support','documented_item','11.1.1. Advertência;').
et_provenance('c155_2025_et_00122','et_ocs_155_2025',paragraphs([122])).
et_provenance_page('c155_2025_et_00122','et_ocs_155_2025',pages([40])).
et_clause_scope('c155_2025_et_00122','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00123','ET 11.1.2','11.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
clause_of('c155_2025_et_00123','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',123,'11.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
et_source_item('et_ocs_155_2025',123,'11.1.2').
et_source_location('et_ocs_155_2025',123,pages([40])).
et_specification('et_ocs_155_2025',123,'secure_web_gateway_subscription_and_support','documented_item','11.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
et_provenance('c155_2025_et_00123','et_ocs_155_2025',paragraphs([123])).
et_provenance_page('c155_2025_et_00123','et_ocs_155_2025',pages([40])).
et_clause_scope('c155_2025_et_00123','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00124','ET 11.1.3','11.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
clause_of('c155_2025_et_00124','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',124,'11.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_source_item('et_ocs_155_2025',124,'11.1.3').
et_source_location('et_ocs_155_2025',124,pages([40])).
et_specification('et_ocs_155_2025',124,'secure_web_gateway_subscription_and_support','documented_item','11.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_provenance('c155_2025_et_00124','et_ocs_155_2025',paragraphs([124])).
et_provenance_page('c155_2025_et_00124','et_ocs_155_2025',pages([40])).
et_clause_scope('c155_2025_et_00124','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00125','ET 11.1.4','11.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c155_2025_et_00125','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',125,'11.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_source_item('et_ocs_155_2025',125,'11.1.4').
et_source_location('et_ocs_155_2025',125,pages([40])).
et_specification('et_ocs_155_2025',125,'secure_web_gateway_subscription_and_support','documented_item','11.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_provenance('c155_2025_et_00125','et_ocs_155_2025',paragraphs([125])).
et_provenance_page('c155_2025_et_00125','et_ocs_155_2025',pages([40])).
et_clause_scope('c155_2025_et_00125','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00126','ET 11.2','11.2. O valor da multa poderá ser descontado da nota fiscal, da garantia contratual ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of('c155_2025_et_00126','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',126,'11.2. O valor da multa poderá ser descontado da nota fiscal, da garantia contratual ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_item('et_ocs_155_2025',126,'11.2').
et_source_location('et_ocs_155_2025',126,pages([40])).
et_specification('et_ocs_155_2025',126,'secure_web_gateway_subscription_and_support','documented_item','11.2. O valor da multa poderá ser descontado da nota fiscal, da garantia contratual ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_provenance('c155_2025_et_00126','et_ocs_155_2025',paragraphs([126])).
et_provenance_page('c155_2025_et_00126','et_ocs_155_2025',pages([40])).
et_clause_scope('c155_2025_et_00126','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00127','ET 11.3','11.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
clause_of('c155_2025_et_00127','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',127,'11.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_source_item('et_ocs_155_2025',127,'11.3').
et_source_location('et_ocs_155_2025',127,pages([40])).
et_specification('et_ocs_155_2025',127,'secure_web_gateway_subscription_and_support','documented_item','11.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_provenance('c155_2025_et_00127','et_ocs_155_2025',paragraphs([127])).
et_provenance_page('c155_2025_et_00127','et_ocs_155_2025',pages([40])).
et_clause_scope('c155_2025_et_00127','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00128','ET 11.4','11.4. O somatório de todas as penalidades aplicadas em razão do item 11.1 estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
clause_of('c155_2025_et_00128','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',128,'11.4. O somatório de todas as penalidades aplicadas em razão do item 11.1 estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_source_item('et_ocs_155_2025',128,'11.4').
et_source_location('et_ocs_155_2025',128,pages([40])).
et_specification('et_ocs_155_2025',128,'secure_web_gateway_subscription_and_support','documented_item','11.4. O somatório de todas as penalidades aplicadas em razão do item 11.1 estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_provenance('c155_2025_et_00128','et_ocs_155_2025',paragraphs([128])).
et_provenance_page('c155_2025_et_00128','et_ocs_155_2025',pages([40])).
et_clause_scope('c155_2025_et_00128','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00129','ET 11.5','11.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
clause_of('c155_2025_et_00129','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',129,'11.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_item('et_ocs_155_2025',129,'11.5').
et_source_location('et_ocs_155_2025',129,pages([40])).
et_specification('et_ocs_155_2025',129,'secure_web_gateway_subscription_and_support','documented_item','11.5. A aplicação das sanções previstas não impede a rescisão unilateral do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_provenance('c155_2025_et_00129','et_ocs_155_2025',paragraphs([129])).
et_provenance_page('c155_2025_et_00129','et_ocs_155_2025',pages([40])).
et_clause_scope('c155_2025_et_00129','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00130','ET 12','12. GARANTIA CONTRATUAL').
clause_of('c155_2025_et_00130','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',130,'12. GARANTIA CONTRATUAL').
et_source_item('et_ocs_155_2025',130,'12').
et_source_location('et_ocs_155_2025',130,pages([40])).
et_specification('et_ocs_155_2025',130,'secure_web_gateway_subscription_and_support','documented_item','12. GARANTIA CONTRATUAL').
et_provenance('c155_2025_et_00130','et_ocs_155_2025',paragraphs([130])).
et_provenance_page('c155_2025_et_00130','et_ocs_155_2025',pages([40])).
et_clause_scope('c155_2025_et_00130','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00131','ET 12.1','12.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
clause_of('c155_2025_et_00131','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',131,'12.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
et_source_item('et_ocs_155_2025',131,'12.1').
et_source_location('et_ocs_155_2025',131,pages([40])).
et_specification('et_ocs_155_2025',131,'secure_web_gateway_subscription_and_support','documented_item','12.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
et_provenance('c155_2025_et_00131','et_ocs_155_2025',paragraphs([131])).
et_provenance_page('c155_2025_et_00131','et_ocs_155_2025',pages([40])).
et_clause_scope('c155_2025_et_00131','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00132','ET 13','13. REAJUSTE').
clause_of('c155_2025_et_00132','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',132,'13. REAJUSTE').
et_source_item('et_ocs_155_2025',132,'13').
et_source_location('et_ocs_155_2025',132,pages([40])).
et_specification('et_ocs_155_2025',132,'secure_web_gateway_subscription_and_support','documented_item','13. REAJUSTE').
et_provenance('c155_2025_et_00132','et_ocs_155_2025',paragraphs([132])).
et_provenance_page('c155_2025_et_00132','et_ocs_155_2025',pages([40])).
et_clause_scope('c155_2025_et_00132','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00133','ET 13.1','13.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica').
clause_of('c155_2025_et_00133','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',133,'13.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica').
et_source_item('et_ocs_155_2025',133,'13.1').
et_source_location('et_ocs_155_2025',133,pages([40])).
et_specification('et_ocs_155_2025',133,'secure_web_gateway_subscription_and_support','documented_item','13.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica').
et_provenance('c155_2025_et_00133','et_ocs_155_2025',paragraphs([133])).
et_provenance_page('c155_2025_et_00133','et_ocs_155_2025',pages([40])).
et_clause_scope('c155_2025_et_00133','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00134','ET 13.1','Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
clause_of('c155_2025_et_00134','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',134,'Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_source_item('et_ocs_155_2025',134,'pagina_41').
et_source_location('et_ocs_155_2025',134,pages([41])).
et_specification('et_ocs_155_2025',134,'secure_web_gateway_subscription_and_support','documented_item','Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_provenance('c155_2025_et_00134','et_ocs_155_2025',paragraphs([134])).
et_provenance_page('c155_2025_et_00134','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00134','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00135','ET 14','14. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S)').
clause_of('c155_2025_et_00135','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',135,'14. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S)').
et_source_item('et_ocs_155_2025',135,'14').
et_source_location('et_ocs_155_2025',135,pages([41])).
et_specification('et_ocs_155_2025',135,'secure_web_gateway_subscription_and_support','documented_item','14. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S)').
et_provenance('c155_2025_et_00135','et_ocs_155_2025',paragraphs([135])).
et_provenance_page('c155_2025_et_00135','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00135','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00136','ET 14.1','14.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
clause_of('c155_2025_et_00136','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',136,'14.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
et_source_item('et_ocs_155_2025',136,'14.1').
et_source_location('et_ocs_155_2025',136,pages([41])).
et_specification('et_ocs_155_2025',136,'secure_web_gateway_subscription_and_support','documented_item','14.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
et_provenance('c155_2025_et_00136','et_ocs_155_2025',paragraphs([136])).
et_provenance_page('c155_2025_et_00136','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00136','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00137','ET 14.1.1','14.1.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço;').
clause_of('c155_2025_et_00137','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',137,'14.1.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço;').
et_source_item('et_ocs_155_2025',137,'14.1.1').
et_source_location('et_ocs_155_2025',137,pages([41])).
et_specification('et_ocs_155_2025',137,'secure_web_gateway_subscription_and_support','documented_item','14.1.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço;').
et_provenance('c155_2025_et_00137','et_ocs_155_2025',paragraphs([137])).
et_provenance_page('c155_2025_et_00137','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00137','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00138','ET 14.1.2','14.1.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES;').
clause_of('c155_2025_et_00138','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',138,'14.1.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES;').
et_source_item('et_ocs_155_2025',138,'14.1.2').
et_source_location('et_ocs_155_2025',138,pages([41])).
et_specification('et_ocs_155_2025',138,'secure_web_gateway_subscription_and_support','documented_item','14.1.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES;').
et_provenance('c155_2025_et_00138','et_ocs_155_2025',paragraphs([138])).
et_provenance_page('c155_2025_et_00138','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00138','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00139','ET 14.1.2.1','14.1.2.1. É responsabilidade do preposto:').
clause_of('c155_2025_et_00139','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',139,'14.1.2.1. É responsabilidade do preposto:').
et_source_item('et_ocs_155_2025',139,'14.1.2.1').
et_source_location('et_ocs_155_2025',139,pages([41])).
et_specification('et_ocs_155_2025',139,'secure_web_gateway_subscription_and_support','documented_item','14.1.2.1. É responsabilidade do preposto:').
et_provenance('c155_2025_et_00139','et_ocs_155_2025',paragraphs([139])).
et_provenance_page('c155_2025_et_00139','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00139','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00140','ET 14.1.2.1.1','14.1.2.1.1. Acompanhar o processo de atualizações da solução;').
clause_of('c155_2025_et_00140','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',140,'14.1.2.1.1. Acompanhar o processo de atualizações da solução;').
et_source_item('et_ocs_155_2025',140,'14.1.2.1.1').
et_source_location('et_ocs_155_2025',140,pages([41])).
et_specification('et_ocs_155_2025',140,'secure_web_gateway_subscription_and_support','documented_item','14.1.2.1.1. Acompanhar o processo de atualizações da solução;').
et_provenance('c155_2025_et_00140','et_ocs_155_2025',paragraphs([140])).
et_provenance_page('c155_2025_et_00140','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00140','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00141','ET 14.1.2.1.2','14.1.2.1.2. Manter atualizados os meios de abertura de chamados;').
clause_of('c155_2025_et_00141','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',141,'14.1.2.1.2. Manter atualizados os meios de abertura de chamados;').
et_source_item('et_ocs_155_2025',141,'14.1.2.1.2').
et_source_location('et_ocs_155_2025',141,pages([41])).
et_specification('et_ocs_155_2025',141,'secure_web_gateway_subscription_and_support','documented_item','14.1.2.1.2. Manter atualizados os meios de abertura de chamados;').
et_provenance('c155_2025_et_00141','et_ocs_155_2025',paragraphs([141])).
et_provenance_page('c155_2025_et_00141','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00141','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00142','ET 14.1.2.1.3','14.1.2.1.3. Agir como interlocutor ou designar técnico responsável para acompanhar chamados técnicos abertos;').
clause_of('c155_2025_et_00142','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',142,'14.1.2.1.3. Agir como interlocutor ou designar técnico responsável para acompanhar chamados técnicos abertos;').
et_source_item('et_ocs_155_2025',142,'14.1.2.1.3').
et_source_location('et_ocs_155_2025',142,pages([41])).
et_specification('et_ocs_155_2025',142,'secure_web_gateway_subscription_and_support','documented_item','14.1.2.1.3. Agir como interlocutor ou designar técnico responsável para acompanhar chamados técnicos abertos;').
et_provenance('c155_2025_et_00142','et_ocs_155_2025',paragraphs([142])).
et_provenance_page('c155_2025_et_00142','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00142','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00143','ET 14.1.2.1.4','14.1.2.1.4. Garantir que os prazos estabelecidos no item 3.5 sejam cumpridos.').
clause_of('c155_2025_et_00143','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',143,'14.1.2.1.4. Garantir que os prazos estabelecidos no item 3.5 sejam cumpridos.').
et_source_item('et_ocs_155_2025',143,'14.1.2.1.4').
et_source_location('et_ocs_155_2025',143,pages([41])).
et_specification('et_ocs_155_2025',143,'secure_web_gateway_subscription_and_support','documented_item','14.1.2.1.4. Garantir que os prazos estabelecidos no item 3.5 sejam cumpridos.').
et_provenance('c155_2025_et_00143','et_ocs_155_2025',paragraphs([143])).
et_provenance_page('c155_2025_et_00143','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00143','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00144','ET 14.1.3','14.1.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c155_2025_et_00144','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',144,'14.1.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_155_2025',144,'14.1.3').
et_source_location('et_ocs_155_2025',144,pages([41])).
et_specification('et_ocs_155_2025',144,'secure_web_gateway_subscription_and_support','documented_item','14.1.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_provenance('c155_2025_et_00144','et_ocs_155_2025',paragraphs([144])).
et_provenance_page('c155_2025_et_00144','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00144','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00145','ET 14.1.4','14.1.4. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
clause_of('c155_2025_et_00145','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',145,'14.1.4. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
et_source_item('et_ocs_155_2025',145,'14.1.4').
et_source_location('et_ocs_155_2025',145,pages([41])).
et_specification('et_ocs_155_2025',145,'secure_web_gateway_subscription_and_support','documented_item','14.1.4. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
et_provenance('c155_2025_et_00145','et_ocs_155_2025',paragraphs([145])).
et_provenance_page('c155_2025_et_00145','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00145','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00146','ET 14.1.5','14.1.5. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
clause_of('c155_2025_et_00146','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',146,'14.1.5. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
et_source_item('et_ocs_155_2025',146,'14.1.5').
et_source_location('et_ocs_155_2025',146,pages([41])).
et_specification('et_ocs_155_2025',146,'secure_web_gateway_subscription_and_support','documented_item','14.1.5. Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), cuja minuta é apresentada no Edital, assinado pelos profissionais;').
et_provenance('c155_2025_et_00146','et_ocs_155_2025',paragraphs([146])).
et_provenance_page('c155_2025_et_00146','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00146','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00147','ET 14.1.6','14.1.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
clause_of('c155_2025_et_00147','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',147,'14.1.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_source_item('et_ocs_155_2025',147,'14.1.6').
et_source_location('et_ocs_155_2025',147,pages([41])).
et_specification('et_ocs_155_2025',147,'secure_web_gateway_subscription_and_support','documented_item','14.1.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_provenance('c155_2025_et_00147','et_ocs_155_2025',paragraphs([147])).
et_provenance_page('c155_2025_et_00147','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00147','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00148','ET 14.1.7','14.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c155_2025_et_00148','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',148,'14.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_item('et_ocs_155_2025',148,'14.1.7').
et_source_location('et_ocs_155_2025',148,pages([41])).
et_specification('et_ocs_155_2025',148,'secure_web_gateway_subscription_and_support','documented_item','14.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_provenance('c155_2025_et_00148','et_ocs_155_2025',paragraphs([148])).
et_provenance_page('c155_2025_et_00148','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00148','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00149','ET 14.1.8','14.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of('c155_2025_et_00149','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',149,'14.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_source_item('et_ocs_155_2025',149,'14.1.8').
et_source_location('et_ocs_155_2025',149,pages([41])).
et_specification('et_ocs_155_2025',149,'secure_web_gateway_subscription_and_support','documented_item','14.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_provenance('c155_2025_et_00149','et_ocs_155_2025',paragraphs([149])).
et_provenance_page('c155_2025_et_00149','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00149','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00150','ET 14.1.9','14.1.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização').
clause_of('c155_2025_et_00150','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',150,'14.1.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização').
et_source_item('et_ocs_155_2025',150,'14.1.9').
et_source_location('et_ocs_155_2025',150,pages([41])).
et_specification('et_ocs_155_2025',150,'secure_web_gateway_subscription_and_support','documented_item','14.1.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização').
et_provenance('c155_2025_et_00150','et_ocs_155_2025',paragraphs([150])).
et_provenance_page('c155_2025_et_00150','et_ocs_155_2025',pages([41])).
et_clause_scope('c155_2025_et_00150','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00151','ET 14.1.9','ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
clause_of('c155_2025_et_00151','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',151,'ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
et_source_item('et_ocs_155_2025',151,'pagina_42').
et_source_location('et_ocs_155_2025',151,pages([42])).
et_specification('et_ocs_155_2025',151,'secure_web_gateway_subscription_and_support','documented_item','ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA.').
et_provenance('c155_2025_et_00151','et_ocs_155_2025',paragraphs([151])).
et_provenance_page('c155_2025_et_00151','et_ocs_155_2025',pages([42])).
et_clause_scope('c155_2025_et_00151','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00152','ET 15','15. VALOR ESTIMADO DA LICITAÇÃO').
clause_of('c155_2025_et_00152','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',152,'15. VALOR ESTIMADO DA LICITAÇÃO').
et_source_item('et_ocs_155_2025',152,'15').
et_source_location('et_ocs_155_2025',152,pages([42])).
et_specification('et_ocs_155_2025',152,'secure_web_gateway_subscription_and_support','documented_item','15. VALOR ESTIMADO DA LICITAÇÃO').
et_provenance('c155_2025_et_00152','et_ocs_155_2025',paragraphs([152])).
et_provenance_page('c155_2025_et_00152','et_ocs_155_2025',pages([42])).
et_clause_scope('c155_2025_et_00152','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00153','ET 15.1.1','15.1.1. O valor global máximo estimado para a contratação é de R$ 1.677.263,76 (um milhão, seiscentos e setenta e sete mil, duzentos e sessenta e três reais e setenta e seis centavos).').
clause_of('c155_2025_et_00153','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',153,'15.1.1. O valor global máximo estimado para a contratação é de R$ 1.677.263,76 (um milhão, seiscentos e setenta e sete mil, duzentos e sessenta e três reais e setenta e seis centavos).').
et_source_item('et_ocs_155_2025',153,'15.1.1').
et_source_location('et_ocs_155_2025',153,pages([42])).
et_specification('et_ocs_155_2025',153,'secure_web_gateway_subscription_and_support','documented_item','15.1.1. O valor global máximo estimado para a contratação é de R$ 1.677.263,76 (um milhão, seiscentos e setenta e sete mil, duzentos e sessenta e três reais e setenta e seis centavos).').
et_provenance('c155_2025_et_00153','et_ocs_155_2025',paragraphs([153])).
et_provenance_page('c155_2025_et_00153','et_ocs_155_2025',pages([42])).
et_clause_scope('c155_2025_et_00153','general').
contract_clause('contrato_ocs_155_2025','c155_2025_et_00154','ET 15.2','15.2. Cabe ressaltar que o valor global estimado para o item constitui o máximo aceitável pelo BNDES no procedimento licitatório. Valor unitário Quantidade Valor total anual Objeto anual (A1) (A3) (A2) Subscrição da solução e R$ 559.087,92 suporte técnico da 4.302 R$10,83 - Contratada = A1 x A2 R$ 1.677.263,76 Valor global (36 meses) è = A3 x 3 Figura 1 - Valores máximos estimado').
clause_of('c155_2025_et_00154','contrato_ocs_155_2025').
et_source_paragraph('et_ocs_155_2025',154,'15.2. Cabe ressaltar que o valor global estimado para o item constitui o máximo aceitável pelo BNDES no procedimento licitatório. Valor unitário Quantidade Valor total anual Objeto anual (A1) (A3) (A2) Subscrição da solução e R$ 559.087,92 suporte técnico da 4.302 R$10,83 - Contratada = A1 x A2 R$ 1.677.263,76 Valor global (36 meses) è = A3 x 3 Figura 1 - Valores máximos estimado').
et_source_item('et_ocs_155_2025',154,'15.2').
et_source_location('et_ocs_155_2025',154,pages([42])).
et_specification('et_ocs_155_2025',154,'secure_web_gateway_subscription_and_support','documented_item','15.2. Cabe ressaltar que o valor global estimado para o item constitui o máximo aceitável pelo BNDES no procedimento licitatório. Valor unitário Quantidade Valor total anual Objeto anual (A1) (A3) (A2) Subscrição da solução e R$ 559.087,92 suporte técnico da 4.302 R$10,83 - Contratada = A1 x A2 R$ 1.677.263,76 Valor global (36 meses) è = A3 x 3 Figura 1 - Valores máximos estimado').
et_provenance('c155_2025_et_00154','et_ocs_155_2025',paragraphs([154])).
et_provenance_page('c155_2025_et_00154','et_ocs_155_2025',pages([42])).
et_clause_scope('c155_2025_et_00154','general').
et_document('et_ocs_155_2025','Contrato_OCS_155_2025.pdf','a0f3a53151398d97c15db6168d709a1ccc938fd147dbd4e50ede7fba34c040ae').
et_document_for_contract('et_ocs_155_2025','contrato_ocs_155_2025').
et_document_pdf_pages('et_ocs_155_2025',[29,30,31,32,33,34,35,36,37,38,39,40,41,42]).
et_document_link('et_ocs_155_2025','contrato_ocs_155_2025','c155_2025_main_00004').
annex_document_status('contrato_ocs_155_2025',2,'contract_annex_document').
annex_source_unit('doc_ocs_155_2025',2,'page_43',[43],'ABOUTNET lNFORMATICA LTDA - EPP C.N.P.J.: 07.751.724/0001-16 I.E. 799.118.325.112 Fone/Fax: 11 5612 8200 ANEXO li - PROPOSTA PREGÃO ELETRÔNICO Nº 010/2025 - BNDES LICITANTE: ABOUTNET INFORMATICA LTDA CNPJ: 07.751.724/0001-16 ENDEREÇO: Rua Mediterrâneo, 27, Conj. 11 -Jardim do Mar - São Bernardo do Campo/ SP TELEFONE: (11) 5612-8200 E-MAIL: aboutnet@aboutnet.com.br REPRESENTANTE LEGAL: Delson Athayde Alves NACIONA_LIDADE: Brasileiro ESTADO CIVIL:- PROFISSAO: Empresário FUNÇAO NA SOCIEDADE: Diretor Financeiro RG: CPF: ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ/FILIAL): RAZÃO SOCIAL: ABOUTNET INFORMATICA LTDA CNPJ: 07.751.724/0001-16 ENDEREÇO: Rua Mediterrâneo, 27, Conj. 11 -Jardim do Mar - São Bernardo do Campo/ SP DESCRIÇÃO DO OBJETO OFERTADO: prestação continuada de serviços de subscrições da solução de Secure Web Gateway (SWG) do fabricante Skyhigh, para 4.302 (quatro mil, trezentos e dois) usuários, conforme as especificações do edital e seus anexos. O Licitante ABOUTNET INFORMATICA LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de A$ 1.600.344,00 (Um milhão, seiscentos mil, trezentos e quarenta e quatro reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ ME nº 01 /2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante ABOUTNET INFORMATICA LTDA informa que a validade da presente proposta é de 60 (Sessenta) dias. RUA MEDITERRÂNEO, 27, CJ. 11- ]D. Do MAR- CEP: 09750-420 - SÃO BERNARDO DO CAMPO - SP').
annex_source_unit('doc_ocs_155_2025',2,'page_44',[44],'ABOUTNET INFORMATICA LTDA - EPP C.N.P.J.: 07.751.724/0001-16 I.E. 799.118.325.112 Fone/Fax: 11 5612 8200 Rio de Janeiro, 14 de Abril de 2025. Documento assinado digitalmente DELSONATHAYDEALVES Data: 14/ 04/ 2025 16:09:14-0300 Verifique em https://validar.iti.gov.br ______________________________ Delson Athayde Alves CPF: ****Empresa Optante Pelo Simples Nacional***** RUA MEDITERRÂNEO, 27, CJ. 11 - JD. DO MAR - CEP: 09750-420 - SÃO BERNARDO DO CAMPO - SP').
annex_document_status('contrato_ocs_155_2025',3,'contract_annex_document').
annex_source_unit('doc_ocs_155_2025',3,'page_45',[45],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Alocação Descrição Consequência Medidas Mitigadoras Risco do Risco Diligência da Contratada na Período sem execução contratual. Atraso na cobertura dos O pagamento execução do serviços de referente ao período objeto contratual suporte e de 1 ano só é efetuado Contratada por culpa da orientação técnica após a comprovação Contratada. e aplicação de da subscrição no penalidades. sistema de licenciamento do fabricante. Fatos retardadores ou impeditivos da execução do Atraso na entrega Contrato do licenciamento. Planejamento Contratada próprios do risco Solução SWG empresarial. Risco Atinente ordinário da para de funcionar. Ao Tempo da atividade Execução empresarial ou da execução. Cumprimento pelo BNDES das atividades Atraso na Atraso na entrega necessárias a regular execução do do licenciamento. execução contratual. objeto contratual BNDES Solução SWG O pagamento só é por culpa do para de funcionar. iniciado após o início BNDES da comprovação da prestação do serviço. Perda da 01. Negociação com Período sem condição de fabricante para manter cobertura dos parceira a prestação do serviços de comercial do serviço. BNDES suporte e fabricante por 02. Convocação do orientação parte da segundo colocado no técnica. Contratada certame. 45').
annex_source_unit('doc_ocs_155_2025',3,'page_46',[46],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de Aumento do custo força maior, bem do produto e/ou Revisão de preço. BNDES como o do serviço. retardamento determinado pelo BNDES, que comprovadamen te repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou de mudança da Aumento ou Risco da atividade diminuição do Planejamento Atividade empresarial, Contratada lucro da tributário. Empresarial bem como por Contratada. erro da Contratada na avaliação da hipótese de incidência tributária. 46').
annex_source_unit('doc_ocs_155_2025',3,'page_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Instrumentos Aumento do custo Variação da taxa financeiros do produto e/ou Contratada de câmbio de proteção cambial do serviço. (hedge). Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em Aumento do custo geral e para a Reajuste anual de do produto e/ou BNDES execução do preço. do serviço. objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos na linha anterior, quando superior Planejamento Aumento do custo Contratada ao índice de empresarial. do produto e/ou reajuste previsto do serviço. na Cláusula de Equilíbrio Econômico- Financeiro do Contrato. Perda da Período sem Negociação com condição de cobertura dos fabricante para manter parceira serviços de a prestação do BNDES comercial do suporte e serviço. fabricante por orientação Convocação do parte da técnica. segundo colocado no 47').
annex_source_unit('doc_ocs_155_2025',3,'page_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Contratada certame. Responsabilizaç Geração de ão do BNDES custos Ressarcimento, pela por verbas trabalhistas e/ou Contratada, ou trabalhistas e previdenciários retenção de Riscos previdenciárias para o BNDES, pagamento e Trabalhista e dos profissionais Contratada além de eventuais compensação com Previdenciário da Contratada honorários valores a esta devidos, alocados na advocatícios, da quantia despendida execução do multas e verbas pelo BNDES. objeto sucumbenciais. contratual. Responsabilizaç ão do BNDES por recolhimento Ressarcimento, indevido em pela Contratada, valor menor ou ou retenção de Risco maior que o Débito ou pagamento e Tributário necessário, ou crédito tributário compensação Contratada e Fiscal (não ainda de ou fiscal (não com valores a tributário). ausência de tributário). estas devidos, da recolhimento, quantia quando devido, despendida pelo sem que haja BNDES. culpa do BNDES. Impossibilidade de instalação de atualização e/ou correção Mapeamento de fornecida nos Riscos Problemas na customizações e termos dos técnicos e operação do planejamento na BNDES serviços de operacionais software implementação de suporte, em melhorias do software decorrência de customização realizada pelo BNDES e/ou 48').
annex_source_unit('doc_ocs_155_2025',3,'page_49',[49],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 terceiro a seu serviço. 49').
annex_document_status('contrato_ocs_155_2025',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_155_2025',4,'page_50',[50],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV –TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL ABOUTNET INFORMÁTICA LTDA, com sede e foro na Rua Mediterrâneo, 27, Sala 11, Jardim do Mar, São Bernardo do Campo/SP, CEP 09.750-420 inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.751.724/0001-16, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 155/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 50').
annex_source_unit('doc_ocs_155_2025',4,'page_51',[51],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 155/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 155/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 155/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 51').
annex_source_unit('doc_ocs_155_2025',4,'page_52',[52],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 155/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados 52').
annex_source_unit('doc_ocs_155_2025',4,'page_53',[53],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 155/2025. DE ACORDO, RESPONSÁVEL 53').
annex_document_status('contrato_ocs_155_2025',5,'template_only').
annex_source_unit('doc_ocs_155_2025',5,'page_54',[54],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 155/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 54').
annex_source_unit('doc_ocs_155_2025',5,'page_55',[55],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 155/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 155/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 155/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 55').
annex_source_unit('doc_ocs_155_2025',5,'page_56',[56],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 155/2025, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 56').
annex_source_unit('doc_ocs_155_2025',5,'page_57',[57],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 155/2025, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 57').
document_unit_parent('c155_2025_norm_0001','c155_2025_main_00004').
contract_provenance('c155_2025_norm_0001','doc_ocs_155_2025',paragraphs([4])).
contract_provenance_page('c155_2025_norm_0001','doc_ocs_155_2025',pages([2])).
contract_clause('contrato_ocs_155_2025','c155_2025_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de subscrições da solução de Secure Web Gateway (SWG) do fabricante Skyhigh, para 4.302 (quatro mil, trezentos e dois) usuários, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 010/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c155_2025_norm_0001','contrato_ocs_155_2025').
contract_legal_relation('c155_2025_norm_0001','duty_to_act','c155_2025_provider','perform_contracted_service','none','general').
contract_action_target('c155_2025_norm_0001','perform_contracted_service','secure_web_gateway_subscription_and_support').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c155_2025_lm_0001','duty_to_act').
instance_of('c155_2025_lm_0001','hsp_burden_or_lack').
legal_moment_source('c155_2025_lm_0001','c155_2025_norm_0001').
legal_moment_bearer('c155_2025_lm_0001','c155_2025_provider').
legal_moment_action('c155_2025_lm_0001','perform_contracted_service').
legal_moment_condition('c155_2025_lm_0001','none').
legal_moment_part_of_agreement('c155_2025_lm_0001','contrato_ocs_155_2025').
legal_relation_instance('c155_2025_norm_0001','duty_to_act','c155_2025_provider','perform_contracted_service').
document_unit_parent('c155_2025_norm_0002','c155_2025_main_00151').
contract_provenance('c155_2025_norm_0002','doc_ocs_155_2025',paragraphs([151])).
contract_provenance_page('c155_2025_norm_0002','doc_ocs_155_2025',pages([21])).
contract_clause('contrato_ocs_155_2025','c155_2025_norm_0002','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Eduardo Carneiro da Cunha, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c155_2025_norm_0002','contrato_ocs_155_2025').
contract_legal_relation('c155_2025_norm_0002','right_to_action','c155_2025_customer','audit_contract_execution','none','general').
contract_action_target('c155_2025_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c155_2025_lm_0002','right_to_action').
instance_of('c155_2025_lm_0002','sc_entitlement').
legal_moment_source('c155_2025_lm_0002','c155_2025_norm_0002').
legal_moment_bearer('c155_2025_lm_0002','c155_2025_customer').
legal_moment_action('c155_2025_lm_0002','audit_contract_execution').
legal_moment_condition('c155_2025_lm_0002','none').
legal_moment_part_of_agreement('c155_2025_lm_0002','contrato_ocs_155_2025').
legal_relation_instance('c155_2025_norm_0002','right_to_action','c155_2025_customer','audit_contract_execution').
document_unit_parent('c155_2025_norm_0003','c155_2025_main_00138').
contract_provenance('c155_2025_norm_0003','doc_ocs_155_2025',paragraphs([138])).
contract_provenance_page('c155_2025_norm_0003','doc_ocs_155_2025',pages([18])).
contract_clause('contrato_ocs_155_2025','c155_2025_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV(Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c155_2025_norm_0003','contrato_ocs_155_2025').
contract_legal_relation('c155_2025_norm_0003','duty_to_act','c155_2025_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c155_2025_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c155_2025_lm_0003','duty_to_act').
instance_of('c155_2025_lm_0003','hsp_burden_or_lack').
legal_moment_source('c155_2025_lm_0003','c155_2025_norm_0003').
legal_moment_bearer('c155_2025_lm_0003','c155_2025_provider').
legal_moment_action('c155_2025_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c155_2025_lm_0003','none').
legal_moment_part_of_agreement('c155_2025_lm_0003','contrato_ocs_155_2025').
legal_relation_instance('c155_2025_norm_0003','duty_to_act','c155_2025_provider','comply_with_signed_confidentiality_term').
annex_source_unit('doc_ocs_155_2025',4,'clausula_primeira',[50],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 155/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_155_2025',4,'clausula_primeira','c155_2025_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c155_2025_norm_0004','doc_ocs_155_2025',4,'clausula_primeira',[50]).
contract_clause('contrato_ocs_155_2025','c155_2025_norm_0004','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 155/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c155_2025_norm_0004','contrato_ocs_155_2025').
annex_legal_relation('c155_2025_norm_0004','duty_to_act','c155_2025_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c155_2025_norm_0004','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c155_2025_lm_0004','duty_to_act').
instance_of('c155_2025_lm_0004','hsp_burden_or_lack').
legal_moment_source('c155_2025_lm_0004','c155_2025_norm_0004').
legal_moment_bearer('c155_2025_lm_0004','c155_2025_provider').
legal_moment_action('c155_2025_lm_0004','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c155_2025_lm_0004','none').
legal_moment_part_of_agreement('c155_2025_lm_0004','contrato_ocs_155_2025').
legal_relation_instance('c155_2025_norm_0004','duty_to_act','c155_2025_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c155_2025_norm_0005','c155_2025_et_00018').
et_provenance('c155_2025_norm_0005','et_ocs_155_2025',paragraphs([18])).
et_provenance_page('c155_2025_norm_0005','et_ocs_155_2025',pages([31])).
et_clause_scope('c155_2025_norm_0005','general').
contract_clause('contrato_ocs_155_2025','c155_2025_norm_0005','ET 3.5.1','3.5.1. As subscrições da solução Skyhigh contemplam o direito de uso do software e suas funcionalidades, atualizações, novas versões e o suporte técnico do fabricante de todos os softwares fornecidos em atendimento ao objeto e deverão iniciar-se a partir do registro das subscrições no site do fabricante em nome do BNDES, devendo permanecer ativas por um período de 12 (doze) meses corridos, contados a partir desta data. As subscrições deverão ser renovadas pela Contratada anualmente no site do fabricante.').
clause_of('c155_2025_norm_0005','contrato_ocs_155_2025').
et_legal_relation('c155_2025_norm_0005','duty_to_act','c155_2025_provider','provide_software_updates_and_support','none','general').
et_action_target('c155_2025_norm_0005','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c155_2025_lm_0005','duty_to_act').
instance_of('c155_2025_lm_0005','hsp_burden_or_lack').
legal_moment_source('c155_2025_lm_0005','c155_2025_norm_0005').
legal_moment_bearer('c155_2025_lm_0005','c155_2025_provider').
legal_moment_action('c155_2025_lm_0005','provide_software_updates_and_support').
legal_moment_condition('c155_2025_lm_0005','none').
legal_moment_part_of_agreement('c155_2025_lm_0005','contrato_ocs_155_2025').
legal_relation_instance('c155_2025_norm_0005','duty_to_act','c155_2025_provider','provide_software_updates_and_support').
document_unit_parent('c155_2025_norm_0006','c155_2025_et_00020').
et_provenance('c155_2025_norm_0006','et_ocs_155_2025',paragraphs([20])).
et_provenance_page('c155_2025_norm_0006','et_ocs_155_2025',pages([31])).
et_clause_scope('c155_2025_norm_0006','general').
contract_clause('contrato_ocs_155_2025','c155_2025_norm_0006','ET 3.5.3','3.5.3. Além do serviço de suporte técnico do fabricante, a CONTRATADA deverá prestar serviço de suporte técnico remoto, sempre que necessário, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, podendo, a critério do BNDES, o atendimento ser prestado eventualmente nas instalações do BNDES (on-site).').
clause_of('c155_2025_norm_0006','contrato_ocs_155_2025').
et_legal_relation('c155_2025_norm_0006','duty_to_act','c155_2025_provider','provide_technical_support','none','general').
et_action_target('c155_2025_norm_0006','provide_technical_support','customer_systems').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c155_2025_lm_0006','duty_to_act').
instance_of('c155_2025_lm_0006','hsp_burden_or_lack').
legal_moment_source('c155_2025_lm_0006','c155_2025_norm_0006').
legal_moment_bearer('c155_2025_lm_0006','c155_2025_provider').
legal_moment_action('c155_2025_lm_0006','provide_technical_support').
legal_moment_condition('c155_2025_lm_0006','none').
legal_moment_part_of_agreement('c155_2025_lm_0006','contrato_ocs_155_2025').
legal_relation_instance('c155_2025_norm_0006','duty_to_act','c155_2025_provider','provide_technical_support').
document_unit_parent('c155_2025_norm_0007','c155_2025_et_00020').
et_provenance('c155_2025_norm_0007','et_ocs_155_2025',paragraphs([20])).
et_provenance_page('c155_2025_norm_0007','et_ocs_155_2025',pages([31])).
et_clause_scope('c155_2025_norm_0007','general').
contract_clause('contrato_ocs_155_2025','c155_2025_norm_0007','ET 3.5.3','3.5.3. Além do serviço de suporte técnico do fabricante, a CONTRATADA deverá prestar serviço de suporte técnico remoto, sempre que necessário, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, podendo, a critério do BNDES, o atendimento ser prestado eventualmente nas instalações do BNDES (on-site).').
clause_of('c155_2025_norm_0007','contrato_ocs_155_2025').
et_legal_relation('c155_2025_norm_0007','duty_to_act','c155_2025_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c155_2025_norm_0007','make_technician_available_for_on_site_support','customer_facilities').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
instance_of('c155_2025_lm_0007','duty_to_act').
instance_of('c155_2025_lm_0007','hsp_burden_or_lack').
legal_moment_source('c155_2025_lm_0007','c155_2025_norm_0007').
legal_moment_bearer('c155_2025_lm_0007','c155_2025_provider').
legal_moment_action('c155_2025_lm_0007','make_technician_available_for_on_site_support').
legal_moment_condition('c155_2025_lm_0007','none').
legal_moment_part_of_agreement('c155_2025_lm_0007','contrato_ocs_155_2025').
legal_relation_instance('c155_2025_norm_0007','duty_to_act','c155_2025_provider','make_technician_available_for_on_site_support').
document_unit_parent('c155_2025_norm_0008','c155_2025_et_00027').
et_provenance('c155_2025_norm_0008','et_ocs_155_2025',paragraphs([27])).
et_provenance_page('c155_2025_norm_0008','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_norm_0008','general').
contract_clause('contrato_ocs_155_2025','c155_2025_norm_0008','ET 3.5.4.4.2','3.5.4.4.2. A CONTRATADA deverá orientar e acompanhar as atualizações da solução, em regime de 24 horas por 7 dias (24 x 7), inclusive em feriados e finais de semana, conforme item 3.5.2.').
clause_of('c155_2025_norm_0008','contrato_ocs_155_2025').
et_legal_relation('c155_2025_norm_0008','duty_to_act','c155_2025_provider','guide_and_accompany_software_updates','none','general').
et_action_target('c155_2025_norm_0008','guide_and_accompany_software_updates','customer_secure_web_gateway_solution').
action_type('guide_and_accompany_software_updates').
action_label('guide_and_accompany_software_updates','guide and accompany software updates').
instance_of('c155_2025_lm_0008','duty_to_act').
instance_of('c155_2025_lm_0008','hsp_burden_or_lack').
legal_moment_source('c155_2025_lm_0008','c155_2025_norm_0008').
legal_moment_bearer('c155_2025_lm_0008','c155_2025_provider').
legal_moment_action('c155_2025_lm_0008','guide_and_accompany_software_updates').
legal_moment_condition('c155_2025_lm_0008','none').
legal_moment_part_of_agreement('c155_2025_lm_0008','contrato_ocs_155_2025').
legal_relation_instance('c155_2025_norm_0008','duty_to_act','c155_2025_provider','guide_and_accompany_software_updates').
document_unit_parent('c155_2025_norm_0009','c155_2025_et_00031').
et_provenance('c155_2025_norm_0009','et_ocs_155_2025',paragraphs([31])).
et_provenance_page('c155_2025_norm_0009','et_ocs_155_2025',pages([32])).
et_clause_scope('c155_2025_norm_0009','general').
contract_clause('contrato_ocs_155_2025','c155_2025_norm_0009','ET 3.5.8','3.5.8. Ao final de cada mês, a CONTRATADA deverá emitir um relatório contendo, no mínimo:').
clause_of('c155_2025_norm_0009','contrato_ocs_155_2025').
et_legal_relation('c155_2025_norm_0009','duty_to_act','c155_2025_provider','provide_monthly_technical_support_reports','none','general').
et_action_target('c155_2025_norm_0009','provide_monthly_technical_support_reports','customer_support_requests').
action_type('provide_monthly_technical_support_reports').
action_label('provide_monthly_technical_support_reports','provide monthly technical support reports').
instance_of('c155_2025_lm_0009','duty_to_act').
instance_of('c155_2025_lm_0009','hsp_burden_or_lack').
legal_moment_source('c155_2025_lm_0009','c155_2025_norm_0009').
legal_moment_bearer('c155_2025_lm_0009','c155_2025_provider').
legal_moment_action('c155_2025_lm_0009','provide_monthly_technical_support_reports').
legal_moment_condition('c155_2025_lm_0009','none').
legal_moment_part_of_agreement('c155_2025_lm_0009','contrato_ocs_155_2025').
legal_relation_instance('c155_2025_norm_0009','duty_to_act','c155_2025_provider','provide_monthly_technical_support_reports').
document_unit_parent('c155_2025_norm_0010','c155_2025_et_00059').
et_provenance('c155_2025_norm_0010','et_ocs_155_2025',paragraphs([59])).
et_provenance_page('c155_2025_norm_0010','et_ocs_155_2025',pages([35])).
et_clause_scope('c155_2025_norm_0010','general').
contract_clause('contrato_ocs_155_2025','c155_2025_norm_0010','ET 5.1','5.1. A CONTRATADA deverá entregar em até 15 (quinze) dias corridos a partir da assinatura do contrato, a comprovação do registro do serviço de subscrição com o fabricante da solução por 12 (doze) meses e disponibilizar as licenças de ativação da solução. O início da vigência do contrato será a partir da sua assinatura ou do dia 10/05/2025, o que ocorrer por último.').
clause_of('c155_2025_norm_0010','contrato_ocs_155_2025').
et_legal_relation('c155_2025_norm_0010','duty_to_act','c155_2025_provider','provide_subscription_registration_and_activation_licenses','none','general').
et_action_target('c155_2025_norm_0010','provide_subscription_registration_and_activation_licenses','customer_secure_web_gateway_solution').
action_type('provide_subscription_registration_and_activation_licenses').
action_label('provide_subscription_registration_and_activation_licenses','provide subscription registration and activation licenses').
instance_of('c155_2025_lm_0010','duty_to_act').
instance_of('c155_2025_lm_0010','hsp_burden_or_lack').
legal_moment_source('c155_2025_lm_0010','c155_2025_norm_0010').
legal_moment_bearer('c155_2025_lm_0010','c155_2025_provider').
legal_moment_action('c155_2025_lm_0010','provide_subscription_registration_and_activation_licenses').
legal_moment_condition('c155_2025_lm_0010','none').
legal_moment_part_of_agreement('c155_2025_lm_0010','contrato_ocs_155_2025').
legal_relation_instance('c155_2025_norm_0010','duty_to_act','c155_2025_provider','provide_subscription_registration_and_activation_licenses').
contract_risk_allocation('contrato_ocs_155_2025','risk_155_2025_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','Diligência da Contratada na execução contratual. O pagamento referente ao período de 1 ano só é efetuado após a comprovação da subscrição no sistema de licenciamento do fabricante.','Contratada').
contract_risk_allocation_source('risk_155_2025_001','doc_ocs_155_2025',45,105).
contract_risk_allocation('contrato_ocs_155_2025','risk_155_2025_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Atraso na entrega do licenciamento. Solução SWG para de funcionar.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_155_2025_002','doc_ocs_155_2025',45,106).
contract_risk_allocation('contrato_ocs_155_2025','risk_155_2025_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Atraso na entrega do licenciamento. Solução SWG para de funcionar.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual. O pagamento só é iniciado após o início da comprovação da prestação do serviço.','BNDES').
contract_risk_allocation_source('risk_155_2025_003','doc_ocs_155_2025',45,111).
contract_risk_allocation('contrato_ocs_155_2025','risk_155_2025_004','Risco Atinente ao Tempo da Execução','Perda da condição de parceira comercial do fabricante por parte da Contratada','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Negociação com fabricante para manter a prestação do serviço. 02. Convocação do segundo colocado no certame.','BNDES').
contract_risk_allocation_source('risk_155_2025_004','doc_ocs_155_2025',45,112).
contract_risk_allocation('contrato_ocs_155_2025','risk_155_2025_005','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamen te repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_155_2025_005','doc_ocs_155_2025',46,101).
contract_risk_allocation('contrato_ocs_155_2025','risk_155_2025_006','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_155_2025_006','doc_ocs_155_2025',46,102).
contract_risk_allocation('contrato_ocs_155_2025','risk_155_2025_007','Risco da Atividade Empresarial','Variação da taxa de câmbio','Aumento do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada').
contract_risk_allocation_source('risk_155_2025_007','doc_ocs_155_2025',47,101).
contract_risk_allocation('contrato_ocs_155_2025','risk_155_2025_008','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra.','Aumento do custo do produto e/ou do serviço.','Reajuste anual de preço.','BNDES').
contract_risk_allocation_source('risk_155_2025_008','doc_ocs_155_2025',47,102).
contract_risk_allocation('contrato_ocs_155_2025','risk_155_2025_009','Risco da Atividade Empresarial','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_155_2025_009','doc_ocs_155_2025',47,103).
contract_risk_allocation('contrato_ocs_155_2025','risk_155_2025_010','Riscos Trabalhista e Previdenciário','Responsabilizaç ão do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_155_2025_010','doc_ocs_155_2025',48,102).
contract_risk_allocation('contrato_ocs_155_2025','risk_155_2025_011','Risco Tributário e Fiscal (não tributário)','Responsabilizaç ão do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a estas devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_155_2025_011','doc_ocs_155_2025',48,107).
